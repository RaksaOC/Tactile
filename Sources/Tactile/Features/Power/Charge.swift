import AppKit
import Combine
import notify
import SwiftUI

// MARK: - Config

struct ChargeConfig: Codable, Equatable {
    var enabled = false
    var limit: Double = 80
    /// Hold the charge where it is while the battery is hot.
    var heat = false
    var heatLimit: Double = 35
    /// Charge to 100% in time for this minute of the day, on these weekdays (1 = Sunday).
    var fullBy = false
    var fullByMinute = 8 * 60
    var fullByDays = [2, 3, 4, 5, 6]
    var announce = true
    /// The alert when the battery is nearly empty.
    var low = LowBatteryConfig()
}

// MARK: - macOS's own charge limit

protocol ChargeBackend {
    /// Limits anyone may set, e.g. 80, 85 … 100. Empty when this Mac has no charge limit.
    var steps: [Int] { get }
    /// Any limit at all (needs the helper).
    var exact: Bool { get }
    func read() -> ChargeReading?
    /// An error message, or nil when macOS took it.
    func set(_ limit: Int) -> String?
}

struct ChargeReading: Equatable {
    var limit: Int
    /// 0 off, 1 on, 2 while macOS itself charges to full once.
    var state: Int
    var effective: Int { state == 1 ? limit : 100 }
}

/// The limit behind System Settings → Battery. macOS enforces it, so it also holds while the Mac sleeps or Tactile is closed.
final class MacChargeLimit: ChargeBackend {
    private typealias ErrorOut = AutoreleasingUnsafeMutablePointer<NSError?>
    private let client: NSObject?
    let steps: [Int]
    var exact: Bool { ChargeHelper.supported && ChargeHelper.installed }

    init() {
        _ = Bundle(path: "/System/Library/PrivateFrameworks/PowerUI.framework")?.load()
        let make = NSSelectorFromString("initWithClientName:")
        guard let cls = NSClassFromString("PowerUISmartChargeClient") as? NSObject.Type, cls.instancesRespond(to: make),
              let raw = cls.perform(NSSelectorFromString("alloc"))?.takeUnretainedValue() as? NSObject,
              let c = raw.perform(make, with: "Tactile")?.takeUnretainedValue() as? NSObject,
              ["isMCLSupported", "getMCLLimitWithError:", "isMCLCurrentlyEnabled:", "setMCLLimit:error:", "availableChargeLimitsWithError:"].allSatisfy({ c.responds(to: NSSelectorFromString($0)) })
        else { client = nil; steps = []; return }
        typealias Yes = @convention(c) (NSObject, Selector) -> Bool
        typealias List = @convention(c) (NSObject, Selector, ErrorOut) -> Unmanaged<AnyObject>?
        let sup = NSSelectorFromString("isMCLSupported"), lim = NSSelectorFromString("availableChargeLimitsWithError:")
        var e: NSError?
        guard unsafeBitCast(c.method(for: sup), to: Yes.self)(c, sup),
              let l = unsafeBitCast(c.method(for: lim), to: List.self)(c, lim, &e)?.takeUnretainedValue() as? [NSNumber] else { client = nil; steps = []; return }
        client = c
        steps = l.map(\.intValue).sorted()
    }

    func read() -> ChargeReading? {
        guard let c = client else { return nil }
        typealias Limit = @convention(c) (NSObject, Selector, ErrorOut) -> UInt8
        typealias State = @convention(c) (NSObject, Selector, ErrorOut) -> UInt
        let a = NSSelectorFromString("getMCLLimitWithError:"), b = NSSelectorFromString("isMCLCurrentlyEnabled:")
        var e: NSError?
        let limit = unsafeBitCast(c.method(for: a), to: Limit.self)(c, a, &e)
        guard e == nil else { return nil }
        let state = unsafeBitCast(c.method(for: b), to: State.self)(c, b, &e)
        return e == nil ? ChargeReading(limit: Int(limit), state: Int(state)) : nil
    }

