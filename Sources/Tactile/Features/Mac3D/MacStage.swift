import AppKit
import SceneKit
import SwiftUI

/// The parts of the Mac you can go to.
enum MacSpot: String, CaseIterable, Identifiable {
    case notch, screen, speakers, storage, inside, trackpad, keyboard, whole
    /// Of the body: they have a view and a click of their own, and no name.
    case lid, ports
    var id: String { rawValue }
    var title: String {
        switch self {
        case .notch: return "Notch & camera"
        case .screen: return "Screen"
        case .keyboard: return "Keyboard"
        case .trackpad: return "Trackpad"
        case .speakers: return "Speakers & mic"
        case .lid: return "Lid"
        case .whole: return "Body"
        case .ports: return "Ports"
        case .storage: return "Storage"
        case .inside: return "Inside"
        }
    }
    var places: [Place] {
        switch self {
        case .notch: return [.notch, .camera, .calls, .booth, .games]
        case .screen: return [.windows, .switcher, .capture, .displays, .wallpaper]
        case .keyboard: return [.keyboard, .launcher, .clipboard]
        case .trackpad: return [.pad, .fingers, .haptics, .mouse]
        case .speakers: return [.mixer, .voice, .focus]
        case .lid: return [.lid]
        case .whole: return [.slap, .motion, .lid, .connections, .security]
        case .ports: return [.connections]
        case .storage: return [.storage, .files]
        case .inside: return [.battery, .fans, .stats]
        }
    }
    /// Where the camera stands: around the Mac and up, in degrees, then how far, and what it looks at (in the lid's own space for what is on it).
    typealias View = (turn: Double, up: Double, far: Double, at: SIMD3<Double>, onLid: Bool)
    var view: View {
        switch self {
        case .notch: return (-20, 3, 27, [0, 19.4, 0], true)
        case .screen: return (24, 9, 56, [0, 10.5, 0], true)
        case .keyboard: return (30, 40, 42, [0, 1, -4], false)
        case .trackpad: return (-28, 36, 31, [0, 1, 5.6], false)
        case .speakers: return (46, 34, 27, [13.2, 1.6, -4.3], false)
        case .lid: return (78, 8, 74, [0, 7.5, -4], false)
        case .whole: return (212, 22, 84, [0, 7, -4], false)
        case .ports: return (-64, 17, 28, [-16.6, 0.6, -6.6], false)
        case .storage: return (-34, 13, 65, [-1, 8.6, -4], false)
        case .inside: return (22, 50, 66, [0, 1.5, 0], false)
        }
    }
    /// Where its name points.
    var pin: (at: SIMD3<Double>, onLid: Bool) {
        switch self {
        case .notch: return ([0, 20.9, 0.1], true)
        case .screen: return ([-9.5, 13, 0.1], true)
        case .keyboard: return ([-8.5, 1.1, -5], false)
        case .trackpad: return ([1.5, 1.1, 6.4], false)
        case .speakers: return ([14.6, 1.1, -5.5], false)
        case .lid: return ([15.6, 14.5, -0.2], true)
        case .whole: return ([11.5, 1.05, 9.6], false)
        case .ports: return ([-15.6, 0.6, -7.2], false)
        case .storage: return ([-15.6, 0.6, -1.5], false)
        case .inside: return ([-11.2, 1.05, 6.8], false)
        }
    }
}

/// Holds the scene and flies the camera. It moves on springs, so a new wish halfway simply bends the path.
final class MacStage: NSObject, SCNSceneRendererDelegate {
    let scene = SCNScene(), eye = SCNNode()
    private(set) var mac: MacModel
    /// Called on the main thread: where the names go, in points of the view.
    var placed: (([MacSpot: CGPoint]) -> Void)?
    /// Has the view get new things ready for drawing before they are shown.
    var ready: (([Any], @escaping () -> Void) -> Void)?

    private struct Spring {
        var x: Double, v = 0.0, goal: Double
        init(_ x: Double) { self.x = x; goal = x }
        /// Critically damped: no swinging past the goal.
        mutating func step(_ dt: Double, _ w: Double) { let a = (goal - x) * w * w - 2 * w * v; v += a * dt; x += v * dt }
    }
    /// Guards the plain numbers below. While the main thread holds it, it must not touch a node: SceneKit has a lock of its own, which the drawing thread holds when it comes here.
    private let lock = NSLock()
    /// Something was asked for; the next frame works out where that leads.
    private var wish = true
    private var turn = Spring(-150), up = Spring(30), far = Spring(120), x = Spring(0), y = Spring(6), z = Spring(0), slide = Spring(0), hinge = Spring(4)
    private var glow: [MacSpot: Spring] = Dictionary(uniqueKeysWithValues: MacSpot.allCases.map { ($0, Spring(0)) })
    private var pace = 2.6, now = 0.0, last: TimeInterval?, since = 0.0
    private(set) var place: Place?, spun = 0.0, kicked = -9.0, shade = 1.0
    private var spot: MacSpot?, hover: MacSpot?, dragged = SIMD2<Double>(0, 0), pointer = SIMD2<Double>(0, 0), nudge = SIMD2<Double>(0, 0)
    /// The real lid, when it is open.
    var realLid = 0.0 { didSet { lock.withLock { wish = true } } }
    /// Part of the width a panel covers.
    var covered = 0.0 { didSet { if covered != oldValue { lock.withLock { wish = true } } } }
    /// The same on the left, under the sidebar.
    var tucked = 0.0 { didSet { if tucked != oldValue { lock.withLock { wish = true } } } }
    /// How fast the fans turn, and between which angles the screen fades with the lid.
    /// Something is played on the screen: the lid stands still for it, or goes down as far as `bow` says.
    var playing = false, bow = 0.0; private var resting = 0.0
    var wind = 7.0, fade: (Double, Double)?
    var time: Double { lock.withLock { now - since } }
    var angle: Double { lock.withLock { shownAngle } }
    private var shownAngle = 108.0
    private var size = CGSize(width: 1000, height: 700)
    let calm: Bool; var desk: MacDesk

