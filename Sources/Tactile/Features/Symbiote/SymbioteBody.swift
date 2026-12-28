import Foundation
import simd

typealias P2 = SIMD2<Float>

/// How it gets there: straight down, around the screen's edge and up from below, or only around the edge.
enum SymbioteRoute: Int { case drop, edge, ring
    static func to(_ card: CGRect, in s: CGSize) -> SymbioteRoute { card.midY > s.height * 0.62 ? .edge : .drop }
}

/// A piece of the liquid: a thick line with two radii, a rounded box, or the skin over the panel. Pieces that come near each other melt together.
struct SymbioteSplat {
    var a = P2(), b = P2(), ra: Float = 0, rb: Float = 0, kind: Float = 0, extra: Float = 0
}

/// The creature itself, without any drawing: where every part of it is and what it does next.
/// Each part of the movement is a number of its own that waits for the one before, so it can be called back at any moment.
final class SymbioteBody {
    let size: P2, notch: P2, route: SymbioteRoute, amount: Float, seed: Float
    /// Off for see-through frames: those are only held, not wrapped up.
    let covers: Bool
    let radius: Float
    /// Smaller is faster.
    var pace: Float = 1
    /// Where the panel is, in points with y going down.
    var card: CGRect { didSet { if card != oldValue { jolt(Float(abs(card.width - oldValue.width) + abs(card.height - oldValue.height)) * 0.02 + 1) } } }
    var frame = CGRect.zero, opening = true
    var pointer: P2?

    private(set) var walk: Float = 0, reach: Float = 0, wrap: Float = 0, flood: Float = 0, tear: Float = 0, collapse: Float = 0, fade: Float = 0
    private(set) var clock: Float = 0
    private(set) var shown = false, gone = false
    var onShow: (() -> Void)?, onHide: (() -> Void)?
    private var hold: Float = 0, rest: Float = 0
    // springs: the held rectangle (middle and halves), the lip under the notch, a shiver through everything
    private var box: SIMD4<Float>, boxSpeed = SIMD4<Float>()
    private var lip: Float = 0, lipSpeed: Float = 260
    private(set) var shiver: Float = 0
    private var ropes: [Rope] = [], drops: [Drop] = [], left: Float = 0
    private var random: UInt64

    struct Rope { var from: P2, along: Float, side: Float, delay: Float, r: Float, swing: Float; var p: [P2], was: [P2]; var landed = false }
    struct Drop { var p: P2, v: P2, r: Float, age: Float = 0 }
    static let knots = 15

    init(size: CGSize, notch: CGSize, card: CGRect, radius: Double, route: SymbioteRoute, amount: Double = 1, seed: Double = 0, covers: Bool = true) {
        self.size = P2(Float(size.width), Float(size.height)); self.notch = P2(Float(notch.width), Float(notch.height)); self.card = card; self.radius = Float(radius)
        self.route = route; self.amount = Float(amount); self.seed = Float(seed); self.covers = covers && route != .ring
        random = UInt64(max(seed, 0) * 1_000_003) &+ 0x9E3779B97F4A7C15
        box = SIMD4(Float(card.midX), Float(card.midY), Float(card.width) / 2, Float(card.height) / 2)
        guard route != .ring else { return }
        let n = 9
        for i in 0..<n {
            let k = Float(i) / Float(n - 1) * 2 - 1, main = i % 2 == 0 // thick and thin by turns
            let from = route == .drop ? P2(self.size.x / 2 + k * (self.notch.x / 2 - 12), self.notch.y - 5) : P2(box.x + k * min(box.z * 0.8, 170) + next(-14, 14), self.size.y - 3)
            ropes.append(Rope(from: from, along: abs(k), side: k < 0 ? -1 : 1, delay: abs(k) * 0.35 + next(0, 0.3), r: main ? next(3.6, 4.8) : next(1.5, 2.3), swing: next(-1, 1), p: Array(repeating: from, count: Self.knots), was: Array(repeating: from, count: Self.knots)))
        }
    }

