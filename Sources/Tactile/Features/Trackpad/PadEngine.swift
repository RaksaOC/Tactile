import AppKit
import Foundation
import QuartzCore

/// Layout of the control pad in normalized trackpad coordinates (x right, y up, 0…1).
struct PadGeometry {
    let config: Config
    let aspect: CGFloat

    /// Width of the left/right strips as a fraction of pad width (same physical size as top/bottom).
    var vx: CGFloat { CGFloat(config.edgeThickness) / aspect }
    var hy: CGFloat { CGFloat(config.edgeThickness) }
    var center: CGRect { CGRect(x: vx, y: hy, width: 1 - 2 * vx, height: 1 - 2 * hy) }
    var cellCount: Int { config.columns * config.rows }

    func edges(at p: CGPoint) -> [PadEdge] {
        var out: [PadEdge] = []
        if config.leftEdge != .none, p.x < vx { out.append(.left) }
        if config.rightEdge != .none, p.x > 1 - vx { out.append(.right) }
        if config.bottomEdge != .none, p.y < hy { out.append(.bottom) }
        if config.topEdge != .none, p.y > 1 - hy { out.append(.top) }
        return out
    }

    /// Visual rect for an edge strip (corners excluded).
    func edgeRect(_ e: PadEdge) -> CGRect {
        switch e {
        case .left: return CGRect(x: 0, y: hy, width: vx, height: 1 - 2 * hy)
        case .right: return CGRect(x: 1 - vx, y: hy, width: vx, height: 1 - 2 * hy)
        case .bottom: return CGRect(x: vx, y: 0, width: 1 - 2 * vx, height: hy)
        case .top: return CGRect(x: vx, y: 1 - hy, width: 1 - 2 * vx, height: hy)
        }
    }

    func cellIndex(at p: CGPoint) -> Int {
        let c = center
        let col = min(max(Int(((p.x - c.minX) / c.width * CGFloat(config.columns)).rounded(.down)), 0), config.columns - 1)
        let row = min(max(Int(((c.maxY - p.y) / c.height * CGFloat(config.rows)).rounded(.down)), 0), config.rows - 1)
        return row * config.columns + col
    }

    func cellRect(_ i: Int) -> CGRect {
        let c = center
        let cw = c.width / CGFloat(config.columns), ch = c.height / CGFloat(config.rows)
        let col = i % config.columns, row = i / config.columns
        return CGRect(x: c.minX + CGFloat(col) * cw, y: c.maxY - CGFloat(row + 1) * ch, width: cw, height: ch)
    }

    /// Convert a normalized y-up rect into view coordinates (y-down).
    static func toView(_ r: CGRect, _ size: CGSize) -> CGRect {
        CGRect(x: r.minX * size.width, y: (1 - r.maxY) * size.height, width: r.width * size.width, height: r.height * size.height)
    }

    static func toView(_ p: CGPoint, _ size: CGSize) -> CGPoint {
        CGPoint(x: p.x * size.width, y: (1 - p.y) * size.height)
    }
}

final class PadEngine {
    private enum Zone { case pending, edge(PadEdge), center }

    private final class Contact {
        let id: Int
        let start: CGPoint
        let t0: CFTimeInterval
        var last: CGPoint
        var origin: CGPoint
        var zone: Zone = .center
        var candidates: [PadEdge] = []
        var startValue = 0.0
        var lastValue = -1.0
        var steps = 0
        var scrollRemainder = CGPoint.zero
        var path: [CGPoint] = []
        var maxDist: CGFloat = 0
        var tracksShape = false

        init(id: Int, p: CGPoint, t: CFTimeInterval) {
            self.id = id; start = p; last = p; origin = p; t0 = t
        }
    }

    let hud: HUDModel
    private(set) var active = false
    private var contacts: [Int: Contact] = [:]
    private var geometry: PadGeometry
    private var config: Config { geometry.config }
    private var aspect: CGFloat { geometry.aspect }

    init(hud: HUDModel) {
        self.hud = hud
        geometry = PadGeometry(config: ConfigStore.shared.config, aspect: MultitouchMonitor.shared.aspect)
    }

    // MARK: Activation

