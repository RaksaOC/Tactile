import Combine
import SceneKit
import SwiftUI

/// Your Mac, to walk around. Click a part, the camera goes there, and everything it can do floats beside it.
struct MacPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject var model: MainModel
    @StateObject private var m = MacPageModel()
    @ObservedObject private var ed = DeskEditor.shared
    @ObservedObject private var hinge = HingeController.shared.model
    @ObservedObject private var monitors = Monitors.shared
    @FocusState private var focused: Bool
    @Environment(\.accessibilityReduceMotion) private var calm

    private var page: Page { model.page ?? .overview }
    private var place: Place { page.place }
    /// The desk is seen whole until somebody arranges it.
    private var panel: Bool { place != .desk || ed.arranging }
    private func wide(_ s: CGSize) -> CGFloat { panel ? place.width(s.width) + 14 : 0 }

    var body: some View {
        GeometryReader { g in
            let side = wide(g.size), room = g.size.width - side
            ZStack(alignment: .topLeading) {
                if let stage = m.stage {
                    MacSceneView(stage: stage, picked: { choose($0) }, hover: { m.onMac = $0 }, thing: { n in if n.isEmpty { ed.pick("") } else { ed.open(n) } })
                    MacPins(m: m, at: m.dots, size: CGSize(width: room, height: g.size.height)) { choose($0) }.frame(width: room)
                } else if m.failed { fallback.frame(maxWidth: .infinity, maxHeight: .infinity) }
                heading.padding(.leading, Dock.room + 14).padding(.top, 48).opacity(room > 400 && !model.searching ? 1 : 0)
                if !model.searching { ToolBar(model: model, store: store, room: room - Dock.room).padding(.bottom, 16).frame(width: max(room - Dock.room, 0), height: g.size.height, alignment: .bottom).padding(.leading, Dock.room).transition(.opacity) }
                if panel {
                    MacPanel(place: place, model: model, store: store, close: { if place == .desk { ed.arranging = false } else { model.open(.mac) } }).environment(\.panelWidth, side - 14).frame(width: side - 14)
                        .padding(.trailing, 14).padding(.vertical, 14).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing).transition(.move(edge: .trailing).combined(with: .opacity))
                }
            }
            .overlay(alignment: .topLeading) { rail(g.size.height) }
            .animation(calm ? nil : .spring(response: 0.5, dampingFraction: 0.86), value: place).animation(calm ? nil : .spring(response: 0.5, dampingFraction: 0.86), value: panel)
            .onAppear { cover(g.size) }
            .onChange(of: g.size) { _, s in cover(s) }
            .onChange(of: panel) { _, _ in cover(g.size) }
            .onChange(of: place) { o, _ in if o == .desk { ed.arranging = false }; ed.walking = false; cover(g.size); m.go(place) }
        }
        .focusable().focusEffectDisabled().focused($focused)
        .onKeyPress(.escape) { back() ? .handled : .ignored }
        .onKeyPress(.upArrow) { guard focused else { return .ignored }; step(-1); return .handled }
        .onKeyPress(.downArrow) { guard focused else { return .ignored }; step(1); return .handled }
        .onKeyPress(.leftArrow) { guard focused else { return .ignored }; step(-1); return .handled }
        .onKeyPress(.rightArrow) { guard focused else { return .ignored }; step(1); return .handled }
        .onAppear { m.begin(); m.stage?.realLid = hinge.angle; m.go(place) }
        .onDisappear { m.end(); ed.arranging = false; ed.walking = false }
        .onChange(of: m.stage.map(ObjectIdentifier.init)) { _, _ in m.stage?.realLid = hinge.angle }
        .onChange(of: hinge.angle) { _, a in m.stage?.realLid = a }
        .onChange(of: m.hover) { _, h in m.stage?.point(h) }
        .onChange(of: store.config) { _, _ in m.changed() }
        .onChange(of: monitors.all) { _, _ in m.paint() }
    }

    private func cover(_ s: CGSize) { m.coverage = (Double(wide(s) / max(s.width, 1)), Double(Dock.room / max(s.width, 1))) }

    /// One step back: from a walk, from arranging, from a part.
    private func back() -> Bool {
        if ed.walking { ed.walking = false; m.stage?.stand(); return true }
        if place == .desk, ed.arranging { ed.arranging = false; return true }
        if DashEditor.shared.on { DashEditor.shared.on = false; return true }
        guard place != .mac else { return false }; model.open(.mac); return true
    }

    // MARK: Over the Mac

    @ViewBuilder private var heading: some View {
        if place == .mac || place == .desk {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 14) {
                    Text(place.title.uppercased()).font(.giant(58)).foregroundStyle(Dawn.text).tracking(-1.5).lineLimit(1).minimumScaleFactor(0.4).accessibilityAddTraits(.isHeader)
                        .opacity(place == .desk && ed.arranging && ed.node != nil && ed.tab != .stickers ? 0 : 1).animation(.easeInOut(duration: 0.3), value: ed.node) // seen from close by, things stand there
                    if place == .desk { RoundIcon(symbol: ed.arranging ? "checkmark" : "slider.horizontal.3", name: ed.arranging ? "Done" : "Customize the desk", lit: ed.arranging) { ed.arranging.toggle() } }
                }
                .frame(height: 62)
                HStack(spacing: 12) {
                    if place == .mac { Text(MacKind.here.title).font(.system(size: 15, weight: .semibold)).foregroundStyle(Dawn.text.opacity(0.7)) }
                    if !ed.arranging, ed.walking || !ed.walked { WalkKeys(walking: ed.walking) }
                }
            }
            .transition(.opacity)
        }
    }

    /// The bar on the left, and the search that opens out of it.
    @ViewBuilder private func rail(_ high: CGFloat) -> some View {
        if model.searching { SearchPane(model: model, store: store).padding(.bottom, 16).frame(height: max(high - Dock.top(high), 0)).padding(.leading, 13).padding(.top, Dock.top(high)).transition(.scale(scale: 0.4, anchor: UnitPoint(x: 0, y: Dock.top(high) / max(high, 1))).combined(with: .opacity)) }
        else { Dock(model: model, m: m, high: high, open: go).padding(.leading, 13).padding(.top, Dock.top(high)).transition(.opacity) }
    }

    private func choose(_ s: MacSpot?) {
        guard let s else { if ed.walking { _ = back() } else if place != .mac { model.open(.mac) }; return }
        guard s != m.spot || place == .mac else { return }
        if s.home != s { focused = true; m.still(); model.open(s.places[0]) } else { go(.part(s)) }
    }
    private func go(_ d: DockGroup) {
        focused = true; m.still()
        if d == .of(place) { if d == .overview { model.open(.mac) }; return }
        model.open(d == .overview ? .mac : m.last[d] ?? d.places[0])
    }
    private func step(_ d: Int) {
        let all = DockGroup.all, i = all.firstIndex(of: .of(place)) ?? 0
        go(all[(i + d + all.count) % all.count])
    }

    /// No 3D: the same parts as a list.
    private var fallback: some View { VStack(spacing: 8) { ForEach(MacSpot.around) { s in Button(s.title) { choose(s) } } } }
}

