import AppKit
import Combine
import Security
import SwiftUI
import Vision

// MARK: - Secret squeeze

/// Soft and hard presses with two fingers, in an order only you know.
struct SqueezeBrain {
    private var peak = 0.0, down = false, last = -10.0
    private(set) var peaks: [Double] = []
    /// A finished row of presses, once nothing followed for a moment.
    mutating func step(fingers: Int, pressure: Double, t: Double) -> [Double]? {
        if fingers >= 2 {
            if !down { down = true; peak = 0 }
            peak = max(peak, pressure); last = t; return nil
        }
        if down, fingers == 0 { down = false; last = t; if peak > 0 { peaks.append(peak) }; if peaks.count > 12 { peaks.removeFirst() } }
        guard !down, !peaks.isEmpty, t - last > 0.9 else { return nil }
        defer { peaks = [] }; return peaks
    }
    /// Compares hands with themselves: the hard ones have to stand clear of the soft ones.
    static func hard(_ p: [Double]) -> [Bool]? {
        let s = p.sorted(); guard s.count >= 3 else { return nil }
        var gap = (0, 1.0); for i in 1..<s.count where s[i - 1] > 0 && s[i] / s[i - 1] > gap.1 { gap = (i, s[i] / s[i - 1]) }
        guard gap.1 > 1.45 else { return nil }
        return p.map { $0 >= s[gap.0] }
    }
}

final class FingerTricks: ObservableObject {
    static let shared = FingerTricks()
    @Published var recording = false
    @Published private(set) var said = ""
    @Published private(set) var live = 0.0
    /// Tells the app lock that the right pattern was pressed.
    var onSecret: (() -> Bool)?
    private var bag = Set<AnyCancellable>(), brain = SqueezeBrain(), wheel = WheelBrain(), tick: Timer?, touches: [PadTouch] = []

    func start() { ConfigStore.shared.$config.map(\.fingers).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in self?.apply(c) }.store(in: &bag) }
    func shutdown() { Handwriting.shared.stop(); LineUp.shared.run(false) }
    func apply(_ c: FingerConfig) {
        let on = c.squeeze || recording || c.wheel
        MultitouchMonitor.shared.listen("tricks", on && !ConfigStore.pretend ? { [weak self] in self?.frame($0) } : nil)
        tick?.invalidate(); tick = nil
        LineUp.shared.run(c.compass)
    }
    private func frame(_ l: [PadTouch]) {
        let d = l.filter(\.isDown), t = CACurrentMediaTime(), c = ConfigStore.shared.config.fingers; touches = d
        if c.wheel, wheel.step(d.map { CGPoint(x: $0.x, y: $0.y) }, t) { AppWheel.shared.show() }
        guard c.squeeze || recording else { return }
        let two = d.count == 2 || d.count == 3
        live = two ? d.map(\.pressure).reduce(0, +) : 0
        if d.isEmpty || two { feed(d.count, live, t) }
        if d.isEmpty { DispatchQueue.main.asyncAfter(deadline: .now() + 1) { self.feed(self.touches.count, 0, CACurrentMediaTime()) } } // no frames come while nothing touches
    }
    private func feed(_ n: Int, _ p: Double, _ t: Double) {
        guard let row = brain.step(fingers: n, pressure: p, t: t) else { return }
        guard let h = SqueezeBrain.hard(row) else { if recording { said = "Make the hard ones harder, at least three presses" }; return }
        if recording { ConfigStore.shared.config.fingers.pattern = h; recording = false; said = "Saved"; Haptics.strong(); return }
        guard h == ConfigStore.shared.config.fingers.pattern else { return }
        Haptics.play(.tada)
        if onSecret?() == true { return }
        ActionRunner.run(ConfigStore.shared.config.fingers.squeezeAction)
    }
    func record() { recording = true; said = "Two fingers: press soft or hard, three times or more"; brain = SqueezeBrain(); apply(ConfigStore.shared.config.fingers) }
}