    func activate() {
        guard !active else { return }
        active = true
        geometry = PadGeometry(config: ConfigStore.shared.config, aspect: MultitouchMonitor.shared.aspect)
        contacts.removeAll()
        var values: [PadEdge: Double] = [:]
        for e in PadEdge.allCases {
            let fn = config.function(for: e)
            if fn.isContinuous, let v = SystemValue.get(fn) { values[e] = v }
        }
        hud.prepare(config: config, aspect: aspect, values: values)
        hud.show()
    }

    func deactivate() {
        guard active else { return }
        active = false
        var lingering = false
        // A shape drawn right up to the key release still counts.
        for c in contacts.values where c.tracksShape && c.maxDist > 0.06 {
            lingering = finishShape(c) || lingering
        }
        contacts.removeAll()
        hud.hide(after: lingering ? 0.7 : 0)
    }

    // MARK: Frames

    func process(_ touches: [PadTouch]) {
        guard active else { return }
        let now = CACurrentMediaTime()
        let down = touches.filter(\.isDown)
        var seen = Set<Int>()
        for t in down {
            seen.insert(t.id)
            let p = CGPoint(x: t.x, y: t.y)
            if let c = contacts[t.id] { move(c, to: p) } else { begin(id: t.id, at: p, now: now) }
        }
        for key in Array(contacts.keys) where !seen.contains(key) {
            if let c = contacts.removeValue(forKey: key) { end(c, now: now) }
        }
        hud.touches = down.map { CGPoint(x: $0.x, y: $0.y) }
    }

    private func physDist(_ a: CGPoint, _ b: CGPoint) -> CGFloat {
        hypot((a.x - b.x) * aspect, a.y - b.y)
    }

    private func begin(id: Int, at p: CGPoint, now: CFTimeInterval) {
        let c = Contact(id: id, p: p, t: now)
        contacts[id] = c
        let cands = geometry.edges(at: p)
        if cands.count == 1 {
            beginEdge(c, cands[0])
        } else if cands.count > 1 {
            c.zone = .pending
            c.candidates = cands
        } else {
            c.zone = .center
            let others = contacts.values.filter { $0 !== c && $0.tracksShape }
            if others.isEmpty {
                c.tracksShape = true
                c.path = [p]
                hud.path = []
            } else {
                // Two fingers in the middle: not a drawing gesture.
                others.forEach { $0.tracksShape = false }
                hud.path = []
            }
        }
    }

    private func beginEdge(_ c: Contact, _ e: PadEdge) {
        c.zone = .edge(e)
        let fn = config.function(for: e)
        if fn.isContinuous {
            c.startValue = SystemValue.get(fn) ?? hud.edgeValues[e] ?? 0.5
            c.lastValue = c.startValue
            hud.edgeValues[e] = c.startValue
        }
        hud.activeEdge = e
    }

    private func move(_ c: Contact, to p: CGPoint) {
        let prev = c.last
        c.last = p
        c.maxDist = max(c.maxDist, physDist(p, c.start))
        switch c.zone {
        case .pending:
            if physDist(p, c.start) > 0.025 {
                let dx = abs(p.x - c.start.x) * aspect, dy = abs(p.y - c.start.y)
                let pick = dx > dy ? c.candidates.first { !$0.isVertical } : c.candidates.first { $0.isVertical }
                c.origin = c.start
                beginEdge(c, pick ?? c.candidates[0])
                updateEdge(c, p, prev: c.start)
            }
        case .edge:
            updateEdge(c, p, prev: prev)
        case .center:
            guard c.tracksShape else { return }
            if let lp = c.path.last, physDist(lp, p) > 0.004 {
                c.path.append(p)
                hud.path = c.path
            }
        }
    }