    func set(_ limit: Int) -> String? {
        guard let c = client else { return "This Mac has no charge limit." }
        if steps.contains(limit) {
            typealias Put = @convention(c) (NSObject, Selector, UInt8, ErrorOut) -> Bool
            let s = NSSelectorFromString("setMCLLimit:error:")
            var e: NSError?
            return unsafeBitCast(c.method(for: s), to: Put.self)(c, s, UInt8(limit), &e) ? nil : (e?.localizedDescription ?? "macOS refused the limit.")
        }
        guard exact else { return "Limits below \(steps.first ?? 80)% need the one-time setup." }
        return ChargeHelper.set(limit)
    }
}

/// System Settings stops at 80%. The service behind it takes any number, but keeps it in a file only an admin may write.
/// One sudoers rule lets Tactile write exactly those two values.
enum ChargeHelper {
    static let file = "/etc/sudoers.d/tactile-charge"
    private static let tool = "/usr/bin/defaults", domain = "com.apple.smartcharging.topoffprotection"
    static var supported: Bool { ProcessInfo.processInfo.isOperatingSystemAtLeast(OperatingSystemVersion(majorVersion: 27, minorVersion: 0, patchVersion: 0)) }
    private(set) static var installed = false

    static func rule(user: String) -> String {
        "\(user) ALL=(root) NOPASSWD: \(tool) write \(domain) mclLimitValue -int [1-9][0-9], \(tool) write \(domain) MCLFeatureState -int 1"
    }
    @discardableResult static func refresh() -> Bool {
        installed = supported && AwakeHelper.run("/usr/bin/sudo", ["-n", "-l", tool, "write", domain, "mclLimitValue", "-int", "60"]).0 == 0
        return installed
    }
    static func set(_ limit: Int) -> String? {
        guard (10...99).contains(limit) else { return "Pick a limit from 10 to 99%." }
        for (key, v) in [("MCLFeatureState", 1), ("mclLimitValue", limit)] {
            guard AwakeHelper.run("/usr/bin/sudo", ["-n", "-H", tool, "write", domain, key, "-int", "\(v)"]).0 == 0 else { return "macOS didn't take the limit." }
        }
        return notify_post("com.apple.smartcharging.defaultschanged") == NOTIFY_STATUS_OK ? nil : "macOS didn't hear about the new limit."
    }
    static func install() -> String? {
        let user = NSUserName()
        guard user.range(of: "^[A-Za-z0-9._-]+$", options: .regularExpression) != nil else { return "Your account name has characters this installer doesn't handle." }
        return AwakeHelper.installRule(rule(user: user), file: file, for: "charge limits below 80%", prompt: "Tactile wants to set charge limits below 80%.")
    }
    static func uninstall() -> String? { AwakeHelper.runAsAdmin("/bin/rm -f \(file)", prompt: "Tactile wants to remove its charge limit helper.") }
}

// MARK: - Deciding

/// Something that overrules the limit for a while.
enum ChargeRun: Codable, Equatable {
    /// Up to 100%, and full until the charger is pulled.
    case full(since: Date, plugged: Bool, fullAt: Date?)
    /// Down to a level on the charger, then back to the limit.
    case down(to: Int)
}

/// What the limit should be right now. No side effects, so it can be tested without a battery.
struct ChargeBrain: Equatable {
    var run: ChargeRun?
    var hot = false
    var heldAt: Int?
    /// The morning the last timed charge was for, so cancelling it sticks.
    var lastDeadline: Date?