    private func next(_ a: Float, _ b: Float) -> Float { random = random &* 6364136223846793005 &+ 1442695040888963407; return a + (b - a) * Float(random >> 40) / Float(1 << 24) }
    private func ease(_ t: Float) -> Float { let t = min(max(t, 0), 1); return t * t * (3 - 2 * t) }
    private func hum(_ x: Float) -> Float { (sin(x) + 0.6 * sin(x * 2.17 + 1.3) + 0.3 * sin(x * 4.31 + 2.1)) / 1.9 }
    private func bell(_ x: Float) -> Float { exp(-x * x) }
    func jolt(_ v: Float) { shiver = min(shiver + v, 7) }

    /// Nothing left to do but breathe.
    var settled: Bool { opening && (route == .ring ? fade == 1 : tear == 1 && (route == .drop || fade == 1)) && shiver < 0.3 && drops.isEmpty }

    // MARK: Time

    func advance(_ dt: Float) {
        guard !gone else { return }
        clock += dt
        steps(dt / max(pace, 0.05))
        left = min(left + dt, 0.05)
        while left >= 1 / 120 { left -= 1 / 120; pull(1 / 120) }
    }

    private func steps(_ dt: Float) {
        func go(_ v: inout Float, _ to: Float, _ time: Float) { v = to > v ? min(v + dt / time, to) : max(v - dt / time, to) }
        if opening {
            go(&collapse, 0, 0.14)
            if route != .drop { go(&walk, 1, 0.5) }
            if route == .ring {
                if walk >= 0.85 { show() }; if walk == 1 { go(&fade, 1, 0.45) }
                return
            }
            if route == .drop || walk >= 0.94 { go(&reach, 1, 0.24) }
            if reach >= 0.62, collapse < 0.3 { go(&wrap, 1, 0.36) }
            if !covers { if wrap > 0.35 { show() }; if wrap == 1 { go(&tear, 1, 0.4) } }
            else {
                if wrap >= 0.5 { go(&flood, 1, 0.24) }
                if flood == 1 { show(); hold += dt; if hold > 0.09 { if tear == 0 { jolt(4); spray(14) }; go(&tear, 1, 0.58) } }
            }
            if route == .edge, tear > 0.1 || shown { go(&fade, 1, 0.55) }
        } else {
            hold = 0
            if route == .ring { hide(); go(&fade, 0, 0.12); if fade == 0 { go(&walk, 0, 0.45) }; if walk == 0 { finish(dt) }; return }
            go(&fade, 0, 0.2)
            if tear > 0 { go(&tear, 0, covers ? 0.2 : 0.12); if !covers { hide() } }
            if tear == 0 {
                hide()
                if wrap > 0 { go(&collapse, 1, 0.24); if collapse == 1 { wrap = 0; flood = 0; for i in ropes.indices { ropes[i].landed = false } } }
                else if reach > 0 { go(&reach, 0, 0.2) }
                else if walk > 0 { go(&walk, 0, 0.42) }
                else { finish(dt) }
            }
        }
    }
    private func show() { if !shown { shown = true; onShow?() } }
    private func hide() { if shown { shown = false; onHide?() } }
    private func finish(_ dt: Float) { if rest == 0 { lipSpeed += 330; spray(5) }; rest += dt; if rest > 0.3 { gone = true } }

    private func spray(_ n: Int) {
        for _ in 0..<Int(Float(n) * amount) where drops.count < 40 {
            let s = rest > 0 || wrap == 0 ? (P2(size.x / 2 + next(-0.4, 0.4) * notch.x, notch.y + 4), P2(next(-0.6, 0.6), 1)) : rim(next(0, 1) * half, next(0, 1) < 0.5 ? -1 : 1)
            drops.append(Drop(p: s.0, v: s.1 * next(120, 420) + P2(next(-90, 90), next(-90, 90)), r: next(1.4, 4.2)))
        }
    }

    // MARK: Forces