    init?(calm: Bool = NSWorkspace.shared.accessibilityDisplayShouldReduceMotion, kind: MacKind = .here, desk: MacDesk = MacDesk()) {
        guard let m = MacModel(kind, desk: desk) else { return nil }
        mac = m; self.calm = calm; self.desk = desk
        super.init()
        for n in [m.root, m.shock, m.ground, m.shade] { scene.rootNode.addChildNode(n) }
        let c = SCNCamera(); c.fieldOfView = 28; c.projectionDirection = .vertical; c.zNear = 2; c.zFar = 1200; eye.camera = c; scene.rootNode.addChildNode(eye)
        light()
        prepare(m)
        advance(0)
    }

    /// What a model needs before it is shown: soft shadows, painted, so the floor of the page shows through; moving colours; its reflection.
    private func prepare(_ m: MacModel) {
        if let s = Self.shadow(m.shadows) { m.shade.addChildNode(s) }
        // what is hidden has no size
        for n in m.gear.childNodes { Self.shaded(n, m) }; for n in m.root.childNodes where ![m.gear, m.base, m.deck, m.lid, m.inside].contains(n) { m.dress(n) }
        let hid = m.screens.isHidden; m.screens.isHidden = false; defer { m.screens.isHidden = hid }
        for n in m.screens.childNodes { m.join(n) }
        for n in m.screens.childNodes where n.position.y < 40 { let b = n.boundingBox; if let s = n.name?.hasPrefix("tablet") == true ? Self.shadow([(0, -2.6, (b.max.x - b.min.x) * 0.8, 7)], small: true) : Self.shadow([(0, -1, 26, 18)]) { s.position.y -= n.position.y; n.addChildNode(s) } }
        shaders(m); m.nest = m.notch.position; m.mirror()
    }
    private static func shaded(_ n: SCNNode, _ m: MacModel) {
        m.dress(n); defer { if n.name != "keyboard" { let e = m.style.extras.first { $0.node == n.name }; if e.map({ ![.lava, .clock, .candle, .tower, .cat].contains($0.kind) }) ?? true { m.join(e == nil ? n : n.childNodes.first ?? n) } } }
        guard n.name != "drive" else { return }
        let hid = n.isHidden; n.isHidden = false; defer { n.isHidden = hid }; var b = n.boundingBox; if m.things[n.name ?? ""]?.shape == .charger { b.min = SCNVector3(-9.5, 0, -2.7); b.max = SCNVector3(9.5, 5, 2.7) }
        let w = Double(b.max.x - b.min.x), d = Double(b.max.z - b.min.z)
        if let s = shadow([(0, (b.min.z + b.max.z) / 2, w, d)], small: m.things[n.name ?? ""] != nil || n.name?.hasPrefix("extra:") == true) { s.position.y -= n.position.y; n.addChildNode(s) }
    }

    // MARK: The desk changes

