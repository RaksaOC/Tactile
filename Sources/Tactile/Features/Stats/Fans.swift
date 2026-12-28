import AppKit
import Combine
import CryptoKit
import SwiftUI

// MARK: - Settings

enum FanMode: String, Codable, CaseIterable, Identifiable {
    case auto, curve, steady, full
    var id: String { rawValue }
    var label: String { switch self { case .auto: return "macOS"; case .curve: return "Curve"; case .steady: return "Steady"; case .full: return "Full" } }
    var symbol: String { switch self { case .auto: return "apple.logo"; case .curve: return "point.topleft.down.to.point.bottomright.curvepath"; case .steady: return "equal"; case .full: return "wind" } }
}

struct FanPoint: Codable, Equatable { var heat: Double, speed: Double }

struct FanConfig: Codable, Equatable {
    var mode = FanMode.auto
    /// Follow the hottest spot, not the average.
    var hottest = false
    var points = FanConfig.calm
    /// 0…1 of each fan's own range.
    var steady = 0.35
    /// Back to macOS on battery.
    var chargerOnly = false

    static let calm = [FanPoint(heat: 55, speed: 0), FanPoint(heat: 70, speed: 0.25), FanPoint(heat: 82, speed: 0.6), FanPoint(heat: 92, speed: 1)]
    static let cool = [FanPoint(heat: 45, speed: 0.1), FanPoint(heat: 58, speed: 0.35), FanPoint(heat: 70, speed: 0.7), FanPoint(heat: 82, speed: 1)]
}

// MARK: - Deciding

/// What the fans should do now. Knows no hardware.
struct FanBrain {
    enum Order: Equatable { case macOS, speed(Double) }
    private(set) var last: Order = .macOS
    private(set) var rescuing = false

    static func curve(_ points: [FanPoint], _ heat: Double) -> Double {
        let p = points.sorted { $0.heat < $1.heat }
        guard let a = p.first, let z = p.last else { return 0 }
        if heat <= a.heat { return a.speed }
        if heat >= z.heat { return z.speed }
        for (l, r) in zip(p, p.dropFirst()) where heat <= r.heat { return l.speed + (r.speed - l.speed) * (heat - l.heat) / max(r.heat - l.heat, 0.001) }
        return z.speed
    }

    /// Called every two seconds.
    mutating func decide(_ c: FanConfig, heat: Double, hottest: Double, charger: Bool) -> Order {
        defer { if case .macOS = last { rescuing = false } }
        guard c.mode != .auto, !(c.chargerOnly && !charger), heat > 0, hottest > 0 else { last = .macOS; return last } // no reading, no meddling
        // Whatever was asked for, a very hot Mac gets full fans until it has cooled well down.
        if hottest >= 100 { rescuing = true } else if hottest < 88 { rescuing = false }
        if rescuing || c.mode == .full { last = .speed(1); return last }
        if c.mode == .steady { last = .speed(min(max(c.steady, 0), 1)); return last }
        let now: Double
        if case .speed(let v) = last { now = v } else { now = 0 }
        var want = min(max(Self.curve(c.points, c.hottest ? hottest : heat), 0), 1)
        if want < now { want = max(want, now - 0.03) } // up at once, down gently, so it doesn't hunt
        last = want <= 0.001 ? .macOS : .speed((want * 100).rounded() / 100)
        return last
    }
}

// MARK: - Helper

/// A tiny program owned by root sets the speeds. One rule lets Tactile start it, and only to hold the fans.
enum FanHelper {
    static let tool = "/Library/PrivilegedHelperTools/local.tactile.fan", rule = "/etc/sudoers.d/tactile-fan"
    static var bundled: URL { Bundle.main.bundleURL.appendingPathComponent("Contents/MacOS/TactileFan") }

    /// There, the same as the one in this app, and startable.
    static func ready() -> Bool {
        guard let ours = try? Data(contentsOf: bundled), let theirs = try? Data(contentsOf: URL(fileURLWithPath: tool)), ours == theirs else { return false }
        return AwakeHelper.run("/usr/bin/sudo", ["-n", "-l", tool, "hold"]).0 == 0
    }

    static func script(source: String, hash: String, user: String) -> String {
        let quoted = "'" + source.replacingOccurrences(of: "'", with: "'\\''") + "'"
        // copy first, then check the copy: what is installed is exactly what this app brought
        return """
        h=$(/usr/bin/mktemp) && /bin/cp \(quoted) "$h" && \
        [ "$(/usr/bin/shasum -a 256 "$h" | /usr/bin/cut -c1-64)" = "\(hash)" ] && \
        /usr/bin/install -d -m 1755 -o root -g wheel /Library/PrivilegedHelperTools && \
        /usr/bin/install -m 0755 -o root -g wheel "$h" \(tool) && /bin/rm -f "$h" && \

        """ + AwakeHelper.ruleScript("\(user) ALL=(root) NOPASSWD: \(tool) hold", file: rule, for: "fan control")
    }