    private func pull(_ h: Float) {
        // the rectangle it holds follows the panel, or shrinks to a lump on the way home
        let c = ease(collapse), hw = Float(card.width) / 2, hh = Float(card.height) / 2, up: Float = route == .edge ? -1 : 1
        let w = max(hw * pow(1 - c, 1.5), 17), t = max(hh * (1 - c * c), 14), anchor = Float(card.midY) - up * hh
        let goal = SIMD4(Float(card.midX), anchor + up * t, w, t), stiff: Float = collapse > 0 ? 2600 : 900
        boxSpeed += ((goal - box) * stiff - boxSpeed * 2 * sqrt(stiff) * 0.8) * h; box += boxSpeed * h
        box.z = max(box.z, 8); box.w = max(box.w, 8)
        let calm: Float = rest > 0 ? -6 : route == .edge && fade > 0.5 && opening ? -2 : 4 + 2 * hum(clock * 5)
        lipSpeed += ((calm - lip) * 420 - lipSpeed * 17) * h; lip += lipSpeed * h
        shiver *= exp(-h * 5.5)

        for i in ropes.indices {
            let g = grown(ropes[i]); var r = ropes[i]
            let a = home(r), to = target(r), way = to - a, far = max(simd_length(way), 1), across = P2(-way.y, way.x) / far
            let tip = a + way * g + across * r.swing * sin(g * .pi) * min(far * 0.35, 90) * (0.7 + 0.3 * amount) + across * hum(clock * 9 + r.swing * 7) * 7 * sin(g * .pi)
            r.p[0] = a; r.p[Self.knots - 1] = tip
            let slack: Float = 1.03 + 0.2 * (1 - ease(wrap)) + 0.03 * collapse, link = simd_length(tip - a) * slack / Float(Self.knots - 1), busy: Float = opening ? 1 - 0.75 * ease(tear) : 1
            for k in 1..<Self.knots - 1 {
                let v = (r.p[k] - r.was[k]) * 0.975, wind = P2(hum(clock * 3.1 + Float(k) * 0.5 + r.swing * 9), hum(clock * 2.7 + Float(k) * 0.6 + r.swing * 5)) * 900 * busy * amount
                r.was[k] = r.p[k]; r.p[k] += v + (P2(0, 260) + wind) * h * h
            }
            for _ in 0..<7 { for k in 0..<Self.knots - 1 {
                let d = r.p[k + 1] - r.p[k], l = max(simd_length(d), 0.001), off = d * ((l - link) / l) * 0.5
                if k > 0 { r.p[k] += off * (k + 1 == Self.knots - 1 ? 2 : 1) }; if k + 1 < Self.knots - 1 { r.p[k + 1] -= off * (k == 0 ? 2 : 1) }
            } }
            if g >= 0.99, !r.landed, opening { // it slaps on
                r.landed = true; jolt(0.7)
                if r.r > 3 { for _ in 0..<Int(2 * amount) where drops.count < 40 { drops.append(Drop(p: tip, v: -way / far * next(60, 200) + across * next(-260, 260), r: next(1.2, 3))) } }
            }
            ropes[i] = r
        }
        for i in drops.indices { // thrown off, then drawn back to the body
            var d = drops[i]; let q = P2(min(max(d.p.x, box.x - box.z), box.x + box.z), min(max(d.p.y, box.y - box.w), box.y + box.w)), back = (wrap > 0 ? q : P2(size.x / 2, notch.y)) - d.p
            d.v += (back * 26 + P2(0, 240)) * h; d.v *= exp(-h * 3); d.p += d.v * h; d.age += h; drops[i] = d
        }
        drops.removeAll { $0.age > 0.62 }
    }

    private func grown(_ r: Rope) -> Float { let t = min(max(reach * 1.65 - r.delay, 0), 1); return opening ? 1 - pow(1 - t, 2.4) : ease(t) }
    private func home(_ r: Rope) -> P2 { route == .drop ? r.from + P2(0, max(lip, 0) * 0.5) : r.from }
    private func target(_ r: Rope) -> P2 { // the outer ones reach around the corners
        let s = r.along * (box.z - 6 + min(box.w * 0.7, 120) * (1 - ease(wrap))) * (1 - ease(collapse)) // and slide up onto the near side, out of the way
        return rim(s, r.side).0
    }

    // MARK: Outlines

