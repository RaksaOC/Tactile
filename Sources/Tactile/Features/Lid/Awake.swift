import AppKit
import Combine
import IOKit
import IOKit.pwr_mgt
import SwiftUI

// MARK: - Config

enum ClosedLidMode: String, Codable, CaseIterable, Identifiable {
    case externalDisplay, always
    var id: String { rawValue }
    var label: String {
        switch self {
        case .externalDisplay: return "When an external display is connected"
        case .always: return "Always"
        }
    }
}

enum NoDisplayAction: String, Codable, CaseIterable, Identifiable {
    case sleep, keepRunning
    var id: String { rawValue }
    var label: String {
        switch self {
        case .sleep: return "Sleep after 20 seconds"
        case .keepRunning: return "Keep running"
        }
    }
}

struct AwakeConfig: Codable, Equatable {
    /// Closed-lid mode: keep running with the lid shut, on battery or power.
    var closedLid = false
    var closedLidMode: ClosedLidMode = .externalDisplay
    /// What to do when the lid is shut and no display is left (e.g. unplugged, or in a bag).
    var noDisplay: NoDisplayAction = .sleep
    /// On battery, let the Mac sleep at or below this charge.
    var batteryFloor: Double = 10
    /// Let the Mac sleep if it gets hot with the lid closed.
    var heatFailsafe = true
    /// Turn the built-in backlight off as the lid closes, restore it on open.
    var dimUnderLid = true
    /// Keep-awake sessions also keep the display on.
    var keepDisplayOn = false
    /// Keep-awake sessions also keep running with the lid closed.
    var sessionCoversLid = false
    /// Keep awake automatically while an external display is connected.
    var autoWithDisplay = false
    /// Keep awake automatically while any of these apps run (comma-separated names).
    var autoApps = ""
}

// MARK: - Kernel clamshell switch (no admin needed; fallback)

/// IOPMrootDomain's user-client method kPMSetClamshellSleepState (12).
/// Works without admin rights, but macOS's power daemon also drives this flag,
/// so on its own it is less dependable than SleepDisabled.
enum ClamshellSwitch {
    private static var connection: io_connect_t = 0

    @discardableResult
    static func set(_ disableClamshellSleep: Bool) -> Bool {
        if connection == 0 {
            let service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPMrootDomain"))
            defer { IOObjectRelease(service) }
            guard service != 0, IOServiceOpen(service, mach_task_self_, 0, &connection) == KERN_SUCCESS else {
                connection = 0
                return false
            }
        }
        var input: [UInt64] = [disableClamshellSleep ? 1 : 0]
        return IOConnectCallScalarMethod(connection, 12, &input, 1, nil, nil) == KERN_SUCCESS
    }

    static var lidClosed: Bool {
        let service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPMrootDomain"))
        defer { IOObjectRelease(service) }
        guard service != 0 else { return false }
        return IORegistryEntryCreateCFProperty(service, "AppleClamshellState" as CFString, kCFAllocatorDefault, 0)?
            .takeRetainedValue() as? Bool ?? false
    }
}

// MARK: - Helper: a sudoers rule for exactly two pmset commands

enum AwakeHelper {
    static let file = "/etc/sudoers.d/tactile-awake"
    private static let pmset = "/usr/bin/pmset"