    private func updateEdge(_ c: Contact, _ p: CGPoint, prev: CGPoint) {
        guard case let .edge(e) = c.zone else { return }
        let fn = config.function(for: e)
        let sens = config.sensitivity
        let delta = Double(e.isVertical ? p.y - c.origin.y : p.x - c.origin.x)

        if fn.isContinuous {
            let v = min(max(c.startValue + delta * sens, 0), 1)
            guard abs(v - c.lastValue) > 0.003 else { return }
            let crossed = Int(v * 16) != Int(c.lastValue * 16) || ((v == 0 || v == 1) && c.lastValue != v)
            SystemValue.set(fn, v)
            c.lastValue = v
            hud.edgeValues[e] = v
            if crossed { Haptics.play(.padEdge) }
        } else if fn == .scroll {
            let k: CGFloat = 1400 * CGFloat(sens)
            c.scrollRemainder.x += (p.x - prev.x) * k * aspect
            c.scrollRemainder.y += (p.y - prev.y) * k
            let dx = Int32(c.scrollRemainder.x.rounded(.towardZero))
            let dy = Int32(c.scrollRemainder.y.rounded(.towardZero))
            if e.isVertical, dy != 0 {
                KeySender.scroll(dx: 0, dy: dy)
                c.scrollRemainder.y -= CGFloat(dy)
            } else if !e.isVertical, dx != 0 {
                KeySender.scroll(dx: dx, dy: 0)
                c.scrollRemainder.x -= CGFloat(dx)
            }
        } else if fn != .none {
            let n = Int((delta * sens / fn.stepSize).rounded(.towardZero))
            while c.steps < n { step(fn, e, +1); c.steps += 1 }
            while c.steps > n { step(fn, e, -1); c.steps -= 1 }
        }
    }

    private func step(_ fn: EdgeFunction, _ e: PadEdge, _ dir: Int) {
        let up = dir > 0
        switch fn {
        case .seek: KeySender.press(up ? 124 : 123)
        case .track:
            (up ? MediaKey.next : MediaKey.previous).post()
            hud.flash(symbol: up ? "forward.fill" : "backward.fill", text: up ? "Next" : "Previous")
        case .zoom: KeySender.press(up ? 24 : 27, flags: .maskCommand)
        case .undoRedo: KeySender.press(6, flags: up ? [.maskCommand, .maskShift] : .maskCommand)
        case .tabs: KeySender.press(48, flags: up ? .maskControl : [.maskControl, .maskShift])
        case .spaces: KeySender.press(up ? 124 : 123, flags: .maskControl)
        default: break
        }
        hud.pulse(edge: e, direction: dir)
        Haptics.play(.padEdge)
    }

    private func end(_ c: Contact, now: CFTimeInterval) {
        switch c.zone {
        case let .edge(e):
            if !contacts.values.contains(where: { if case .edge(e) = $0.zone { return true }; return false }) {
                hud.activeEdge = nil
            }
        case .pending:
            // A tap in a corner: treat as a tap on the nearest button.
            if c.maxDist < 0.05, now - c.t0 < 0.5 { tapCell(geometry.cellIndex(at: c.start)) }
        case .center:
            guard c.tracksShape else { return }
            if c.maxDist < 0.05, now - c.t0 < 0.5 {
                hud.path = []
                tapCell(geometry.cellIndex(at: c.start))
            } else {
                _ = finishShape(c)
            }
        }
    }

    private func tapCell(_ i: Int) {
        guard i < config.buttons.count else { return }
        let action = config.buttons[i]
        hud.flashCell(i)
        perform(action)
    }

    /// Returns true when it produced on-screen feedback.
    @discardableResult
    private func finishShape(_ c: Contact) -> Bool {
        c.tracksShape = false
        let pts = c.path.map { CGPoint(x: $0.x * aspect, y: $0.y) }
        guard ShapeRecognizer.pathLength(pts) > 0.12 else { hud.path = []; return false }
        guard let r = ShapeRecognizer.recognize(pts), r.score >= ShapeRecognizer.minimumScore else {
            hud.flash(symbol: "questionmark", text: "Unknown shape")
            hud.fadePath()
            return true
        }
        let action = config.shapeAction(r.shape)
        hud.fadePath()
        if action.kind == .none {
            hud.flash(symbol: nil, text: "\(r.shape.glyph)  \(r.shape.label) — no action")
            return true
        }
        hud.flash(symbol: nil, text: "\(r.shape.glyph)  \(action.displayName)")
        Haptics.play(.padShape)
        ActionRunner.run(action)
        return true
    }

    private func perform(_ action: PadAction) {
        guard action.kind != .none else { return }
        Haptics.play(.padButton)
        hud.flash(symbol: action.kind.symbol, text: action.displayName)
        ActionRunner.run(action)
    }
}