/// The keys to walk with, until somebody has walked, and the way back while somebody walks.
private struct WalkKeys: View {
    let walking: Bool
    var body: some View {
        HStack(spacing: 3) {
            ForEach(["W", "A", "S", "D"], id: \.self) { key($0) }
            Text("to walk").padding(.leading, 5)
            if walking { key("Q").padding(.leading, 10); key("E"); Text("down, up").padding(.leading, 5); key("esc").padding(.leading, 10); Text("back").padding(.leading, 5) }
        }
        .font(.system(size: 12, weight: .semibold)).foregroundStyle(Dawn.text.opacity(0.7)).fixedSize().accessibilityElement(children: .combine)
    }
    private func key(_ t: String) -> some View { Text(t).font(.system(size: 11, weight: .heavy)).foregroundStyle(Dawn.text).frame(minWidth: 21).padding(.horizontal, t.count > 1 ? 5 : 0).frame(height: 21).background(RoundedRectangle(cornerRadius: 6, style: .continuous).fill(Dawn.text.opacity(0.12))) }
}

extension MacSpot {
    /// In the order you pass them, walking around.
    static let around: [MacSpot] = [.notch, .screen, .keyboard, .trackpad, .speakers, .whole, .storage, .inside]
    var symbol: String {
        switch self {
        case .notch: return "web.camera.fill"
        case .screen: return "display"
        case .keyboard: return "keyboard.fill"
        case .trackpad: return "rectangle.and.hand.point.up.left.fill"
        case .speakers: return "speaker.wave.2.fill"
        case .lid: return "angle"
        case .whole: switch MacKind.here.body { case .mini, .bigMini: return "macmini.fill"; case .studio: return "macstudio.fill"; case .imac: return "desktopcomputer"; case .tower: return "macpro.gen3.fill"; default: return "laptopcomputer" }
        case .ports: return "cable.connector"
        case .storage: return "internaldrive.fill"
        case .inside: return "cpu.fill"
        }
    }
    /// What is behind it, in a few words.
    var line: String { let t = places.map(\.title); return t.count > 4 ? t.prefix(4).joined(separator: ", ") + " and more" : t.joined(separator: ", ") }
}

/// Where the names stand: in two columns beside the Mac, each next to its part and none over another.
enum MacPinPlan {
    struct Name: Equatable { var at: CGPoint, right: Bool, wide: CGFloat
        /// Where the line meets the name.
        var edge: CGPoint { CGPoint(x: at.x + (right ? -wide : wide) / 2, y: at.y) } }
    static let high: CGFloat = 32, gap: CGFloat = 14
    static func wide(_ s: MacSpot) -> CGFloat { ceil((s.title as NSString).size(withAttributes: [.font: NSFont.systemFont(ofSize: 13, weight: .bold)]).width) + 30 }

    static func names(_ p: [MacSpot: CGPoint], _ size: CGSize) -> [MacSpot: Name] {
        guard !p.isEmpty else { return [:] }
        let all = p.sorted { ($0.value.x, $0.key.rawValue) < ($1.value.x, $1.key.rawValue) }, xs = all.map(\.value.x), lo = xs.first!, hi = xs.last!, mid = (lo + hi) / 2
        // half of them on each side, the ones in the middle where there is room
        var left = all.filter { $0.value.x < mid }, right = all.filter { $0.value.x >= mid }
        while left.count > right.count + 1 { right.insert(left.removeLast(), at: 0) }
        while right.count > left.count + 1 { left.append(right.removeFirst()) }
        let far = max(56, size.width * 0.075); var out: [MacSpot: Name] = [:]
        for (side, l) in [(false, left), (true, right)] where !l.isEmpty {
            let rows = l.sorted { ($0.value.y, $0.key.rawValue) < ($1.value.y, $1.key.rawValue) }
            // every name at the height of its part, then pushed apart from the middle
            // one without room beside its part stands over it
            var y = rows.map { r in side && r.value.x > size.width - wide(r.key) - 26 || !side && r.value.x < Dock.room + wide(r.key) + 22 ? r.value.y - 34 : r.value.y - 10 }; let need = high + gap
            for _ in 0..<60 { var still = true; for i in 1..<max(y.count, 1) where y[i] - y[i - 1] < need - 0.1 { let d = (need - y[i] + y[i - 1]) / 2; y[i] += d; y[i - 1] -= d; still = false }; if still { break } }
            let top: CGFloat = 150, low = size.height - 100; if let a = y.first, a < top { y = y.map { $0 + top - a } }; if let b = y.last, b > low { y = y.map { $0 + low - b } }
            for (i, r) in rows.enumerated() { let w = wide(r.key), edge = side ? min(hi + far, size.width - w - 14) : max(lo - far, w + Dock.room + 10); out[r.key] = Name(at: CGPoint(x: side ? edge + w / 2 : edge - w / 2, y: y[i]), right: side, wide: w) }
        }
        return out
    }
}

/// The names around the Mac, tied to their parts.
private struct MacPins: View {
    @ObservedObject var m: MacPageModel
    @ObservedObject private var ed = DeskEditor.shared
    /// Moves with every frame, so nothing else on the page listens to it.
    @ObservedObject var at: MacDots
    let size: CGSize
    let pick: (MacSpot) -> Void