    static func install() -> String? {
        let user = NSUserName()
        guard user.range(of: "^[A-Za-z0-9._-]+$", options: .regularExpression) != nil else { return "Your account name has characters this installer doesn't handle." }
        guard let d = try? Data(contentsOf: bundled) else { return "The fan helper is missing from this copy of Tactile." }
        let hash = SHA256.hash(data: d).map { String(format: "%02x", $0) }.joined()
        return AwakeHelper.runAsAdmin(script(source: bundled.path, hash: hash, user: user), prompt: "Tactile wants to control the fans.")
    }
    static func uninstall() -> String? { AwakeHelper.runAsAdmin("/bin/rm -f \(rule) \(tool)", prompt: "Tactile wants to remove its fan helper.") }
}

// MARK: - Controller

final class FanController: ObservableObject {
    static let shared = FanController()
    @Published private(set) var ready = false
    @Published private(set) var order = FanBrain.Order.macOS
    @Published private(set) var rescuing = false
    @Published private(set) var thermal = ThermalSummary()
    @Published var message: String?

    private var brain = FanBrain()
    private var process: Process?
    private var pipe: Pipe?
    private var timer: Timer?
    private var asleep = false
    private var failures = 0
    private var users = 0
    private var cancellables = Set<AnyCancellable>()
    private var config: FanConfig { ConfigStore.shared.config.fans }
    var hasFans: Bool { !thermal.fans.isEmpty }

    func start() {
        thermal = ThermalSensors.shared.summary()
        check()
        ConfigStore.shared.$config.map(\.fans).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.failures = 0; self?.message = nil; DispatchQueue.main.async { self?.run() } }.store(in: &cancellables)
        let ws = NSWorkspace.shared.notificationCenter
        ws.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in self?.asleep = true; self?.letGo() }
        ws.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { [weak self] _ in self?.asleep = false; self?.run() }
    }
    func retain() { users += 1; check(); run() }
    func release() { users = max(0, users - 1); run() }

    private func check() {
        DispatchQueue.global(qos: .userInitiated).async { let ok = FanHelper.ready(); DispatchQueue.main.async { if self.ready != ok { self.ready = ok; self.run() } } }
    }
    func install() {
        message = FanHelper.install()
        check()
    }
    func uninstall() {
        ConfigStore.shared.config.fans.mode = .auto
        letGo()
        message = FanHelper.uninstall(); check()
    }

    private func run() {
        let on = users > 0 || (config.mode != .auto && ready)
        if on, timer == nil {
            let t = Timer(timeInterval: 2, repeats: true) { [weak self] _ in self?.tick() }
            RunLoop.main.add(t, forMode: .common); timer = t
        } else if !on { timer?.invalidate(); timer = nil }
        tick()
    }

    private func tick() {
        thermal = ThermalSensors.shared.summary()
        guard ready, !asleep, !ConfigStore.pretend, !thermal.fans.isEmpty else { return }
        order = brain.decide(config, heat: thermal.soc, hottest: thermal.socMax, charger: PortMonitor.shared.battery.external)
        rescuing = brain.rescuing
        guard case .speed(let v) = order else { letGo(); return }
        guard failures < 3 else { message = message ?? "The fans didn't answer."; return }
        if process == nil { launch() }
        // also the sign of life the helper waits for
        write(thermal.fans.enumerated().map { "\($0.offset) \(Int($0.element.min + (($0.element.max - $0.element.min) * v).rounded()))\n" }.joined())
    }

    private func launch() {
        let p = Process(), input = Pipe(), out = Pipe()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/sudo")
        p.arguments = ["-n", FanHelper.tool, "hold"]
        p.standardInput = input; p.standardOutput = out; p.standardError = FileHandle.nullDevice
        _ = fcntl(input.fileHandleForWriting.fileDescriptor, F_SETNOSIGPIPE, 1)
        out.fileHandleForReading.readabilityHandler = { [weak self] h in
            let d = h.availableData
            if d.isEmpty { h.readabilityHandler = nil; return }
            let bad = String(decoding: d, as: UTF8.self).contains(" no")
            DispatchQueue.main.async { guard let self else { return }; if bad { self.failures += 1 } else { self.failures = 0 } }
        }
        p.terminationHandler = { [weak self] _ in DispatchQueue.main.async { guard let self, self.process === p else { return }; self.process = nil; self.pipe = nil; self.failures += 1; self.check() } }
        do { try p.run(); process = p; pipe = input } catch { failures += 1 }
    }
    private func write(_ s: String) {
        guard let fd = pipe?.fileHandleForWriting.fileDescriptor else { return }
        _ = s.withCString { Darwin.write(fd, $0, strlen($0)) }
    }
    /// Closing its input makes the helper give every fan back.
    private func letGo() {
        if order != .macOS { order = .macOS }
        brain = FanBrain()
        guard process != nil else { return }
        process = nil
        try? pipe?.fileHandleForWriting.close(); pipe = nil
    }
    func shutdown() { timer?.invalidate(); letGo() }
}

