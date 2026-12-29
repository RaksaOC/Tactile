import AppKit
import SceneKit

/// What is under the keys, laid out as in teardown photos and X-rays of each MacBook: x from the middle, z from the back edge, in cm.
extension MacModel {
    private struct Kit {
        let tray, cell, wrap, board, chip, steel, bright, copper, black, rubber, hot, gold, blade: SCNMaterial
    }
    private func kit() -> Kit {
        func m(_ r: Double, _ g: Double, _ b: Double, _ metal: Double, _ rough: Double) -> SCNMaterial { solid(NSColor(srgbRed: r, green: g, blue: b, alpha: 1), metal: metal, rough: rough) }
        return Kit(tray: solid(MacFinish.color(kind.finish.rgb, 0.62), metal: 1, rough: 0.5), cell: m(0.085, 0.09, 0.1, 0.1, 0.38), wrap: m(0.15, 0.155, 0.17, 0.2, 0.45), board: m(0.045, 0.065, 0.075, 0.1, 0.5), chip: m(0.07, 0.072, 0.08, 0.4, 0.3),
                   steel: m(0.55, 0.56, 0.58, 1, 0.3), bright: m(0.86, 0.87, 0.88, 1, 0.22), copper: m(0.86, 0.47, 0.26, 1, 0.26), black: m(0.1, 0.1, 0.11, 0.55, 0.42), rubber: m(0.03, 0.03, 0.034, 0, 0.85),
                   hot: solid(.black, glow: NSColor(red: 1, green: 0.35, blue: 0.12, alpha: 1)), gold: m(0.83, 0.66, 0.32, 1, 0.3), blade: m(0.34, 0.35, 0.37, 0.8, 0.4))
    }

    /// A flat piece cut out of a sheet, lying down. The path is x and z.
    private func sheet(_ p: NSBezierPath, _ h: Double, _ m: SCNMaterial, y: Double, bevel: Double = 0.03, in n: SCNNode) {
        p.flatness = 0.02; p.windingRule = .evenOdd
        let g = SCNShape(path: p, extrusionDepth: h); g.chamferRadius = bevel; g.materials = [m]
        let s = SCNNode(geometry: g); s.eulerAngles.x = .pi / 2; s.position.y = CGFloat(y); n.addChildNode(s)
    }
    private func rect(_ x: Double, _ z: Double, _ w: Double, _ d: Double, _ r: Double = 0.2) -> NSBezierPath { NSBezierPath(roundedRect: NSRect(x: x - w / 2, y: z - d / 2, width: w, height: d), xRadius: r, yRadius: r) }
    private func disc(_ x: Double, _ z: Double, _ r: Double) -> NSBezierPath { NSBezierPath(ovalIn: NSRect(x: x - r, y: z - r, width: r * 2, height: r * 2)) }
    private func screw(_ x: Double, _ z: Double, _ y: Double, _ k: Kit, _ r: Double = 0.13, in n: SCNNode) {
        let g = SCNCylinder(radius: r, height: 0.05); g.radialSegmentCount = 18; g.materials = [k.bright]; let s = SCNNode(geometry: g); s.position = SCNVector3(x, y, z); n.addChildNode(s)
        box(r * 1.1, 0.012, 0.035, 0, k.rubber, x, y + 0.026, z, in: n); box(0.035, 0.012, r * 1.1, 0, k.rubber, x, y + 0.026, z, in: n)
    }