    var body: some View {
        let shown = m.place == nil && m.settled && !ed.walking && size.width > 460, ends = MacPinPlan.names(at.rest, size)
        ZStack {
            MacPinLines(dots: at, ends: ends, hot: m.hover?.home, ink: Dawn.text)
            ForEach(MacSpot.around) { s in
                if let e = ends[s] { let hot = m.hover?.home == s
                    Button { pick(s) } label: {
                        Text(s.title).font(.system(size: 13, weight: .bold)).fixedSize().foregroundStyle(hot ? Dawn.mark : .white).frame(width: e.wide, height: MacPinPlan.high)
                            .background(Capsule().fill(hot ? Dawn.tangerine : Dawn.slab)).overlay(Capsule().strokeBorder(.white.opacity(0.2))).contentShape(Capsule())
                    }
                    .buttonStyle(.plain).onHover { v in if v { m.onName = s } else if m.onName == s { m.onName = nil } }.modifier(Gliding(at: e.at) { [dots = at] in dots.names[s] = $0; dots.drawn?() }).transition(.opacity)
                }
            }
        }
        .animation(.easeInOut(duration: 0.5), value: at.rest)
        .opacity(shown ? 1 : 0).animation(.easeOut(duration: shown ? 0.45 : 0.15), value: shown).allowsHitTesting(shown).accessibilityHidden(!shown)
        .animation(.easeOut(duration: 0.15), value: m.hover)
    }
}

/// Puts something somewhere and tells where it is on every step of the way.
private struct Gliding: ViewModifier, Animatable {
    var at: CGPoint
    let seen: (CGPoint) -> Void
    var animatableData: AnimatablePair<CGFloat, CGFloat> { get { AnimatablePair(at.x, at.y) } set { at = CGPoint(x: newValue.first, y: newValue.second) } }
    func body(content: Content) -> some View { let _ = seen(at); content.position(at) }
}

/// Where the parts are in the window right now. They sway with the camera; their names only follow a longer way, because moving one lays out the whole window.
final class MacDots: ObservableObject {
    @Published private(set) var rest: [MacSpot: CGPoint] = [:]
    var points: [MacSpot: CGPoint] = [:] { didSet { if Self.far(rest, points, 26) { rest = points }; drawn?() } }
    var drawn: (() -> Void)?
    /// Where the names are while they glide.
    var names: [MacSpot: CGPoint] = [:]
    static func far(_ a: [MacSpot: CGPoint], _ b: [MacSpot: CGPoint], _ by: CGFloat) -> Bool { a.count != b.count || b.contains { k, v in a[k].map { abs($0.x - v.x) + abs($0.y - v.y) > by } ?? true } }
}

/// The rings on the Mac and the lines to their names, drawn without SwiftUI: they move with every frame.
private struct MacPinLines: NSViewRepresentable {
    let dots: MacDots, ends: [MacSpot: MacPinPlan.Name], hot: MacSpot?, ink: Color
    func makeNSView(context: Context) -> Lines { let v = Lines(); v.wantsLayer = true; let d = dots; v.dots = d; d.drawn = { [weak v, weak d] in if let v, let d { v.move(d.points) } }; return v }
    func updateNSView(_ v: Lines, context: Context) { v.effectiveAppearance.performAsCurrentDrawingAppearance { v.ink = NSColor(ink).cgColor }; v.hot = hot; v.aim(ends); v.move(dots.points) }

    final class Lines: NSView {
        private struct Pin { let line = CAShapeLayer(), ring = CAShapeLayer(), dot = CAShapeLayer(); var all: [CAShapeLayer] { [line, ring, dot] } }
        var ink = CGColor(gray: 0, alpha: 1), hot: MacSpot?
        private var ends: [MacSpot: MacPinPlan.Name] = [:], pins: [MacSpot: Pin] = [:]
        override var isFlipped: Bool { true }
        override func hitTest(_ p: NSPoint) -> NSView? { nil }
        weak var dots: MacDots?
        func aim(_ e: [MacSpot: MacPinPlan.Name]) { ends = e }
        /// Where the line ends: at the edge of the name, wherever that is gliding right now.
        private func at(_ s: MacSpot) -> CGPoint? { ends[s].map { n in dots?.names[s].map { CGPoint(x: $0.x + (n.right ? -n.wide : n.wide) / 2, y: $0.y) } ?? n.edge } }
        private func make() -> Pin {
            let p = Pin(), hue = NSColor(Dawn.tangerine).cgColor
            p.line.fillColor = nil; p.line.lineCap = .round; p.line.lineJoin = .round; p.ring.fillColor = hue.copy(alpha: 0.22); p.ring.strokeColor = hue; p.ring.lineWidth = 1.5; p.dot.fillColor = .white
            p.dot.path = CGPath(ellipseIn: CGRect(x: -2.5, y: -2.5, width: 5, height: 5), transform: nil); p.all.forEach { layer?.addSublayer($0) }; return p
        }
        func move(_ p: [MacSpot: CGPoint]) {
            CATransaction.begin(); CATransaction.setDisableActions(true); defer { CATransaction.commit() }
            for (s, l) in pins where p[s] == nil || ends[s] == nil { l.all.forEach { $0.removeFromSuperlayer() }; pins[s] = nil }
            for (s, q) in p { guard let e = at(s), let n = ends[s] else { continue }
                let l = pins[s] ?? make(); pins[s] = l; let on = hot == s, r = on ? 9.0 : 6.5
                // level out of the name, then straight to the ring; or down from it when it stands over its part
                let over = n.right ? q.x > e.x - 10 : q.x < e.x + 10; var end = e, bend = e
                if over { end.x = n.right ? max(q.x, e.x + 16) : min(q.x, e.x - 16); end.y += (q.y > e.y ? 1 : -1) * MacPinPlan.high / 2; bend = end }
                else { bend.x += (n.right ? -1 : 1) * min(22, abs(e.x - q.x) * 0.35) }
                let d = max(hypot(bend.x - q.x, bend.y - q.y), 0.01), rim = CGPoint(x: q.x + (bend.x - q.x) / d * r, y: q.y + (bend.y - q.y) / d * r)
                let c = CGMutablePath(); c.move(to: rim); c.addLine(to: bend); c.addLine(to: end); l.line.path = c; l.line.strokeColor = on ? NSColor(Dawn.tangerine).cgColor : ink.copy(alpha: 0.38); l.line.lineWidth = on ? 1.8 : 1.1
                if l.ring.path?.boundingBox.width != r * 2 { l.ring.path = CGPath(ellipseIn: CGRect(x: -r, y: -r, width: r * 2, height: r * 2), transform: nil) }; l.ring.position = q; l.dot.position = q }
        }
    }
}