    private var turnstile = 0
    /// The desk as it is now, in the same scene: what can move only moves, and what is new is ready before it takes the place of the old. So nothing flickers.
    func refit(_ d: MacDesk, done: @escaping () -> Void = {}) {
        guard d != desk else { return }
        turnstile += 1; if small(d) { stir(); done(); return }
        guard let m = MacModel(mac.kind, desk: d) else { return }
        m.arranged = mac.arranged; MacScreen.hand(from: mac, to: m); MacScreen.faces(self, on: m, d); prepare(m); let mine = turnstile
        let go = { [weak self] in guard let self, mine == self.turnstile else { return }; self.swap(m, d); done() }
        if let ready { ready([m.root, m.ground, m.shade], { DispatchQueue.main.async(execute: go) }) } else { go() }
    }
    private func swap(_ m: MacModel, _ d: MacDesk) {
        let old = mac; desk = d
        // what was there stays as it was; what is new comes in softly
        for (a, b) in [(m.gear, old.gear), (m.screens, old.screens)] { for n in a.childNodes { guard let o = b.childNodes.first(where: { $0.name == n.name }) else { n.opacity = 0; continue }; if a === m.gear { n.opacity = o.opacity; n.isHidden = o.isHidden }; if n.name != nil, m.line.all.contains(where: { $0.name == n.name }) { n.position.x = o.position.x } } }
        for (a, b) in [(m.screens, old.screens), (m.ground, old.ground), (m.shade, old.shade), (m.root, old.root)] { a.opacity = b.opacity; a.isHidden = b.isHidden }
        m.root.transform = old.root.transform
        lock.withLock { mac = m; hand = nil; falling = []; picked = nil; wish = true; typed = true; capped = true; perched = nil; shade = -1 }
        pose()
        SCNTransaction.begin(); SCNTransaction.disableActions = true; SCNTransaction.animationDuration = 0
        for n in [m.root, m.shock, m.ground, m.shade] { scene.rootNode.addChildNode(n) }
        for n in [old.root, old.shock, old.ground, old.shade] { n.removeFromParentNode() }
        SCNTransaction.commit(); wake()
        if let c = chosen { pick(c) }
    }
    /// Another place, another extra, another desk top: the rest stays where it is.
    private func small(_ d: MacDesk) -> Bool {
        var a = desk, b = d; for k in [\DeskConfig.stickers] { a.style[keyPath: k] = []; b.style[keyPath: k] = [] }
        a.style.extras = []; b.style.extras = []; a.style.places = [:]; b.style.places = [:]
        for k in [\DeskConfig.topColour, \.matColour, \.matPicture] { a.style[keyPath: k] = ""; b.style[keyPath: k] = "" }
        a.style.top = .none; b.style.top = .none; a.style.mat = .none; b.style.mat = .none; a.style.matWide = true; b.style.matWide = true
        guard a == b else { return false }
        let o = desk.style, n = d.style, low = MacModel.level(n), m = mac; guard n.places.keys.count >= o.places.keys.count, MacModel.level(o) == low || n.extras.isEmpty else { return false }
        var movable = m.movable, extent = m.extent, line = m.line.all
        SCNTransaction.begin(); SCNTransaction.animationDuration = 0.22
        for (k, q) in n.places where o.places[k] != q { guard let e = movable.first(where: { m.place($0.key, d) == k }) else { continue }
            if e.key != held { Self.put(e.value, q) }; line.removeAll { $0.name == e.key }; if m.perch?.node === e.value { lock.withLock { m.dock?.at.x = q.x; m.dock?.at.z = q.z } } }
        for e in o.extras { guard let x = n.extras.first(where: { $0.id == e.id }) else { movable[e.node]?.removeFromParentNode(); movable[e.node] = nil; extent[e.node] = nil; continue }
            var p = e, q = x; p.x = 0; p.z = 0; p.turn = 0; p.size = 1; q.x = 0; q.z = 0; q.turn = 0; q.size = 1
            if p != q { let was = movable[e.node]; fresh(x, was?.opacity ?? 1, &movable, &extent, low); was?.removeFromParentNode() } else if e != x, let t = movable[e.node] { if e.node != held { Self.put(t, DeskSpot(x: x.x, z: x.z, turn: x.turn)) }; if let i = t.childNodes.first, e.size != x.size { i.scale = SCNVector3(x.size, x.size, x.size); extent[e.node] = (t.boundingBox.min, t.boundingBox.max).0.x.isFinite ? (SIMD3(t.boundingBox.min), SIMD3(t.boundingBox.max)) : nil } } }
        for x in n.extras where !o.extras.contains(where: { $0.id == x.id }) { fresh(x, 0, &movable, &extent, low) }
        SCNTransaction.commit()
        lock.withLock { m.movable = movable; m.extent = extent; m.line.all = line; m.restyle(n); wish = true }
        let was = m.bench; m.measure(); if o.stickers != n.stickers { m.paste(n.stickers) }
        // the power strip stands at the back edge: when that moves, its cable is another one
        if was.2 != m.bench.2 || n.places.contains(where: { $0.key.hasPrefix("monitor") && o.places[$0.key] != $0.value }), d.gadgets.contains(where: { $0.shape == .charger }) { return false }
        if o.top != n.top || o.topColour != n.topColour || o.mat != n.mat || o.matColour != n.matColour || o.matPicture != n.matPicture || o.matWide != n.matWide || was != m.bench || n.mat != .none && !n.matWide && o.places != n.places { m.ground(n) }
        desk = d; if let c = chosen, mac.movable[c] !== picked { pick(c) } // it was picked before it stood there
        return true
    }
    private func fresh(_ e: DeskExtra, _ see: CGFloat, _ movable: inout [String: SCNNode], _ extent: inout [String: (SIMD3<Double>, SIMD3<Double>)], _ low: Double) {
        let n = mac.thing(e, low), b = n.boundingBox; extent[e.node] = (SIMD3(b.min), SIMD3(b.max)); Self.shaded(n, mac); n.opacity = see; movable[e.node] = n; mac.gear.addChildNode(n)
    }
    static func put(_ n: SCNNode, _ s: DeskSpot) { n.position.x = CGFloat(s.x); n.position.z = CGFloat(s.z); var d = CGFloat(s.turn * .pi / 180) - n.eulerAngles.y; while d > .pi { d -= 2 * .pi }; while d < -.pi { d += 2 * .pi }; n.eulerAngles.y += d }

    // MARK: What the page asks for

    func go(_ s: MacSpot?) { lock.withLock { walk = nil; steps = .zero; spot = s; place = nil; since = now; touched = now; dragged = .zero; wish = true }; wake() }
    /// Stands where one can see what a place does.
    func show(_ p: Place?) { lock.withLock { guard p != place else { return }; walk = nil; steps = .zero; zoomed = 1; place = p; since = now; touched = now; dragged = .zero; wish = true }; wake() }
    /// While the desk is arranged: one thing on it from near by, or all of it.
    private(set) var focus: String?
    func focus(on n: String?) { guard focus != n else { return }; focus = n; lock.withLock { zoomed = 1; looked = n; since = now; touched = now; dragged = .zero; wish = true }; wake() }
    private var looked: String?

    // MARK: Things in the hand