/// One note in the keychain, where other apps can't read it.
final class SecretNote: ObservableObject {
    static let shared = SecretNote()
    @Published var text = "" { didSet { if text != oldValue, open { save() } } }
    private var open = false, window: NSWindow?
    private static let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrService as String: "local.tactile.secret-note", kSecAttrAccount as String: "note"]
    private func load() -> String {
        var q = Self.query, o: CFTypeRef?; q[kSecReturnData as String] = true
        return SecItemCopyMatching(q as CFDictionary, &o) == errSecSuccess ? (o as? Data).flatMap { String(data: $0, encoding: .utf8) } ?? "" : ""
    }
    private func save() {
        guard !ConfigStore.pretend else { return }
        let d = Data(text.utf8)
        if SecItemUpdate(Self.query as CFDictionary, [kSecValueData as String: d] as CFDictionary) == errSecItemNotFound { var q = Self.query; q[kSecValueData as String] = d; SecItemAdd(q as CFDictionary, nil) }
    }
    func show() {
        if window?.isVisible == true { hide(); return }
        if !ConfigStore.pretend { text = load() }; open = true
        let s = NSScreen.main?.visibleFrame ?? .zero, p = KeyPanel.make(NSRect(x: s.midX - 210, y: s.midY - 150, width: 420, height: 320), level: .floating)
        p.onEscape = { [weak self] in self?.hide() }; p.sharingType = .none; p.isMovableByWindowBackground = true
        p.contentView = NSHostingView(rootView: SecretNoteView(note: self)); p.orderFrontRegardless(); p.makeKey(); window = p
    }
    func hide() { open = false; window?.orderOut(nil); window = nil; if !ConfigStore.pretend { text = "" } }
}
struct SecretNoteView: View {
    @ObservedObject var note: SecretNote
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack { Label("Secret note", systemImage: "lock.doc.fill").font(.system(size: 13, weight: .bold)); Spacer(); Button { note.hide() } label: { Image(systemName: "xmark").font(.system(size: 12, weight: .black)).frame(width: 24, height: 24).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel("Close") }
            TextEditor(text: $note.text).font(.system(size: 15, weight: .medium)).scrollContentBackground(.hidden)
        }
        .foregroundStyle(Dawn.mark).tint(Dawn.mark).padding(18).background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(Dawn.amber.gradient)).environment(\.colorScheme, .light)
    }
}

// MARK: - Handwriting