    /// A blower: a round shell with an opening for the air, thin bent blades and a shiny hub.
    private func fan(_ x: Double, _ z: Double, _ r: Double, _ y: Double, out: Double, _ k: Kit, in n: SCNNode) {
        let shell = NSBezierPath(); shell.append(disc(x, z, r)); let lid = NSBezierPath(); lid.appendArc(withCenter: NSPoint(x: x, y: z), radius: r, startAngle: 0, endAngle: 180, clockwise: false)
        lid.line(to: NSPoint(x: x - r, y: z - out)); lid.line(to: NSPoint(x: x + r, y: z - out)); lid.close()
        sheet(lid, 0.06, k.black, y: y - 0.2, in: n) // its floor
        let top = NSBezierPath(); top.append(lid); top.append(disc(x, z, r * 0.7)); sheet(top, 0.07, k.black, y: y + 0.2, in: n)
        let rim = SCNTorus(ringRadius: r * 0.71, pipeRadius: 0.045); rim.ringSegmentCount = 80; rim.materials = [k.steel]; let e = SCNNode(geometry: rim); e.position = SCNVector3(x, y + 0.23, z); n.addChildNode(e)
        let wheel = SCNNode(), many = 43, blades = NSBezierPath()
        for i in 0..<many { // bent backwards, all cut from one piece
            let a = Double(i) / Double(many) * 2 * .pi; func at(_ q: Double, _ w: Double) -> NSPoint { let b = a + w + pow((q - 0.26) / 0.42, 1.5) * 0.55; return NSPoint(x: cos(b) * r * q, y: sin(b) * r * q) }
            let side = stride(from: 0.26, through: 0.7, by: 0.092); for (j, q) in side.enumerated() { j == 0 ? blades.move(to: at(q, 0)) : blades.line(to: at(q, 0)) }; for q in side.reversed() { blades.line(to: at(q, 0.045)) }; blades.close()
        }
        sheet(blades, 0.26, k.blade, y: 0, bevel: 0, in: wheel)
        let hub = SCNCylinder(radius: r * 0.27, height: 0.34); hub.radialSegmentCount = 48; hub.materials = [k.bright]; wheel.addChildNode(SCNNode(geometry: hub)); box(r * 0.3, 0.01, 0.05, 0, k.steel, 0, 0.175, 0, in: wheel)
        wheel.position = SCNVector3(x, y, z); n.addChildNode(wheel); fans.append(wheel)
    }

    /// Small parts over a board, always the same ones, away from what is bigger.
    private func parts(_ x: ClosedRange<Double>, _ z: ClosedRange<Double>, _ y: Double, _ many: Int, _ k: Kit, avoid: [(Double, Double, Double)], in n: SCNNode) {
        var seed: UInt64 = 7; func next() -> Double { seed = seed &* 6364136223846793005 &+ 1442695040888963407; return Double(seed >> 33) / Double(1 << 31) }
        let all = SCNNode(), kinds = [k.chip, k.chip, k.steel, k.wrap, k.gold, k.chip, k.steel]
        for _ in 0..<many {
            let a = x.lowerBound + next() * (x.upperBound - x.lowerBound), b = z.lowerBound + next() * (z.upperBound - z.lowerBound), big = next(), w = big > 0.93 ? 0.95 : big > 0.7 ? 0.42 : 0.16, d = big > 0.93 ? 0.75 : big > 0.7 ? 0.34 : 0.09, i = Int(next() * 6.99), t = next() > 0.5
            if avoid.contains(where: { hypot($0.0 - a, $0.1 - b) < $0.2 + w * 0.6 }) { continue }
            box(t ? w : d, big > 0.7 ? 0.09 : 0.05, t ? d : w, 0.012, kinds[i], a, y + 0.03, b, in: all)
        }
        n.addChildNode(all.flattenedClone())
    }

    /// A battery cell in its wrap, with the lighter seam around it.
    private func cell(_ x: Double, _ z: Double, _ w: Double, _ d: Double, _ h: Double, _ y: Double, _ k: Kit, text: Bool = false, in n: SCNNode) {
        box(w, h, d, min(0.16, h * 0.45), k.cell, x, y + h / 2, z, in: n); box(w - 0.5, 0.012, d - 0.5, 0.004, k.wrap, x, y + h, z, in: n)
        if text { for i in 0..<5 { box([1.9, 2.4, 1.6, 2.2, 1.1][i] * 0.8, 0.006, 0.05, 0, k.steel, x - w * 0.12, y + h + 0.009, z + 0.5 + Double(i) * 0.24, in: n) }; box(0.4, 0.006, 0.4, 0, k.steel, x + w * 0.3, y + h + 0.009, z - d * 0.32, in: n) }
    }

    /// The four coils that make the trackpad click, on their steel plate.
    private func clicker(_ z: Double, _ y: Double, _ k: Kit, in n: SCNNode) {
        box(5.6, 0.08, 1.2, 0.03, k.steel, 0, y, z, in: n)
        for i in 0..<4 { let x = -1.62 + Double(i) * 1.08; box(0.94, 0.13, 0.72, 0.05, k.copper, x, y + 0.07, z, in: n); box(0.42, 0.14, 0.24, 0.03, k.rubber, x, y + 0.075, z, in: n) }
        for x in [-2.6, 2.6] { screw(x, z, y + 0.06, k, in: n) }
    }