    /// What hangs on the pointer: where it should be, how it is turned, and how high it is lifted. It follows softly and is set down softly.
    private struct Hand { let name: String, node: SCNNode, floor: Double; var x: Double, z: Double, turn: Double, high = 0.0, down = false, land: DeskSpot? = nil }
    private var hand: Hand?, zoomed = 1.0
    private var held: String? { hand?.name }
    var holding: DeskSpot? { lock.withLock { hand.flatMap { $0.down ? nil : DeskSpot(x: $0.land?.x ?? $0.x, z: $0.land?.z ?? $0.z, turn: $0.turn * 180 / .pi) } } }
    func hold(_ n: String) {
        guard let q = mac.movable[n] else { return }; let h = Hand(name: n, node: q, floor: held == n ? lock.withLock { hand!.floor } : Double(q.position.y), x: Double(q.position.x), z: Double(q.position.z), turn: Double(q.eulerAngles.y))
        lock.withLock { if let o = hand, o.name != n { drop(o) }; hand = h; touched = now }; wake()
    }
    private var falling: [Hand] = []
    private func drop(_ h: Hand) { var h = h; h.down = true; falling.append(h) }
    /// Where it is carried, and where it would stand if it were let go: the ring shows that.
    func move(x: Double, z: Double, land: DeskSpot? = nil) { lock.withLock { hand?.x = x; hand?.z = z; hand?.land = land; touched = now }; wake() }
    func turn(_ a: Double) { lock.withLock { hand?.turn = a; touched = now }; wake() }
    func letGo() { lock.withLock { if let l = hand?.land { hand!.x = l.x; hand!.z = l.z }; hand?.down = true; touched = now }; wake() }
    /// Nearer or farther than the camera would stand.
    func zoom(_ by: Double) { lock.withLock { guard walk == nil else { return }; zoomed = min(max(zoomed * by, 0.45), 1.5); touched = now; wish = true }; wake() }
    private func carry(_ dt: Double) {
        func go(_ h: inout Hand) -> Bool {
            let k = min(dt * 26, 1), y = h.down ? 0.0 : 1.6; h.high += (y - h.high) * min(dt * 13, 1); if h.down, h.high < 0.01 { h.high = 0 }
            var p = h.node.simdPosition; let dx = h.x - Double(p.x), dz = h.z - Double(p.z); p.x += Float(dx * k); p.z += Float(dz * k); p.y = Float(h.floor + h.high); let e = h.node.eulerAngles, da = h.turn - Double(e.y)
            if h.down, h.high == 0, abs(dx) + abs(dz) < 0.02, abs(da) < 0.002 { h.node.simdPosition = SIMD3(Float(h.x), Float(h.floor), Float(h.z)); h.node.eulerAngles.y = CGFloat(h.turn); return true }
            h.node.simdPosition = p; h.node.eulerAngles.y = CGFloat(Double(e.y) + da * min(dt * 20, 1)); touched = now; return false
        }
        if var h = hand { hand = go(&h) ? nil : h }
        falling = falling.compactMap { var h = $0; return go(&h) ? nil : h }
        // a ring around the one that is picked, with a knob to turn it by
        if let n = picked { var to = n.simdPosition; if let h = hand, h.node === n, !h.down, let l = h.land { to.x = Float(l.x); to.z = Float(l.z) }; let k = Float(min(dt * 18, 1)); let w = halo.simdPosition, near = hand == nil && falling.isEmpty; halo.simdPosition = near ? SIMD3(to.x, 0.25, to.z) : SIMD3(w.x + (to.x - w.x) * k, 0.25, w.z + (to.z - w.z) * k); halo.eulerAngles.y = n.eulerAngles.y }
    }
    private let halo = SCNNode(); private var picked: SCNNode?, chosen: String?
    func pick(_ name: String?) {
        chosen = name; let n = name.flatMap { mac.movable[$0] }; halo.childNodes.forEach { $0.removeFromParentNode() }
        if let n, let e = mac.extent[name!] {
            let far = max(abs(e.0.x), abs(e.1.x), abs(e.0.z), abs(e.1.z)), r = min(max(far * 1.12 + 1.5, 6), name!.hasPrefix("screen") ? 17 : 40), m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = NSColor(srgbRed: 1, green: 0.36, blue: 0.08, alpha: 1)
            let t = SCNTorus(ringRadius: r, pipeRadius: 0.16); t.ringSegmentCount = 96; t.materials = [m]; let q = SCNNode(geometry: t); q.castsShadow = false; halo.addChildNode(q)
            let w = SCNMaterial(); w.lightingModel = .constant; w.diffuse.contents = NSColor.white; let rim = SCNNode(geometry: SCNSphere(radius: 1.45)); rim.geometry!.materials = [w]; let k = SCNNode(geometry: SCNSphere(radius: 1.05)); k.geometry!.materials = [m]; k.position = SCNVector3(0, 0.9, 0.2)
            rim.name = "knob"; rim.position = SCNVector3(0, 0, r); rim.castsShadow = false; k.castsShadow = false; rim.addChildNode(k); halo.addChildNode(rim)
            halo.simdPosition = SIMD3(n.simdPosition.x, 0.25, n.simdPosition.z); halo.eulerAngles.y = n.eulerAngles.y
        }
        if halo.parent == nil { scene.rootNode.addChildNode(halo) }; lock.withLock { picked = n; touched = now }; wake()
    }
    /// The knob of the ring, in the scene.
    var knob: SCNVector3? { halo.childNode(withName: "knob", recursively: false)?.worldPosition }
    /// Somebody puts things in their place: the camera stands still, straight in front.
    var arranging = false { didSet { guard arranging != oldValue else { return }; let v = arranging; lock.withLock { mac.arranged = v; since = now; touched = now; dragged = .zero; walk = nil; wish = true }; wake() } }

    // MARK: Walking

    /// Where one stands and looks, in cm and degrees.
    private struct Walker { var at: SIMD3<Double>, turn: Double, up: Double, speed = SIMD3<Double>.zero }
    private var walk: Walker?, steps = SIMD3<Double>.zero, brisk = false, foot = 0.0, stood: (at: SIMD3<Double>, look: simd_quatd)?
    var walking: Bool { lock.withLock { walk != nil } }
    /// Sideways, up and ahead, from -1 to 1. The first step begins where the camera is.
    func step(_ d: SIMD3<Double>, fast: Bool) {
        let from: Walker? = simd_length(d) > 0 && !walking ? { let f = eye.simdWorldFront; return Walker(at: SIMD3<Double>(eye.simdPosition), turn: atan2(Double(-f.x), Double(-f.z)) * 180 / .pi, up: asin(min(max(Double(f.y), -1), 1)) * 180 / .pi) }() : nil
        lock.withLock { steps = d; brisk = fast; touched = now; if let from, !arranging { walk = from; foot = 1 } }; wake()
    }
    /// Back to where the camera stands by itself.
    func stand() { lock.withLock { guard walk != nil else { return }; walk = nil; steps = .zero; touched = now; since = now }; wake() }
    private func stroll(_ dt: Double) {
        guard var w = walk else { foot += (0 - foot) * min(dt * 4, 1); if foot < 0.002 { foot = 0 }; return }
        let a = w.turn * .pi / 180, ahead = SIMD3(-sin(a), 0, -cos(a)), side = SIMD3(cos(a), 0, -sin(a)), pace = brisk ? 210.0 : 95
        let want = (side * steps.x + SIMD3(0, steps.y * 0.7, 0) + ahead * steps.z) * pace; w.speed += (want - w.speed) * min(dt * 9, 1); if simd_length(w.speed) < 0.05 { w.speed = .zero }; w.at += w.speed * dt
        w.at.x = min(max(w.at.x, -330), 330); w.at.z = min(max(w.at.z, -330), 330)
        // over the desk one stays above the things on it
        let b = mac.bench, over = abs(w.at.x) < b.0 + 10 && w.at.z < b.1 + 10 && w.at.z > b.2 - 10; let low = over ? 24.0 : 5; w.at.y = min(max(w.at.y < low ? w.at.y + (low - w.at.y) * min(dt * 8, 1) : w.at.y, 5), 170)
        if steps != .zero || w.speed != .zero { touched = now }; walk = w
    }