    /// nil: leave macOS alone.
    mutating func target(_ c: ChargeConfig, _ b: BatteryInfo, now: Date = Date(), calendar: Calendar = .current) -> Int? {
        guard c.enabled else { run = nil; hot = false; heldAt = nil; return nil }
        if run == nil, c.fullBy, b.external, let d = Self.nextDeadline(c, after: now, calendar), d != lastDeadline, d.timeIntervalSince(now) <= Self.minutesToFull(b.percent) * 60 {
            lastDeadline = d
            run = .full(since: now, plugged: true, fullAt: nil)
        }
        switch run {
        case .full(let since, var plugged, var fullAt):
            if plugged, !b.external { run = nil; break }
            if b.external { plugged = true }
            if fullAt == nil, b.percent >= 100 { fullAt = now }
            // Six hours at 100% is enough, and so is a day of waiting for a charger.
            if let f = fullAt, now.timeIntervalSince(f) > 6 * 3600 { run = nil; break }
            if now.timeIntervalSince(since) > 24 * 3600 { run = nil; break }
            run = .full(since: since, plugged: plugged, fullAt: fullAt)
        case .down(let to): if b.percent <= to { run = nil }
        case nil: break
        }
        hot = c.heat && b.external && b.temperature >= (hot ? c.heatLimit - 2 : c.heatLimit)
        var want = Int(c.limit)
        if case .full = run { want = 100 }
        if case .down(let to) = run { want = to }
        if hot, b.percent < want { heldAt = heldAt ?? max(b.percent, 10); want = min(want, heldAt!) } else { heldAt = nil }
        return want
    }

    static func nextDeadline(_ c: ChargeConfig, after now: Date, _ cal: Calendar) -> Date? {
        (0...7).lazy.compactMap { d -> Date? in
            guard let day = cal.date(byAdding: .day, value: d, to: cal.startOfDay(for: now)), c.fullByDays.contains(cal.component(.weekday, from: day)),
                  let t = cal.date(bySettingHour: c.fullByMinute / 60, minute: c.fullByMinute % 60, second: 0, of: day), t > now else { return nil }
            return t
        }.first
    }
    /// The last fifth charges at about half the speed.
    static func minutesToFull(_ percent: Int) -> Double { Double(max(80 - percent, 0)) * 1.3 + Double(100 - max(percent, 80)) * 2.6 + 15 }
}

// MARK: - Controller

final class ChargeController: ObservableObject {
    static let shared = ChargeController()

    @Published private(set) var brain = ChargeBrain()
    @Published private(set) var reading: ChargeReading?
    @Published private(set) var steps: [Int] = []
    @Published private(set) var exact = false
    @Published private(set) var checked = false
    @Published var problem: String?

    private var backend: ChargeBackend?
    private let queue = DispatchQueue(label: "tactile.charge")
    private var applied: Int?
    private var confirmed = false
    private var tries = 0
    private var wasEnabled = false
    private var announced = true
    private var lastRead = Date.distantPast
    private var busy = false
    var every = 25.0           // seconds between looks at System Settings
    private var cancellables = Set<AnyCancellable>()
    private let runKey = "charge.run"
    private var store: ConfigStore { .shared }
    private var config: ChargeConfig { store.config.charge }

    var supported: Bool { !steps.isEmpty }
    /// Limits that can be picked right now.
    var lowest: Int { exact ? 20 : (steps.first ?? 80) }