    func laptopInsides() {
        inside.opacity = 0
        let k = kit(), W = size["W"]!, D = size["D"]!, T = size["T"]!, n = SCNNode(); n.position.z = CGFloat(-D / 2); inside.addChildNode(n)
        let sx = W / 31.26, sz = D / 22.12, h = min(T - 0.42, 0.5), y = 0.14
        sheet(rect(0, D / 2, W - 0.3, D - 0.3, 0.9), 0.05, k.tray, y: 0.09, in: n) // the case itself
        // its walls, with the corners round
        let R = 1.0, o = NSBezierPath(); o.append(rect(0, D / 2, W, D, R)); o.append(rect(0, D / 2, W - 0.5, D - 0.5, R - 0.25)); sheet(o, T - 0.12, paint["alu"]!, y: T / 2 + 0.02, bevel: 0.06, in: n)
        for x in [-1.0, 1] { box(2.6, 0.34, 0.75, 0.1, k.steel, x * (W / 2 - 2.6), y + 0.2, 0.85, in: n); box(1.1, 0.2, 0.5, 0.05, k.black, x * (W / 2 - 4.7), y + 0.14, 0.8, in: n) } // hinges
        for x in stride(from: -W / 2 + 7, through: W / 2 - 7, by: 5.2) { box(4.2, 0.12, 0.34, 0.04, k.bright, x, y + 0.12, 0.7, in: n); screw(x - 1.6, 0.7, y + 0.2, k, 0.09, in: n); screw(x + 1.6, 0.7, y + 0.2, k, 0.09, in: n) } // the antenna's bar
        if kind.pro { proInsides(n, k, W, D, sx, sz, y, h) } else { airInsides(n, k, W, D, sx, sz, y, h) }
        for x in [-1.0, 1] { for z in [0.12, 0.5, 0.88] { screw(x * (W / 2 - 0.85), D * z, 0.16, k, in: n) } }
    }

    /// Two fans, one long bent heat pipe, six cells and big speakers.
    private func proInsides(_ n: SCNNode, _ k: Kit, _ W: Double, _ D: Double, _ sx: Double, _ sz: Double, _ y: Double, _ h: Double) {
        let fx = 9.8 * sx, fz = 7.1 * sz, fr = 3.4 * min(sx, sz), edge = W / 2 - 1.35, low = 13.1 * sz
        // the board goes around the fans
        let b = NSBezierPath(); b.append(rect(0, (low + 1.4) / 2, edge * 2, low - 1.4, 0.3)); for s in [-1.0, 1] { b.append(disc(s * fx, fz, fr + 0.16)); b.append(rect(s * fx, 2.7 * sz, fr * 1.9, 2.4 * sz, 0.2)) }
        sheet(b, 0.09, k.board, y: y + 0.05, in: n)
        let chipZ = 9.3 * sz
        parts(-edge + 0.4...edge - 0.4, 2...low - 0.3, y + 0.1, 520, k, avoid: [(-fx, fz, fr), (fx, fz, fr), (-fx, 2.7 * sz, 3.4), (fx, 2.7 * sz, 3.4), (0, chipZ, 2.5), (0, chipZ - 2.4, 1.9)], in: n)
        // shields and the memory beside the chip
        for s in [-1.0, 1] { box(1.7, 0.16, 3.1, 0.05, k.black, s * 4.35 * sx, y + 0.18, chipZ - 0.2, in: n); box(1.5, 0.14, 1.1, 0.04, k.steel, s * 5.6 * sx, y + 0.17, low - 1.1, in: n); box(2.3, 0.13, 1.5, 0.04, k.black, s * (edge - 2.1), y + 0.16, low - 1.4, in: n) }
        // the plate over the chip, on four springs
        box(5.1, 0.12, 4.3, 0.06, k.steel, 0, y + 0.17, chipZ, in: n); box(2.9, 0.14, 5.4 * sz, 0.05, k.black, 0, y + 0.28, chipZ - 0.2, in: n)
        for x in [-2.1, 2.1] { for z in [-1.7, 1.7] { screw(x, chipZ + z, y + 0.26, k, 0.17, in: n) } }
        box(2.4, 0.02, 0.09, 0, k.hot, 0, y + 0.36, chipZ + 2.1 * sz, in: n)
        // the heat pipe: out along the back, down to the chip, and up again
        let x0 = Float(fx + fr * 0.95), z0 = Float(3.3 * sz), z1 = Float(chipZ - 0.9), a = Float(5.6 * sx), c = Float(1.5)
        let half: [SIMD3<Float>] = (0...8).map { SIMD3(x0 + (a - x0) * Float($0) / 8, 0, z0) } + (1...22).map { i in let t = Float(i) / 22, e = t * t * (3 - 2 * t); return SIMD3(a + (c - a) * t, 0, z0 + (z1 - z0) * e) } + (1...4).map { SIMD3(c * (1 - Float($0) / 4), 0, z1) }
        let pipe = Self.tube(half + half.dropLast().reversed().map { SIMD3(-$0.x, 0, $0.z) }, radius: 0.52, sides: 20); pipe.materials = [solid(NSColor(srgbRed: 0.3, green: 0.235, blue: 0.2, alpha: 1), metal: 1, rough: 0.34)]
        let p = SCNNode(geometry: pipe); p.scale.y = 0.3; p.position.y = CGFloat(y + h * 0.92); n.addChildNode(p)
        for s in [-1.0, 1] {
            fan(s * fx, fz, fr, y + 0.24, out: 4.3 * sz, k, in: n)
            // the fins the fan blows through
            let fins = SCNNode(); for i in 0..<46 { box(0.045, 0.34, 1.15 * sz, 0, k.steel, s * fx - fr + 0.15 + Double(i) * (fr * 2 - 0.3) / 45, 0, 0, in: fins) }
            let f = fins.flattenedClone(); f.position = SCNVector3(0, y + 0.2, 1.95 * sz); n.addChildNode(f)
        }
        battery(n, k, W, D, sx, sz, y, h, from: low + 0.25)
        // speakers along both sides, with their long soft woofers
        for s in [-1.0, 1] {
            let x = s * (W / 2 - 1.55); box(1.75, h, D - low - 1.1, 0.14, k.black, x, y + h / 2, (D + low) / 2 - 0.2, in: n)
            let w = SCNCapsule(capRadius: 0.55, height: 3.1 * sz); w.materials = [k.rubber]; let q = SCNNode(geometry: w); q.eulerAngles.x = .pi / 2; q.scale.z = 0.3; q.position = SCNVector3(x, y + h, D - 3.4 * sz); n.addChildNode(q)
            let u = SCNTube(innerRadius: 0.52, outerRadius: 0.66, height: 0.05); u.materials = [k.steel]; let t = SCNNode(geometry: u); t.scale.z = 2.5; t.position = SCNVector3(x, y + h + 0.01, D - 3.4 * sz); n.addChildNode(t)
        }
        sockets(n, k, W, D, y)
        box(1.3, 0.03, 4.6 * sz, 0.01, k.rubber, 0, y + h + 0.03, low + 1.2, in: n); box(1.5, 0.08, 0.5, 0.03, k.steel, 0, y + h + 0.03, low - 0.7, in: n) // the trackpad's ribbon
        clicker(D - 1.5, y + 0.12, k, in: n)
    }