    /// Never rests: the desk as wallpaper goes on swaying, wider and slower.
    var endless = false, tempo = 1.0
    /// Asked with every frame where the pointer is, from -1 to 1.
    var gaze: (() -> SIMD2<Double>?)?
    /// Something new was fitted: the Mac takes it with a small bounce.
    func kick() { lock.withLock { if !calm { kicked = now }; touched = now }; wake() }
    func point(_ s: MacSpot?) { lock.withLock { hover = s; touched = now; wish = true }; wake() }
    /// Something changed on its screen.
    func stir() { lock.withLock { touched = now }; wake() }
    func drag(_ d: CGSize) { lock.withLock { touched = now; if arranging { return }; if walk != nil { walk!.turn += d.width * 0.16; walk!.up = min(max(walk!.up + d.height * 0.13, -75), 60); return }; dragged.x -= d.width * 0.35; dragged.y = min(max(dragged.y + d.height * 0.25, -24), 48); wish = true }; wake() }
    func look(_ p: SIMD2<Double>) { lock.withLock { pointer = p; touched = now }; wake() }
    /// What the picture on its screen is for: its own, or the monitor it works with.
    var pictureSize: CGSize { mac.among(place) ? mac.dock?.cm ?? mac.screenSize : mac.screenSize }
    func resized(_ s: CGSize) { lock.withLock { size = s; touched = now; wish = true }; wake() }
    /// Lid shut, seen from behind: the start of the way in.
    func start() { lock.withLock { guard !calm else { return }; turn.x = -150; up.x = 34; far.x = 125; hinge.x = 2; turn.v = 0; far.v = 0; hinge.v = 0; since = now; wish = true }; advance(0) }

    private var open: Double { if !mac.kind.laptop { return 90 }; return realLid > 40 ? min(max(realLid, 70), 128) : 108 }

    private func aim() {
        mac.focus = looked
        var v: MacSpot.View = place.flatMap(mac.view) ?? spot.map(mac.view) ?? mac.overall
        if !arranging { v.turn += dragged.x }; v.up = min(max(v.up + dragged.y, 2), 78)
        // the short way around
        var d = (v.turn - turn.x).truncatingRemainder(dividingBy: 360); if d > 180 { d -= 360 }; if d < -180 { d += 360 }
        turn.goal = turn.x + d; up.goal = v.up
        // a narrow view needs more distance
        let room = size.width * (1 - covered - tucked) / max(size.height, 1)
        far.goal = v.far * zoomed * max(1, 1.12 / max(room, 0.42))
        let at = v.onLid ? onLid(v.at, open) : v.at
        x.goal = at.x; y.goal = at.y; z.goal = at.z; slide.goal = covered - tucked
        hinge.goal = mac.opens(spot, place) ? open : 0
        pace = abs(d) > 100 ? 2.5 : 3.3
        for s in MacSpot.allCases { glow[s]!.goal = s == spot ? (s == .notch && place != nil ? 0 : 1) : s == hover ? 0.55 : 0 }
    }
    private func jump() { for k in [\MacStage.turn, \.up, \.far, \.x, \.y, \.z, \.slide, \.hinge] as [ReferenceWritableKeyPath<MacStage, Spring>] { self[keyPath: k].x = self[keyPath: k].goal; self[keyPath: k].v = 0 }; for s in MacSpot.allCases { glow[s]!.x = glow[s]!.goal; glow[s]!.v = 0 } }
    func onLid(_ p: SIMD3<Double>, _ angle: Double) -> SIMD3<Double> {
        let a = (90 - angle) * .pi / 180, h = mac.lid.position
        return [Double(h.x) + p.x, Double(h.y) + p.y * cos(a) - p.z * sin(a), Double(h.z) + p.y * sin(a) + p.z * cos(a)]
    }

    // MARK: Every frame

    func renderer(_ renderer: SCNSceneRenderer, updateAtTime time: TimeInterval) {
        let dt = min(max(time - (last ?? time), 0), 0.05); last = time
        advance(dt)
    }
    func renderer(_ renderer: SCNSceneRenderer, didApplyConstraintsAtTime time: TimeInterval) {
        guard let placed else { return }
        let (h, lidAngle, mac) = lock.withLock { (size.height, hinge.x, self.mac) }
        var out: [MacSpot: CGPoint] = [:]; let from = SIMD3<Double>(eye.presentation.simdPosition)
        for s in MacSpot.around { let pin = mac.pin(s), p = pin.onLid ? onLid(pin.at, lidAngle) : pin.at; if mac.hides(p, from, lidAngle, s) { continue }; let q = renderer.projectPoint(SCNVector3(p.x, p.y, p.z)); out[s] = CGPoint(x: q.x, y: h - q.y) }
        DispatchQueue.main.async { placed(out) }
    }