    func start(backend b: ChargeBackend? = nil) {
        if !ConfigStore.pretend, let d = UserDefaults.standard.data(forKey: runKey), let r = try? JSONDecoder().decode(ChargeRun.self, from: d) { brain.run = r }
        wasEnabled = config.enabled
        let pictures = ConfigStore.pretend
        queue.async {
            let real: ChargeBackend = b ?? (pictures ? DemoChargeLimit() : MacChargeLimit())
            if !pictures { ChargeHelper.refresh() }
            let r = real.read()
            DispatchQueue.main.async {
                self.backend = real; self.steps = real.steps; self.exact = real.exact; self.reading = r; self.checked = true
                self.update()
            }
        }
        store.$config.map(\.charge).removeDuplicates().dropFirst().debounce(for: .milliseconds(350), scheduler: RunLoop.main).sink { [weak self] _ in self?.tries = 0; self?.update() }.store(in: &cancellables)
        PortMonitor.shared.$battery.removeDuplicates { $0.percent == $1.percent && $0.external == $1.external && $0.charging == $1.charging && $0.temperature == $1.temperature }
            .receive(on: RunLoop.main).sink { [weak self] _ in self?.update() }.store(in: &cancellables)
        Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in self?.update() }
    }

    /// On quit: a temporary change must not stay behind. The limit itself does; macOS keeps it.
    func shutdown() {
        guard config.enabled, let b = backend, let a = applied, a != Int(config.limit) else { return }
        let limit = Int(config.limit), done = DispatchSemaphore(value: 0)
        queue.async { _ = b.set(limit); done.signal() }
        _ = done.wait(timeout: .now() + 2)
    }

    // MARK: What the buttons do

    func chargeFull() { brain.run = .full(since: Date(), plugged: PortMonitor.shared.battery.external, fullAt: nil); changed() }
    func runDown(to level: Int) { brain.run = .down(to: level); changed() }
    func cancelRun() { brain.run = nil; changed() }
    private func changed() { tries = 0; saveRun(); update() }
    private func saveRun() { if !ConfigStore.pretend { UserDefaults.standard.set(brain.run.flatMap { try? JSONEncoder().encode($0) }, forKey: runKey) } }

    func installHelper() {
        queue.async {
            let message = ChargeHelper.install()
            let ok = ChargeHelper.refresh()
            DispatchQueue.main.async { self.exact = ok; self.problem = ok || message == "Cancelled." ? nil : message; self.tries = 0; self.update() }
        }
    }
    func removeHelper() {
        queue.async {
            let message = ChargeHelper.uninstall()
            let ok = ChargeHelper.refresh()
            DispatchQueue.main.async {
                self.exact = ok; self.problem = ok ? message : nil
                if !ok { let low = Double(self.steps.first ?? 80); if self.store.config.charge.limit < low { self.store.config.charge.limit = low } }
            }
        }
    }

    // MARK: The loop

    func update() {
        guard let b = backend, !steps.isEmpty else { return }
        let c = config, battery = PortMonitor.shared.battery
        guard battery != BatteryInfo() else { return }   // not read yet: an empty battery would end a charge that is still going
        let before = brain
        var next = brain
        var want = next.target(c, battery)
        if next != before { let ended = before.run != next.run; brain = next; if ended { saveRun() } }
        if wasEnabled, !c.enabled { want = 100 }          // switched off: give charging back
        announce(c, battery)
        guard var w = want else { applied = nil; refreshReading(b, adopt: false); return }
        if !exact, !steps.contains(w) { w = steps.first { $0 >= w } ?? 100 }
        if w == applied, confirmed || tries >= 3 { wasEnabled = c.enabled; refreshReading(b, adopt: true); return }
        guard !busy else { return }
        busy = true
        if w != applied { tries = 0 }
        applied = w; confirmed = false; tries += 1
        let on = c.enabled
        queue.async {
            let e = b.set(w)
            if e == nil { usleep(400_000) }
            let r = b.read()
            DispatchQueue.main.async {
                self.busy = false; self.reading = r; self.lastRead = Date(); self.wasEnabled = on
                self.confirmed = e == nil && r?.effective == w
                self.problem = self.confirmed ? nil : (e ?? (self.tries >= 3 ? "macOS hasn't taken the limit yet." : nil))
                if !self.confirmed, self.tries < 3 { DispatchQueue.main.asyncAfter(deadline: .now() + 3) { self.update() } }
                else if self.config != c { self.update() }
            }
        }
    }

    /// Changed in System Settings? Then that is the limit now.
    private func refreshReading(_ b: ChargeBackend, adopt: Bool) {
        guard !busy, Date().timeIntervalSince(lastRead) > every else { return }
        lastRead = Date(); busy = true
        queue.async {
            let r = b.read()
            DispatchQueue.main.async {
                self.busy = false; self.reading = r
                guard adopt, self.confirmed, let r, r.state != 2, self.brain.run == nil, self.brain.heldAt == nil, let a = self.applied, r.effective != a else { return }
                self.applied = r.effective
                if r.effective >= 100 { self.wasEnabled = false; self.store.config.charge.enabled = false } else { self.store.config.charge.limit = Double(r.effective) }
            }
        }
    }

    private func announce(_ c: ChargeConfig, _ b: BatteryInfo) {
        guard c.enabled, c.announce else { announced = true; return }
        let goal: Int
        if case .full = brain.run { goal = 100 } else { goal = Int(c.limit) }
        if b.external, b.percent < goal { announced = false }
        if !announced, b.external, b.percent >= goal {
            announced = true
            ActivityBus.shared.post(.toast(symbol: "battery.100percent", text: goal == 100 ? "Fully charged" : "Charged to \(goal)%"))
        }
    }

    // MARK: Words

    /// A title and one line about it.
    func status(_ c: ChargeConfig, _ b: BatteryInfo) -> (String, String) {
        if checked, !supported { return ("Not on this Mac", "The charge limit needs Apple silicon and macOS 26.4 or later.") }
        if let problem { return ("Not set yet", problem) }
        guard c.enabled else {
            if let r = reading, r.effective < 100 { return ("macOS stops at \(r.effective)%", "Turn this on to manage it here.") }
            return ("No limit", b.external ? "Charging goes up to 100%." : "Charges to 100% when you plug in.")
        }
        let limit = Int(c.limit)
        if case .full(_, _, let at) = brain.run { return at != nil ? ("Full", "Stays full until you unplug, then back to \(limit)%.") : ("Charging to 100% once", b.external ? "Then back to \(limit)% after you unplug." : "Plug in to start.") }
        if case .down(let to) = brain.run { return ("Using the battery down to \(to)%", "You can leave the charger in.") }
        if brain.heldAt != nil { return ("Cooling down", String(format: "The battery is %.0f°C. Charging goes on when it's cooler.", b.temperature)) }
        if reading?.state == 2 { return ("macOS is charging to 100%", "It does this now and then to measure the battery.") }
        if !b.external { return ("On battery", "Will stop at \(limit)% when you plug in.") }
        if b.percent > limit { return ("Above the limit", "Runs on the battery until it's back at \(limit)%.") }
        if b.percent == limit { return ("Holding at \(limit)%", "The Mac runs from the charger.") }
        return (b.charging ? "Charging to \(limit)%" : "Plugged in", b.charging ? "Then the Mac runs from the charger." : "macOS starts charging in a moment.")
    }
}