    @discardableResult
    static func run(_ path: String, _ args: [String]) -> (Int32, String) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: path)
        p.arguments = args
        let out = Pipe()
        p.standardOutput = out
        p.standardError = FileHandle.nullDevice
        p.standardInput = FileHandle.nullDevice
        do { try p.run() } catch { return (-1, "") }
        let data = out.fileHandleForReading.readDataToEndOfFile()
        p.waitUntilExit()
        return (p.terminationStatus, String(data: data, encoding: .utf8) ?? "")
    }

    /// True when sudo lets us run the pmset command without a password.
    static func isInstalled() -> Bool {
        run("/usr/bin/sudo", ["-n", "-l", pmset, "-a", "disablesleep", "1"]).0 == 0
    }

    static func setSleepDisabled(_ on: Bool) -> Bool {
        run("/usr/bin/sudo", ["-n", pmset, "-a", "disablesleep", on ? "1" : "0"]).0 == 0
    }

    /// The system-wide SleepDisabled flag, whoever set it.
    static func sleepDisabled() -> Bool {
        let out = run(pmset, ["-g"]).1
        return out.split(separator: "\n").contains { line in
            let parts = line.split(whereSeparator: { $0 == " " || $0 == "\t" })
            return parts.count >= 2 && parts[0] == "SleepDisabled" && parts[1] == "1"
        }
    }

    static func sleepNow() { run(pmset, ["sleepnow"]) }

    /// Asks for an admin password once and installs the rule. Returns an error message on failure.
    static func install() -> String? {
        let user = NSUserName()
        guard user.range(of: "^[A-Za-z0-9._-]+$", options: .regularExpression) != nil else {
            return "Your account name has characters this installer doesn't handle."
        }
        return installRule("\(user) ALL=(root) NOPASSWD: \(pmset) -a disablesleep 0, \(pmset) -a disablesleep 1", file: file, for: "closed-lid mode",
                           prompt: "Tactile wants to let itself turn sleep on and off for closed-lid mode.")
    }

    /// Checks a sudoers rule and puts it in place. The rule must not contain a single quote.
    static func installRule(_ rule: String, file: String, for what: String, prompt: String) -> String? {
        runAsAdmin(ruleScript(rule, file: file, for: what), prompt: prompt)
    }
    static func ruleScript(_ rule: String, file: String, for what: String) -> String {
        """
        t=$(/usr/bin/mktemp) && \
        /bin/echo '# Added by Tactile for \(what). Remove with: sudo rm \(file)' > "$t" && \
        /bin/echo '\(rule)' >> "$t" && \
        /usr/sbin/visudo -cf "$t" >/dev/null && \
        /usr/bin/install -m 0440 -o root -g wheel "$t" \(file); r=$?; /bin/rm -f "$t"; exit $r
        """
    }

    static func uninstall() -> String? {
        runAsAdmin("/bin/rm -f \(file)", prompt: "Tactile wants to remove its closed-lid mode helper.")
    }

    static func runAsAdmin(_ shell: String, prompt: String) -> String? {
        let escaped = shell.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
        let source = "do shell script \"\(escaped)\" with administrator privileges with prompt \"\(prompt)\""
        var error: NSDictionary?
        NSAppleScript(source: source)?.executeAndReturnError(&error)
        guard let error else { return nil }
        if (error[NSAppleScript.errorNumber] as? Int) == -128 { return "Cancelled." }
        return error[NSAppleScript.errorMessage] as? String ?? "Couldn't install the helper."
    }
}

// MARK: - Controller

final class AwakeController: ObservableObject {
    static let shared = AwakeController()

    struct Session: Equatable {
        var started = Date()
        var until: Date?
    }

    enum Strength: String { case none, full, basic }

    @Published private(set) var session: Session?
    @Published private(set) var autoReason: String?
    /// Closed-lid mode is holding the Mac awake right now.
    @Published private(set) var engaged = false
    @Published private(set) var strength: Strength = .none
    @Published private(set) var lidClosed = false
    @Published private(set) var externalDisplays = 0
    @Published private(set) var helperInstalled = false
    @Published private(set) var sleepDisabledElsewhere = false
    /// Why closed-lid mode is currently letting the Mac sleep, if a fail-safe kicked in.
    @Published private(set) var hold: String?
    @Published var helperMessage: String?

    var keepingAwake: Bool { systemAssertion != 0 }
    /// The user is carrying on on an external display with the lid shut (or about to).
    var continuingOnExternal: Bool { engaged && externalDisplays > 0 }

    private var config: AwakeConfig { ConfigStore.shared.config.awake }
    private var systemAssertion: IOPMAssertionID = 0
    private var displayAssertion: IOPMAssertionID = 0
    private var timer: Timer?
    private var noDisplaySince: Date?
    private var savedBrightness: Double?
    private var watchdog: Process?
    private var cancellables = Set<AnyCancellable>()
    /// Set while we own SleepDisabled, so a relaunch after a crash knows to clean up.
    private let ownsFlagKey = "awake.ownsSleepDisabled"