    /// The keys are away from their place.
    private var typed = false
    /// When somebody last did something here.
    private var touched = 0.0
    enum Pace { case fast, slow, asleep }
    private(set) var mood = Pace.fast
    /// Told when it is worth drawing often, when it only sways, and when it stands still.
    var hurry: ((Pace) -> Void)?
    /// Its clock stands still while it sleeps, so whoever comes has to say so.
    private func wake() { let was = lock.withLock { let m = mood; mood = .fast; return m }; if was != .fast { if Thread.isMainThread { hurry?(.fast) } else { DispatchQueue.main.async { self.hurry?(.fast) } } } }

    func advance(_ dt: Double) {
        lock.lock(); defer { lock.unlock() }
        if wish { wish = false; aim(); if calm { jump() } }
        now += endless ? dt * tempo : dt; if let gaze { pointer = gaze() ?? .zero }
        // after a while nobody looks: everything slows down and stops
        let idle = endless ? 0 : now - max(since, touched), m: Pace = idle < (spot == nil ? 3 : 8) ? .fast : idle < 14 ? .slow : .asleep, ease = min(max((14 - idle) / 4, 0), 1)
        if m != mood { mood = m; let h = hurry; DispatchQueue.main.async { h?(m) } }
        lull += (ease - lull) * min(dt * 5, 1); if idle >= 13.9 { lull = 0 }; spun += dt * wind * lull
        var left = dt
        while left > 0 {
            let s = min(left, 1 / 120); left -= s
            turn.step(s, pace); up.step(s, pace); far.step(s, pace * 0.95); x.step(s, pace * 1.15); y.step(s, pace * 1.15); z.step(s, pace * 1.15); slide.step(s, pace); hinge.step(s, 2.4)
            for k in MacSpot.allCases { glow[k]!.step(s, 5) }
            nudge += (pointer - nudge) * min(s * 4, 1)
        }
        let still = calm ? 0.0 : lull, sway = arranging ? 0 : (spot == nil ? 1 : 0.35) * still
        // a long turn swings out a little, like walking around it
        let a = (turn.x + (endless ? sin(now * 0.11) * 13 : sin(now * 0.4) * 2.4 * sway) + nudge.x * 3 * sway) * .pi / 180, e = min(max(up.x + sin(now * 0.31) * 0.9 * sway + nudge.y * 1.6 * sway, 1), 86) * .pi / 180, r = far.x + min(abs(turn.v) * 0.07, 16)
        let out = SIMD3(sin(a) * cos(e), sin(e), cos(a) * cos(e)), side = SIMD3(cos(a), 0, -sin(a))
        let shift = side * (r * tan(14 * .pi / 180) * size.width / max(size.height, 1) * slide.x)
        let at = SIMD3(x.x, y.x, z.x) + shift, p = at + out * r
        stroll(dt)
        let look = Self.facing(-out)
        if let w = walk { stood = (w.at, simd_quatd(angle: w.turn * .pi / 180, axis: [0, 1, 0]) * simd_quatd(angle: w.up * .pi / 180, axis: [1, 0, 0])) }
        if foot > 0, let l = stood { let k = foot * foot * (3 - 2 * foot); eye.simdPosition = SIMD3<Float>(p + (l.at - p) * k); eye.simdOrientation = simd_quatf(vector: SIMD4<Float>(simd_slerp(look, l.look, k).vector)) } else { eye.simdPosition = SIMD3<Float>(p); eye.simdOrientation = simd_quatf(vector: SIMD4<Float>(look.vector)) }
        parts(now - since, still); company(dt); carry(dt); if lull > 0.02 || dt == 0 { for f in mac.alive { f(now) } }
    }

    private static func facing(_ f: SIMD3<Double>) -> simd_quatd { simd_quatd(angle: atan2(-f.x, -f.z), axis: [0, 1, 0]) * simd_quatd(angle: asin(min(max(f.y, -1), 1)), axis: [1, 0, 0]) }
    /// Every part of a new model where it belongs, before anybody sees it.
    private func pose() { parts(now - since, calm ? 0 : lull); company(-1) }