/// For pictures and tests: remembers, and touches nothing.
final class DemoChargeLimit: ChargeBackend {
    var steps = [80, 85, 90, 95, 100]
    var exact = true
    var now = ChargeReading(limit: 100, state: 0)
    var log: [Int] = []
    func read() -> ChargeReading? { now }
    func set(_ l: Int) -> String? { log.append(l); now = ChargeReading(limit: l, state: l == 100 ? 0 : 1); return nil }
}

// MARK: - The battery you drag

struct ChargeBar: View {
    let percent: Int
    let charging: Bool
    @Binding var limit: Double
    let on: Bool
    let lowest: Int
    var onInk = true
    @State private var dragging = false

    var body: some View {
        GeometryReader { g in
            let w = g.size.width - 12, h = g.size.height
            let x = { (p: Double) in w * p / 100 }
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: corner(h * 0.32), style: .continuous).fill((onInk ? Color.white : Dawn.text).opacity(0.1)).frame(width: w)
                Pill().fill((onInk ? Color.white : Dawn.text).opacity(0.25)).frame(width: 5, height: h * 0.36).offset(x: w + 4)
                RoundedRectangle(cornerRadius: corner(h * 0.32), style: .continuous).fill(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .leading, endPoint: .trailing))
                    .frame(width: w).mask(alignment: .leading) { Rectangle().frame(width: max(x(Double(percent)), 6)) }
                if charging { Image(systemName: "bolt.fill").font(.system(size: h * 0.4, weight: .black)).foregroundStyle(Dawn.ink).offset(x: max(x(Double(percent)) - h * 0.55, 6)) }
                if on {
                    // the marker
                    ZStack {
                        Pill().fill(onInk ? Dawn.cream : Dawn.text).frame(width: dragging ? 8 : 6, height: h + 14)
                        Text("\(Int(limit))%").font(.system(size: 12, weight: .black).width(.expanded)).monospacedDigit().foregroundStyle(Dawn.ink).fixedSize()
                            .padding(.horizontal, 8).padding(.vertical, 3).background(Pill().fill(Dawn.cream)).offset(y: -h / 2 - 18)
                    }
                    .frame(width: 44).contentShape(Rectangle()).offset(x: x(limit) - 22)
                }
            }
            .frame(height: h)
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { d in
                guard on else { return }
                dragging = true
                let v = min(max((Double(d.location.x / w) * 20).rounded() * 5, Double(lowest)), 100)
                if v != limit { limit = v; Haptics.tick() }
            }.onEnded { _ in dragging = false })
            .animation(.easeOut(duration: 0.15), value: dragging)
        }
        .accessibilityElement().accessibilityLabel("Charge limit").accessibilityValue(on ? "\(Int(limit)) percent" : "Off")
        .accessibilityAdjustableAction { d in if on { limit = min(max(limit + (d == .increment ? 5 : -5), Double(lowest)), 100) } }
    }
}