final class MacPageModel: ObservableObject {
    /// The page that is open, for the pictures of it.
    private(set) static weak var open: MacPageModel?
    @Published private(set) var spot: MacSpot?
    /// The part under the pointer: its name or its symbol, or else the part itself.
    @Published private(set) var hover: MacSpot?
    var onMac: MacSpot? { didSet { point() } }
    var onName: MacSpot? { didSet { point() } }
    private func point() { let h = onName ?? onMac; if h != hover { hover = h } }
    func still() { onMac = nil; onName = nil }
    let dots = MacDots()
    @Published var settled = false
    @Published private(set) var failed = false
    @Published private(set) var stage: MacStage?
    private var wait: DispatchWorkItem?
    /// The place whose settings are open, and the settings as they would be with the choice under the pointer.
    @Published private(set) var place: Place?
    private(set) var trial: Config? { didSet { if trial != oldValue { stage?.stir(); if let trial { show(from: ConfigStore.shared.config, to: trial) } else { rest() }; paint(fade: 0.12) } } }
    private var trying: UUID?
    private var clock: Timer?, due = false, seen: AnyCancellable?
    /// Where one was in each part.
    private(set) var last: [DockGroup: Place] = [:]
    /// The parts of the width under the panel and under the bars.
    var coverage = (0.0, 0.0) { didSet { stage?.covered = coverage.0; stage?.tucked = coverage.1 } }

    func go(_ p: Place) {
        let to: Place? = p == .mac ? nil : p, s = to.flatMap(MacSpot.look)
        if let to { last[.of(to)] = to }
        guard to != place || s != spot else { return }
        trial = nil; trying = nil; still(); rest()
        if s != spot || to == nil { spot = s; stage?.go(s) }
        if to != .desk { stage?.arranging = false; stage?.pick(nil); stage?.focus(on: nil) }
        place = to; stage?.show(to); follow(); paint(fade: 0.35); settle()
    }

    /// Pointing at a choice tries it on; a click fits it.
    func tryOn(_ id: UUID, _ change: (inout Config) -> Void) { var c = ConfigStore.shared.config; change(&c); place?.main?.set(&c, true); trying = id; trial = c }
    func takeOff(_ id: UUID) { if trying == id { trying = nil; trial = nil } }

    private var bounced = 0.0, was = ConfigStore.shared.config
    /// The setting the screen is showing right now.
    private(set) var moment: MacMoment?
    private var reel: Timer?
    private func show(from a: Config, to b: Config) {
        guard let stage, place != .desk, !stage.arranging, let p = MacMoment.path(a, b, besides: place?.main), let act = MacMoment.act(p, b) else { return }
        var act2 = act; if case .own(let q) = act { if q == place { rest(); return }; act2 = .own(q) }
        let now = CACurrentMediaTime(), long = MacMoment.length(act2) == 0 ? 3.2 : MacMoment.length(act2), v = MacMoment.value(p, b)
        // while a slider is pulled it goes on; a switch or another choice starts it again
        let pulled = (v as? NSNumber).map { CFGetTypeID($0) != CFBooleanGetTypeID() } ?? false
        if pulled, var m = moment, m.path == p { m.until = max(m.until, now + 2.2); moment = m } else { moment = MacMoment(path: p, old: a, began: now - (moment == nil ? 0 : 0.2), until: now + long, off: MacMoment.off(p, b)) }
        roll()
    }
    /// Plays something that is not one of Tactile's own settings.
    func play(_ name: String, _ a: MacMoment.Act, off: Bool = false) {
        guard let stage, place != .desk else { return }; let now = CACurrentMediaTime(), c = ConfigStore.shared.config
        stage.stir(); moment = MacMoment(path: name, old: c, began: now, until: now + max(MacMoment.length(a), 2), off: off, shows: a); roll()
    }
    private func roll() {
        guard let stage else { return }; stage.playing = true
        guard reel == nil else { return }
        // calm: one picture, without movement
        reel = Timer(timeInterval: stage.calm ? 0.25 : 1.0 / 30, repeats: true) { [weak self] _ in self?.turn() }
        RunLoop.main.add(reel!, forMode: .common)
    }
    private func turn() {
        guard let m = moment, stage != nil else { rest(); return }
        // a choice under the pointer is played again and again
        if CACurrentMediaTime() > m.until { if trial != nil { moment?.began = CACurrentMediaTime() - 0.28; moment?.until = m.until + max(m.until - m.began, 2) } else { rest(); paint(fade: 0.2); return } }
        draw()
    }
    private func rest() { reel?.invalidate(); reel = nil; moment = nil; stage?.playing = false; stage?.bow = 0 }

    /// A setting changed. When a click did it, the Mac takes it with a small bounce.
    func changed() {
        let c = ConfigStore.shared.config, a = was; was = c
        stage?.stir(); if trial == nil { show(from: a, to: c) }; paint()
        let now = CACurrentMediaTime()
        if place != nil, NSApp.currentEvent?.type == .leftMouseUp, now - bounced > 0.4 { bounced = now; stage?.kick() }
    }

    /// The screen moves along where there is something to see.
    private func follow() {
        clock?.invalidate(); clock = nil
        guard place != nil, stage?.calm == false else { return }
        clock = Timer(timeInterval: 1.0 / 15, repeats: true) { [weak self] _ in
            guard let self, let p = self.place, self.stage?.mood != .asleep, NSApp.isActive || MacPageModel.always, MainWindow.shared.window?.occlusionState.contains(.visible) == true, self.moment == nil, MacDemo.moves(p, self.trial ?? ConfigStore.shared.config) else { return }
            self.draw()
        }
        RunLoop.main.add(clock!, forMode: .common)
    }
    /// For the pictures: also while another app is in front.
    static var always = false