    /// A point on the right half of a rounded rectangle's outline, from the top middle down to the bottom middle, and the way out.
    static func outline(_ s: Float, _ h: P2, _ r: Float) -> (P2, P2) {
        let r = min(r, min(h.x, h.y)), q = r * .pi / 2; var s = s
        if s < h.x - r { return (P2(s, -h.y), P2(0, -1)) }; s -= h.x - r
        if s < q { let a = s / max(r, 0.01); return (P2(h.x - r + sin(a) * r, -h.y + r - cos(a) * r), P2(sin(a), -cos(a))) }; s -= q
        if s < 2 * (h.y - r) { return (P2(h.x, -h.y + r + s), P2(1, 0)) }; s -= 2 * (h.y - r)
        if s < q { let a = s / max(r, 0.01); return (P2(h.x - r + cos(a) * r, h.y - r + sin(a) * r), P2(cos(a), sin(a))) }; s -= q
        return (P2(h.x - r - s, h.y), P2(0, 1))
    }
    static func length(_ h: P2, _ r: Float) -> Float { let r = min(r, min(h.x, h.y)); return 2 * (h.x - r) + 2 * (h.y - r) + .pi * r }
    private var half: Float { Self.length(P2(box.z, box.w), radius) }
    /// On the held rectangle, starting from the side it was reached from.
    private func rim(_ s: Float, _ side: Float) -> (P2, P2) {
        let (p, n) = Self.outline(s, P2(box.z, box.w), radius), f: Float = route == .edge ? -1 : 1
        return (P2(box.x + side * p.x, box.y + f * p.y), P2(side * n.x, f * n.y))
    }
    private var screen: P2 { size / 2 - 3 }
    private func edge(_ s: Float, _ side: Float) -> (P2, P2) { let (p, n) = Self.outline(s, screen, 15); return (P2(size.x / 2 + side * p.x, size.y / 2 + p.y), P2(-side * n.x, -n.y)) }
    private func way(_ side: Float) -> Float { Self.length(screen, 15) - (route == .edge ? side * (box.x - size.x / 2) : 0) }

    // MARK: Shape

    /// The held rectangle and its corners, for the skin.
    var held: (SIMD4<Float>, Float) { (box, min(radius + 10 * ease(collapse), min(box.z, box.w))) }
    var skin: Bool { covers && flood > 0 && tear < 1 }

    func splats() -> [SymbioteSplat] {
        var l: [SymbioteSplat] = []; l.reserveCapacity(1400)
        func line(_ a: P2, _ b: P2, _ ra: Float, _ rb: Float) { if ra > 0.25 || rb > 0.25 { l.append(SymbioteSplat(a: a, b: b, ra: max(ra, 0), rb: max(rb, 0))) } }
        func blob(_ a: P2, _ b: P2, _ ra: Float, _ rb: Float) { l.append(SymbioteSplat(a: a, b: b, ra: max(ra, 0), rb: max(rb, 0), extra: 1)) }
        func chain(_ n: Int, _ at: (Int) -> (P2, Float)) { guard n > 1 else { return }; var a = at(0); for i in 1..<n { let b = at(i); line(a.0, b.0, a.1, b.1); a = b } }
        let start = min(clock / 0.05, 1), mid = size.x / 2

        // the lip under the notch, never quite still
        if lip > -5 {
            let bottom = notch.y + lip * start
            l.append(SymbioteSplat(a: P2(mid, bottom / 2 - 10), b: P2(notch.x / 2 - 5, bottom / 2 + 10), ra: 11, kind: 1))
            if route == .drop, lip > 0 { for i in 0..<6 { let k = Float(i) / 5 * 2 - 1, x = mid + k * (notch.x / 2 - 18), r = 6 + 3 * hum(clock * 4 + Float(i) * 2 + seed); blob(P2(x, bottom - 5), P2(x, bottom - 4 + lip * 0.25), r * start, r * start) } }
        }
        if route != .drop, walk > 0 { crawl(line) }
        if route == .edge, reach > 0 { // the puddle it climbs out of
            let e = ease(reach) * (1 - 0.35 * ease(tear)); chain(13) { i in let k = Float(i) / 12 * 2 - 1; return (P2(box.x + k * min(box.z * 0.8 + 30, 210) * ease(reach), size.y - 1), (5 + 1.6 * hum(clock * 2.4 + Float(i))) * e * (1 - pow(abs(k), 6)) * amount) }
        }

        // the ropes, with a pulse running down each
        let calm = opening ? ease(tear) : 0
        for r in ropes {
            let g = grown(r); guard g > 0.01 else { continue }
            var p = r.p // drawn a little rounder than the links are
            for _ in 0..<3 { let q = p; for k in 1..<Self.knots - 1 { p[k] = (q[k - 1] + 2 * q[k] + q[k + 1]) / 4 } }
            let beat = (clock * 0.75 + r.delay * 1.3).truncatingRemainder(dividingBy: 1.35)
            chain(Self.knots) { i in
                let t = Float(i) / Float(Self.knots - 1)
                var w = r.r * (1 + 1.5 * pow(abs(2 * t - 1), 5)) * (1 - 0.5 * calm) + 0.3 * (1 - 0.5 * calm) * r.r * hum(t * 9 - clock * 5 + r.swing * 4)
                w += (1 - g) * 4.5 * self.bell((t - 1) / 0.14) + calm * 0.55 * r.r * self.bell((t - beat) / 0.07)
                return (p[i], w * amount * min(g * 6, 1))
            }
        }
        if wrap == 0, reach > 0, !opening { // everything it had, on its way home
            let m = ropes[ropes.count / 2], p = m.p[Self.knots - 1], d = simd_normalize(home(m) - p + P2(0, 0.01)), r = 8 + 9 * ease(reach)
            blob(p, p + d * 16, r, r * 0.6)
        }

        if wrap > 0 { coils(line, chain); if covers, flood < 1, opening { threads(chain) } }
        if skin { l.append(SymbioteSplat(kind: 2)) }
        for d in drops { let r = d.r * min((1 - d.age / 0.62) * 2, 1); if r > 1 { blob(d.p, d.p - d.v * 0.022, r, r * 0.4) } }
        return l
    }