/// The trackpad becomes paper: a finger writes, and the words are typed.
final class Handwriting: ObservableObject {
    static let shared = Handwriting()
    @Published private(set) var on = false
    @Published private(set) var strokes: [[CGPoint]] = []
    @Published private(set) var last = ""
    private var panel: KeyPanel?, live: [Int: Int] = [:], lifted = 0.0, timer: Timer?, reading = false
    func toggle() { on ? stop() : begin() }
    func begin() {
        guard !on, !ConfigStore.pretend, let s = NSScreen.main else { return }
        on = true; strokes = []; last = ""; live = [:]
        CGAssociateMouseAndMouseCursorPosition(0); SlapController.shared.suppressed = true
        let a = MultitouchMonitor.shared.aspect, h: CGFloat = 260, w = h * a
        // covers the screen, so pressing while writing clicks nothing
        let p = KeyPanel.make(s.frame, level: .popUpMenu); p.contentView = NSHostingView(rootView: HandwritingView(model: self).frame(width: w, height: h).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom).padding(.bottom, 60).contentShape(Rectangle()))
        p.orderFrontRegardless(); panel = p
        KeyTap.shared.set("writing") { [weak self] t, e in
            guard t == .keyDown else { return false }
            switch e.getIntegerValueField(.keyboardEventKeycode) { case 53: self?.stop(); return true; case 51: if self?.strokes.isEmpty == false { self?.strokes = []; return true }; return false; default: return false }
        }
        MultitouchMonitor.shared.listen("writing") { [weak self] in self?.frame($0) }
        let t = Timer(timeInterval: 0.1, repeats: true) { [weak self] _ in self?.look() }; RunLoop.main.add(t, forMode: .common); timer = t
    }
    func stop() {
        guard on else { return }
        on = false; CGAssociateMouseAndMouseCursorPosition(1); SlapController.shared.suppressed = false
        MultitouchMonitor.shared.listen("writing", nil); KeyTap.shared.set("writing", nil); timer?.invalidate(); timer = nil; panel?.orderOut(nil); panel = nil; strokes = []
    }
    private func frame(_ all: [PadTouch]) {
        let d = all.filter(\.isDown), a = MultitouchMonitor.shared.aspect
        for t in d {
            let p = CGPoint(x: t.x * a, y: 1 - t.y)
            if let i = live[t.id], strokes.indices.contains(i) { if let l = strokes[i].last, hypot(l.x - p.x, l.y - p.y) > 0.004 { strokes[i].append(p) } } else if d.count == 1 { live[t.id] = strokes.count; strokes.append([p]) }
        }
        let ids = Set(d.map(\.id)); live = live.filter { ids.contains($0.key) }; lifted = CACurrentMediaTime()
    }
    private func look() {
        guard !strokes.isEmpty, live.isEmpty, !reading, CACurrentMediaTime() - lifted > ConfigStore.shared.config.fingers.writingPause else { return }
        let s = strokes; reading = true
        DispatchQueue.global(qos: .userInitiated).async {
            let t = Self.read(s)
            DispatchQueue.main.async { self.reading = false; guard self.on else { return }; self.strokes.removeFirst(min(s.count, self.strokes.count)); if let t { self.last = t; Haptics.medium(); Dictation.type(t + " ") } else { self.last = "?" } }
        }
    }
    static func picture(_ s: [[CGPoint]]) -> CGImage? {
        let all = s.flatMap { $0 }; guard let x0 = all.map(\.x).min(), let x1 = all.map(\.x).max(), let y0 = all.map(\.y).min(), let y1 = all.map(\.y).max() else { return nil }
        // small is read best: big letters look like shapes
        let k = min(75 / max(y1 - y0, 0.05), 1500 / max(x1 - x0, 0.05)), w = Int((x1 - x0) * k) + 200, h = Int((y1 - y0) * k) + 200
        guard let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else { return nil }
        c.setFillColor(.white); c.fill(CGRect(x: 0, y: 0, width: w, height: h)); c.setStrokeColor(.black); c.setLineWidth(5); c.setLineCap(.round); c.setLineJoin(.round)
        for q in s { let p = q.map { CGPoint(x: ($0.x - x0) * k + 100, y: CGFloat(h) - ($0.y - y0) * k - 100) }; c.beginPath(); c.move(to: p[0]); if p.count == 1 { c.addLine(to: CGPoint(x: p[0].x + 0.5, y: p[0].y)) } else { p.dropFirst().forEach { c.addLine(to: $0) } }; c.strokePath() }
        return c.makeImage()
    }
    static func read(_ s: [[CGPoint]]) -> String? { picture(s).map { TextReader.text(TextReader.read($0)).replacingOccurrences(of: "\n", with: " ").trimmingCharacters(in: .whitespaces) }.flatMap { $0.isEmpty ? nil : $0 } }
    func demo(_ s: [[CGPoint]], _ l: String) { strokes = s; last = l }
}
struct HandwritingView: View {
    @ObservedObject var model: Handwriting
    var body: some View {
        Canvas { c, s in
            for q in model.strokes { c.stroke(Path { p in p.addLines(q.map { CGPoint(x: $0.x * s.height, y: $0.y * s.height) }) }, with: .color(Dawn.tangerine), style: StrokeStyle(lineWidth: 7, lineCap: .round, lineJoin: .round)) }
        }
        .background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(Color(white: 0.08).opacity(0.94))).overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white.opacity(0.16)))
        .overlay(alignment: .topLeading) { Text(model.last.isEmpty ? "Write with a finger" : model.last).font(.system(size: 15, weight: .bold)).foregroundStyle(.white.opacity(0.75)).padding(16) }
        .overlay(alignment: .bottomTrailing) { Text("esc to stop").font(.system(size: 11, weight: .semibold)).foregroundStyle(.white.opacity(0.4)).padding(14) }
    }
}

// MARK: - App wheel