    /// Two cells on each side and two behind the trackpad.
    private func battery(_ n: SCNNode, _ k: Kit, _ W: Double, _ D: Double, _ sx: Double, _ sz: Double, _ y: Double, _ h: Double, from: Double) {
        let deep = D - from - 0.9, half = deep / 2 - 0.1, w = 5.9 * sx
        for s in [-1.0, 1] { for i in 0..<2 { cell(s * 9.95 * sx, from + half / 2 + Double(i) * (half + 0.2), w, half, h, y, k, in: n) }; cell(s * 3.15 * sx, from + deep * 0.38, 5.9 * sx, deep * 0.72, h * 0.8, y, k, text: true, in: n) }
        for x in [-6.6, 0, 6.6] { box(0.16, 0.16, deep, 0.03, k.steel, x * sx, y + 0.1, from + deep / 2, in: n) }
    }

    /// No fan: a narrow board under a shield, and cells everywhere else.
    private func airInsides(_ n: SCNNode, _ k: Kit, _ W: Double, _ D: Double, _ sx: Double, _ sz: Double, _ y: Double, _ h: Double) {
        let neo = kind.body == .neo13, w = neo ? W * 0.73 : W - 4.6, z0 = neo ? 2.3 : 1.5, z1 = neo ? 5.1 : 6.6 * sz, mid = (z0 + z1) / 2
        let board = rect(0, mid, w, z1 - z0, 0.25); if !neo { board.append(rect(w * 0.18, z1 + 0.1, 4, 0.9, 0.1)) }
        sheet(board, 0.09, k.board, y: y + 0.05, in: n)
        let cx = -w * 0.2
        parts(-w / 2 + 0.2...w / 2 - 0.2, z0 + 0.2...z1 - 0.2, y + 0.1, 330, k, avoid: [(cx, mid, 1.9)], in: n)
        // the chip with its memory, in a steel frame, and the shield that spreads the heat
        box(3.4, 0.06, min(2.9, z1 - z0 - 0.3), 0.02, k.steel, cx, y + 0.13, mid, in: n); box(2.8, 0.12, min(2.3, z1 - z0 - 0.7), 0.03, k.chip, cx, y + 0.19, mid, in: n); box(1.5, 0.02, 1.4, 0.01, k.bright, cx - 0.3, y + 0.26, mid, in: n); box(1.5, 0.012, 0.07, 0, k.hot, cx - 0.3, y + 0.275, mid + 0.55, in: n)
        let sw = w * (neo ? 0.56 : 0.5); sheet(rect(w / 2 - sw / 2 - 0.2, mid, sw, z1 - z0 - 0.35, 0.2), 0.05, k.black, y: y + 0.27, in: n)
        for i in 0..<5 { screw(w / 2 - 0.9 - Double(i) * (sw - 1.4) / 4, mid + (i % 2 == 0 ? 0.9 : -0.9) * min(sz, 1) * (neo ? 0.8 : 1), y + 0.31, k, in: n) }
        if kind.body == .bar13 {
            fan(9.6, 4.7, 2.5, y + 0.24, out: 3.2, k, in: n)
            let pipe = Self.tube((0...24).map { i in let t = Float(i) / 24; return SIMD3(Float(cx) + t * 11.4, 0, Float(mid) - 0.5 - sin(t * .pi) * 0.9) }, radius: 0.42, sides: 18); pipe.materials = [k.black]; let p = SCNNode(geometry: pipe); p.scale.y = 0.3; p.position.y = CGFloat(y + 0.38); n.addChildNode(p)
        }
        let a = z1 + (neo ? 0.7 : 0.9)
        if neo {
            // one battery in a steel tray, held by screws, and square speakers in the corners
            let deep = 6.9; box(W - 1.6, 0.1, deep + 0.3, 0.03, k.steel, 0, y + 0.03, a + deep / 2, in: n)
            for s in [-1.0, 1] { cell(s * (W - 2.4) / 4, a + deep / 2, (W - 2.6) / 2, deep, h, y + 0.05, k, text: s < 0, in: n); for z in [0.25, 0.75] { box(0.35, 0.3, 0.9, 0.1, k.rubber, s * (W / 2 - 0.95), y + 0.2, a + deep * z, in: n) } }
            let b = a + deep + 0.4, d = D - b - 0.8
            for s in [-1.0, 1] { box(6.2, h, d, 0.25, k.black, s * (W / 2 - 4), y + h / 2, b + d / 2, in: n); for x in [-2.5, 2.5] { for z in [0.5, d - 0.5] { screw(s * (W / 2 - 4) + x, b + z, y + h + 0.02, k, in: n) } }
                box(4.4, 0.08, 1.7, 0.04, k.tray, s * 3.4, y + 0.3, b + d / 2, in: n); screw(s * 1.9, b + d / 2 - 0.5, y + 0.36, k, 0.2, in: n); screw(s * 1.9, b + d / 2 + 0.5, y + 0.36, k, 0.2, in: n) }
            box(1.0, 0.1, 1.0, 0.04, k.steel, 0, y + 0.3, b + d / 2, in: n)
        } else {
            // two wide cells across the middle, and two in each corner beside the trackpad
            let mid2 = 5.3 * sz, b = a + mid2 + 0.3, d = D - b - 0.8, big = W > 32
            for s in [-1.0, 1] {
                cell(s * (W - 1.6) / 4 + s * 0.25, a + mid2 / 2, (W - 3) / 2, mid2, h, y, k, text: s > 0, in: n)
                let cw = (W - 13.6) / 2 - 0.9
                if big { for i in 0..<2 { cell(s * (W / 2 - 0.9 - cw / 2), b + d / 4 + Double(i) * d / 2, cw, d / 2 - 0.15, h, y, k, in: n) } } else { cell(s * (W / 2 - 0.9 - cw / 2), b + d / 2, cw, d, h, y, k, in: n) }
                box(6.4 * sx, 0.3, 0.62, 0.12, k.black, s * W * 0.27, y + 0.2, 1.28 - 0.18, in: n) // speakers at the hinge
            }
            box(0.9, 0.12, mid2, 0.04, k.board, 0, y + 0.1, a + mid2 / 2, in: n); box(2.2, 0.1, 1.4, 0.03, k.board, 0, y + 0.1, b + 0.8, in: n)
            for i in 0..<6 { box(0.3, 0.08, 0.3, 0.02, i % 2 == 0 ? k.gold : k.chip, -0.75 + Double(i % 3) * 0.7, y + 0.18, b + 0.5 + Double(i / 3) * 0.6, in: n) }
            box(8.6, 0.06, 1.7, 0.02, k.steel, 0, y + 0.06, D - 3.5 * sz, in: n); clicker(D - 3.5 * sz, y + 0.12, k, in: n)
            box(0.8, 0.02, 3.4, 0.01, k.rubber, 0.2, y + h + 0.02, a - 0.4, in: n)
        }
        sockets(n, k, W, D, y)
    }

