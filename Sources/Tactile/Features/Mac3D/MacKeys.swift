import AppKit
import SceneKit
import SwiftUI

/// Which keys a board has and where, in units of one key.
struct BoardPlan {
    let keys: [KeySpot], w: Double, h: Double
    /// The empty corner for a knob, where there is one.
    var knob: SIMD2<Double>?
    static let unit = 1.905
    var size: CGSize { CGSize(width: w * Self.unit, height: h * Self.unit) }
    /// The row from the top of a board with six rows.
    func row(_ k: KeySpot) -> Int { min(max(5 - Int(h - k.y - k.h + 0.05), 0), 5) }

    static func of(_ l: ThingLook.Layout) -> BoardPlan { plans[l]! }
    private static let plans: [ThingLook.Layout: BoardPlan] = {
        typealias K = (String, String?, Double)
        func one(_ s: String) -> [K] { s.map { (String($0), nil, 1) } }
        // the rows every board shares, 15 wide
        let digits: [K] = zip("1234567890-=", "!@#$%^&*()_+").map { (String($0), String($1), 1) } + [("delete", nil, 2)], q: [K] = [("tab", nil, 1.5)] + one("QWERTYUIOP[]") + [("\\", "|", 1.5)], a: [K] = [("caps", nil, 1.75)] + one("ASDFGHJKL;'") + [("return", nil, 2.25)]
        let z: [K] = [("shift", nil, 2.25)] + one("ZXCVBNM,./"), low: [K] = [("ctrl", nil, 1.25), ("⌥", nil, 1.25), ("⌘", nil, 1.25), ("", nil, 6.25)]
        func plan(_ rows: [(Double, Double, [K])], _ w: Double, _ h: Double, knob: SIMD2<Double>? = nil) -> BoardPlan {
            var out: [KeySpot] = [], n: Int64 = 1000
            for (y, x0, l) in rows { var x = x0; for k in l { n += 1; let code: Int64 = k.0 == "esc" ? 53 : k.0 == "return" || k.0 == "enter" ? 36 : k.0.isEmpty && k.2 > 3 ? 49 : n; if k.0 != "·" { out.append(KeySpot(code: code, face: k.0, top: k.1, x: x, y: y, w: k.2, h: k.0 == "+" || k.0 == "enter" ? 2 : 1)) }; x += k.2 } }
            return BoardPlan(keys: out, w: w, h: h, knob: knob)
        }
        func side(_ y: Double) -> [(Double, Double, [K])] { [(y, 0, [("esc", nil, 1)] + digits), (y + 1, 0, q), (y + 2, 0, a)] }
        let tiny = plan(side(0) + [(3, 0, z + [("shift", nil, 2.75)]), (4, 0, low + [("⌘", nil, 1.25), ("⌥", nil, 1.25), ("fn", nil, 1.25), ("ctrl", nil, 1.25)])], 15, 5)
        let small = plan(side(0) + [(0, 15, [("del", nil, 1)]), (1, 15, [("up", nil, 1)]), (2, 15, [("dn", nil, 1)]), (3, 0, z + [("shift", nil, 1.75), ("▲", nil, 1), ("end", nil, 1)]), (4, 0, low + [("⌘", nil, 1), ("fn", nil, 1), ("ctrl", nil, 1), ("◀", nil, 1), ("▼", nil, 1), ("▶", nil, 1)])], 16, 5)
        let f: [(Double, Double, [K])] = [(0, 0, [("esc", nil, 1)]), (0, 2, (1...4).map { ("F\($0)", nil, 1) }), (0, 6.5, (5...8).map { ("F\($0)", nil, 1) }), (0, 11, (9...12).map { ("F\($0)", nil, 1) })]
        let body: [(Double, Double, [K])] = [(1.25, 0, [("`", "~", 1)] + digits), (2.25, 0, q), (3.25, 0, a), (4.25, 0, z + [("shift", nil, 2.75)]), (5.25, 0, low + [("⌘", nil, 1.25), ("⌥", nil, 1.25), ("fn", nil, 1.25), ("ctrl", nil, 1.25)])]
        let nav: [(Double, Double, [K])] = [(1.25, 15.25, [("ins", nil, 1), ("home", nil, 1), ("up", nil, 1)]), (2.25, 15.25, [("del", nil, 1), ("end", nil, 1), ("dn", nil, 1)]), (4.25, 16.25, [("▲", nil, 1)]), (5.25, 15.25, [("◀", nil, 1), ("▼", nil, 1), ("▶", nil, 1)])]
        let pad: [(Double, Double, [K])] = [(1.25, 18.5, [("num", nil, 1), ("/", nil, 1), ("*", nil, 1), ("-", nil, 1)]), (2.25, 18.5, [("7", nil, 1), ("8", nil, 1), ("9", nil, 1), ("+", nil, 1)]), (3.25, 18.5, [("4", nil, 1), ("5", nil, 1), ("6", nil, 1)]), (4.25, 18.5, [("1", nil, 1), ("2", nil, 1), ("3", nil, 1), ("enter", nil, 1)]), (5.25, 18.5, [("0", nil, 2), (".", nil, 1)])]
        let close = plan([(0, 0, [("esc", nil, 1)]), (0, 1.25, (1...4).map { ("F\($0)", nil, 1) }), (0, 5.5, (5...8).map { ("F\($0)", nil, 1) }), (0, 9.75, (9...12).map { ("F\($0)", nil, 1) }), (0, 14, [("del", nil, 1)]), (1.25, 0, [("`", "~", 1)] + digits + [("home", nil, 1)]), (2.25, 0, q + [("up", nil, 1)]), (3.25, 0, a + [("dn", nil, 1)]),
            (4.25, 0, z + [("shift", nil, 1.75), ("▲", nil, 1), ("end", nil, 1)]), (5.25, 0, low + [("⌘", nil, 1), ("fn", nil, 1), ("ctrl", nil, 1), ("◀", nil, 1), ("▼", nil, 1), ("▶", nil, 1)])], 16, 6.25, knob: [15.5, 0.5])
        // of a keyboard nobody described: the keys of the Mac itself
        return [.compact: close, .auto: BoardPlan(keys: KeyMap.keys, w: KeyMap.width, h: 5.72, knob: [14, 0.36]), .tiny: tiny, .small: small, .tkl: plan(f + body + nav, 18.25, 6.25, knob: [16.75, 0.5]), .full: plan(f + body + nav + pad, 22.5, 6.25, knob: [20.5, 0.5])]
    }()
}

