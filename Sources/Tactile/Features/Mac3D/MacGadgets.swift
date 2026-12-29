import AppKit
import SceneKit

/// iPads, iPhones, headphones, speakers, chargers and the rest of the family on the desk. Sizes are the makers', in cm.
extension MacModel {
    func ink(_ w: Double, _ rough: Double = 0.5) -> SCNMaterial { solid(NSColor(white: w, alpha: 1), rough: rough) }
    func lit(_ c: NSColor) -> SCNMaterial { let m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = c; return m }
    func alu(_ t: SIMD3<Double>?) -> SCNMaterial { solid(MacFinish.color(t ?? [0.80, 0.81, 0.83]), metal: 1, rough: 0.38) }
    func put(_ g: SCNGeometry, _ m: SCNMaterial, _ at: P3, in n: SCNNode) -> SCNNode { g.materials = [m]; let q = SCNNode(geometry: g); q.position = SCNVector3(at); n.addChildNode(q); return q }
    /// A rounded slab that stands up: its middle, its size, how deep it is.
    @discardableResult func up(_ w: Double, _ h: Double, _ t: Double, _ r: Double, _ m: SCNMaterial, _ at: P3, chamfer: Double, in n: SCNNode) -> SCNNode { let q = plate(w, h, t, r, m, chamfer: chamfer); q.eulerAngles.x = .pi / 2; q.position = SCNVector3(at); n.addChildNode(q); return q }
    /// Turned on a lathe: radius and height from the bottom up.
    func turned(_ p: [(r: Double, y: Double)], _ m: SCNMaterial, folds: Int = 0) -> SCNNode {
        let S = folds > 0 ? folds * 10 : 64; var v: [SCNVector3] = [], nn: [SCNVector3] = [], uv: [CGPoint] = [], idx: [Int32] = []
        for (i, q) in p.enumerated() { let a = p[max(i - 1, 0)], b = p[min(i + 1, p.count - 1)], dr = b.r - a.r, dy = b.y - a.y, l = max(hypot(dr, dy), 1e-6)
            for j in 0...S { let t = Double(j) / Double(S) * 2 * .pi, f = Double(folds) / 2, k = folds > 0 ? 0.86 + 0.14 * abs(sin(f * t)) : 1, side = folds > 0 ? -0.14 * f * cos(f * t) * (sin(f * t) < 0 ? -1 : 1) : 0; v.append(SCNVector3(cos(t) * q.r * k, q.y, sin(t) * q.r * k)); nn.append(SCNVector3(cos(t) * dy / l - sin(t) * side, -dr / l, sin(t) * dy / l + cos(t) * side)); uv.append(CGPoint(x: Double(j) / Double(S), y: q.y / max(p.last!.y, 1))) } }
        for i in 0..<(p.count - 1) { for j in 0..<S { let a = Int32(i * (S + 1) + j), b = a + 1, c = a + Int32(S + 1), d = c + 1; idx += [a, c, b, b, c, d] } }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v), SCNGeometrySource(normals: nn), SCNGeometrySource(textureCoordinates: uv)], elements: [SCNGeometryElement(indices: idx, primitiveType: .triangles)]); g.materials = [m]; return SCNNode(geometry: g)
    }
    /// A strap: a loop seen from the side, `wide` across. Drawn in y and z, turned to run around x or, lying, around y.
    private func strap(_ rz: Double, _ ry: Double, thick: Double, wide: Double, open: Double, _ m: SCNMaterial) -> SCNNode {
        let p = NSBezierPath(); let N = 60; func at(_ a: Double, _ k: Double) -> NSPoint { NSPoint(x: cos(a) * (rz + k), y: sin(a) * (ry + k)) }
        for i in 0...N { let q = at(open + (2 * .pi - 2 * open) * Double(i) / Double(N), thick); if i == 0 { p.move(to: q) } else { p.line(to: q) } }
        for i in 0...N { p.line(to: at(2 * .pi - open - (2 * .pi - 2 * open) * Double(i) / Double(N), 0)) }
        p.close(); let g = SCNShape(path: p, extrusionDepth: wide); g.chamferRadius = thick * 0.3; g.materials = [m]; let n = SCNNode(geometry: g); n.eulerAngles.y = -.pi / 2; let out = SCNNode(); out.addChildNode(n); return out
    }
    func wire(_ p: [SIMD3<Float>], _ r: Float, _ m: SCNMaterial, in n: SCNNode) { let g = Self.tube(p, radius: r); g.materials = [m]; n.addChildNode(SCNNode(geometry: g)) }
    private func arc(_ rx: Double, _ ry: Double, _ y: Double, from: Double = 0, to: Double = .pi, z: Double = 0) -> [SIMD3<Float>] { (0...40).map { i in let a = from + (to - from) * Double(i) / 40; return SIMD3(Float(cos(a) * rx), Float(y + sin(a) * ry), Float(z)) } }

    // MARK: iPad and iPhone

    /// Lies in its stand, leaning back. The picture is as large as the real one.
    private func tablet(_ W: Double, _ H: Double, _ t: Double, _ r: Double, _ tint: SIMD3<Double>, picture: SCNMaterial, _ pw: Double, _ ph: Double, white: Bool, home: Bool, tall: Bool, lens: Bool) -> SCNNode {
        let n = SCNNode(), q = SCNNode(), metal = alu(tint); n.addChildNode(q); q.eulerAngles.x = -0.26
        up(W, H, t, r, metal, [0, H / 2, -t / 2], chamfer: min(t * 0.32, 0.2), in: q)
        flat(W - 0.12, H - 0.12, white ? solid(NSColor(white: 0.93, alpha: 1), rough: 0.18) : solid(NSColor(white: 0.012, alpha: 1), rough: 0.12), [0, H / 2, 0.015], r: r - 0.06, in: q); q.childNodes.last?.renderingOrder = 0
        flat(pw, ph, picture, [0, H / 2, 0.035], r: home ? 0 : min(r * 0.55, 0.9), in: q)
        if home {
            let at: P3 = tall ? [0, (H - ph) / 4, 0.03] : [W / 2 - (W - pw) / 4, H / 2, 0.03], s = min(1.1, max((tall ? H - ph : W - pw) / 2 * 0.62, 0.6))
            flat(s, s, solid(NSColor(white: white ? 0.72 : 0.2, alpha: 1), metal: 1, rough: 0.3), at, r: s / 2, in: q); flat(s * 0.86, s * 0.86, white ? ink(0.93, 0.18) : ink(0.015, 0.15), at + [0, 0, 0.006], r: s * 0.43, in: q)
        }
        if lens { let at: P3 = home ? (tall ? [0, H - (H - ph) / 4, 0.03] : [-W / 2 + (W - pw) / 4, H / 2, 0.03]) : [0, H - 0.4, 0.03]; flat(0.26, 0.26, ink(0.06, 0.1), at, r: 0.13, in: q) }
        // a small stand of metal: a foot, a back, a lip in front
        let s = alu(nil), w = min(W * 0.42, 9)
        let foot = plate(w, 8, 0.45, 1.2, s); foot.position = SCNVector3(0, -0.9, -2.6); n.addChildNode(foot)
        let back = plate(w * 0.8, H * 0.62, 0.4, 0.8, s); back.eulerAngles.x = .pi / 2 - 0.26; back.position = SCNVector3(0, H * 0.3 - 0.4, -t - 0.32 - H * 0.075); n.addChildNode(back)
        box(w * 0.7, 0.3, t + 1.2, 0.12, s, 0, -0.2, 0.1, in: n); return n
    }

    private func ipad(_ d: MacDesk.Display, _ p: MacPad, _ picture: SCNMaterial, _ look: ThingLook) -> SCNNode {
        var p = p; if !look.main.isEmpty, let t = Tone(hex: look.main) { p.tint = [t.r, t.g, t.b] }
        let (W, H) = d.tall ? (p.h, p.w) : (p.w, p.h); return tablet(W, H, p.t, p.r, p.tint, picture: picture, d.cm.width, d.cm.height, white: p.white, home: p.home, tall: d.tall, lens: true)
    }

    private func iphone(_ g: MacGadget) -> SCNNode {
        let W = g.cm.x, H = g.cm.y, face = lit(.black); face.diffuse.contents = MacScreen.phone(old: g.home); paint[g.home ? "phone.old" : "phone"] = face
        let n = tablet(W, H, g.cm.z, g.home ? 0.9 : 1.15, g.tint ?? [0.3, 0.3, 0.32], picture: face, W - 0.55, g.home ? H - 3.3 : H - 0.55, white: false, home: g.home, tall: true, lens: false)
        if !g.home, let q = n.childNodes.first { flat(1.9, 0.55, ink(0.005, 0.2), [0, H - 0.75, 0.05], r: 0.27, in: q); q.childNodes.last?.renderingOrder = 3 }
        return n
    }

    // MARK: Things to listen with

    private func hue(_ t: SIMD3<Double>?, _ rough: Double) -> SCNMaterial? { t.map { solid(MacFinish.color($0), rough: rough) } }
    private func pods(_ s: MacGadget.Shape, _ tint: SIMD3<Double>?) -> SCNNode {
        let n = SCNNode(), apple = s != .earbuds, white = hue(tint, 0.2) ?? (apple ? solid(NSColor(white: 0.95, alpha: 1), rough: 0.14) : ink(0.05, 0.3)), pro = s == .airpodsPro || s == .earbuds, (w, h, d): (Double, Double, Double) = s == .airpods ? (4.43, 5.35, 2.13) : s == .airpods3 ? (5.44, 4.64, 2.14) : (6.06, 4.52, 2.17)
        up(w, h, d, min(w, h) * 0.46, white, [0, h / 2, 0], chamfer: d * 0.42, in: n)
        let seam = plate(w * 0.985, d * 1.004, 0.04, d * 0.49, ink(apple ? 0.6 : 0.01), chamfer: 0.005); seam.position.y = h * 0.66; if s != .airpods { n.addChildNode(seam) } else { seam.position.y = h * 0.72; seam.scale = SCNVector3(0.97, 1, 1); n.addChildNode(seam) }
        flat(0.14, 0.14, lit(NSColor(red: 0.3, green: 0.9, blue: 0.4, alpha: 1)), [0, h * 0.52, d / 2 + 0.01], r: 0.07, in: n)
        for x in [-1.0, 1] {
            let b = SCNNode(); b.position = SCNVector3(x * 1.75, 0, 3.4); b.eulerAngles = SCNVector3(-0.12, x * -0.45, x * 0.1); n.addChildNode(b); let long = s == .airpods ? 3.1 : 2.2
            let head = put(SCNSphere(radius: 0.92), white, [0, long, 0], in: b); head.scale = SCNVector3(0.95, 0.92, 0.86); (head.geometry as? SCNSphere)?.segmentCount = 48
            if apple { let stem = put(SCNCapsule(capRadius: 0.29, height: long), white, [-x * 0.36, long / 2, 0.16], in: b); stem.eulerAngles.z = x * 0.06; _ = put(SCNCylinder(radius: 0.2, height: 0.03), ink(0.5), [-x * 0.36, 0.01, 0.16], in: b) }
            let slot = put(SCNCapsule(capRadius: 0.13, height: 0.62), ink(0.03), [-x * 0.1, long + 0.38, 0.62], in: b); slot.eulerAngles = SCNVector3(-0.6, 0, x * 1.1)
            if pro { let tip = put(SCNSphere(radius: 0.6), solid(NSColor(white: apple ? 0.86 : 0.12, alpha: 1), rough: 0.55), [x * 0.85, long + 0.12, 0.3], in: b); tip.scale = SCNVector3(0.7, 0.95, 0.95) } else { let tip = put(SCNSphere(radius: 0.55), white, [x * 0.62, long + 0.1, 0.25], in: b); tip.scale = SCNVector3(1, 0.8, 0.8) }
        }
        return n
    }

    func headphones(max: Bool, _ tint: SIMD3<Double>?) -> SCNNode {
        let n = SCNNode(), shell = max ? alu(tint ?? [0.72, 0.75, 0.80]) : hue(tint, 0.45) ?? ink(0.045, 0.45), soft = ink(max ? 0.3 : 0.03, 0.9), steel = solid(NSColor(white: max ? 0.8 : 0.2, alpha: 1), metal: 1, rough: 0.2), h = max ? 9.8 : 8.6, w = max ? 8.3 : 7.6
        soft.name = max ? "knit" : "leather"
        for x in [-1.0, 1] {
            let c = SCNNode(); c.position = SCNVector3(x * 8.1, h / 2, 0); c.eulerAngles = SCNVector3(0, x * 0.16, x * 0.06); n.addChildNode(c)
            let cup = up(w, h, 2.6, max ? 3.6 : 3.75, shell, [0, 0, 0], chamfer: 0.95, in: c); cup.eulerAngles = SCNVector3(Double.pi / 2, 0, 0); let turn = SCNNode(); c.addChildNode(turn); turn.addChildNode(cup); turn.eulerAngles.y = .pi / 2
            let pillow = SCNNode(); c.addChildNode(pillow); pillow.eulerAngles.y = .pi / 2; pillow.position.x = CGFloat(-x * 2.0); up(w * 0.94, h * 0.94, 1.9, 3.3, soft, [0, 0, 0], chamfer: 0.8, in: pillow)
            if max { let crown = put(SCNCylinder(radius: 0.5, height: 0.9), steel, [x * 0.2, h / 2 + 0.1, -1.8], in: c); crown.eulerAngles.x = 0.1 }
            _ = put(SCNCylinder(radius: max ? 0.33 : 0.55, height: 3.2), max ? steel : shell, [0, h / 2 + 1.2, 0], in: c)
        }
        wire(arc(8.0, 7.6, h + 2.1), max ? 0.36 : 0.62, max ? steel : shell, in: n)
        let pad = SCNNode(); pad.scale = SCNVector3(1, 1, 3.1); n.addChildNode(pad); wire(arc(7.2, 6.9, h + 2.2, from: 0.55, to: .pi - 0.55), max ? 0.3 : 0.5, soft, in: pad); return n
    }

    private func earpods() -> SCNNode {
        let n = SCNNode(), white = solid(NSColor(white: 0.95, alpha: 1), rough: 0.2)
        for x in [-1.0, 1] { let h = put(SCNSphere(radius: 0.8), white, [x * 1.6, 0.8, 2.5], in: n); h.scale = SCNVector3(0.9, 0.9, 0.8); let s = put(SCNCapsule(capRadius: 0.24, height: 2.6), white, [x * 1.6, 0.4, 1.3], in: n); s.eulerAngles.x = .pi / 2 }
        wire((0...160).map { i in let a = Float(i) / 160 * 6 * .pi, r: Float = 3 + sin(a * 1.7) * 0.35; return SIMD3(cos(a) * r, 0.16 + Float(i) * 0.002, -2.4 + sin(a) * r * 0.75) }, 0.12, white, in: n); return n
    }

    private func speaker(_ s: MacGadget.Shape, _ tint: SIMD3<Double>?) -> SCNNode {
        let n = SCNNode()
        if s == .speaker {
            let net = hue(tint, 0.85) ?? ink(0.05, 0.85); net.name = "knit"; let b = plate(18, 6.6, 6.8, 3.2, net, chamfer: 0.9); b.position.y = 3.4; n.addChildNode(b); flat(11.5, 4.6, dots(11.5, 4.6, pitch: 0.42, hole: 0.27), [0, 3.4, 3.32], r: 0.5, in: n); return n
        }
        let mini = s == .homePodMini, R = mini ? 4.9 : 7.1, H = mini ? 8.4 : 16.8, m = hue(tint, 0.95) ?? solid(NSColor(white: 0.07, alpha: 1), rough: 0.95), flatTop = mini ? 0.60 : 0.78, flatFoot = mini ? 0.66 : 0.82
        m.name = "knit"
        // a ball cut off above and below, or a tall drum with round shoulders
        let p: [(r: Double, y: Double)] = (0...30).map { i in let t = Double(i) / 30, k = 2 * t - 1, a = k < 0 ? flatFoot : flatTop, e = mini ? 2.0 : 4.6; return (R * pow(1 - (1 - pow(a, e)) * pow(abs(k), e), 1 / e), H * t) }
        n.addChildNode(turned(p, m)); _ = put(SCNCylinder(radius: R * flatTop, height: 0.1), m, [0, H - 0.05, 0], in: n); let top = put(SCNCylinder(radius: R * flatTop * 0.94, height: 0.16), ink(0.01, 0.08), [0, H, 0], in: n); (top.geometry as? SCNCylinder)?.radialSegmentCount = 64
        let glow = lit(.black); glow.diffuse.contents = MacScreen.orb(); let q = SCNPlane(width: R * flatTop * 1.35, height: R * flatTop * 1.35); let g = put(q, glow, [0, H + 0.1, 0], in: n); g.eulerAngles.x = -.pi / 2; glow.blendMode = .add; g.renderingOrder = 3; return n
    }

    // MARK: The rest

    private func watch(_ g: MacGadget) -> SCNNode {
        let n = SCNNode(), q = SCNNode(), metal = alu(g.tint ?? [0.32, 0.32, 0.34]); q.position.y = 3.6; q.eulerAngles.x = -0.2; n.addChildNode(q)
        up(3.9, 4.6, 1.0, 1.15, metal, [0, 0, 0], chamfer: 0.28, in: q); flat(3.6, 4.3, ink(0.005, 0.08), [0, 0, 0.51], r: 1.0, in: q); let f = lit(.black); f.diffuse.contents = MacScreen.watch(); flat(3.1, 3.8, f, [0, 0, 0.53], r: 0.8, in: q); q.childNodes.last?.renderingOrder = 3
        let crown = put(SCNCylinder(radius: 0.36, height: 0.3), metal, [2.05, 0.8, 0], in: q); crown.eulerAngles.z = .pi / 2
        let band = strap(2.5, 3.0, thick: 0.24, wide: 2.5, open: 0.72, ink(0.06, 0.8)); band.position.z = -2.5; q.addChildNode(band)
        let foot = plate(6, 7, 0.5, 2.6, alu(nil)); foot.position = SCNVector3(0, 0.25, -1.6); n.addChildNode(foot); return n
    }

    private func vision() -> SCNNode {
        // a curved visor of glass, its frame, the soft shield behind and a knitted band around
        let n = SCNNode(), glass = solid(NSColor(srgbRed: 0.03, green: 0.035, blue: 0.05, alpha: 1), metal: 0.6, rough: 0.06)
        func shell(_ w: Double, _ h: Double, _ d: Double, _ m: SCNMaterial, _ z: Double, back: Bool = false) { let q = pebble(w, h, d, m, soft: 3.1, crown: 0.42); q.eulerAngles.x = back ? -.pi / 2 : .pi / 2; q.position = SCNVector3(0, 5, z); n.addChildNode(q) }
        shell(17, 9.0, 3.4, glass, 1.2); shell(17.35, 9.35, 1.7, alu(nil), 0.9); shell(17.35, 9.35, 1.5, alu(nil), 0.9, back: true); shell(15.6, 8.4, 4.6, ink(0.3, 0.95), 0, back: true)
        let nose = put(SCNSphere(radius: 1), ink(0.2, 0.95), [0, 0.7, 1.4], in: n); nose.scale = SCNVector3(2.0, 1.0, 2.0)
        let band = strap(11, 8.8, thick: 0.7, wide: 4.8, open: 0.85, ink(0.62, 0.95)); band.eulerAngles.z = .pi / 2; band.position = SCNVector3(0, 5, -7.6); let turn = SCNNode(); turn.addChildNode(band); n.addChildNode(turn); return n
    }

    private func controller(_ tint: SIMD3<Double>?) -> SCNNode {
        let n = SCNNode(), body = hue(tint, 0.4) ?? ink(0.9, 0.4), dark = ink(0.03, 0.5); let top = pebble(12.5, 7.2, 3.6, body, soft: 2.6, crown: 0.45); top.position.y = 0.9; n.addChildNode(top)
        for x in [-1.0, 1] { let g = put(SCNCapsule(capRadius: 1.75, height: 8.6), body, [x * 6.1, 1.8, 2.6], in: n); g.eulerAngles = SCNVector3(Double.pi / 2 - 0.12, x * 0.32, 0); let s = put(SCNCylinder(radius: 0.95, height: 0.5), dark, [x * 2.4, 4.6, 1.3], in: n); _ = s; _ = put(SCNCylinder(radius: 0.4, height: 1), dark, [x * 2.4, 4.3, 1.3], in: n) }
        for a in 0..<4 { let t = Double(a) * .pi / 2; _ = put(SCNCylinder(radius: 0.48, height: 0.3), dark, [4.6 + cos(t) * 1.05, 4.0, -0.9 + sin(t) * 1.05], in: n) }
        box(2.4, 0.3, 0.75, 0.1, dark, -4.6, 3.95, -0.9, in: n); box(0.75, 0.3, 2.4, 0.1, dark, -4.6, 3.95, -0.9, in: n); return n
    }

    private func flatBox(_ g: MacGadget) -> SCNNode {
        let n = SCNNode()
        switch g.shape {
        case .appleTV: let b = plate(9.3, 9.3, 3.1, 2.3, ink(0.02, 0.22), chamfer: 0.35); b.position.y = 1.55; n.addChildNode(b); flat(0.12, 0.12, lit(.white), [3, 0.7, 4.66], r: 0.06, in: n)
        case .superDrive: let b = plate(13.9, 13.9, 1.6, 1.9, alu(nil), chamfer: 0.25); b.position.y = 0.9; n.addChildNode(b); sign(slot(12.2, 0.22, 0.1), paint["port"]!, [0, 0.95, 6.96], in: n)
        case .adapter: let b = plate(5.4, 5.4, 1.0, 1.1, solid(NSColor(white: 0.95, alpha: 1), rough: 0.3), chamfer: 0.25); b.position.y = 0.55; n.addChildNode(b); sign(slot(1.4, 0.4, 0.05), paint["port"]!, [-1.2, 0.55, 2.71], in: n); sign(slot(1.2, 0.5, 0.04), paint["port"]!, [1.1, 0.55, 2.71], in: n)
        default:
            let c = g.cm, b = plate(c.x, c.z, c.y, 1.05, solid(MacFinish.color(g.tint ?? [0.95, 0.95, 0.95]), rough: 0.3), chamfer: 0.3); b.position.y = CGFloat(c.y / 2); n.addChildNode(b)
            let t = lit(.clear); t.diffuse.contents = MacScreen.watts(g.watts, dark: (g.tint?.x ?? 1) > 0.5); t.writesToDepthBuffer = false; let p = put(SCNPlane(width: c.x * 0.7, height: c.x * 0.35), t, [0, c.y + 0.02, 0], in: n); p.eulerAngles.x = -.pi / 2; p.renderingOrder = 3 }
        return n
    }

    /// Three sockets in a row, and its own cord that goes over the back edge and down to the wall.
    private func strip(in n: SCNNode) {
        let white = solid(NSColor(white: 0.9, alpha: 1), rough: 0.42), dark = solid(NSColor(white: 0.07, alpha: 1), rough: 0.6), b = plate(19, 5.4, 3.2, 1.2, white, chamfer: 0.4); Finish.plastic.put(on: white); b.position.y = 1.75; n.addChildNode(b)
        for x in [-5.2, 0, 5.2] { let r = put(SCNCylinder(radius: 1.95, height: 0.06), solid(NSColor(white: 0.8, alpha: 1), rough: 0.5), [x, 3.37, 0], in: n); _ = r; for s in [-0.65, 0.65] { box(0.28, 0.05, 0.9, 0.02, dark, x + s, 3.41, -0.25, in: n) }; let e = put(SCNCylinder(radius: 0.27, height: 0.05), dark, [x, 3.41, 0.85], in: n); _ = e }
        box(1.5, 0.35, 0.8, 0.12, lit(NSColor(srgbRed: 1, green: 0.42, blue: 0.12, alpha: 1)), 8.4, 3.35, 0, in: n)
        let p: [SIMD3<Float>] = [[-9.3, 1.4, 0], [-12, 0.7, -0.6], [-13.6, 0.34, -2.6], [-13.8, 0.3, -4.4], [-13.8, -1.6, -5.6], [-13.8, -8, -5.9], [-13.8, -40, -5.7], [-13.8, -71, -6]]
        wire(Self.smooth(p), 0.3, white, in: n)
    }
    /// A round line through points.
    static func smooth(_ p: [SIMD3<Float>], _ steps: Int = 10) -> [SIMD3<Float>] {
        var out: [SIMD3<Float>] = []
        for i in 0..<p.count - 1 { let a = p[max(i - 1, 0)], b = p[i], c = p[i + 1], d = p[min(i + 2, p.count - 1)]
            for j in 0..<steps { let t = Float(j) / Float(steps); let q1 = (c - a) * t, q2 = (a * 2 - b * 5 + c * 4 - d) * (t * t), q3 = (b * 3 - a - c * 3 + d) * (t * t * t); out.append((b * 2 + q1 + q2 + q3) * 0.5) } }
        return out + [p[p.count - 1]]
    }

    /// The same in the shape and the colour its owner gave it.
    func gadget(_ g: MacGadget, _ look: ThingLook) -> SCNNode {
        var g = g; if let s = MacGadget.Shape(rawValue: look.shape), g.shape.kin.contains(s) { g.shape = s }; if let t = Tone(hex: look.main), !look.main.isEmpty { g.tint = [t.r, t.g, t.b] }; return gadget(g)
    }
    func gadget(_ g: MacGadget) -> SCNNode {
        switch g.shape {
        case .airpods, .airpods3, .airpodsPro, .earbuds: pods(g.shape, g.tint); case .airpodsMax: headphones(max: true, g.tint); case .headphones: headphones(max: false, g.tint); case .earpods: earpods()
        case .speaker, .homePod, .homePodMini: speaker(g.shape, g.tint); case .iphone: iphone(g); case .watch: watch(g); case .vision: vision(); case .controller: controller(g.tint); case .appleTV, .superDrive, .adapter, .charger: flatBox(g) }
    }

    /// Sets them on the desk. `right` is where a row beside the Mac begins, `left` the Mac's left edge, `socket` where the charger goes in.
    func company(_ desk: MacDesk, right: Double, left: Double, row: Double, socket: P3?) {
        let lead = desk.displays.first(where: \.main)?.frame.midX ?? 0, way = right < 0 ? -1.0 : 1; var at = right, far = left - (desk.drive || desk.gadgets.contains { $0.shape == .charger } ? 17 : 5)
        for d in desk.displays { guard let p = d.pad else { continue }
            let m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = NSColor.black; faces[d.id] = m; let n = ipad(d, p, m, desk.look("screen:\(d.id)")), w = d.tall ? p.h : p.w, toRight = way < 0 ? false : d.frame.midX > lead + 40 || socket == nil
            if toRight { n.position = SCNVector3(at + w / 2, 1.15, row - 2); n.eulerAngles.y = -0.3; at += w + 4 } else { n.position = SCNVector3(min(far, at) - w / 2, 1.15, row + 5); n.eulerAngles.y = 0.34; far = min(far, at) - w - 4; if way < 0 { at = far } }
            n.name = "tablet:\(d.id)"; screens.addChildNode(n) }
        line = (right, at, way, [])
        for g in desk.gadgets { let n = gadget(g, desk.look("gadget:" + g.shape.rawValue)), name = "gadget:" + g.shape.rawValue; things[name] = g
            if g.shape == .charger {
                guard let socket else { things[name] = nil; continue }
                // at the back edge of the table, beside the monitors where there is room, else behind them
                let stands: [(x: Double, z: Double, half: Double)] = screens.childNodes.compactMap { n in guard let k = n.name, k.hasPrefix("screen:"), let d = desk.displays.first(where: { "screen:\($0.id)" == k }) else { return nil }; let p = desk.style.places[place(k, desk)]; return (p?.x ?? Double(n.position.x), p?.z ?? Double(n.position.z), d.cm.width / 2) }
                let edge = min(stands.map { $0.z - 16 }.min() ?? -54, -54), beside = (stands.filter { $0.x - $0.half < left }.map { $0.x - $0.half }.min() ?? left) - 13, sx = beside > -68 ? min(beside, left - 13) : left - 13, sz = edge + 4.5, inn = n.childNodes; let brick = SCNNode(); inn.forEach(brick.addChildNode); n.addChildNode(brick); strip(in: n)
                // it stands on its plug, the number to the front
                brick.eulerAngles.x = .pi / 2; brick.position = SCNVector3(-5.2, 3.5 + g.cm.z / 2, -g.cm.y / 2)
                add(n, name, sx, sz, 0); let a = SIMD3<Float>(-5.2, Float(3.5 + g.cm.z - 0.1), 0), b = SIMD3<Float>(Float(socket.x - sx - 0.9), Float(socket.y), Float(socket.z - sz)), low = Float(0.2)
                wire(Self.smooth([a, a + SIMD3(0.4, 0.9, 0.1), a + SIMD3(2.6, 0.9, 0.9), [a.x + 4.9, a.y - 2.6, 2.4], [a.x + 6, 2.4, 5.4], [a.x + 7.4, low, 10], [a.x + 7.4 + (b.x - a.x - 7.4) * 0.3, low, b.z * 0.62], [b.x - 8, low + 0.32, b.z - 3], [b.x - 4, low + 0.4, b.z + 0.3], b], 12), 0.17, solid(MacFinish.color(kind.whiteCable || !kind.magSafe ? [0.93, 0.93, 0.93] : kind.finish.rgb), rough: 0.6), in: n)
                box(1.7, 0.42, 1.0, 0.14, alu(kind.finish.rgb), Double(b.x) + 0.1, Double(b.y), Double(b.z), in: n); continue
            }
            let b = n.boundingBox, w = Double(b.max.x - b.min.x), lift = g.shape == .iphone ? 1.15 : 0
            add(n, name, at + way * w / 2, row, lift - 0.05); n.eulerAngles.y = CGFloat(-0.22 * way); at += way * (w + 3.2); line.all.append((name, w)) }
    }

    /// Whether something of the desk is there to see.
    func shows(_ name: String?, _ spot: MacSpot?, _ place: Place?) -> Bool {
        // the lid is looked at from behind: nothing may stand in between
        if focus == "lid", place == .desk, dock == nil, kind.laptop || kind.body == .imac { return name.map { $0 != "screens" && extent[$0] == nil } ?? true }
        let desk = among(place)
        switch name {
        case "screens": return desk
        case "drive": return desk || spot == .storage
        case "keyboard": return desk || !kind.laptop
        case let t? where t.hasPrefix("extra:"): return desk
        case let t? where things[t] != nil: return desk || things[t]!.belongs(place) || things[t]!.shape == .charger && spot == .ports
        default: return desk || !kind.laptop || place == .mouse }
    }
    /// Those that are there stand next to each other, close to the Mac.
    func seats(_ spot: MacSpot?, _ place: Place?) -> [String: Double] {
        var at = shows("screens", spot, place) ? line.padded : line.from, out: [String: Double] = [:]
        for g in line.all where shows(g.name, spot, place) { out[g.name] = at + line.way * g.w / 2; at += line.way * (g.w + 3.2) }
        return out
    }
    /// Where the first thing of a kind stands on a page.
    func seat(_ place: Place, _ ok: (MacGadget) -> Bool) -> SIMD3<Double>? {
        let s = seats(MacSpot.look(place), place); guard let g = line.all.first(where: { s[$0.name] != nil && things[$0.name].map(ok) == true }), let n = gear.childNodes.first(where: { $0.name == g.name }) else { return nil }
        return [s[g.name]!, Double(n.boundingBox.max.y) / 2, Double(n.position.z)]
    }
}

extension MacGadget.Shape {
    /// What else it could look like: what sounds can look like anything that sounds.
    var kin: [MacGadget.Shape] {
        switch self {
        case .airpods, .airpods3, .airpodsPro, .earbuds, .earpods, .headphones, .airpodsMax: [.earbuds, .headphones, .airpods, .airpods3, .airpodsPro, .airpodsMax, .earpods, .speaker]
        case .speaker, .homePod, .homePodMini: [.speaker, .homePodMini, .homePod, .headphones, .earbuds]
        default: [] }
    }
    var label: String { switch self { case .airpods: "AirPods"; case .airpods3: "AirPods 4"; case .airpodsPro: "AirPods Pro"; case .airpodsMax: "AirPods Max"; case .earpods: "EarPods"; case .homePod: "HomePod"; case .homePodMini: "HomePod mini"; default: rawValue.capitalized } }
}