    /// The steel boxes behind the ports.
    private func sockets(_ n: SCNNode, _ k: Kit, _ W: Double, _ D: Double, _ y: Double) {
        let left: [Double], right: [Double]
        switch kind.body {
        case .pro14, .oled14: left = [2.73, 4.56, 6.03, 7.3]; right = [2.74, 4.58, 7]
        case .pro16, .oled16: left = [3.56, 5.42, 6.9, 8.18]; right = [3.59, 5.45, 7.9]
        case .air13, .air15: left = [2.33, 4.16, 5.63]; right = [2.32]
        case .neo13: left = [2.6, 4.1, 18.6]; right = []
        default: left = [3.1, 4.6]; right = [3.1]
        }
        for (s, l) in [(-1.0, left), (1, right)] { for (i, z) in l.enumerated() { let big = kind.magSafe && s < 0 && i == 0 || s > 0 && l.count > 1 && i != 1; box(1.15, 0.36, big ? 1.7 : 0.98, 0.06, k.bright, s * (W / 2 - 0.92), y + 0.24, z, in: n); box(0.4, 0.05, big ? 1.2 : 0.6, 0.02, k.gold, s * (W / 2 - 1.65), y + 0.14, z, in: n) } }
    }

    /// The inside of a desktop Mac: a stack of board, cooler and fan, w by d, h high.
    func stack(_ n: SCNNode, w: Double, d: Double, h: Double, copper: Bool) {
        let k = kit(); let b = rect(0, 0, w, d, 1.6); sheet(b, 0.12, k.board, y: 0.5, in: n)
        parts(-w / 2 + 0.6...w / 2 - 0.6, -d / 2 + 0.6...d / 2 - 0.6, 0.56, 360, k, avoid: [(0, 0, min(w, d) * 0.3)], in: n)
        let r = min(w, d) * 0.36, fins = SCNNode(), many = Int(r * 9); for i in 0..<many { let x = -r + Double(i) * 2 * r / Double(many - 1); box(0.05, h * 0.4, 2 * (r * r - x * x + 0.3).squareRoot(), 0, copper ? k.copper : k.steel, x, 0, 0, in: fins) }
        let f = fins.flattenedClone(); f.position.y = CGFloat(0.7 + h * 0.2); n.addChildNode(f)
        fan(0, 0, r * 1.12, 0.95 + h * 0.4, out: r * 1.12, k, in: n)
        box(w * 0.7, 0.03, 0.09, 0, k.hot, 0, 0.6, d / 2 - 0.5, in: n)
    }
    /// The narrow board in the chin of an iMac, with a fan at each end. It stands upright.
    func chin(_ n: SCNNode, w: Double, h: Double) {
        let k = kit(); sheet(rect(0, 0, w * 0.5, h * 0.74, 0.2), 0.08, k.board, y: 0, in: n)
        parts(-w * 0.24...w * 0.24, -h * 0.33...h * 0.33, 0.05, 260, k, avoid: [(0, 0, 1.4)], in: n)
        box(2.6, 0.12, 2.4, 0.04, k.chip, 0, 0.12, 0, in: n); box(1.6, 0.02, 1.6, 0.01, k.bright, 0, 0.19, 0, in: n)
        for s in [-1.0, 1] { fan(s * w * 0.35, 0.2, h * 0.36, 0.12, out: h * 0.36, k, in: n); box(w * 0.055, 0.4, h * 0.66, 0.1, k.black, s * w * 0.465, 0.1, 0, in: n) }
        let pipe = Self.tube((0...30).map { i in let t = Float(i) / 15 - 1; return SIMD3(t * Float(w * 0.33), 0, -Float(h) * 0.24) }, radius: 0.34, sides: 16); pipe.materials = [k.copper]; let p = SCNNode(geometry: pipe); p.scale.y = 0.35; p.position.y = 0.28; n.addChildNode(p)
    }
}