    func start() {
        let installed = AwakeHelper.isInstalled()
        let disabled = AwakeHelper.sleepDisabled()
        helperInstalled = installed
        if disabled {
            if UserDefaults.standard.bool(forKey: ownsFlagKey) {
                // Left over from a crash or forced quit: treat it as ours; the first tick
                // keeps it if still wanted, otherwise turns normal sleep back on.
                engaged = true
                strength = .full
            } else {
                sleepDisabledElsewhere = true
            }
        }
        LidAngleSensor.shared.observe("awake") { [weak self] a in self?.lidMoved(a) }
        ConfigStore.shared.$config.map(\.awake).removeDuplicates().dropFirst().receive(on: RunLoop.main)
            .sink { [weak self] _ in self?.tick() }.store(in: &cancellables)
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in
            self?.tick()
        }
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in self?.tick() }
        tick()
    }

    /// Called on quit: hand sleep back to macOS.
    func shutdown() {
        timer?.invalidate()
        setAssertions(false, display: false)
        if engaged { release() }
    }

    // MARK: Sessions

    func startSession(minutes: Int?) {
        session = Session(until: minutes.map { Date().addingTimeInterval(Double($0) * 60) })
        tick()
    }

    func stopSession() {
        session = nil
        tick()
    }

    func toggleSession() { session == nil ? startSession(minutes: nil) : stopSession() }

    var remaining: TimeInterval? { session?.until.map { max($0.timeIntervalSinceNow, 0) } }

    func refreshHelper() { helperInstalled = AwakeHelper.isInstalled() }

    func installHelper() {
        helperMessage = AwakeHelper.install()
        refreshHelper()
        if helperInstalled { helperMessage = nil; if engaged { release(); tick() } }
    }

    func uninstallHelper() {
        if engaged { release() }
        helperMessage = AwakeHelper.uninstall()
        refreshHelper()
        tick()
    }

    /// Sleep right away, even while closed-lid mode is holding the Mac awake.
    func sleepNow() {
        session = nil
        if engaged { release() }
        setAssertions(false, display: false)
        AwakeHelper.sleepNow()
    }

    // MARK: The loop

    private func tick() {
        let c = config
        let now = Date()
        lidClosed = ClamshellSwitch.lidClosed
        externalDisplays = Self.externalDisplayCount()
        let battery = PortMonitor.shared.battery
        let lowBattery = !battery.external && battery.percent > 0 && Double(battery.percent) <= c.batteryFloor

        if let s = session, let until = s.until, until <= now { session = nil }

        // Keep-awake (idle sleep only; a plain power assertion).
        var reason: String?
        if c.autoWithDisplay, externalDisplays > 0 { reason = "An external display is connected" }
        if reason == nil, let app = runningTriggerApp(c.autoApps) { reason = "\(app) is running" }
        autoReason = reason
        let awake = (session != nil || reason != nil) && !lowBattery
        setAssertions(awake, display: awake && c.keepDisplayOn)

        // Closed-lid mode.
        let sessionLid = session != nil && c.sessionCoversLid
        var want = (c.closedLid && (c.closedLidMode == .always || externalDisplays > 0)) || sessionLid
        var why: String?
        if (c.closedLid || sessionLid), lidClosed, externalDisplays == 0 {
            if noDisplaySince == nil { noDisplaySince = now }
            if c.noDisplay == .keepRunning || sessionLid {
                want = engaged || want
            } else if now.timeIntervalSince(noDisplaySince!) < 20 {
                want = engaged   // grace period: cable swaps and display reconfiguration
            } else {
                want = false
                why = "The lid was closed with no display, so the Mac was allowed to sleep."
            }
        } else {
            noDisplaySince = nil
        }
        if want, lowBattery {
            want = false
            why = "Battery is at \(battery.percent)%, so sleep is allowed (limit \(Int(c.batteryFloor))%)."
        }
        if want, c.heatFailsafe, lidClosed, ProcessInfo.processInfo.thermalState.rawValue >= ProcessInfo.ThermalState.serious.rawValue {
            want = false
            why = "The Mac got hot with the lid closed, so sleep is allowed."
        }
        hold = why

        if want, !engaged {
            engage()
        } else if !want, engaged {
            let closed = lidClosed
            release()
            if closed { AwakeHelper.sleepNow() }   // the lid is shut: actually go to sleep now
        } else if want, strength == .basic, helperInstalled {
            release(); engage()                    // helper got installed: upgrade
        } else if want, strength == .full, watchdog?.isRunning != true, UserDefaults.standard.bool(forKey: ownsFlagKey) {
            startWatchdog()
        }

        // Backlight back on once the lid is open again.
        if let saved = savedBrightness, !lidClosed, (LidAngleSensor.shared.angle ?? 90) > 25, Self.builtInOnline {
            DisplayBrightness.set(saved)
            savedBrightness = nil
        }
    }

    private func engage() {
        var full = false
        if sleepDisabledElsewhere {
            full = true
        } else if helperInstalled, AwakeHelper.setSleepDisabled(true) {
            full = true
            UserDefaults.standard.set(true, forKey: ownsFlagKey)
            startWatchdog()
        }
        let basic = ClamshellSwitch.set(true)
        engaged = full || basic
        strength = full ? .full : (basic ? .basic : .none)
        if engaged {
            ActivityBus.shared.post(.toast(symbol: "laptopcomputer.and.arrow.down", text: "Lid can close — Mac stays awake"))
        }
    }

    private func release() {
        if UserDefaults.standard.bool(forKey: ownsFlagKey) {
            _ = AwakeHelper.setSleepDisabled(false)
            UserDefaults.standard.set(false, forKey: ownsFlagKey)
        }
        ClamshellSwitch.set(false)
        stopWatchdog()
        engaged = false
        strength = .none
    }

    /// If Tactile dies while it owns SleepDisabled, this turns normal sleep back on.
    private func startWatchdog() {
        guard watchdog?.isRunning != true else { return }
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/bin/sh")
        p.arguments = ["-c", "trap '' HUP INT TERM; while /bin/kill -0 \(getpid()) 2>/dev/null; do /bin/sleep 2; done; /usr/bin/sudo -n /usr/bin/pmset -a disablesleep 0"]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        p.standardInput = FileHandle.nullDevice
        try? p.run()
        watchdog = p
    }

    private func stopWatchdog() {
        if let p = watchdog, p.isRunning { kill(p.processIdentifier, SIGKILL) }
        watchdog = nil
    }

    private func setAssertions(_ system: Bool, display: Bool) {
        Self.assert(&systemAssertion, system, kIOPMAssertionTypePreventUserIdleSystemSleep, "Tactile: keep awake")
        Self.assert(&displayAssertion, display, kIOPMAssertionTypePreventUserIdleDisplaySleep, "Tactile: keep display on")
    }

    private static func assert(_ id: inout IOPMAssertionID, _ on: Bool, _ type: String, _ name: String) {
        if on, id == 0 {
            IOPMAssertionCreateWithName(type as CFString, IOPMAssertionLevel(kIOPMAssertionLevelOn), name as CFString, &id)
        } else if !on, id != 0 {
            IOPMAssertionRelease(id)
            id = 0
        }
    }

    // MARK: Lid & displays

    private func lidMoved(_ angle: Double) {
        guard config.dimUnderLid, engaged, Self.builtInOnline else { return }
        if angle < 12, savedBrightness == nil {
            savedBrightness = DisplayBrightness.get()
            DisplayBrightness.set(0)
        } else if angle > 25, let saved = savedBrightness {
            DisplayBrightness.set(saved)
            savedBrightness = nil
        }
    }

    private static var onlineDisplays: [CGDirectDisplayID] {
        var ids = [CGDirectDisplayID](repeating: 0, count: 16)
        var count: UInt32 = 0
        guard CGGetOnlineDisplayList(16, &ids, &count) == .success else { return [] }
        return Array(ids.prefix(Int(count)))
    }

    static var builtInOnline: Bool { onlineDisplays.contains { CGDisplayIsBuiltin($0) != 0 } }
    static func externalDisplayCount() -> Int { onlineDisplays.filter { CGDisplayIsBuiltin($0) == 0 }.count }

    private func runningTriggerApp(_ list: String) -> String? {
        let wanted = list.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces).lowercased() }.filter { !$0.isEmpty }
        guard !wanted.isEmpty else { return nil }
        for app in NSWorkspace.shared.runningApplications {
            guard let name = app.localizedName else { continue }
            if wanted.contains(name.lowercased()) { return name }
        }
        return nil
    }
}