    /// Once for all changes of one moment.
    func paint(fade: Double = 0) {
        guard stage != nil, !due else { return }
        due = true
        DispatchQueue.main.async { [weak self] in guard let self else { return }; self.due = false; SCNTransaction.begin(); SCNTransaction.animationDuration = fade; self.draw(); SCNTransaction.commit() }
    }
    private func draw() {
        guard let stage else { return }
        let c = trial ?? ConfigStore.shared.config
        stage.wind = MacDemo.spin(c) * 3; stage.fade = c.hinge.fade ? (c.hinge.fadeStart, c.hinge.fadeEnd) : nil
        if !stage.mac.caps.isEmpty, stage.mac.capLook != c.keyboard.boardLook { MacScreen.caps(stage.mac, c.keyboard.boardLook) }
        let own: Place? = moment.flatMap { m in m.act(c).flatMap { if case .own(let q) = $0 { q } else { nil } } }
        guard let place = own ?? place ?? (moment == nil ? nil : .mac) else { MacScreen.dress(stage); return }
        if place == .desk { MacScreen.dress(stage); return }
        if self.place == .displays { let l = Dictionary(Monitors.shared.all.map { ($0.id, $0.brightness) }) { a, _ in a }; if l != levels || stage.mac.dock != nil { levels = l; MacScreen.faces(stage, level: { l[$0] }) } }
        let b = PortMonitor.shared.battery, f = FanController.shared.thermal, s = StatsSampler.shared, t = FocusTimer.shared
        var l = MacLive(); l.near = stage.desk.displays.compactMap { d in d.pad.map { MacLive.Near(symbol: $0.home ? "ipad.gen1.landscape" : "ipad.landscape", title: $0.title, detail: "Display") } } + stage.desk.gadgets.map { MacLive.Near(symbol: $0.symbol, title: $0.title, detail: $0.detail) }; l.angle = stage.angle; l.ring = RingLight.shared.on; l.timing = t.running; l.share = t.progress; l.minutes = t.remaining / 60
        if b.percent > 0 { l.battery = Double(b.percent) }; if !f.fans.isEmpty { l.rpm = f.fans.map(\.actual) }; if f.soc > 0 { l.heat = f.soc }
        if s.cpu > 0 { l.cpu = s.cpu }; if s.memUsed > 0 { l.memory = s.memUsed / s.memTotal }
        if place == .storage, let v = try? URL(fileURLWithPath: "/").resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey, .volumeTotalCapacityKey]), let all = v.volumeTotalCapacity, all > 0 { let n = Double(v.volumeAvailableCapacityForImportantUsage ?? 0); l.free = n / Double(all); l.freeText = Bytes.text(n) }
        // the monitor that shows things says who it is here
        if place == .displays, stage.mac.dock != nil, moment == nil { return }
        var d = MacDemo(place: place, c: c, t: stage.calm ? 0.8 : stage.time, live: l)
        if let m = moment {
            let now = CACurrentMediaTime(); d.since = stage.calm ? 1.6 : now - m.began; d.left = trial != nil || stage.calm ? 9 : m.until - now; if own == nil { d.moment = m }
            if case .lid? = m.act(c), stage.mac.kind.laptop, !stage.calm { stage.bow = MacMomentView.shut(d.since) }
        }
        MacScreen.show(d, on: stage)
    }

    private var levels: [CGDirectDisplayID: Double] = [:]

    func begin() {
        guard stage == nil else { return }
        Self.open = self; was = ConfigStore.shared.config; let book = DeskBook.shared; book.watch(true); set(book.desk)
        // a monitor or a mouse comes and goes, or gets another look
        seen = book.$desk.dropFirst().debounce(for: 0.12, scheduler: RunLoop.main).sink { [weak self] d in self?.compare(d) }
    }
    private func compare(_ d: MacDesk) {
        guard let stage, d != stage.desk else { return }
        levels = [:]; stage.refit(d) { [weak self] in self?.paint() }
    }
    private func set(_ desk: MacDesk) {
        guard let s = MacStage(desk: desk) else { failed = true; return }
        MacScreen.dress(s)
        s.placed = { [weak self] p in guard let self, self.place == nil else { return }; if MacDots.far(self.dots.points, p, 0.4) { self.dots.points = p } }
        s.covered = coverage.0; s.tucked = coverage.1; stage = s; s.start(); settle(); if DeskEditor.shared.arranging { DeskEditor.shared.shift() }
    }
    func end() { rest(); clock?.invalidate(); clock = nil; if seen != nil { DeskBook.shared.watch(false) }; seen = nil; stage?.placed = nil; stage = nil; wait?.cancel(); settled = false }
    /// The names wait until the camera has nearly arrived.
    private func settle() {
        wait?.cancel(); settled = false
        guard place == nil, stage != nil else { return }
        let w = DispatchWorkItem { [weak self] in self?.settled = true }; wait = w
        DispatchQueue.main.asyncAfter(deadline: .now() + (stage?.calm == true ? 0.05 : 1.35), execute: w)
    }
}