    /// Around the panel: two vines on each side that wind over one another, then lie down as a thin living edge.
    private func coils(_ line: (P2, P2, Float, Float) -> Void, _ chain: (Int, (Int) -> (P2, Float)) -> Void) {
        let total = half, front = (1 - pow(1 - wrap, 1.7)) * total, calm = ease(tear), n = min(max(Int(total / 13), 8), 84), c = ease(collapse)
        for side in [Float(-1), 1] { for vine in 0..<2 {
            let f = Float(vine) * .pi, lead = vine == 0 ? 0 : min(90, total * 0.12) * (1 - ease(wrap)), end = max(front - lead, 0)
            guard end > 2 else { continue }
            let m = max(Int(Float(n) * end / total) + 1, 2)
            chain(m) { i in
                let s = Float(i) / Float(m - 1) * end; var (p, out) = self.rim(s, side)
                let back = end - s, live = (1 - calm) * (1 - c)
                var off = sin(s * 0.052 + f - self.clock * 6 * live) * 8 * live * min(back / 40, 1) + 0.6 * calm + self.shiver * 0.7 * sin(s * 0.07 - self.clock * 26 + f)
                var r = (6.2 + 1.6 * self.hum(s * 0.045 + f * 2 - self.clock * 3)) * live + calm * (vine == 0 ? 1.5 + 1.1 * self.hum(s * 0.026 + self.clock * 0.9 * side) : 0) + c * 4
                if wrap < 1 { r *= min(0.35 + back / 70, 1); r += 3.4 * self.bell((back - 9) / 11) }
                if calm > 0.4, let q = self.pointer { // it notices you
                    let d = q - p, near = max(1 - simd_length(d) / 120, 0), k = near * near * calm
                    r += 3.6 * k; p += d / max(simd_length(d), 1) * min(6 * k, simd_length(d))
                }
                if route != .ring, s < 40 { r += 1.5 * (1 - s / 40) }
                off *= 0.6 + 0.4 * self.amount; out *= off
                return (p + out, r * (0.55 + 0.45 * self.amount))
            }
        } }
    }

    /// Strands thrown over it from one side to the other, before the skin closes.
    private func threads(_ chain: (Int, (Int) -> (P2, Float)) -> Void) {
        let total = half; var pick = SystemPick(seed)
        for i in 0..<14 {
            let s = pick(0.04, 0.62), side: Float = i % 2 == 0 ? 1 : -1, over = pick(0.35, 0.96), bow = pick(-0.32, 0.32), thick = pick(1.6, 4.6)
            let g = 1 - pow(1 - min(max((wrap - s * 0.85) * 3.2, 0), 1), 2); guard g > 0.02 else { continue }
            let a = rim(s * total, side).0, b = rim(over * total, -side).0, m = (a + b) / 2 + P2(-(b - a).y, (b - a).x) * bow
            chain(16) { k in
                let t = Float(k) / 15 * g, u = 1 - t, p = a * u * u + m * 2 * u * t + b * t * t
                return (p + P2(self.hum(t * 7 + self.clock * 8 + Float(i)), self.hum(t * 6 - self.clock * 7 + Float(i) * 2)) * 4 * sin(t * .pi), (thick * (1 + 0.9 * pow(abs(2 * t - 1), 4)) + 2.4 * self.bell((t - g) / 0.08) * (1 - g)) * self.amount)
            }
        }
    }