// MARK: - Page

struct AwakePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var awake = AwakeController.shared
    @ObservedObject private var ports = PortMonitor.shared
    @ObservedObject private var hinge = HingeController.shared.model
    @State private var now = Date()
    private let clock = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        PageForm(heroHeight: 150) {
            hero
        } content: {
            Section {
                Toggle("Keep running when I close the lid", isOn: $store.config.awake.closedLid)
                Picker("Active", selection: $store.config.awake.closedLidMode) {
                    ForEach(ClosedLidMode.allCases) { Text($0.label).tag($0) }
                }
                Picker("Lid closed with no display", selection: $store.config.awake.noDisplay) {
                    ForEach(NoDisplayAction.allCases) { Text($0.label).tag($0) }
                }
            } header: { Text("Closed-lid mode") } footer: {
                Footnote("Close the lid and keep working on your external display, on battery or power. Plugging or unplugging the charger while the lid is closed doesn't interrupt anything. While this is holding the Mac awake, Apple menu → Sleep won't work: use Sleep Now in Tactile's menu.")
            }

            Section {
                HStack(spacing: 8) {
                    sessionButton("Off", nil, off: true)
                    sessionButton("30 min", 30)
                    sessionButton("1 h", 60)
                    sessionButton("2 h", 120)
                    sessionButton("4 h", 240)
                    sessionButton("Until I stop it", 0)
                }
                Toggle("Keep the display on too", isOn: $store.config.awake.keepDisplayOn)
                Toggle("Keep running with the lid closed during a session", isOn: $store.config.awake.sessionCoversLid)
                Toggle("Keep awake while an external display is connected", isOn: $store.config.awake.autoWithDisplay)
                LabeledContent("Keep awake while these apps run") {
                    TextField("", text: $store.config.awake.autoApps, prompt: Text("e.g. Xcode, Transmission"))
                        .textFieldStyle(.roundedBorder).frame(maxWidth: 320)
                }
            } header: { Text("Keep awake") } footer: {
                Footnote("Stops idle sleep. Sessions end on their own at the battery limit below.")
            }

            Section {
                SliderRow(title: "On battery, allow sleep at", value: $store.config.awake.batteryFloor, range: 5...50) { "\(Int($0))%" }
                Toggle("Allow sleep if the Mac gets hot with the lid closed", isOn: $store.config.awake.heatFailsafe)
                Toggle("Turn the built-in screen off as the lid closes", isOn: $store.config.awake.dimUnderLid)
            } header: { Text("Safety") } footer: {
                Footnote("If Tactile quits or crashes while it is holding the Mac awake, a small watchdog turns normal sleep back on within a few seconds.")
            }

            Section {
                LabeledContent("Helper") {
                    HStack {
                        Label(awake.helperInstalled ? "Installed" : "Not installed",
                              systemImage: awake.helperInstalled ? "checkmark.circle.fill" : "exclamationmark.circle")
                            .foregroundStyle(awake.helperInstalled ? .green : .orange)
                        if awake.helperInstalled {
                            Button("Remove") { awake.uninstallHelper() }
                        } else {
                            Button("Install…") { awake.installHelper() }.buttonStyle(.borderedProminent)
                        }
                    }
                }
                if let msg = awake.helperMessage { Text(msg).font(.caption).foregroundStyle(.red) }
                if awake.sleepDisabledElsewhere {
                    Text("Sleep is already turned off on this Mac. Tactile leaves that setting alone.")
                        .font(.caption).foregroundStyle(.secondary)
                }
            } header: { Text("Setup") } footer: {
                Footnote("Reliable closed-lid mode needs macOS's SleepDisabled setting, which only an admin can change. The helper is one file, \(AwakeHelper.file), that lets Tactile run exactly two commands without a password: pmset -a disablesleep 1 and 0. You enter your password once to install it. Without it, Tactile falls back to the kernel's clamshell switch, which is less dependable.")
            }
        }
        .onReceive(clock) { now = $0 }
    }

    private var hero: some View {
        HStack(spacing: 24) {
            VStack(alignment: .leading, spacing: 6) {
                Image(systemName: heroSymbol).font(.system(size: 34, weight: .semibold)).foregroundStyle(heroColor)
                Text(heroTitle).font(.system(size: 24, weight: .bold, design: .rounded))
                Text(heroDetail).font(.callout).foregroundStyle(.white.faint(0.7)).lineLimit(2)
            }
            Spacer()
            VStack(alignment: .leading, spacing: 8) {
                chip(awake.lidClosed ? "laptopcomputer.slash" : "laptopcomputer", "Lid",
                     awake.lidClosed ? "Closed" : "Open · \(Int(hinge.angle))°")
                chip("display", "Displays", awake.externalDisplays == 0 ? "Built-in only" : "\(awake.externalDisplays) external")
                chip(ports.battery.external ? "powerplug.fill" : "battery.75percent", "Power",
                     ports.battery.external ? "Plugged in · \(ports.battery.percent)%" : "Battery · \(ports.battery.percent)%")
                chip("lock.open.fill", "Mode", modeText)
            }
            .frame(width: 280, alignment: .leading)
        }
        .padding(.horizontal, 8)
    }

    private var heroSymbol: String {
        if awake.engaged { return "laptopcomputer.and.arrow.down" }
        if awake.keepingAwake { return "cup.and.saucer.fill" }
        return "moon.zzz.fill"
    }

    private var heroColor: Color { awake.engaged ? .green : (awake.keepingAwake ? .orange : .white.opacity(0.6)) }

    private var heroTitle: String {
        if awake.engaged { return awake.lidClosed ? "Running with the lid closed" : "Ready: you can close the lid" }
        if awake.keepingAwake { return "Keeping awake" }
        if store.config.awake.closedLid { return "Closed-lid mode is waiting" }
        return "Normal sleep"
    }

    private var heroDetail: String {
        if let h = awake.hold { return h }
        var parts: [String] = []
        if let r = awake.remaining { parts.append("\(Self.format(r)) left") }
        else if awake.session != nil { parts.append("Until you stop it") }
        if let r = awake.autoReason { parts.append(r) }
        if awake.engaged, awake.externalDisplays > 0 { parts.append("Keep working on your external display") }
        if !awake.engaged, store.config.awake.closedLid, store.config.awake.closedLidMode == .externalDisplay, awake.externalDisplays == 0 {
            parts.append("Connect an external display to turn it on")
        }
        return parts.isEmpty ? "The Mac sleeps as usual." : parts.joined(separator: " · ")
    }

    private var modeText: String {
        switch awake.strength {
        case .full: return "Full (SleepDisabled)"
        case .basic: return "Basic (no helper)"
        case .none: return awake.helperInstalled ? "Helper ready" : "Helper not installed"
        }
    }

    private func chip(_ symbol: String, _ title: String, _ value: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: symbol).frame(width: 22).foregroundStyle(.white.faint(0.8))
            Text(title).foregroundStyle(.white.faint(0.55))
            Spacer()
            Text(value).foregroundStyle(.white).monospacedDigit()
        }
        .font(.system(size: 12, weight: .medium))
    }

    private func sessionButton(_ title: String, _ minutes: Int?, off: Bool = false) -> some View {
        let active: Bool = {
            guard let s = awake.session else { return off }
            if off { return false }
            guard let m = minutes else { return false }
            if m == 0 { return s.until == nil }
            guard let until = s.until else { return false }
            return abs(until.timeIntervalSince(s.started) - Double(m) * 60) < 1
        }()
        return Button(title) {
            if off { awake.stopSession() } else { awake.startSession(minutes: minutes == 0 ? nil : minutes) }
        }
        .buttonStyle(.bordered)
        .tint(active ? Dawn.tangerine : nil)
    }

    static func format(_ t: TimeInterval) -> String {
        let s = Int(t)
        return s >= 3600 ? String(format: "%d:%02d:%02d", s / 3600, s / 60 % 60, s % 60) : String(format: "%d:%02d", s / 60, s % 60)
    }
}