/// The colours of a board: the ones picked for it, else those of Tactile's own keys.
struct BoardPaint: Equatable {
    var key: Tone, mod: Tone, hot: Tone, box: Tone, letters: Bool
    init(_ l: ThingLook, _ look: KeycapLook) {
        let c = CapColours.of(look, accent: false), a = CapColours.of(look, accent: true); func own(_ h: String, _ d: Color) -> Tone { h.isEmpty ? Tone(d) : Tone(hex: h) ?? Tone(d) }
        key = own(l.main, c.top); mod = l.second.isEmpty && !l.main.isEmpty ? key.mix(Tone(0, 0, 0), 0.12) : own(l.second, c.side); hot = own(l.accent, a.top); box = l.body.isEmpty && !l.main.isEmpty ? key.mix(Tone(0, 0, 0), 0.25) : own(l.body, c.box); letters = l.letters
    }
    /// Black or white, whatever can be read on it.
    static func ink(_ t: Tone) -> Color { 0.3 * t.r + 0.59 * t.g + 0.11 * t.b > 0.55 ? Color(red: 0.13, green: 0.12, blue: 0.11) : Color(red: 0.97, green: 0.96, blue: 0.94) }
}

/// Keyboards of other makers: sculpted caps on a heavy case, low ones, flat ones on a thin sheet or round ones, with as many keys as they have.
extension MacModel {
    /// One cap. Its colour and its letter come from the picture of the whole board.
    private func cap(_ k: KeySpot, _ p: BoardPlan, _ style: ThingLook.Board, tall h: Double) -> SCNGeometry {
        let U = BoardPlan.unit, flat = style == .flat, round = style == .round, gap = flat ? 0.3 : round ? 0.22 : 0.1, w = k.w * U - gap, d = k.h * U - gap, small = min(w, d), inset = flat ? 0.05 : style == .low ? min(0.17, small * 0.1) : round ? 0.12 : min(0.27, small * 0.16), tw = w - 2 * inset, td = d - 2 * inset * 0.92
        let back = flat || round ? 0 : -inset * 0.3, bar = k.code == 49 && k.w > 3, hollow = flat ? 0 : bar ? -0.05 : min(round ? 0.14 : 0.11, small * 0.075) * (style == .low ? 0.5 : 1), C = round ? 12 : 6
        func ring(_ w: Double, _ d: Double, _ r: Double) -> [SIMD2<Double>] {
            let r = round ? min(w, d) / 2 - 0.001 : r
            var out: [SIMD2<Double>] = []; for (i, c) in [(1.0, 1.0), (-1, 1), (-1, -1), (1, -1)].enumerated() { for j in 0...C { let a = (Double(i) + Double(j) / Double(C)) * .pi / 2; out.append([c.0 * (w / 2 - r) + cos(a) * r, c.1 * (d / 2 - r) + sin(a) * r]) } }
            return out
        }
        func top(_ p: SIMD2<Double>) -> Double { if round { return h - hollow * max(1 - simd_length_squared(p) * 4 / (td * td), 0) }; let t = bar ? 2 * p.y / td : 2 * p.x / tw; return h - hollow * (1 - t * t) }
        let edge = ring(tw, td, small * 0.13), rim = ring(tw - 0.09, td - 0.09, small * 0.11), soft = flat ? 0.03 : 0.055
        var rows: [[SIMD3<Double>]] = [ring(w, d, small * 0.09).map { [$0.x, 0, $0.y] }, ring(w - inset * 0.75, d - inset * 0.7, small * 0.1).map { [$0.x, h * 0.5, $0.y + back * 0.4] }, edge.map { [$0.x, top($0) - soft, $0.y + back] }, rim.map { [$0.x, top($0) - 0.012, $0.y + back] }]
        for s in [0.88, 0.66, 0.44, 0.22, 0.01] { rows.append(rim.map { let q = $0 * s; return [q.x, top(q), q.y + back] }) }
        let S = rows[0].count, v = rows.flatMap { $0 }; var nn = [SIMD3<Double>](repeating: .zero, count: v.count), idx: [Int32] = []
        for i in 0..<(rows.count - 1) { for j in 0..<S { let a = i * S + j, b = i * S + (j + 1) % S, c = a + S, e = b + S; for t in [[a, c, b], [b, c, e]] { let q = simd_cross(v[t[1]] - v[t[0]], v[t[2]] - v[t[0]]); for n in t { nn[n] += q }; idx += t.map(Int32.init) } } }
        let uv = v.map { CGPoint(x: ((k.x + k.w / 2) * U + $0.x) / p.size.width, y: ((k.y + k.h / 2) * U + $0.z) / p.size.height) }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v.map { SCNVector3($0) }), SCNGeometrySource(normals: nn.map { SCNVector3(simd_length($0) > 0 ? simd_normalize($0) : [0, 1, 0]) }), SCNGeometrySource(textureCoordinates: uv)], elements: [SCNGeometryElement(indices: idx, primitiveType: .triangles)])
        g.materials = [paint["caps"]!]; return g
    }

    /// How a keyboard is built when nobody said: Apple's like Apple's, the others with sculpted caps.
    static func style(_ d: MacDesk) -> ThingLook.Board { let l = d.look("keyboard"); return l.board != .auto ? l.board : d.keyboard == .plain ? .mechanical : .magic }
    static func plan(_ d: MacDesk) -> BoardPlan { let l = d.look("keyboard").layout; return .of(l != .auto ? l : d.numpad ? .full : .auto) }
    /// How far a keyboard reaches to each side.
    static func reach(_ d: MacDesk) -> Double { guard d.keyboard != .none else { return 0 }; return style(d) == .magic ? d.numpad ? 28 : 14 : plan(d).size.width / 2 + 0.9 }

    func typing(_ desk: MacDesk) -> SCNNode {
        let look = desk.look("keyboard"), style = Self.style(desk), plan = Self.plan(desk)
        let W = plan.size.width, D = plan.size.height, U = BoardPlan.unit, n = SCNNode(), k = SCNNode(); n.addChildNode(k)
        let caps = solid(.white, rough: style == .round ? 0.3 : 0.52), shell = solid(.gray, rough: 0.42), plate = solid(NSColor(white: 0.05, alpha: 1), rough: 0.7), flat = style == .flat, low = style == .low
        caps.diffuse.mipFilter = .linear; caps.diffuse.maxAnisotropy = 8; paint["caps"] = caps; paint["shell"] = shell; paint["plate"] = plate; board = (look, plan)
        if look.glow { plate.emission.contents = Self.rainbow; plate.emission.intensity = 1.4 }
        // a case, on most of them with a rim higher than the plate the keys stand on
        let thick = flat ? 0.75 : low ? 0.95 : 1.5
        let foot = self.plate(W + 1.7, D + 1.7, thick, flat ? 0.6 : 1.0, shell, chamfer: 0.2); foot.position.y = CGFloat(-0.1 - thick / 2); k.addChildNode(foot)
        let floor = SCNNode(geometry: SCNPlane(width: W + 0.3, height: D + 0.3)); floor.geometry?.materials = [plate]; floor.eulerAngles.x = -.pi / 2; floor.position.y = -0.03; k.addChildNode(floor)
        if !flat {
            let p = NSBezierPath(roundedRect: NSRect(x: -W / 2 - 0.85, y: -D / 2 - 0.85, width: W + 1.7, height: D + 1.7), xRadius: 1.0, yRadius: 1.0); p.append(NSBezierPath(roundedRect: NSRect(x: -W / 2 - 0.1, y: -D / 2 - 0.1, width: W + 0.2, height: D + 0.2), xRadius: 0.35, yRadius: 0.35)); p.windingRule = .evenOdd; p.flatness = 0.01
            let rg = SCNShape(path: p, extrusionDepth: low ? 0.35 : 0.75); rg.chamferRadius = 0.14; rg.materials = [shell]; let rim = SCNNode(geometry: rg); rim.eulerAngles.x = .pi / 2; rim.position.y = low ? 0.02 : 0.2; k.addChildNode(rim)
        }
        // every row has its own height and leans towards the fingers
        let rows: [(Double, Double)] = flat ? .init(repeating: (0.24, 0), count: 6) : low ? .init(repeating: (0.5, 0), count: 6) : style == .round ? .init(repeating: (0.85, 0.03), count: 6) : [(1.02, 0.15), (1.0, 0.11), (0.9, 0.055), (0.85, 0), (0.87, -0.055), (0.88, -0.085)]
        dip = flat ? 0.12 : low ? 0.2 : 0.34; rise = flat ? 0 : 0.12
        self.caps = plan.keys.map { s in
            let r = rows[plan.row(s)], c = SCNNode(geometry: cap(s, plan, style, tall: r.0)); c.eulerAngles.x = CGFloat(r.1)
            c.position = SCNVector3((s.x + s.w / 2) * U - W / 2, rise, (s.y + s.h / 2) * U - D / 2); k.addChildNode(c); return c
        }
        // a knob in the corner that has no key
        if let at = plan.knob, look.knob, !flat {
            let hot = BoardPaint(look, ConfigStore.shared.config.keyboard.boardLook).hot, knob = SCNNode(); knob.position = SCNVector3(at.x * U - W / 2, 0.1, at.y * U - D / 2); k.addChildNode(knob)
            let b = SCNCylinder(radius: 0.62, height: 1.25); b.radialSegmentCount = 48; b.materials = [solid(NSColor(hot.color), rough: 0.45)]; let q = SCNNode(geometry: b); q.position.y = 0.62; knob.addChildNode(q)
            let grip = solid(NSColor(hot.mix(Tone(0, 0, 0), 0.25).color), rough: 0.6); for i in 0..<24 { let a = Double(i) / 24 * 2 * .pi; box(0.05, 0.95, 0.05, 0.015, grip, cos(a) * 0.625, 0.62, sin(a) * 0.625, in: knob) }
            box(0.09, 0.03, 0.42, 0.01, solid(.white, rough: 0.4), 0, 1.255, -0.32, in: knob); self.knob = knob
        }
        k.eulerAngles.x = flat || low ? 0.07 : 0.1; k.position.y = CGFloat(thick + D * (flat || low ? 0.035 : 0.05) + 0.12); MacScreen.caps(self, ConfigStore.shared.config.keyboard.boardLook); return n
    }

    /// Light from under the keys.
    private static let rainbow: CGImage? = {
        let c = CGContext(data: nil, width: 256, height: 8, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        let g = CGGradient(colorsSpace: nil, colors: [NSColor(red: 1, green: 0.25, blue: 0.1, alpha: 1), .systemPink, .systemPurple, .systemBlue, .systemTeal, .systemGreen, .systemYellow, NSColor(red: 1, green: 0.4, blue: 0.1, alpha: 1)].map { $0.usingColorSpace(.sRGB)!.cgColor } as CFArray, locations: nil)!
        c?.drawLinearGradient(g, start: .zero, end: CGPoint(x: 256, y: 0), options: []); return c?.makeImage()
    }()
}