/// What the Mac's own screen shows, and its notch.
enum MacScreen {
    @MainActor private static func draw(_ v: some View, _ w: CGFloat, _ h: CGFloat) -> CGImage? { let r = ImageRenderer(content: v.frame(width: w, height: h)); r.scale = 2; return r.cgImage }
    static func dress(_ s: MacStage) {
        MainActor.assumeIsolated {
            let z = MacDemo.size(s.pictureSize); s.mac.paint["screen"]!.diffuse.contents = draw(Desk(), z.width, z.height); faces(s)
            s.mac.notch.geometry?.firstMaterial?.diffuse.contents = draw(Pill(), 450, 135)
        }
    }
    static func show(_ d: MacDemo, on s: MacStage) { var d = d; if s.mac.dock != nil { s.mac.paint["screen"]!.multiply.contents = NSColor.white }; d.size = MacDemo.size(s.pictureSize); MainActor.assumeIsolated { let r = ImageRenderer(content: d); r.scale = 1.5; if let i = r.cgImage { s.mac.paint["screen"]!.diffuse.contents = i } } }
    /// The other monitors: which one it is, how big, and as bright as it is set.
    static func hand(from a: MacModel, to b: MacModel) {
        b.paint["screen"]!.diffuse.contents = a.paint["screen"]!.diffuse.contents; b.paint["screen"]!.multiply.contents = a.paint["screen"]!.multiply.contents
        b.notch.geometry?.firstMaterial?.diffuse.contents = a.notch.geometry?.firstMaterial?.diffuse.contents
    }
    static func faces(_ s: MacStage, on model: MacModel? = nil, _ desk: MacDesk? = nil, level: (CGDirectDisplayID) -> Double? = { _ in nil }) {
        MainActor.assumeIsolated {
            let mac = model ?? s.mac
            for d in (desk ?? s.desk).displays { guard let m = mac.faces[d.id] else { continue }
                // the monitor that stands in for the closed Mac's screen shows the page
                if m === mac.paint["screen"], s.place != .displays { m.multiply.contents = NSColor.white; continue }
                let z = MacDemo.size(d.cm), v = level(d.id) ?? d.level
                m.diffuse.contents = draw(Face(d: d, level: v), z.width, z.height); m.multiply.contents = NSColor(white: 0.55 + 0.45 * v, alpha: 1) }
        }
    }
    private struct Face: View {
        let d: MacDesk.Display, level: Double
        var body: some View {
            ZStack {
                PageFloor(tint: Dawn.sky)
                VStack(spacing: 6) {
                    Text("\(d.said)″").font(.giant(150)).tracking(-5)
                    Text(d.name).font(.system(size: 34, weight: .bold)).lineLimit(1).minimumScaleFactor(0.5)
                    if d.pad == nil { HStack(spacing: 14) { Image(systemName: "sun.max.fill"); Capsule().fill(.black.opacity(0.2)).frame(width: 260, height: 14).overlay(alignment: .leading) { Capsule().fill(Dawn.tangerine).frame(width: 260 * level) } }.font(.system(size: 26, weight: .bold)).padding(.top, 20) }
                }
                .foregroundStyle(LookBook.shared.dark ? Dawn.cream : Dawn.ink).padding(40)
            }
        }
    }
    private struct Desk: View {
        var body: some View {
            ZStack {
                PageFloor(tint: Dawn.tangerine)
                Text("TACTILE").font(.giant(150)).tracking(-5).foregroundStyle(LookBook.shared.dark ? Dawn.cream : Dawn.ink)
                HStack(spacing: 8) { ForEach([Place.launcher, .switcher, .mixer, .clipboard, .capture, .stats, .storage, .look]) { p in Image(systemName: p.symbol).font(.system(size: 17, weight: .bold)).foregroundStyle(Dawn.on(p.tint)).frame(width: 38, height: 38).background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(p.tint)) } }
                    .padding(8).background(RoundedRectangle(cornerRadius: 17, style: .continuous).fill(Dawn.ink.opacity(0.85))).frame(maxHeight: .infinity, alignment: .bottom).padding(.bottom, 14)
            }
        }
    }
    private struct Pill: View {
        var body: some View {
            HStack(spacing: 20) {
                RoundedRectangle(cornerRadius: 16, style: .continuous).fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine, Dawn.deep], startPoint: .topLeading, endPoint: .bottomTrailing)).frame(width: 78, height: 78).overlay(Image(systemName: "music.note").font(.system(size: 34, weight: .bold)).foregroundStyle(Dawn.ink))
                VStack(alignment: .leading, spacing: 9) { Text("Now playing").font(.system(size: 25, weight: .bold)); Capsule().fill(.white.opacity(0.25)).frame(height: 7).overlay(alignment: .leading) { Capsule().fill(.white).frame(width: 110) } }
                HStack(spacing: 6) { ForEach([26, 48, 34, 58, 22], id: \.self) { h in Capsule().fill(Dawn.tangerine).frame(width: 7, height: CGFloat(h)) } }
            }
            .foregroundStyle(.white).padding(.horizontal, 32).frame(maxWidth: .infinity, maxHeight: .infinity).padding(.top, 14)
            .background(UnevenRoundedRectangle(bottomLeadingRadius: 44, bottomTrailingRadius: 44, style: .continuous).fill(.black))
        }
    }
}

/// The 3D view: drag to turn, click a part to go there. It rests while nobody can see it.
struct MacSceneView: NSViewRepresentable {
    let stage: MacStage
    let picked: (MacSpot?) -> Void, hover: (MacSpot?) -> Void, thing: (String) -> Void

    func makeNSView(context: Context) -> Board {
        let v = Board(frame: .zero, options: [SCNView.Option.preferredRenderingAPI.rawValue: SCNRenderingAPI.metal.rawValue as NSNumber])
        v.scene = stage.scene; v.pointOfView = stage.eye; v.delegate = stage; v.backgroundColor = .clear; v.antialiasingMode = .multisampling4X; v.preferredFramesPerSecond = 60
        v.stage = stage; stage.hurry = { [weak v] in v?.mood = $0 }; stage.ready = { [weak v] o, f in if let v, v.window != nil { v.prepare(o) { _ in f() } } else { f() } }; v.picked = picked; v.hovered = hover; v.thing = thing; v.setAccessibilityElement(false)
        return v
    }
    func updateNSView(_ v: Board, context: Context) { v.picked = picked; v.hovered = hover; v.thing = thing }
    static func dismantleNSView(_ v: Board, coordinator: ()) { v.rest(true); v.delegate = nil; v.scene = nil }

    final class Board: SCNView {
        weak var stage: MacStage?
        var picked: (MacSpot?) -> Void = { _ in }, hovered: (MacSpot?) -> Void = { _ in }
        var thing: (String) -> Void = { _ in }
        private var from = NSPoint.zero, moved = 0.0, watch: [NSObjectProtocol] = [], over: MacSpot?, hand = false
        /// Somebody is doing something, or a part is showing what it does.
        var mood = MacStage.Pace.fast { didSet { pace() } }