    /// Along the screen's edge: a lump that surges, a film behind it, and feet that swing ahead and grip.
    private func crawl(_ line: (P2, P2, Float, Float) -> Void) {
        let gone = ease(fade), stop = ease((walk - 0.9) * 10), lump = (1 - stop) * (opening ? 1 : 1.25)
        for side in [Float(-1), 1] {
            let total = way(side), w = opening ? 1 - pow(1 - walk, 1.25) : walk, head = total * (w + 0.016 * sin(w * 2 * .pi * 6)), n = max(Int(min(head + 24, total) / 13), 2)
            var last: (P2, Float)?
            for i in 0...n {
                let s = min(Float(i) / Float(n) * (head + 14), total), back = head - s, (p, into) = edge(s, side), noise = hum(s * 0.021 + side * 3 + seed + clock * 0.8)
                var r = (opening ? 3.4 : 1.6) + 1.5 * noise + 1.2 * sin(s * 0.06 - clock * 14 * (1 - stop)) + 4 * exp(-s / 70)
                r *= min(max(back + 14, 0) / 90, 1) * max(1 - gone * 1.75 + 0.75 * noise, 0) // the film tears into beads and is gone
                if gone == 1 { r = 0 }
                r += lump * (8.5 * bell((back - 48) / 52) + 3 * bell((back - 120) / 34))
                r *= amount; let q = p + into * r * 0.25
                if let l = last { line(l.0, q, l.1, r) }; last = (q, r)
            }
            guard lump > 0.02 else { continue }
            let first = max(Int((head - 200) / 38), 0), step: Float = 38
            for i in first..<(first + 8) {
                let s = Float(i) * step + 20, u = (head - s + 60) / 250; guard u > 0.02, u < 0.98, s + 90 < total else { continue }
                let odd = hum(Float(i) * 5.7 + side * 2 + seed), lift = sin(u * .pi), tall = (34 + 20 * odd) * lift * (0.6 + 0.4 * amount)
                let a = edge(max(s - 8, 0), side), b = edge(min(s + 20 + 95 * ease(u), total), side), m = (a.0 + b.0) / 2 + a.1 * tall * 1.9, tip = b.0 + b.1 * tall * 0.35 * (1 - u)
                var l = (a.0, Float(4.4) * lump)
                for k in 1...8 { let t = Float(k) / 8, v = 1 - t, p = a.0 * v * v + m * 2 * v * t + tip * t * t, r = (4.2 * v + 1.1 + 1.9 * bell((t - 1) / 0.12)) * min(lift * 1.6, 1) * lump * amount; line(l.0, p, l.1 * amount, r); l = (p, r / amount) }
            }
        }
    }

    /// Where the skin gives way: spots inside the panel (-1...1), and how eager each is.
    lazy var holes: [SIMD4<Float>] = {
        var pick = SystemPick(seed + 3), l: [SIMD4<Float>] = []
        for y in 0..<3 { for x in 0..<5 { l.append(SIMD4((Float(x) + pick(0.12, 0.88)) / 5 * 2 - 1, (Float(y) + pick(0.12, 0.88)) / 3 * 2 - 1, pick(0, 1), 0)) } }
        return l
    }()
    private struct SystemPick { var s: UInt64; init(_ seed: Float) { s = UInt64(max(seed, 0) * 100_003) &+ 88172645463325252 }
        mutating func callAsFunction(_ a: Float, _ b: Float) -> Float { s = s &* 6364136223846793005 &+ 1442695040888963407; return a + (b - a) * Float(s >> 40) / Float(1 << 24) } }

    /// How much is going on, for the surface: it churns while it works and only breathes afterwards.
    var churn: Float { opening ? 1 - 0.8 * ease(tear) : 1 }
}