// MARK: - Views

struct FanWheel: View {
    let rpm: Double, share: Double
    var size: CGFloat = 92
    @Environment(\.accessibilityReduceMotion) private var calm
    var body: some View {
        ZStack {
            Circle().stroke(.white.opacity(0.12), lineWidth: size * 0.07)
            Circle().trim(from: 0, to: min(max(share, 0), 1)).stroke(AngularGradient(colors: [Dawn.amber, Dawn.tangerine], center: .center, startAngle: .zero, endAngle: .degrees(360)), style: StrokeStyle(lineWidth: size * 0.07, lineCap: .round)).rotationEffect(.degrees(-90))
            TimelineView(.animation(minimumInterval: 1.0 / 30, paused: calm || rpm < 1)) { t in
                Canvas { ctx, s in
                    let c = CGPoint(x: s.width / 2, y: s.height / 2), r = s.width / 2
                    // slower than real, so the eye can follow it
                    ctx.translateBy(x: c.x, y: c.y); ctx.rotate(by: .degrees((t.date.timeIntervalSinceReferenceDate * rpm / 14).truncatingRemainder(dividingBy: 360)))
                    for _ in 0..<7 {
                        var p = Path(); p.move(to: CGPoint(x: 0, y: -r * 0.2)); p.addQuadCurve(to: CGPoint(x: r * 0.5, y: -r * 0.84), control: CGPoint(x: -r * 0.05, y: -r * 0.75)); p.addQuadCurve(to: CGPoint(x: r * 0.18, y: -r * 0.1), control: CGPoint(x: r * 0.42, y: -r * 0.35)); p.closeSubpath()
                        ctx.fill(p, with: .color(Dawn.cream.opacity(rpm < 1 ? 0.35 : 0.9))); ctx.rotate(by: .degrees(360 / 7))
                    }
                    ctx.fill(Path(ellipseIn: CGRect(x: -r * 0.2, y: -r * 0.2, width: r * 0.4, height: r * 0.4)), with: .color(Dawn.tangerine))
                }
            }
            .padding(size * 0.12)
        }
        .frame(width: size, height: size)
        .accessibilityLabel("Fan at \(Int(rpm)) turns a minute")
    }
}

/// Heat to the right, speed upwards. Drag the dots.
struct FanCurve: View {
    @Binding var points: [FanPoint]
    let heat: Double
    private static let low = 30.0, high = 100.0
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let at = { (p: FanPoint) in CGPoint(x: (p.heat - Self.low) / (Self.high - Self.low) * w, y: (1 - p.speed) * h) }
            let sorted = points.map(at)
            ZStack(alignment: .topLeading) {
                Path { p in for i in 0...4 { let y = h * Double(i) / 4; p.move(to: CGPoint(x: 0, y: y)); p.addLine(to: CGPoint(x: w, y: y)) }; for t in stride(from: 40.0, to: 100, by: 10) { let x = (t - Self.low) / 70 * w; p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: h)) } }.stroke(Dawn.text.opacity(0.09))
                if let a = sorted.first, let z = sorted.last {
                    let line = Path { p in p.move(to: CGPoint(x: 0, y: a.y)); sorted.forEach { p.addLine(to: $0) }; p.addLine(to: CGPoint(x: w, y: z.y)) }
                    Path { p in p.addPath(line); p.addLine(to: CGPoint(x: w, y: h)); p.addLine(to: CGPoint(x: 0, y: h)); p.closeSubpath() }.fill(LinearGradient(colors: [Dawn.tangerine.opacity(0.4), Dawn.tangerine.opacity(0.03)], startPoint: .top, endPoint: .bottom))
                    line.stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
                }
                if heat > Self.low {
                    let now = at(FanPoint(heat: min(heat, Self.high), speed: FanBrain.curve(points, heat)))
                    Rectangle().fill(Dawn.sky.opacity(0.5)).frame(width: 1.5, height: h).offset(x: now.x)
                    Circle().fill(Dawn.sky).frame(width: 9, height: 9).position(now)
                }
                ForEach(points.indices, id: \.self) { i in
                    Circle().fill(.white).overlay(Circle().strokeBorder(Dawn.tangerine, lineWidth: 4)).frame(width: 20, height: 20).shadow(color: .black.opacity(0.2), radius: 3, y: 1)
                        .frame(width: 36, height: 36).contentShape(Circle()).position(at(points[i]))
                        .gesture(DragGesture(minimumDistance: 0, coordinateSpace: .named("curve")).onChanged { move(i, $0.location, w, h) })
                        .accessibilityElement().accessibilityLabel("Point \(i + 1)").accessibilityValue("\(Int(points[i].heat)) degrees, \(Int(points[i].speed * 100)) percent")
                        .accessibilityAdjustableAction { d in points[i].speed = min(max(points[i].speed + (d == .increment ? 0.05 : -0.05), 0), 1) }
                }
            }
            .coordinateSpace(name: "curve")
        }
        .frame(height: 210)
    }
    /// Points keep their order, and a hotter Mac never gets less air.
    private func move(_ i: Int, _ at: CGPoint, _ w: Double, _ h: Double) {
        var p = points
        let floor = i > 0 ? p[i - 1] : FanPoint(heat: Self.low - 2, speed: 0), roof = i + 1 < p.count ? p[i + 1] : FanPoint(heat: Self.high + 2, speed: 1)
        let t = min(max((Self.low + at.x / w * 70).rounded(), floor.heat + 2), roof.heat - 2)
        let s = min(max((1 - at.y / h) * 20, 0), 20).rounded() / 20
        p[i] = FanPoint(heat: t, speed: min(max(s, floor.speed), roof.speed))
        if p != points { points = p; Haptics.tick() }
    }
}