        override var mouseDownCanMoveWindow: Bool { false }
        override var acceptsFirstResponder: Bool { false }
        override func setFrameSize(_ s: NSSize) { super.setFrameSize(s); stage?.resized(s) }
        func rest(_ yes: Bool) { rendersContinuously = !yes; isPlaying = !yes }
        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            watch.forEach(NotificationCenter.default.removeObserver); watch = []
            listen(window != nil); guard let w = window else { rest(true); return }
            pace()
            watch.append(NotificationCenter.default.addObserver(forName: NSWindow.didResignKeyNotification, object: w, queue: .main) { [weak self] _ in guard let self, !self.down.isEmpty else { return }; self.down = []; self.walk(false) })
            for (n, o) in [(NSWindow.didChangeOcclusionStateNotification, w as Any?), (NSApplication.didBecomeActiveNotification, nil), (NSApplication.didResignActiveNotification, nil)] {
                watch.append(NotificationCenter.default.addObserver(forName: n, object: o, queue: .main) { [weak self] _ in self?.pace() })
            }
        }
        /// Every frame while something happens, half of them while it only sways, none when it stands still, nobody can see it or another app is in use.
        private func pace() {
            guard let w = window else { return }
            preferredFramesPerSecond = mood == .fast ? 60 : 30
            rest(!w.occlusionState.contains(.visible) || mood == .asleep || mood == .slow && !NSApp.isActive)
        }
        deinit { watch.forEach(NotificationCenter.default.removeObserver); if let k = keys { NSEvent.removeMonitor(k) } }
        override func updateTrackingAreas() {
            super.updateTrackingAreas(); trackingAreas.forEach(removeTrackingArea)
            addTrackingArea(NSTrackingArea(rect: .zero, options: [.mouseMoved, .mouseEnteredAndExited, .activeInKeyWindow, .inVisibleRect], owner: self))
        }
        override func mouseMoved(with e: NSEvent) {
            let p = convert(e.locationInWindow, from: nil)
            // under a bar, a name or the panel: whoever points there does not mean the Mac behind it
            guard bare(e.locationInWindow) else { leave(); if hand { hand = false; NSCursor.arrow.set() }; return }
            stage?.look([p.x / max(bounds.width, 1) * 2 - 1, p.y / max(bounds.height, 1) * 2 - 1])
            if stage?.place == .desk { if grip == nil { let on = thing(at: p) != nil; if on != hand { hand = on; (on ? arranging ? NSCursor.openHand : .pointingHand : .arrow).set() } }; return }
            let s = spot(p); if s != over { over = s; hovered(s) }
        }
        override func mouseExited(with e: NSEvent) { stage?.look(.zero); leave() }
        private func leave() { if over != nil { over = nil; hovered(nil) } }
        /// Nothing of the page lies over this point of the window.
        func bare(_ p: NSPoint) -> Bool { guard let v = window?.contentView, let top = v.superview?.hitTest(p) ?? v.hitTest(p) else { return false }; return top === self || top.isDescendant(of: self) }
        /// What the pointer holds while the desk is arranged: a thing, taken at a point so high above the desk and so far from its middle, or the knob that turns it.
        private enum Grip { case thing(String, high: Double, off: SIMD2<Double>), knob(String, from: Double, was: Double) }
        private var grip: Grip?
        private var arranging: Bool { stage?.arranging == true && stage?.place == .desk }
        override func mouseDown(with e: NSEvent) {
            moved = 0; grip = nil; from = e.locationInWindow; let p = convert(e.locationInWindow, from: nil)
            guard arranging, let stage else { return }
            if let k = stage.knob, let n = DeskEditor.shared.node, let q = stage.mac.movable[n] { let s = projectPoint(k)
                if hypot(s.x - p.x, s.y - p.y) < 20, let f = floor(p, 0) { grip = .knob(n, from: atan2(f.x - Double(q.position.x), f.y - Double(q.position.z)), was: Double(q.eulerAngles.y)); return } }
            guard let (k, at) = thing(at: p), let n = stage.mac.movable[k] else { return }
            grip = .thing(k, high: Double(at.y), off: [Double(n.position.x - at.x), Double(n.position.z - at.z)]); NSCursor.closedHand.set()
        }
        /// Where the pointer is at a height over the desk.
        private func floor(_ p: CGPoint, _ high: Double) -> SIMD2<Double>? {
            let a = unprojectPoint(SCNVector3(p.x, p.y, 0)), b = unprojectPoint(SCNVector3(p.x, p.y, 1)), d = Double(b.y - a.y); guard d < -0.001 else { return nil }
            let t = (high - Double(a.y)) / d; return [Double(a.x) + Double(b.x - a.x) * t, Double(a.z) + Double(b.z - a.z) * t]
        }
        /// The name of what stands under a point: mouse, extra:…, screen:… and where it was met.
        private func thing(at p: CGPoint) -> (String, SCNVector3)? {
            guard let stage, let h = hitTest(p, options: [.searchMode: SCNHitTestSearchMode.closest.rawValue, .ignoreHiddenNodes: true, .rootNode: stage.mac.root]).first(where: { $0.node.name != "shadow" }) else { return nil }
            var k: SCNNode? = h.node; while let q = k, q !== stage.mac.root { if let n = q.name, stage.mac.movable[n] === q || q.parent === stage.mac.screens || q.parent === stage.mac.gear { return (n, h.worldCoordinates) }; if q === stage.mac.lid || q === stage.mac.base || q === stage.mac.deck { return ("lid", h.worldCoordinates) }; k = q.parent }
            return nil
        }
        override func mouseDragged(with e: NSEvent) {
            moved = max(moved, hypot(e.locationInWindow.x - from.x, e.locationInWindow.y - from.y)); guard moved > 4, let stage else { return }
            let p = convert(e.locationInWindow, from: nil)
            switch grip {
            case .thing(let n, let high, let off)?:
                guard let f = floor(p, high) else { return }
                if stage.holding == nil { stage.hold(n); DeskEditor.shared.touch(n) }
                let t = stage.holding?.turn ?? 0, s = stage.mac.clear(n, DeskSpot(x: f.x + off.x, z: f.y + off.y, turn: t), over: true); stage.move(x: s.x, z: s.z, land: stage.mac.clear(n, s))
            case .knob(let n, let a, let was)?:
                guard let q = stage.mac.movable[n], let f = floor(p, 0) else { return }
                if stage.holding == nil { stage.hold(n) }
                // it likes to stand straight
                var t = was + atan2(f.x - Double(q.position.x), f.y - Double(q.position.z)) - a; let near = (t / (.pi / 4)).rounded() * .pi / 4; if abs(t - near) < 0.07 { t = near }; stage.turn(t)
            case nil: if !arranging { stage.drag(CGSize(width: e.deltaX, height: e.deltaY)) }
            }
        }
        override func mouseUp(with e: NSEvent) {
            defer { grip = nil; if arranging { NSCursor.arrow.set() } }
            if grip != nil, moved > 4, let stage, let s = stage.holding { let n = switch grip! { case .thing(let n, _, _): n; case .knob(let n, _, _): n }; stage.letGo(); DeskEditor.shared.put(n, stage.mac.place(n, stage.desk), s); return }
            guard moved <= 4, let stage else { return }; let p = convert(e.locationInWindow, from: nil)
            if stage.place == .desk { if let k = thing(at: p)?.0 { thing(k) } else if arranging { thing("") } else { stage.stand(); DeskEditor.shared.walking = false }; return }
            picked(spot(p))
        }
        override func rotate(with e: NSEvent) {
            guard arranging, let stage, let n = DeskEditor.shared.node, stage.mac.movable[n] != nil else { return }
            if stage.holding == nil { stage.hold(n) }; if let s = stage.holding { stage.turn(s.turn * .pi / 180 + Double(e.rotation) * .pi / 180) }
            if e.phase.contains(.ended) || e.phase.contains(.cancelled), let s = stage.holding { stage.letGo(); DeskEditor.shared.put(n, stage.mac.place(n, stage.desk), s) }
        }
        override func scrollWheel(with e: NSEvent) { guard let stage, stage.place == nil || stage.place == .desk, e.scrollingDeltaY != 0 else { super.scrollWheel(with: e); return }; stage.zoom(exp(-Double(e.scrollingDeltaY) * (e.hasPreciseScrollingDeltas ? 0.004 : 0.05))) }
        override func magnify(with e: NSEvent) { guard let stage, stage.place == nil || stage.place == .desk else { return }; stage.zoom(exp(-Double(e.magnification))) }