/// Five fingers that rest, not five that swipe.
struct WheelBrain {
    private var since: Double?, start = CGPoint.zero, done = false
    mutating func step(_ p: [CGPoint], _ t: Double) -> Bool {
        guard p.count == 5 else { since = nil; if p.isEmpty { done = false }; return false }
        let c = CGPoint(x: p.map(\.x).reduce(0, +) / 5, y: p.map(\.y).reduce(0, +) / 5)
        guard let s = since, hypot(c.x - start.x, c.y - start.y) < 0.035 else { since = t; start = c; return false }
        if t - s > 0.32, !done { done = true; return true }
        return false
    }
}
final class AppWheel: ObservableObject {
    static let shared = AppWheel()
    struct Spoke: Identifiable { let id: String, name: String, icon: NSImage }
    @Published private(set) var apps: [Spoke] = []
    @Published var over: Int?
    private var panel: KeyPanel?, outside: Any?
    /// Which slice an offset from the middle points at; nil in the hole.
    static func slice(_ d: CGPoint, _ n: Int, hole: CGFloat = 56) -> Int? {
        guard n > 0, hypot(d.x, d.y) > hole else { return nil }
        let a = atan2(d.x, -d.y), step = 2 * CGFloat.pi / CGFloat(n); return Int(((a + step / 2 + 2 * .pi) / step).rounded(.down)) % n
    }
    static func favourites() -> [String] {
        let own = ConfigStore.shared.config.fingers.wheelApps; if !own.isEmpty { return own }
        let dock = (CFPreferencesCopyAppValue("persistent-apps" as CFString, "com.apple.dock" as CFString) as? [[String: Any]] ?? []).compactMap { (($0["tile-data"] as? [String: Any])?["file-data"] as? [String: Any])?["_CFURLString"] as? String }
        return dock.compactMap { URL(string: $0)?.path ?? $0 }.prefix(8).map { $0 }
    }
    func load() { apps = Self.favourites().prefix(10).filter { FileManager.default.fileExists(atPath: $0) }.map { p in Spoke(id: p, name: FileManager.default.displayName(atPath: p).replacingOccurrences(of: ".app", with: ""), icon: NSWorkspace.shared.icon(forFile: p)) } }
    func show() {
        guard panel == nil, !ConfigStore.pretend else { return }
        load(); guard !apps.isEmpty else { return }
        let m = NSEvent.mouseLocation, s = (NSScreen.screens.first { $0.frame.contains(m) } ?? NSScreen.main)?.frame ?? .zero, z: CGFloat = 420
        let o = NSPoint(x: min(max(m.x - z / 2, s.minX), s.maxX - z), y: min(max(m.y - z / 2, s.minY), s.maxY - z)), p = KeyPanel.make(NSRect(origin: o, size: NSSize(width: z, height: z)), level: .popUpMenu)
        p.onEscape = { [weak self] in self?.hide() }; over = nil
        p.contentView = NSHostingView(rootView: AppWheelView(model: self, pick: { [weak self] i in self?.pick(i) })); p.orderFrontRegardless(); p.makeKey(); panel = p; Haptics.strong()
        outside = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in self?.hide() }
    }
    func pick(_ i: Int?) { if let i, apps.indices.contains(i) { NSWorkspace.shared.openApplication(at: URL(fileURLWithPath: apps[i].id), configuration: .init()) }; hide() }
    func hide() { panel?.orderOut(nil); panel = nil; if let o = outside { NSEvent.removeMonitor(o); outside = nil } }
}
struct AppWheelView: View {
    @ObservedObject var model: AppWheel
    var pick: (Int?) -> Void = { _ in }
    @State private var grown = false
    var body: some View {
        let n = max(model.apps.count, 1), step = 360.0 / Double(n)
        ZStack {
            Circle().fill(Color(white: 0.09).opacity(0.94)).frame(width: 360, height: 360)
            if let o = model.over { Path { p in p.move(to: CGPoint(x: 210, y: 210)); p.addArc(center: CGPoint(x: 210, y: 210), radius: 180, startAngle: .degrees(Double(o) * step - 90 - step / 2), endAngle: .degrees(Double(o) * step - 90 + step / 2), clockwise: false); p.closeSubpath() }.fill(Dawn.tangerine) }
            Circle().fill(Color(white: 0.16)).frame(width: 112, height: 112)
            Text(model.over.flatMap { model.apps.indices.contains($0) ? model.apps[$0].name : nil } ?? "").font(.system(size: 13, weight: .bold)).foregroundStyle(.white).lineLimit(2).multilineTextAlignment(.center).frame(width: 96)
            ForEach(Array(model.apps.enumerated()), id: \.element.id) { i, a in
                let r = (Double(i) * step - 90) * .pi / 180
                Image(nsImage: a.icon).resizable().frame(width: 58, height: 58).scaleEffect(model.over == i ? 1.18 : 1).offset(x: cos(r) * 122 * (grown ? 1 : 0.3), y: sin(r) * 122 * (grown ? 1 : 0.3)).animation(.spring(duration: 0.2), value: model.over)
            }
        }
        .frame(width: 420, height: 420).scaleEffect(grown ? 1 : 0.6).opacity(grown ? 1 : 0).contentShape(Circle())
        .onAppear { withAnimation(.spring(duration: 0.32, bounce: 0.35)) { grown = true } }
        .onContinuousHover { h in if case .active(let p) = h { let o = AppWheel.slice(CGPoint(x: p.x - 210, y: p.y - 210), model.apps.count); if o != model.over { model.over = o; if o != nil { Haptics.weak() } } } }
        .onTapGesture { pick(model.over) }
    }
}