extension MacScreen {
    /// The colours and letters of all caps, seen from above.
    static func caps(_ m: MacModel, _ look: KeycapLook) {
        guard let paint = m.paint["caps"], let b = m.board else { return }
        let p = BoardPaint(b.look, look); m.capLook = look; m.paint["shell"]?.diffuse.contents = NSColor(p.box.color)
        MainActor.assumeIsolated { let u = b.plan.w > 17 ? 84.0 : 104, r = ImageRenderer(content: Sheet(plan: b.plan, p: p, u: u).frame(width: b.plan.w * u, height: b.plan.h * u)); r.scale = 1.6; paint.diffuse.contents = r.cgImage }
    }
    private struct Sheet: View {
        let plan: BoardPlan, p: BoardPaint, u: Double
        private func quiet(_ k: KeySpot) -> Bool { k.w > 1 && k.w < 3 || k.face.count > 1 && !(k.face.first == "F" && [2, 3].contains(k.face.count) && ["5", "6", "7", "8"].contains(k.face.dropFirst())) && !["F1", "F2", "F3", "F4", "F9", "F10", "F11", "F12"].contains(k.face) || ["⌃", "⌥", "⌘", "◀", "▶", "▲", "▼"].contains(k.face) }
        var body: some View {
            ZStack(alignment: .topLeading) {
                ForEach(Array(plan.keys.enumerated()), id: \.offset) { _, k in
                    let t = [53, 36].contains(k.code) ? p.hot : quiet(k) ? p.mod : p.key, s = min(k.w, k.h) * u
                    ZStack {
                        Rectangle().fill(t.color)
                        if p.letters { if let t = k.top { VStack(spacing: -s * 0.03) { Text(t); Text(k.face) }.font(.system(size: s * 0.25, weight: .bold)) } else { Text(k.face).font(.system(size: k.face.count > 1 ? s * 0.21 : s * 0.33, weight: .bold)).lineLimit(1) } }
                    }
                    .foregroundStyle(BoardPaint.ink(t)).frame(width: k.w * u, height: k.h * u).offset(x: k.x * u, y: k.y * u)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading).background(p.mod.color)
        }
    }
}