        // MARK: Walking with the keys

        private var keys: Any?, down: Set<UInt16> = []
        private static let ways: [UInt16: SIMD3<Double>] = [13: [0, 0, 1], 1: [0, 0, -1], 0: [-1, 0, 0], 2: [1, 0, 0], 12: [0, -1, 0], 14: [0, 1, 0]], arrows: [UInt16: SIMD3<Double>] = [126: [0, 0, 1], 125: [0, 0, -1], 123: [-1, 0, 0], 124: [1, 0, 0]]
        private func listen(_ yes: Bool) {
            if let k = keys { NSEvent.removeMonitor(k); keys = nil }; if !down.isEmpty { down = []; walk(false) }; guard yes else { return }
            keys = NSEvent.addLocalMonitorForEvents(matching: [.keyDown, .keyUp, .flagsChanged]) { [weak self] e in self?.key(e) == true ? nil : e }
        }
        private func walk(_ fast: Bool) { var d = SIMD3<Double>.zero; for k in down { d += Self.ways[k] ?? Self.arrows[k] ?? .zero }; let l = simd_length(d); stage?.step(l > 1 ? d / l : d, fast: fast) }
        /// True when the key was meant for the room.
        func key(_ e: NSEvent) -> Bool {
            guard let stage, let w = window, e.window === w, stage.place == nil || stage.place == .desk else { if !down.isEmpty { down = []; walk(false) }; return false }
            let fast = e.modifierFlags.contains(.shift)
            if e.type == .flagsChanged { if !down.isEmpty { walk(fast) }; return false }
            if e.type == .keyUp { if down.remove(e.keyCode) != nil { walk(fast); return true }; return false }
            // whoever types wants letters
            guard !(w.firstResponder is NSText), e.modifierFlags.isDisjoint(with: [.command, .control, .option]) else { return false }
            if arranging {
                guard let n = DeskEditor.shared.node, let q = stage.mac.movable[n] else { return false }
                if let d = Self.arrows[e.keyCode] { let s = fast ? 5.0 : 1, a = stage.mac.clear(n, DeskSpot(x: Double(q.position.x) + d.x * s, z: Double(q.position.z) - d.z * s, turn: Double(q.eulerAngles.y) * 180 / .pi)); DeskEditor.shared.put(n, stage.mac.place(n, stage.desk), a); return true }
                if e.keyCode == 51 || e.keyCode == 117, n.hasPrefix("extra:") { DeskEditor.shared.remove(n); return true }
                return false
            }
            guard Self.ways[e.keyCode] != nil || stage.place == .desk && Self.arrows[e.keyCode] != nil else { return false }
            if !e.isARepeat { down.insert(e.keyCode); walk(fast); DeskEditor.shared.stroll() }; return true
        }

        /// The part under a point.
        private func spot(_ p: CGPoint) -> MacSpot? {
            guard let stage, let h = hitTest(p, options: [.searchMode: SCNHitTestSearchMode.closest.rawValue, .ignoreHiddenNodes: true, .rootNode: stage.mac.root]).first else { return nil }
            return stage.mac.part(h.node, h.worldCoordinates)
        }
    }
}

/// Small pictures painted onto the things around the Mac.
extension MacScreen {
    @MainActor private static func small(_ v: some View, _ w: CGFloat, _ h: CGFloat) -> CGImage? { let r = ImageRenderer(content: v.frame(width: w, height: h)); r.scale = 2; return r.cgImage }
    static func phone(old: Bool, now: Date? = nil) -> CGImage? {
        MainActor.assumeIsolated { small(ZStack { LinearGradient(colors: [Color(red: 0.98, green: 0.45, blue: 0.16), Color(red: 0.98, green: 0.75, blue: 0.4), Color(red: 0.35, green: 0.55, blue: 0.95)], startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack(spacing: 2) { Text(now?.formatted(.dateTime.weekday(.wide)) ?? "Monday").font(.system(size: 15, weight: .semibold)); Text(now.map { $0.formatted(.dateTime.hour(.defaultDigits(amPM: .omitted)).minute()) } ?? "9:41").font(.system(size: 66, weight: .bold)).minimumScaleFactor(0.6).lineLimit(1) }.foregroundStyle(.white).padding(.top, 62).frame(maxHeight: .infinity, alignment: .top) }, 200, old ? 340 : 430) }
    }
    static func watch() -> CGImage? { MainActor.assumeIsolated { small(ZStack { Color.black; VStack(spacing: 6) { Text("9:41").font(.system(size: 50, weight: .bold)).foregroundStyle(.white); HStack(spacing: 8) { ForEach([Dawn.tangerine, Dawn.amber, Dawn.sky], id: \.self) { c in Circle().trim(from: 0, to: 0.72).stroke(c, style: StrokeStyle(lineWidth: 7, lineCap: .round)).rotationEffect(.degrees(-90)).frame(width: 30, height: 30) } } } }, 155, 190) } }
    static func orb() -> CGImage? { MainActor.assumeIsolated { small(ZStack { Color.black; Circle().fill(AngularGradient(colors: [Dawn.tangerine, Dawn.amber, Dawn.sky, .white, Dawn.tangerine], center: .center)).padding(26).blur(radius: 14) }, 140, 140) } }
    static func watts(_ w: Int, dark: Bool) -> CGImage? { MainActor.assumeIsolated { small(Text("\(w)W").font(.system(size: 50, weight: .bold)).foregroundStyle(dark ? Color.black.opacity(0.35) : Color.white.opacity(0.5)), 200, 100) } }
}