struct FanModes: View {
    @ObservedObject var store: ConfigStore
    var body: some View { Picker("Fans", selection: $store.config.fans.mode) { ForEach(FanMode.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented).labelsHidden() }
}

struct FansPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var fans = FanController.shared

    var body: some View {
        let t = fans.thermal, c = store.config.fans
        PageForm {
            if t.fans.isEmpty {
                VStack(spacing: 10) { Image(systemName: "fan.slash").font(.system(size: 34)); Text("This Mac has no fans").font(.headline) }.frame(height: 120)
            } else {
                HStack(spacing: 34) {
                    ForEach(Array(t.fans.enumerated()), id: \.offset) { i, f in
                        HStack(spacing: 16) {
                            FanWheel(rpm: f.actual, share: f.max > 0 ? f.actual / f.max : 0)
                            BigValue(value: f.actual < 1 ? "Off" : "\(Int(f.actual))", unit: f.actual < 1 ? "" : "rpm", caption: t.fans.count == 2 ? (i == 0 ? "Left fan" : "Right fan") : "Fan \(i + 1)")
                        }
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("\(Int(t.soc))°").font(.giant(30))
                        Text("Hottest \(Int(t.socMax))°").font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.6))
                        Text(state).font(.system(size: 12, weight: .semibold)).foregroundStyle(fans.rescuing ? Dawn.amber : .white.faint(0.6))
                    }
                }
                .padding(8)
            }
        } content: {
            if !t.fans.isEmpty {
                if !fans.ready {
                    Section {
                        LabeledContent { Button("Allow…") { fans.install() }.buttonStyle(.borderedProminent) } label: {
                            Text("Let Tactile set the fans")
                            Text("Asks for your password once. macOS takes the fans back whenever Tactile quits.")
                        }
                    }
                }
                Section {
                    FanModes(store: store).padding(.vertical, 2)
                    if c.mode == .steady { SliderRow(title: "Speed", value: $store.config.fans.steady, range: 0...1) { "\(Int(t.fans[0].min + (t.fans[0].max - t.fans[0].min) * $0)) rpm" } }
                    if c.mode == .curve {
                        FanCurve(points: $store.config.fans.points, heat: c.hottest ? t.socMax : t.soc).padding(.vertical, 8)
                        HStack {
                            Text("30°"); Spacer(); Text("65°"); Spacer(); Text("100°")
                        }.font(.caption).foregroundStyle(.secondary)
                        Picker("Follow", selection: $store.config.fans.hottest) { Text("Average heat").tag(false); Text("Hottest spot").tag(true) }
                        HStack { Text("Start from"); Spacer(); Button("Calm") { store.config.fans.points = FanConfig.calm }; Button("Cool") { store.config.fans.points = FanConfig.cool } }
                    }
                    if c.mode != .auto { Toggle("Only on the charger", isOn: $store.config.fans.chargerOnly) }
                } footer: {
                    if c.mode != .auto { Footnote("At 100° the fans go to full by themselves, whatever is set here.") }
                }
                .disabled(!fans.ready)
                if let m = fans.message { Section { Label(m, systemImage: "exclamationmark.triangle.fill") } }
                if fans.ready { Section { Button("Remove the fan helper") { fans.uninstall() } } }
            }
        }
        .live({ fans.retain() }, { fans.release() })
    }
    private var state: String {
        if fans.rescuing { return "Cooling down" }
        if case .speed(let v) = fans.order { return "Tactile · \(Int(v * 100))%" }
        return "macOS decides"
    }
}