    /// How awake it is, 0 to 1.
    private var lull = 1.0, capped = false, perched: Bool?
    /// What each part does while the camera is with it.
    private func parts(_ t: Double, _ still: Double) {
        func g(_ s: MacSpot) -> Double { min(max(glow[s]!.x, 0), 1) }
        resting += ((playing ? 1 : 0) - resting) * 0.1
        let lidPlay = playing && bow > 0 ? -bow * 0.62 * hinge.x : spot == .lid ? (1 - resting) * g(.lid) * still * (cos(t * 1.1) - 1) * max((hinge.x - (fade?.1 ?? 20)) / 2, 0) : 0
        shownAngle = max(hinge.x + lidPlay, 0)
        let dim = spot == .lid ? fade.map { f in min(max((shownAngle - f.1) / max(f.0 - f.1, 1), 0.02), 1) } ?? 1 : 1
        if abs(dim - shade) > 0.004 { shade = dim; mac.paint["screen"]!.multiply.contents = NSColor(white: dim, alpha: 1) }
        mac.lid.eulerAngles.x = CGFloat((90 - max(hinge.x + lidPlay, 0)) * .pi / 180)
        if let t = mac.twins { let alone = !mac.among(place); t.isHidden = !alone || g(.inside) > 0.01; mac.twinLid?.eulerAngles.x = mac.lid.eulerAngles.x; if alone, let s = mac.twinScreen { s.diffuse.contents = mac.paint["screen"]!.diffuse.contents } }
        // keys go down in waves, as if someone typed
        let k = g(.keyboard) * still
        if k > 0.001 || typed { typed = k > 0.001; MacModel.moving(typed, mac.keys, mac.stillKeys); for (i, n) in mac.keys.enumerated() { let w = sin(now * 3.2 - Double(n.position.x) * 0.24 - Double(n.position.z) * 0.2 + sin(Double(i) * 12.9) * 0.5); n.position.y = CGFloat((mac.kind.laptop ? -0.13 : -0.05) * k * pow(max(w, 0), 6)) } }
        if k > 0.001 || capped { capped = k > 0.001; MacModel.moving(capped, mac.caps, mac.stillCaps); for n in mac.caps { let w = sin(now * 3.2 - Double(n.position.x) * 0.24 + Double(n.position.z) * 0.32); n.position.y = CGFloat(mac.rise - mac.dip * k * pow(max(w, 0), 8)) } }
        mac.knob?.eulerAngles.y = CGFloat(sin(now * 0.8) * 2.4 * k)
        if let p = mac.paint["plate"] { p.setValue(Float(k) as NSNumber, forKey: "lit"); p.setValue(Float(now) as NSNumber, forKey: "beat") }
        for m in ["legends", "well", "pad", "grille"] { mac.paint[m]!.setValue(Float(now) as NSNumber, forKey: "beat") }
        for (m, s) in [("legends", MacSpot.keyboard), ("well", .keyboard), ("pad", .trackpad), ("grille", .speakers)] { mac.paint[m]!.setValue(Float(g(s)) as NSNumber, forKey: "lit") }
        // the notch opens, on the screen that has it
        let up = mac.among(place); if up != perched { perched = up; if let p = mac.perch, up { p.node.addChildNode(mac.notch); mac.notch.position = p.at } else { mac.lid.addChildNode(mac.notch); mac.notch.position = mac.nest } }
        let n = g(.notch), grow = n * n * (3 - 2 * n)
        let wide = max((up ? mac.dock?.cm ?? mac.screenSize : mac.screenSize).width / 30, 1); mac.notch.scale = SCNVector3((2.6 + 6.4 * grow) * wide, (0.55 + 2.2 * grow) * wide, 1); mac.notch.opacity = CGFloat(min(n * 4, 1))
        // the deck lifts off and the metal turns to glass
        let i = g(.inside), lift = i * i * (3 - 2 * i)
        mac.deck.position = SCNVector3(mac.home + mac.away * lift); mac.deck.opacity = CGFloat(1 - min(lift * 1.1, 1)); mac.deck.isHidden = lift > 0.99; if mac.kind.laptop { mac.base.opacity = CGFloat(1 - min(lift * 1.15, 1)); mac.base.isHidden = lift > 0.99 }
        mac.inside.opacity = CGFloat(min(lift * 1.6, 1)); mac.inside.isHidden = lift < 0.01
        for (j, f) in mac.fans.enumerated() { f.eulerAngles.y = CGFloat(spun * (j == 0 ? 1 : -1)) }
        // the charger comes, clicks on, and its light goes from orange to green
        let brick = mac.things.values.contains { $0.shape == .charger }, c = brick ? 0 : g(.ports), on = 1 - pow(1 - min(max((t - 0.7) / 0.7, 0), 1), 3), near = calm ? 1 : on
        mac.plug.opacity = CGFloat(c); mac.plug.isHidden = c < 0.01; let gone = (1 - near) * 7; mac.plug.position = mac.fromBehind ? SCNVector3(mac.rest.x, mac.rest.y, mac.rest.z - CGFloat(gone)) : SCNVector3(mac.rest.x - CGFloat(gone), mac.rest.y, mac.rest.z)
        if mac.kind.laptop { mac.light.diffuse.contents = t > 2.6 || calm ? NSColor(red: 0.3, green: 0.95, blue: 0.4, alpha: 1) : NSColor(red: 1, green: 0.55, blue: 0.1, alpha: near > 0.98 ? 1 : 0.15) }
        // sound rises from both sides
        let w = mac.things.values.contains(where: \.sounds) ? 0 : g(.speakers) * still
        for (j, ring) in mac.waves.childNodes.enumerated() { let f = (now * 0.55 + Double(j % 4) / 4).truncatingRemainder(dividingBy: 1), s = 0.8 + f * 3.4; ring.scale = SCNVector3(s * 0.34, 1, s * 1.7); ring.position.y = CGFloat(mac.waveY + f * 5); ring.opacity = CGFloat(w * sin(f * .pi) * 0.9); ring.isHidden = w < 0.01 }
        // a knock now and then: the Mac jolts and a ring runs over the desk
        let h = mac.kind.laptop && (place == nil || place == .slap) ? g(.whole) * still : 0, beat = (t + 1.1).truncatingRemainder(dividingBy: 2.4), jolt = h * exp(-beat * 5.5) * sin(beat * 34)
        mac.root.eulerAngles = SCNVector3(jolt * 0.018, jolt * 0.01, jolt * 0.022); mac.root.position.y = CGFloat(abs(jolt) * 0.5)
        let k2 = now - kicked; if k2 < 1.2 { mac.root.position.y += CGFloat(exp(-k2 * 6) * sin(k2 * 15) * 0.55) }
        if place == .motion, mac.kind.laptop { mac.root.eulerAngles = SCNVector3(0, 0, sin(t * 0.9) * 0.075 * still) }
        for (j, ring) in mac.shock.childNodes.enumerated() { let f = beat - Double(j) * 0.13, s = 14 + max(f, 0) * 30; ring.scale = SCNVector3(s, s, s); ring.position.y = -0.08; ring.opacity = CGFloat(f < 0 ? 0 : h * max(0, 1 - f * 1.1) * 0.8); ring.isHidden = h < 0.01 }
    }