/// The buttons under the battery; the same in the page and in the menu bar.
struct ChargeButtons: View {
    @ObservedObject var charge = ChargeController.shared
    @ObservedObject private var ports = PortMonitor.shared
    var body: some View {
        if charge.brain.run != nil {
            Button("Cancel") { charge.cancelRun() }
        } else {
            Button { charge.chargeFull() } label: { Label("Charge to 100% once", systemImage: "bolt.fill") }
            let levels = [90, 80, 70, 60, 50, 40, 30, 20].filter { $0 < ports.battery.percent && $0 >= charge.lowest }
            if !levels.isEmpty, ports.battery.external {
                Menu("Run down to…") { ForEach(levels, id: \.self) { l in Button("\(l)%") { charge.runDown(to: l) } } }.fixedSize()
            }
        }
    }
}

// MARK: - Page

struct ChargePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var charge = ChargeController.shared
    @ObservedObject private var ports = PortMonitor.shared

    var body: some View {
        let b = ports.battery, c = store.config.charge, s = charge.status(c, b)
        PageForm(heroHeight: 214) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top, spacing: 20) {
                    BigValue(value: "\(b.percent)", unit: "%").fixedSize()
                    VStack(alignment: .leading, spacing: 3) {
                        Text(s.0).font(.system(size: 17, weight: .bold))
                        Text(s.1).font(.system(size: 12.5)).foregroundStyle(.white.faint(0.65))
                    }
                    .padding(.top, 6)
                    Spacer()
                    Toggle("Charge limit", isOn: $store.config.charge.enabled).toggleStyle(.switch).controlSize(.large).labelsHidden().disabled(!charge.supported).padding(.top, 8)
                        .accessibilityLabel("Charge limit")
                }
                Spacer(minLength: 34)
                ChargeBar(percent: b.percent, charging: b.charging, limit: $store.config.charge.limit, on: c.enabled, lowest: charge.lowest).frame(height: 52)
                Spacer(minLength: 16)
                HStack(spacing: 10) {
                    if c.enabled { ChargeButtons() }
                    Spacer()
                    fact("thermometer.medium", b.temperature > 0 ? String(format: "%.0f°C", b.temperature) : "–")
                    fact("heart.fill", String(format: "%.0f%%", b.health))
                    fact("arrow.triangle.2.circlepath", "\(b.cycles) cycles")
                }
                .frame(height: 26)
            }
            .padding(.horizontal, 10).padding(.vertical, 4)
        } content: {
            LowBatterySection(store: store)
            if ChargeHelper.supported || charge.exact {
                Section {
                    LabeledContent {
                        if charge.exact { Button("Remove") { charge.removeHelper() } }
                        else { Button("Allow…") { charge.installHelper() }.buttonStyle(.borderedProminent) }
                    } label: {
                        Text("Limits below 80%")
                        Text(charge.exact ? "On. Drag the marker as low as 20%." : "macOS asks for your password once.")
                    }
                }
            }
            Section {
                Toggle("Be full in the morning", isOn: $store.config.charge.fullBy)
                if c.fullBy {
                    DatePicker("Ready by", selection: Binding(get: { Calendar.current.date(bySettingHour: c.fullByMinute / 60, minute: c.fullByMinute % 60, second: 0, of: Date()) ?? Date() },
                                                              set: { let p = Calendar.current.dateComponents([.hour, .minute], from: $0); store.config.charge.fullByMinute = (p.hour ?? 8) * 60 + (p.minute ?? 0) }), displayedComponents: .hourAndMinute)
                    LabeledContent("On") {
                        HStack(spacing: 5) { ForEach([2, 3, 4, 5, 6, 7, 1], id: \.self) { d in day(d) } }
                    }
                }
                Toggle("Pause charging when the battery is hot", isOn: $store.config.charge.heat)
                if c.heat { SliderRow(title: "Pause at", value: $store.config.charge.heatLimit, range: 30...45) { "\(Int($0))°C" } }
                Toggle("Tell me when it's charged", isOn: $store.config.charge.announce)
            } footer: {
                Footnote("macOS keeps the limit, so it also works while the Mac sleeps and when Tactile is closed. The morning charge and the heat pause need the Mac awake\(charge.exact ? "" : "; below 80% the heat pause needs the step above"). A new limit can take a few minutes to start, and every few weeks macOS charges to 100% once to measure the battery.")
            }
            .disabled(!c.enabled)
        }
    }

    private func fact(_ symbol: String, _ text: String) -> some View {
        HStack(spacing: 5) { Image(systemName: symbol).foregroundStyle(Dawn.amber); Text(text).monospacedDigit() }.font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.faint(0.75)).padding(.leading, 6)
    }

    private func day(_ d: Int) -> some View {
        let on = store.config.charge.fullByDays.contains(d)
        return Button { if on { store.config.charge.fullByDays.removeAll { $0 == d } } else { store.config.charge.fullByDays.append(d) } } label: {
            Text(Calendar.current.veryShortWeekdaySymbols[d - 1]).font(.system(size: 12, weight: .bold)).foregroundStyle(on ? Dawn.on(Dawn.tangerine) : Dawn.text)
                .frame(width: 28, height: 28).background(Circle().fill(on ? Dawn.tangerine : Dawn.text.opacity(0.08)))
        }
        .buttonStyle(.plain).accessibilityLabel(Calendar.current.weekdaySymbols[d - 1]).accessibilityAddTraits(on ? .isSelected : [])
    }
}

/// The same battery, in the menu bar.
struct ChargeMenu: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var charge = ChargeController.shared
    @ObservedObject private var ports = PortMonitor.shared
    var body: some View {
        let b = ports.battery, s = charge.status(store.config.charge, b)
        HStack(alignment: .firstTextBaseline) {
            Text("\(b.percent)%").font(.giant(34)).monospacedDigit()
            Spacer()
            Toggle("Charge limit", isOn: $store.config.charge.enabled).toggleStyle(.switch).disabled(!charge.supported)
        }
        ChargeBar(percent: b.percent, charging: b.charging, limit: $store.config.charge.limit, on: store.config.charge.enabled, lowest: charge.lowest, onInk: false).frame(height: 34).padding(.top, 24).padding(.bottom, 8)
        VStack(alignment: .leading, spacing: 2) { Text(s.0).fontWeight(.semibold); Text(s.1).font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true) }
        if store.config.charge.enabled { HStack { ChargeButtons() }.controlSize(.small) }
    }
}