// MARK: - Haptic compass

/// A tick when a dragged window lines up with something.
final class LineUp {
    static let shared = LineUp()
    struct Line: Hashable { let vertical: Bool, at: Int }
    private var monitors: [Any] = [], drag: (id: CGWindowID, from: CGRect, others: [CGRect], screen: CGRect)?, now = Set<Line>(), panel: NSPanel?, moved = false, on = false

    /// Where edges and middles of `f` meet those of the others and of the screen.
    static func lines(_ f: CGRect, _ others: [CGRect], _ screen: CGRect, tolerance t: CGFloat = 2) -> Set<Line> {
        var out = Set<Line>()
        let xs = [f.minX, f.midX, f.maxX], ys = [f.minY, f.midY, f.maxY]
        for o in others { for x in [o.minX, o.maxX] where abs(xs[0] - x) <= t || abs(xs[2] - x) <= t { out.insert(Line(vertical: true, at: Int(x))) }; for y in [o.minY, o.maxY] where abs(ys[0] - y) <= t || abs(ys[2] - y) <= t { out.insert(Line(vertical: false, at: Int(y))) } }
        if abs(xs[1] - screen.midX) <= t { out.insert(Line(vertical: true, at: Int(screen.midX))) }; if abs(ys[1] - screen.midY) <= t { out.insert(Line(vertical: false, at: Int(screen.midY))) }
        return out
    }
    func run(_ v: Bool) {
        guard v != on, !ConfigStore.pretend else { return }
        on = v; monitors.forEach(NSEvent.removeMonitor); monitors = []; end()
        guard v else { return }
        for (m, f) in [(NSEvent.EventTypeMask.leftMouseDown, down), (.leftMouseDragged, dragged), (.leftMouseUp, end)] as [(NSEvent.EventTypeMask, () -> Void)] { if let x = NSEvent.addGlobalMonitorForEvents(matching: m, handler: { _ in f() }) { monitors.append(x) } }
    }
    private func list() -> [(id: CGWindowID, r: CGRect)] {
        (CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []).compactMap { w in
            guard (w[kCGWindowLayer as String] as? Int) == 0, let id = w[kCGWindowNumber as String] as? CGWindowID, let b = w[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b), r.width > 120, r.height > 80 else { return nil }; return (id, r)
        }
    }
    private func down() { let p = AXWindow.toAX(point: NSEvent.mouseLocation), l = list(); guard let w = l.first(where: { $0.r.contains(p) }), let s = AXWindow.screen(for: w.r) else { drag = nil; return }; drag = (w.id, w.r, l.filter { $0.id != w.id }.prefix(12).map(\.r), AXWindow.toAX(s.frame)); moved = false }
    private func dragged() {
        guard let d = drag, let i = CGWindowListCreateDescriptionFromArray([d.id] as CFArray) as? [[String: Any]] ?? CGWindowListCopyWindowInfo(.optionIncludingWindow, d.id) as? [[String: Any]], let b = i.first?[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b) else { return }
        if !moved { guard r != d.from else { return }; moved = true }
        let l = Self.lines(r, d.others, d.screen)
        if !l.subtracting(now).isEmpty { Haptics.medium() }
        if l != now { now = l; draw(l, d.screen) }
    }
    private func end() { drag = nil; now = []; panel?.orderOut(nil) }
    private func draw(_ l: Set<Line>, _ screen: CGRect) {
        guard ConfigStore.shared.config.fingers.compassLines else { return }
        if l.isEmpty { panel?.orderOut(nil); return }
        let p = panel ?? makeOverlayPanel(frame: .zero, level: .floating); panel = p
        p.setFrame(AXWindow.toNS(screen), display: false); p.contentView = NSHostingView(rootView: LinesView(lines: l, screen: screen)); p.orderFrontRegardless()
    }
}
struct LinesView: View {
    let lines: Set<LineUp.Line>, screen: CGRect
    var body: some View { Canvas { c, s in for l in lines { c.fill(Path(l.vertical ? CGRect(x: CGFloat(l.at) - screen.minX - 0.75, y: 0, width: 1.5, height: s.height) : CGRect(x: 0, y: CGFloat(l.at) - screen.minY - 0.75, width: s.width, height: 1.5)), with: .color(Dawn.tangerine)) } } }
}