    /// What stands around the Mac comes where it matters.
    private func company(_ dt: Double) {
        func ease(_ n: SCNNode, _ want: Bool) { let a = Double(n.opacity), b = dt < 0 ? a : calm || dt == 0 ? (want ? 1 : 0) : a + ((want ? 1 : 0) - a) * min(dt * 5, 1); n.opacity = CGFloat(abs(b - (want ? 1 : 0)) < 0.01 ? (want ? 1 : 0) : b); n.isHidden = n.opacity < 0.01 }
        // closed on a desk, or a desktop Mac: what stands there is always in sight
        ease(mac.screens, mac.shows("screens", spot, place)); ease(mac.ground, mac.among(place)); for n in mac.screens.childNodes where n.opacity < 1 { ease(n, true) }
        let seats = mac.seats(spot, place)
        for n in mac.gear.childNodes {
            if let x = n.name.flatMap({ seats[$0] }), n.name != held, !falling.contains(where: { $0.node === n }) { let d = x - Double(n.position.x); n.position.x = calm || dt == 0 || dt < 0 || n.isHidden || abs(d) < 0.02 ? CGFloat(x) : n.position.x + CGFloat(d * min(dt * 6, 1)) }
            ease(n, mac.shows(n.name, spot, place))
        }
    }

    // MARK: Paint

    private func shaders(_ mac: MacModel) {
        // the place of a point on the Mac, and Tactile's colours drifting over it
        let head = "#pragma arguments\nfloat lit;\nfloat beat;\n#pragma body\nfloat3 w = (scn_frame.inverseViewTransform * float4(_surface.position, 1.0)).xyz;\n"
        let colour = "float h = 0.5 + 0.5 * sin(w.x * 0.2 + w.z * 0.16 - beat * 2.2);\nfloat3 c = mix(float3(1.0, 0.16, 0.02), mix(float3(1.0, 0.45, 0.04), float3(0.10, 0.42, 1.0), smoothstep(0.55, 1.0, h)), smoothstep(0.0, 0.6, h));\n"
        let code = [
            "legends": head + colour + "_output.color.rgb = mix(_output.color.rgb, \(mac.kind.laptop && mac.kind.body != .neo13 ? "(c * 0.9 + 0.35)" : "c * 0.8") * _output.color.a, lit);",
            "well": head + colour + "_output.color.rgb += c * lit * 1.1;",
            "pad": head + "float2 f = float2(5.0 * sin(beat * 0.9), 6.2 + 2.4 * sin(beat * 1.7));\nfloat d = length(w.xz - f);\nfloat r = exp(-d * d * 1.6) + 0.55 * pow(max(0.0, sin(d * 2.6 - beat * 6.0)), 6.0) * exp(-d * 0.42);\n_output.color.rgb = mix(_output.color.rgb, float3(1.0, 0.16, 0.015), clamp(r * lit, 0.0, 1.0));",
            "grille": head + "float p = 0.5 + 0.5 * sin(w.z * 1.4 + beat * 7.0) * sin(beat * 3.1);\n_output.color.rgb = mix(_output.color.rgb, float3(1.0, 0.28, 0.04) * (0.5 + p) * _output.color.a, lit);",
        ]
        if let p = mac.paint["plate"] { p.shaderModifiers = [.fragment: code["well"]!]; p.setValue(Float(0) as NSNumber, forKey: "lit"); p.setValue(Float(0) as NSNumber, forKey: "beat") }
        for (k, f) in [("alu", Finish.beads), ("pad", .glass), ("key", .plastic), ("hinge", .beads), ("glass", .glass)] { f.put(on: mac.paint[k]!) }
        for (k, s) in code { mac.paint[k]!.shaderModifiers = (mac.paint[k]!.shaderModifiers ?? [:]).merging([.fragment: s]) { $1 }; mac.paint[k]!.setValue(Float(0) as NSNumber, forKey: "lit"); mac.paint[k]!.setValue(Float(0) as NSNumber, forKey: "beat") }
    }

    /// Soft shadows on the desk under things: where, how wide and how deep.
    private static func shadow(_ all: [(Double, Double, Double, Double)], small: Bool = false) -> SCNNode? {
        guard !all.isEmpty else { return nil }
        let room = small ? 7.0 : 15.5, x0 = all.map { $0.0 - $0.2 / 2 }.min()! - room, x1 = all.map { $0.0 + $0.2 / 2 }.max()! + room, z0 = all.map { $0.1 - $0.3 / 2 }.min()! - room, z1 = all.map { $0.1 + $0.3 / 2 }.max()! + room, k = small ? 16.0 : all.count > 1 ? 6.0 : 10, W = Int((x1 - x0) * k), H = Int((z1 - z0) * k)
        guard let c = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        // drawn off the picture, so only its blur lands on it
        for q in all { for (blur, dark, grow) in small ? [(4.5, 0.34, -0.3), (1.2, 0.42, -0.5)] : [(12.0, 0.34, 0.0), (2.6, 0.5, -0.6)] {
            c.saveGState(); c.setShadow(offset: CGSize(width: 6000, height: 0), blur: blur * k, color: CGColor(gray: 0, alpha: dark)); c.setFillColor(CGColor(gray: 0, alpha: 1))
            let r = CGRect(x: (q.0 - q.2 / 2 - x0) * k - 6000, y: (z1 - q.1 - q.3 / 2) * k, width: q.2 * k, height: q.3 * k).insetBy(dx: -grow * k, dy: -grow * k), e = min(1.4 * k, r.width / 2, r.height / 2)
            c.addPath(CGPath(roundedRect: r, cornerWidth: e, cornerHeight: e, transform: nil)); c.fillPath(); c.restoreGState() } }
        let p = SCNPlane(width: x1 - x0, height: z1 - z0), m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = c.makeImage(); m.writesToDepthBuffer = false; p.materials = [m]
        let n = SCNNode(geometry: p); n.eulerAngles.x = -.pi / 2; n.position = SCNVector3((x0 + x1) / 2, -0.12, (z0 + z1) / 2); n.renderingOrder = -5; n.name = "shadow"; return n
    }
}