// MARK: - Page

struct SqueezeDots: View {
    let pattern: [Bool]
    var ink = Color.white
    var body: some View { HStack(spacing: 10) { ForEach(Array(pattern.enumerated()), id: \.offset) { _, h in Circle().fill(h ? Dawn.tangerine : ink.opacity(0.25)).frame(width: h ? 34 : 18, height: h ? 34 : 18) } }.frame(height: 40) }
}
struct FingersPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var f = FingerTricks.shared
    var body: some View {
        PageForm(heroHeight: 150) {
            HStack(spacing: 30) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(f.recording ? "Press it now" : "Your squeeze").font(.giant(28)); SqueezeDots(pattern: store.config.fingers.pattern)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 8) { HeroButton(title: f.recording ? "Listening…" : "Record a new one", symbol: "record.circle", main: true) { f.record() }; Text(f.said).font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.7)) }
            }
            .padding(.horizontal, 10)
        } content: {
            Section {
                Toggle("Secret squeeze", isOn: $store.config.fingers.squeeze)
                ActionEditor(title: "It opens", action: $store.config.fingers.squeezeAction)
                Toggle("It also unlocks locked apps", isOn: $store.config.tools.squeezeUnlocks)
                Button("Open the secret note") { SecretNote.shared.show() }
            } header: { Text("Secret squeeze") }
            Section("Handwriting to text") {
                Button("Write with a finger") { Handwriting.shared.begin() }
                SliderRow(title: "Type it after", value: $store.config.fingers.writingPause, range: 0.4...2.5) { String(format: "%.1f s", $0) }
            }
            Section("App wheel") {
                Toggle("Rest five fingers to open the wheel", isOn: $store.config.fingers.wheel)
                HStack {
                    ForEach(AppWheel.favourites().prefix(10), id: \.self) { p in Image(nsImage: NSWorkspace.shared.icon(forFile: p)).resizable().frame(width: 34, height: 34).help(p) }
                    Spacer(); Button("Choose apps…") { let o = NSOpenPanel(); o.directoryURL = URL(fileURLWithPath: "/Applications"); o.allowedContentTypes = [.application]; o.allowsMultipleSelection = true; if o.runModal() == .OK { store.config.fingers.wheelApps = Array(o.urls.map(\.path).prefix(10)) } }
                    if !store.config.fingers.wheelApps.isEmpty { Button("Use the Dock") { store.config.fingers.wheelApps = [] } }
                }
                Button("Try it") { AppWheel.shared.show() }
            }
            Section("Haptic compass") {
                Toggle("Tick when a window lines up while I drag it", isOn: $store.config.fingers.compass)
                Toggle("Show the line", isOn: $store.config.fingers.compassLines)
            }
        }
    }
}
