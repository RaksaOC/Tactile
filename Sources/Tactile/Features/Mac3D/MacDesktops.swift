import AppKit
import SceneKit

/// Mac mini, Mac Studio, iMac and Mac Pro with what belongs to them, and the things that stand around a MacBook. Sizes are Apple's, in cm.
extension MacModel {
    typealias P3 = SIMD3<Double>

    // MARK: Shapes

    func plate(_ w: Double, _ d: Double, _ h: Double, _ r: Double, _ m: SCNMaterial, chamfer: Double = 0.12) -> SCNNode {
        let p = NSBezierPath(roundedRect: NSRect(x: -w / 2, y: -d / 2, width: w, height: d), xRadius: r, yRadius: r); p.flatness = 0.01
        let g = SCNShape(path: p, extrusionDepth: h); g.chamferRadius = chamfer; g.materials = [m]
        let n = SCNNode(geometry: g); n.eulerAngles.x = .pi / 2; let out = SCNNode(); out.addChildNode(n); return out
    }
    /// A flat sign on a front, x and y in its plane.
    func sign(_ p: NSBezierPath, _ m: SCNMaterial, _ at: P3, back: Bool = false, in n: SCNNode) {
        p.flatness = 0.01; let g = SCNShape(path: p, extrusionDepth: 0.012); g.materials = [m]
        let s = SCNNode(geometry: g); s.position = SCNVector3(at); if back { s.eulerAngles.y = .pi }; n.addChildNode(s)
    }
    func oval(_ w: Double, _ h: Double) -> NSBezierPath { let r = min(w, h) / 2; return NSBezierPath(roundedRect: NSRect(x: -w / 2, y: -h / 2, width: w, height: h), xRadius: r, yRadius: r) }
    func slot(_ w: Double, _ h: Double, _ r: Double = 0.06) -> NSBezierPath { NSBezierPath(roundedRect: NSRect(x: -w / 2, y: -h / 2, width: w, height: h), xRadius: r, yRadius: r) }
    private func hdmi() -> NSBezierPath { let q = NSBezierPath(); q.move(to: NSPoint(x: -0.72, y: 0.23)); for (x, y) in [(0.72, 0.23), (0.72, -0.05), (0.52, -0.23), (-0.52, -0.23), (-0.72, -0.05)] { q.line(to: NSPoint(x: x, y: y)) }; q.close(); return q }

    private enum Hole { case usbc, usbcFlat, usba, ethernet, hdmi, jack, power, trefoil, sd, light, button }
    private func hole(_ h: Hole, _ at: P3, back: Bool = false, in n: SCNNode) {
        let port = paint["port"]!, rim = paint["cut"]!, steel = paint["hinge"]!; var q = at; let step = back ? -0.012 : 0.012
        func put(_ p: NSBezierPath, _ m: SCNMaterial) { sign(p, m, q, back: back, in: n); q.z += step }
        switch h {
        case .usbc: put(oval(0.33, 0.92), rim); put(oval(0.27, 0.86), port); put(oval(0.07, 0.58), steel)
        case .usbcFlat: put(oval(0.92, 0.33), rim); put(oval(0.86, 0.27), port); put(oval(0.58, 0.07), steel)
        case .usba: put(slot(0.62, 1.42), rim); put(slot(0.52, 1.32, 0.03), port); put(slot(0.16, 1.1, 0.02), steel)
        case .ethernet: put(slot(1.5, 1.28), rim); put(slot(1.36, 1.14, 0.04), port); put(slot(0.8, 0.12, 0.02), paint["mirror"]!)
        case .hdmi: put(hdmi(), port); put(slot(1.0, 0.08, 0.03), steel)
        case .jack: put(oval(0.44, 0.44), rim); put(oval(0.35, 0.35), port)
        case .power: put(oval(1.9, 1.1), port); for x in [-0.42, 0.42] { let k = q; q.x += x; put(oval(0.16, 0.34), steel); q = k }
        case .trefoil: for a in [90.0, 210, 330] { let k = q; q.x += cos(a * .pi / 180) * 0.5; q.y += sin(a * .pi / 180) * 0.5; put(oval(1.25, 1.25), port); q = k }
        case .sd: put(slot(2.6, 0.26, 0.05), port)
        case .light: let g = SCNMaterial(); g.lightingModel = .constant; g.diffuse.contents = NSColor.white; put(oval(0.13, 0.13), g)
        case .button: put(oval(0.95, 0.95), rim); put(oval(0.86, 0.86), paint["alu"]!)
        }
    }

    /// Holes in rows, painted: for vents.
    func dots(_ w: Double, _ h: Double, pitch: Double, hole: Double) -> SCNMaterial {
        let px = 26.0 / pitch, W = Int(w * px), H = Int(h * px), m = SCNMaterial(); m.lightingModel = .constant; m.writesToDepthBuffer = false
        guard let c = CGContext(data: nil, width: min(W, 4096), height: min(H, 4096), bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return m }
        c.setFillColor(CGColor(gray: 0.03, alpha: 1)); let r = hole * px / 2, p = pitch * px
        var row = 0; var y = p / 2; while y < Double(H) { var x = p / 2 + (row % 2 == 0 ? 0 : p / 2); while x + r < Double(W) { c.fillEllipse(in: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2)); x += p }; y += p * 0.87; row += 1 }
        m.diffuse.contents = c.makeImage(); m.diffuse.mipFilter = .linear; m.diffuse.maxAnisotropy = 8; m.isDoubleSided = true; return m
    }
    func flat(_ w: Double, _ h: Double, _ m: SCNMaterial, _ at: P3, back: Bool = false, r: Double = 0, in n: SCNNode) { let g = SCNPlane(width: w, height: h); g.cornerRadius = r; g.materials = [m]; let s = SCNNode(geometry: g); s.position = SCNVector3(at); if back { s.eulerAngles.y = .pi }; s.renderingOrder = 2; n.addChildNode(s) }

    // MARK: Screens

    /// A monitor. Its zero is the middle of the lower edge of its picture; `floor` is how far down the desk is.
    private func monitor(_ d: MacDesk.Display, _ picture: SCNMaterial, floor: Double, _ look: ThingLook) -> SCNNode {
        let n = SCNNode(), w = d.cm.width, h = d.cm.height, stand = look.stand == .auto ? d.apple ? .block : .foot : look.stand, apple = d.apple && look.curve < 0.02, edge = look.frame > 0 ? look.frame : apple ? 1.0 : 0.65, chin = look.frame > 0 ? look.frame : apple ? 1.0 : d.tall ? 0.65 : 1.3
        let shell = own(look.main, rough: 0.4) ?? (d.apple ? solid(MacFinish.color(MacFinish.silver.rgb), metal: 1, rough: 0.36) : solid(NSColor(white: 0.055, alpha: 1), metal: 0.2, rough: 0.5)), black = own(look.second, rough: 0.35) ?? paint["glass"]!
        let W = w + edge * 2, H = h + edge + chin, mid = (h + edge - chin) / 2
        func slab(_ a: Double, _ b: Double, _ t: Double, _ r: Double, _ m: SCNMaterial, y: Double, z: Double) { let q = plate(a, b, t, r, m, chamfer: min(t * 0.3, 0.25)); q.eulerAngles.x = .pi / 2; q.position = SCNVector3(0, y, z); n.addChildNode(q) }
        if look.curve > 0.02 {
            // bent around whoever sits in front of it
            let R = 330 - 245 * min(look.curve, 1); n.addChildNode(bent(W, H, 1.6, R, y: mid, z: -0.02, front: black, rest: shell)); n.addChildNode(bent(w, h, 0, R, y: h / 2, z: 0.05, front: picture, rest: nil)); slab(min(W * 0.4, 34), H * 0.5, 2.6, 1.6, shell, y: mid, z: -2.6)
        } else {
            slab(W, H, apple ? 1.8 : 1.3, apple ? 1.1 : 0.5, shell, y: mid, z: apple ? -0.95 : -0.7)
            if !apple { slab(W * 0.72, H * 0.6, 2.4, 1.6, shell, y: mid, z: -2.2) }
            flat(W - 0.12, H - 0.12, black, [0, mid, 0.0], r: apple ? 1.0 : 0.45, in: n); flat(w, h, picture, [0, h / 2, 0.04], in: n)
            if let g = n.childNodes.last { g.renderingOrder = 0 }
        }
        if look.bar {
            // a lamp on the upper edge that shines on the desk
            let l = min(w * 0.7, 45), b = SCNCylinder(radius: 1.0, height: l); b.materials = [solid(NSColor(white: 0.05, alpha: 1), rough: 0.5)]; let q = SCNNode(geometry: b); q.eulerAngles.z = .pi / 2; q.position = SCNVector3(0, h + edge + 0.9, 1.4); n.addChildNode(q)
            let g = SCNMaterial(); g.lightingModel = .constant; g.diffuse.contents = NSColor(red: 1, green: 0.88, blue: 0.68, alpha: 1); box(l - 2, 0.12, 0.7, 0.05, g, 0, h + edge - 0.08, 1.7, in: n); box(5, 2.2, 2.4, 0.5, b.materials[0], 0, h + edge + 0.7, -0.6, in: n)
        }
        // the stand
        let up = floor + mid
        switch stand {
        case .block: box(14, up, 0.9, 0.3, shell, 0, mid - up / 2 - 0.4, -4.2, in: n); box(14, 0.8, 4, 0.3, shell, 0, mid, -2.6, in: n); let f = plate(20, 17, 0.6, 1.2, shell); f.position = SCNVector3(0, -floor + 0.3, 1); n.addChildNode(f)
        case .legs:
            box(4.4, up - 4, 1.8, 0.5, shell, 0, mid - up / 2 + 2, -4.0, in: n)
            for s in [-1.0, 1] { let r = min(w * 0.36, 24), l = SCNNode(); box(r * 1.08, 1.1, 2.4, 0.5, shell, r / 2, 0, 0, in: l); l.position = SCNVector3(0, -floor + 2.2, -4); l.eulerAngles = SCNVector3(0, s > 0 ? -0.62 : .pi + 0.62, -0.06); n.addChildNode(l) }
        case .arm:
            // a pole clamped to the back of the desk, and an arm with two joints
            let dark = own(look.main, rough: 0.4) ?? solid(NSColor(white: 0.08, alpha: 1), metal: 0.4, rough: 0.4), pole = SCNCylinder(radius: 1.6, height: up + 4); pole.materials = [dark]; let p = SCNNode(geometry: pole); p.position = SCNVector3(11, mid - up / 2 + 2, -15); n.addChildNode(p)
            let base = plate(10, 8, 1.2, 1.2, dark); base.position = SCNVector3(11, -floor + 0.5, -14); n.addChildNode(base)
            func reach(_ a: P3, _ b: P3) { let d = b - a, l = simd_length(d), c = SCNNode(); box(2.6, 2.6, l, 1.2, dark, 0, 0, l / 2, in: c); c.position = SCNVector3(a); c.look(at: SCNVector3(b), up: SCNVector3(0, 1, 0), localFront: SCNVector3(0, 0, 1)); n.addChildNode(c) }
            reach([11, mid, -15], [-5, mid + 0.8, -11]); reach([-5, mid + 0.8, -11], [0, mid, -3])
        default: box(4.4, up, 1.8, 0.5, shell, 0, mid - up / 2, -4.0, in: n); let f = plate(min(max(w * 0.42, 22), 30), 19, 0.8, 4, shell); f.position = SCNVector3(0, -floor + 0.4, -1); n.addChildNode(f)
        }
        return n
    }
    /// A colour somebody picked.
    func own(_ hex: String, metal: Double = 0, rough: Double = 0.45) -> SCNMaterial? { hex.isEmpty ? nil : Tone(hex: hex).map { solid(NSColor($0.color), metal: metal, rough: rough) } }
    /// A slab that is part of a drum: its front looks to the middle. Without a thickness only the front.
    func bent(_ w: Double, _ h: Double, _ t: Double, _ R: Double, y: Double, z: Double, front: SCNMaterial, rest: SCNMaterial?) -> SCNNode {
        let S = 48; var v: [SCNVector3] = [], nn: [SCNVector3] = [], uv: [CGPoint] = [], a: [Int32] = [], b: [Int32] = []
        func at(_ u: Double, _ up: Double, _ deep: Double) -> P3 { let g = (u - 0.5) * w / R; return [sin(g) * (R + deep), y + (up - 0.5) * h, z + R - cos(g) * (R + deep)] }
        func out(_ u: Double) -> P3 { let g = (u - 0.5) * w / R; return [-sin(g), 0, cos(g)] }
        func strip(_ p: (Double) -> (P3, P3), _ n: (Double) -> P3, _ to: inout [Int32]) { let o = Int32(v.count); for i in 0...S { let u = Double(i) / Double(S), q = p(u), m = SCNVector3(n(u)); v += [SCNVector3(q.0), SCNVector3(q.1)]; nn += [m, m]; uv += [CGPoint(x: u, y: 1), CGPoint(x: u, y: 0)]; if i < S { let k = o + Int32(i) * 2; to += [k, k + 2, k + 1, k + 1, k + 2, k + 3] } } }
        strip({ (at($0, 0, 0), at($0, 1, 0)) }, out, &a)
        if t > 0 {
            strip({ (at($0, 1, t), at($0, 0, t)) }, { -out($0) }, &b); strip({ (at($0, 1, 0), at($0, 1, t)) }, { _ in [0, 1, 0] }, &b); strip({ (at($0, 0, t), at($0, 0, 0)) }, { _ in [0, -1, 0] }, &b)
            for u in [0.0, 1] { let o = Int32(v.count), s = u == 0 ? -1.0 : 1, m = SCNVector3(s, 0, 0); v += [at(u, 0, 0), at(u, 1, 0), at(u, 0, t), at(u, 1, t)].map { SCNVector3($0) }; nn += [m, m, m, m]; uv += .init(repeating: .zero, count: 4); b += u == 0 ? [o, o + 1, o + 2, o + 1, o + 3, o + 2] : [o, o + 2, o + 1, o + 1, o + 2, o + 3] }
        }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v), SCNGeometrySource(normals: nn), SCNGeometrySource(textureCoordinates: uv)], elements: [SCNGeometryElement(indices: a, primitiveType: .triangles)] + (t > 0 ? [SCNGeometryElement(indices: b, primitiveType: .triangles)] : []))
        g.materials = [front] + (rest.map { [$0] } ?? []); return SCNNode(geometry: g)
    }
    private func picture() -> SCNMaterial { let m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = NSColor.black; return m }

    /// The other screens, where they stand in System Settings. `main` is where the leading one is.
    private func others(_ desk: MacDesk, main: P3, own: Bool) {
        // an iPad stands on the desk by itself
        let all = desk.displays.filter { $0.pad == nil }, at = MacDesk.places(all), lead = desk.shut ? all.first(where: \.main) ?? all.first : nil
        for d in all where !(own && d.main) {
            guard let q = at[d.id] else { continue }
            // with the lid closed the first monitor is the one that shows things
            let y = max(main.y + q.y, 3), m = d.id == lead?.id ? paint["screen"]! : picture(); faces[d.id] = m
            let n = monitor(d, m, floor: y, desk.look("screen:\(d.id)")); n.name = "screen:\(d.id)"; n.position = SCNVector3(main.x + q.x, y, main.z + abs(q.turn) * d.cm.width * 0.17); n.eulerAngles.y = CGFloat(q.turn * 0.36); screens.addChildNode(n)
            if d.id == lead?.id { dock = ([main.x + q.x, y, main.z], d.cm); perch = (n, SCNVector3(0, d.cm.height + 0.02, 0.09)) }
        }
    }

    // MARK: Keyboard and pointers

    /// The body of a keyboard; the keys lie on it.
    private func keyboard(_ keys: SCNNode, plain: Bool, _ metal: SCNMaterial, pad: Bool = false) -> SCNNode {
        let n = SCNNode(), deep = size["deep"] ?? 11.48, k = SCNNode(); k.addChildNode(keys); n.addChildNode(k)
        if pad, let one = keys.childNodes.first(where: { ($0.childNodes.first?.scale.x ?? 0) > 1.5 && ($0.childNodes.first?.scale.x ?? 9) < 1.8 && ($0.childNodes.first?.scale.z ?? 0) > 1.3 }), let cap = one.childNodes.first {
            // the arrows' neighbours and the numbers
            let rows = Array(Set(keys.childNodes.filter { ($0.childNodes.first?.scale.z ?? 0) > 1.3 }.map { (Double($0.position.z) * 4).rounded() / 4 })).sorted().filter { $0 > Double(keys.childNodes.map(\.position.z).min() ?? 0) + 1 }
            for x in 0..<7 { for z in rows.suffix(5) { let c = cap.clone(); c.scale = one.childNodes.first!.scale; c.position = SCNVector3(15.4 + Double(x) * 1.9 + (x > 2 ? 0.5 : 0), Double(one.position.y + cap.position.y), z); keys.addChildNode(c) } }
        }
        let wide = pad ? 41.9 : 27.9
        let body = plate(wide, deep + 0.55, plain ? 1.7 : 0.45, plain ? 0.7 : 1.05, plain ? solid(NSColor(white: 0.07, alpha: 1), rough: 0.6) : metal, chamfer: 0.12); body.position.y = plain ? -0.95 : -0.3; body.position.x = CGFloat(wide - 27.9) / 2; k.addChildNode(body)
        k.eulerAngles.x = 0.055; k.position.y = plain ? 1.95 : 0.95
        if !plain { let foot = SCNCylinder(radius: 0.42, height: 26); foot.materials = [metal]; let f = SCNNode(geometry: foot); f.eulerAngles.z = .pi / 2; f.position = SCNVector3(0, 0.42, -deep / 2 + 0.4); n.addChildNode(f) }
        return n
    }
    /// Smooth like a pebble: rings of a soft rectangle, narrower towards the top.
    func pebble(_ w: Double, _ d: Double, _ h: Double, _ m: SCNMaterial, soft: Double = 2.7, crown: Double = 0.55, back: Double = 0) -> SCNNode {
        var v: [SCNVector3] = [], idx: [Int32] = []; let R = 22, S = 72
        for i in 0...R { let t = Double(i) / Double(R) * .pi / 2, k = pow(cos(t), crown), y = h * sin(t)
            for j in 0..<S { let a = Double(j) / Double(S) * 2 * .pi, c = cos(a), s = sin(a), x = copysign(pow(abs(c), 2 / soft), c) * w / 2 * k, z = copysign(pow(abs(s), 2 / soft), s) * d / 2 * k; v.append(SCNVector3(x, y * (1 + back * z / d), z)) } }
        for i in 0..<R { for j in 0..<S { let a = Int32(i * S + j), b = Int32(i * S + (j + 1) % S), k = Int32(S); idx += [a, a + k, b, b, a + k, b + k] } }
        var nn = [SIMD3<Float>](repeating: .zero, count: v.count); for t in stride(from: 0, to: idx.count, by: 3) { let (a, b, c) = (Int(idx[t]), Int(idx[t + 1]), Int(idx[t + 2])), q = simd_cross(SIMD3<Float>(v[b]) - SIMD3<Float>(v[a]), SIMD3<Float>(v[c]) - SIMD3<Float>(v[a])); nn[a] += q; nn[b] += q; nn[c] += q }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v), SCNGeometrySource(normals: nn.map { SCNVector3(simd_length($0) > 0 ? simd_normalize($0) : SIMD3(0, 1, 0)) })], elements: [SCNGeometryElement(indices: idx, primitiveType: .triangles)]); g.materials = [m]
        return SCNNode(geometry: g)
    }
    private func mouse(_ p: MacDesk.Pointer, _ metal: SCNMaterial, _ look: ThingLook = ThingLook()) -> SCNNode {
        let n = SCNNode(), style = look.mouse != .auto ? look.mouse : p == .plain ? .office : .magic, mine = own(look.main, rough: 0.42), hot = own(look.accent, rough: 0.35) ?? solid(NSColor(srgbRed: 1, green: 0.42, blue: 0.17, alpha: 1), rough: 0.35)
        func wheel(_ y: Double, _ z: Double, _ w: Double = 0.75, _ m: SCNMaterial) { let c = SCNCylinder(radius: 1.0, height: w); c.materials = [m]; let q = SCNNode(geometry: c); q.eulerAngles.z = .pi / 2; q.position = SCNVector3(0, y, z); n.addChildNode(q) }
        let gray = solid(NSColor(white: 0.24, alpha: 1), rough: 0.6), glow = SCNMaterial(); glow.lightingModel = .constant; glow.diffuse.contents = hot.diffuse.contents
        switch style {
        case .gaming:
            // low and light, dark sides, a line of light around its tail
            let dark = solid(NSColor(white: 0.05, alpha: 1), rough: 0.7); n.addChildNode(pebble(6.2, 12.3, 2.2, dark, soft: 2.9, crown: 0.2, back: 0.2)); let g = pebble(6.28, 12.1, 1.0, glow, soft: 2.9, crown: 0.1); g.position.y = 0.95; n.addChildNode(g)
            let top = pebble(6.3, 12.4, 2.5, mine ?? solid(NSColor(white: 0.12, alpha: 1), rough: 0.4), soft: 2.7, crown: 0.38, back: 0.4); top.position.y = 1.25; n.addChildNode(top)
            box(0.06, 0.06, 2.6, 0.01, paint["port"]!, 0, 3.70, -2.0, in: n).eulerAngles.x = -0.2; wheel(2.95, -3.4, 0.7, glow); for z in [-1.2, 1.0] { box(0.3, 0.55, 1.9, 0.12, dark, -3.05, 2.0, z, in: n) }; return n
        case .vertical:
            // a shark's fin: the hand lies on its side
            let b = pebble(7.2, 11.8, 6.6, mine ?? solid(NSColor(white: 0.09, alpha: 1), rough: 0.6), soft: 2.3, crown: 0.62, back: 0.1); b.eulerAngles.z = -0.5; b.position = SCNVector3(-0.4, 0.3, 0); let foot = pebble(8.4, 12, 1.5, solid(NSColor(white: 0.05, alpha: 1), rough: 0.7), soft: 2.6, crown: 0.25); n.addChildNode(foot); n.addChildNode(b)
            let w = SCNCylinder(radius: 0.9, height: 0.7); w.materials = [hot]; let q = SCNNode(geometry: w); q.position = SCNVector3(2.5, 4.6, -3); q.eulerAngles.z = .pi / 2 - 0.9; n.addChildNode(q); return n
        case .trackball:
            n.addChildNode(pebble(9.4, 13, 4.0, mine ?? solid(NSColor(white: 0.1, alpha: 1), rough: 0.55), soft: 2.5, crown: 0.42, back: 0.3)); let b = SCNSphere(radius: 2.1); b.segmentCount = 48; hot.clearCoat.contents = 1; b.materials = [hot]; let q = SCNNode(geometry: b); q.position = SCNVector3(-2.6, 3.0, -1.6); n.addChildNode(q)
            wheel(3.0, -4.3, 0.7, gray); return n
        default: break
        }
        if style == .office {
            let dark = mine ?? solid(NSColor(white: 0.075, alpha: 1), rough: 0.55), b = pebble(6.3, 11.6, 3.9, dark, soft: 2.35, crown: 0.42, back: 0.35); n.addChildNode(b)
            box(0.05, 0.05, 2.2, 0.01, paint["port"]!, 0, 3.64, -2.0, in: n).eulerAngles.x = -0.2
            let w = SCNCylinder(radius: 1.0, height: 0.75); w.materials = [solid(NSColor(white: 0.24, alpha: 1), rough: 0.6)]; let q = SCNNode(geometry: w); q.eulerAngles.z = .pi / 2; q.position = SCNVector3(0, 2.75, -3); n.addChildNode(q)
        } else {
            let foot = pebble(5.4, 11, 0.9, metal, soft: 3.2, crown: 0.12); n.addChildNode(foot)
            let top = pebble(5.71, 11.35, 1.5, mine ?? solid(NSColor(white: 0.93, alpha: 1), rough: 0.12), soft: 3, crown: 0.3); top.position.y = 0.62; n.addChildNode(top)
        }
        return n
    }
    private func trackpad(_ metal: SCNMaterial, _ look: ThingLook = ThingLook()) -> SCNNode {
        let n = SCNNode(), k = SCNNode(); n.addChildNode(k); k.eulerAngles.x = 0.045; k.position.y = 0.62
        k.addChildNode(plate(16, 11.49, 0.5, 1.0, metal)); let pad = plate(15.8, 11.3, 0.05, 0.95, own(look.main, rough: 0.35) ?? solid(NSColor(white: 0.92, alpha: 1), rough: 0.35), chamfer: 0.01); pad.position.y = 0.27; k.addChildNode(pad); return n
    }
    func add(_ n: SCNNode, _ name: String, _ x: Double, _ z: Double, _ y: Double = -0.1) { n.name = name; n.position = SCNVector3(x, y, z); gear.addChildNode(n) }

    /// What is around a MacBook: screens behind it, a mouse beside it, a keyboard in front, a drive on its cable.
    func around(_ desk: MacDesk, keys: SCNNode) {
        let W = size["W"]!, D = size["D"]!, metal = solid(MacFinish.color(MacFinish.silver.rgb), metal: 1, rough: 0.36)
        screens.opacity = 0; screens.isHidden = true
        others(desk, main: [0, 13.5, -D / 2 - 24], own: false)
        let look = desk.look("keyboard"), hand = max(W / 2 + 8, Self.reach(desk) + 6.5)
        if desk.mouse != .none { add(mouse(desk.mouse, metal, desk.look("mouse")), "mouse", hand, 3) }
        if desk.trackpad { add(trackpad(metal, desk.look("trackpad")), "trackpad", desk.mouse == .none ? hand + 5 : hand + 15, 3) }
        if desk.keyboard != .none, Self.style(desk) != .magic { let n = typing(desk); add(n, "keyboard", 0, D / 2 + 5.2 + (board?.plan.size.height ?? 11) / 2) } else if desk.keyboard != .none {
            let white = true, cap = own(look.main, rough: 0.6) ?? solid(NSColor(white: 0.92, alpha: 1), rough: 0.6), all = SCNNode(), ink = look.main.isEmpty ? 0.3 : (Tone(hex: look.main).map { 0.3 * $0.r + 0.59 * $0.g + 0.11 * $0.b } ?? 1) > 0.55 ? 0.25 : 1
            let signs = paint["legends"]!.copy() as! SCNMaterial; signs.multiply.contents = NSColor(white: ink, alpha: 1)
            for k in self.keys { let c = k.clone(); if let b = c.childNodes.first, let g = b.geometry?.copy() as? SCNGeometry { g.materials = [cap]; b.geometry = g }
                if white, let s = c.childNodes.last, let g = s.geometry?.copy() as? SCNGeometry { g.materials = [signs]; s.geometry = g; s.isHidden = !look.letters }
                c.position.z -= CGFloat(size["wellZ"] ?? 0); c.position.y = CGFloat(-(size["T"] ?? 0)); all.addChildNode(c) }
            let few = Self.fused(all.childNodes); all.childNodes.forEach { $0.removeFromParentNode() }; few.forEach(all.addChildNode)
            add(keyboard(all, plain: !white, own(look.body, metal: 1, rough: 0.36) ?? metal, pad: look.layout == .auto ? desk.numpad : look.layout == .full), "keyboard", 0, D / 2 + 10)
        }
        if desk.drive { drive(at: [-W / 2 - 13, 0, 1], to: [-W / 2, plugY, (size["PORT"] ?? 2.7) + (kind.magSafe ? 1.84 : 1.5) - D / 2]) }
        company(desk, right: W / 2 + 4, left: -W / 2, row: -9, socket: [-W / 2, plugY, (size["PORT"] ?? 2.7) - D / 2])
        for c in gear.childNodes { c.opacity = 0; c.isHidden = true }
    }
    func drive(at p: P3, to q: P3, behind: Bool = false) {
        let n = SCNNode(), body = plate(5.7, 9.4, 0.85, 1.1, solid(NSColor(srgbRed: 0.16, green: 0.2, blue: 0.27, alpha: 1), metal: 0.8, rough: 0.4)); body.position = SCNVector3(p.x, 0.45, p.z); n.addChildNode(body)
        let l = SCNMaterial(); l.lightingModel = .constant; l.diffuse.contents = NSColor(red: 1, green: 0.5, blue: 0.2, alpha: 1); box(0.3, 0.02, 0.12, 0.01, l, p.x + 1.9, 0.885, p.z + 3.9, in: n)
        let a = SIMD3<Float>(Float(p.x), 0.45, Float(p.z - 4.7)), b = SIMD3<Float>(Float(q.x - (behind ? 0 : 0.9)), Float(q.y), Float(q.z - (behind ? 0.9 : 0))), c1 = a + SIMD3(0, 0, behind ? -10 : -5), c2 = b + (behind ? SIMD3(0, -1, -9) : SIMD3(-6, 0, 0))
        let path = (0...32).map { i -> SIMD3<Float> in let t = Float(i) / 32, u = 1 - t; return u * u * u * a + 3 * u * u * t * c1 + 3 * u * t * t * c2 + t * t * t * b }
        let g = Self.tube(path, radius: 0.15); g.materials = [solid(NSColor(white: 0.12, alpha: 1), rough: 0.7)]; n.addChildNode(SCNNode(geometry: g)); box(behind ? 0.5 : 1.7, behind ? 1.05 : 0.42, behind ? 1.7 : 1.05, 0.15, solid(NSColor(white: 0.12, alpha: 1), rough: 0.5), q.x - (behind ? 0 : 0.75), q.y, q.z - (behind ? 0.75 : 0), in: n)
        n.name = "drive"; gear.addChildNode(n)
    }

    // MARK: Desktop Macs

    func desktop(_ keys: SCNNode, _ desk: MacDesk) {
        var desk = desk; if !desk.displays.contains(where: { $0.pad == nil }), kind.body != .imac { desk.displays.insert(MacDesk.sample.displays[0], at: 0) }
        let lead = desk.displays.first { $0.main && $0.pad == nil } ?? desk.displays.first { $0.pad == nil }, alu = paint["alu"]!, trim = kind.body == .imac ? solid(MacFinish.color(kind.finish.pale), metal: 1, rough: 0.36) : solid(MacFinish.color(MacFinish.silver.rgb), metal: 1, rough: 0.36)
        // keys and pointer first: white ones, unless they are somebody else's
        if desk.keyboard == .none { desk.keyboard = .magic }; let look = desk.look("keyboard"), plain = Self.style(desk) != .magic; if !plain { let t = Tone(hex: look.main); paint["key"]!.diffuse.contents = t.map { NSColor($0.color) } ?? NSColor(white: 0.93, alpha: 1); paint["legends"]!.multiply.contents = NSColor(white: (t.map { 0.3 * $0.r + 0.59 * $0.g + 0.11 * $0.b } ?? 1) > 0.55 ? 0.32 : 1, alpha: 1) }
        let front = kind.body == .imac ? 17.0 : 15; let board = plain ? typing(desk) : keyboard(keys, plain: false, own(look.body, metal: 1, rough: 0.36) ?? trim, pad: look.layout == .auto ? desk.numpad : look.layout == .full); board.position = SCNVector3(0, -0.1, front); root.addChildNode(board); movable["keyboard"] = board; spots[.keyboard] = [0, 1, front]
        let pointer = max(21, Self.reach(desk) + 7); if desk.mouse != .none || !desk.trackpad { add(mouse(desk.mouse == .none ? .magic : desk.mouse, trim, desk.look("mouse")), "mouse", pointer, front) }
        if desk.trackpad { add(trackpad(trim, desk.look("trackpad")), "trackpad", desk.mouse == .none ? pointer + 3 : -max(24, Self.reach(desk) + 9.5), front) }
        spots[.trackpad] = [pointer, 1.5, front]
        shadows = [(0, front, 28, 12), (pointer, front, 6, 11)]
        if kind.body == .imac { imac(trim) } else {
            let l = lead!, stand = max(12, (43 - l.cm.height) * 0.9), z = -12.0
            lid.position = SCNVector3(0, stand, z); lid.addChildNode(monitor(l, paint["screen"]!, floor: stand, desk.look("screen:\(l.id)"))); screenSize = l.cm; size["LH"] = l.cm.height + 1; size["CHIN"] = 0; size["W"] = l.cm.width
            shadows.append((0, z + 2, 26, 20)); machine(alu, l)
            others(desk, main: [0, stand, z], own: true)
        }
        if kind.body == .imac, !desk.displays.isEmpty {
            // the iMac's own screen leads; the rest stand beside it
            let own = MacDesk.Display(id: 0, name: "iMac", frame: NSScreen.main?.frame ?? .zero, cm: CGSize(width: 54.7, height: 34), main: true); var all = desk.displays; for i in all.indices { all[i].main = false }
            others(MacDesk(displays: [own] + all), main: [0, 12, Double(lid.position.z)], own: true)
        }
        let side = max(Double(screenSize.width) / 2 + 4, 32)
        company(desk, right: kind.body == .tower ? -side : side, left: kind.body == .tower ? -side : -side, row: 1, socket: nil)
        screens.opacity = 0; screens.isHidden = true
        growingNotch(top: (size["CHIN"] ?? 0) + screenSize.height)
        if let m = spots[.whole], let h = spots[.inside], desk.drive {
            // into a free socket at the back
            let to: P3 = switch kind.body { case .mini: [m.x - 3.9, 2.85, m.z - h.z]; case .bigMini: [m.x - 3.2, 1.95, m.z - h.z]; case .studio: [m.x - 3.5, 2.4, m.z - h.z]; case .imac: [22.1, 12.9, -10.2]; default: [m.x - 7, 5, m.z - h.z] }
            drive(at: kind.body == .imac ? [38, 0, -12] : [m.x + (kind.body == .tower ? 1 : -1) * (h.x + 8), 0, m.z + 2], to: to, behind: true)
        }
    }

    /// A Mac mini, Mac Studio or Mac Pro beside the monitor.
    private func machine(_ alu: SCNMaterial, _ l: MacDesk.Display) {
        let (w, d, h, r): (Double, Double, Double, Double) = switch kind.body { case .mini: (12.7, 12.7, 5, 3.1); case .bigMini: (19.7, 19.7, 3.58, 3.4); case .studio: (19.7, 19.7, 9.5, 3.4); default: (21.8, 45, 47, 1.8) }
        let tower = kind.body == .tower, foot = tower ? 3.0 : kind.body == .mini ? 0.9 : 0.5, x = tower ? l.cm.width / 2 + 19 : -min(l.cm.width / 2 - 6, 21), z = tower ? -14.0 : -3.5, F = d / 2, B = -d / 2
        let shell = SCNNode(); deck.position = SCNVector3(x, 0, z); deck.addChildNode(shell); home = [x, 0, z]
        base.position = SCNVector3(x, 0, z); inside.position = SCNVector3(x, 0, z); shadows.append((x, z, w, d))
        let body = plate(w, d, h - foot, r, alu, chamfer: tower ? 0.3 : 0.22); body.position.y = CGFloat(foot + (h - foot) / 2 - 0.1); shell.addChildNode(body)
        let f = kind.body == .mini ? pebble(w * 0.9, d * 0.9, foot, paint["feet"]!, soft: 4, crown: 0.05) : tower ? SCNNode() : plate(w * 0.84, d * 0.84, foot, r * 0.8, paint["feet"]!); f.position.y = CGFloat(kind.body == .mini ? -0.1 : foot / 2 - 0.1); base.addChildNode(f)
        let y = foot + (h - foot) / 2, e = 0.01
        switch kind.body {
        case .mini:
            hole(.usbc, [-3.7, y, F + e], in: shell); hole(.usbc, [-2.2, y, F + e], in: shell); hole(.light, [2.4, y, F + e], in: shell); hole(.jack, [3.6, y, F + e], in: shell)
            for (i, k) in [(-3.3, Hole.power), (-0.9, .ethernet), (1.1, .hdmi), (2.5, .usbc), (3.2, .usbc), (3.9, .usbc)] { hole(k, [-i, y, B - e], back: true, in: shell) }
        case .bigMini:
            hole(.light, [6.6, y, F + e], in: shell)
            for (i, k) in [(-7, Hole.power), (-4.3, .ethernet), (-2.6, .usbc), (-1.6, .usbc), (0.2, .hdmi), (2.0, .usba), (3.2, .usba), (4.6, .jack)] { hole(k, [-i, y, B - e], back: true, in: shell) }
        case .studio:
            let low = 2.6; hole(.usbc, [-6.2, low, F + e], in: shell); hole(.usbc, [-4.7, low, F + e], in: shell); hole(.sd, [-1.8, low, F + e], in: shell); hole(.light, [7.3, low, F + e], in: shell)
            flat(15.6, 4.3, dots(15.6, 4.3, pitch: 0.36, hole: 0.25), [0, 6.4, B - 0.02], back: true, in: shell)
            for (i, k) in [(-6.6, Hole.usbc), (-5.6, .usbc), (-4.6, .usbc), (-3.6, .usbc), (-2.0, .ethernet), (0.4, .trefoil), (2.5, .usba), (3.5, .usba), (5.2, .hdmi), (6.7, .jack), (7.8, .button)] { hole(k, [-i, 2.4, B - e], back: true, in: shell) }
        default:
            // the front and the back are a lattice of round hollows, and two steel hoops go over the top
            let m = dots(19.6, 41.5, pitch: 2.35, hole: 1.95); flat(19.6, 41.5, m, [0, y, F + 0.02], in: shell); flat(19.6, 41.5, m, [0, y, B - 0.02], back: true, in: shell)
            for s in [-1.0, 1] { let z0 = Float(s * (F - 2.4)); var p: [SIMD3<Float>] = [SIMD3(-9.9, -0.1, z0)]; p += (0...10).map { i in let a = Float(i) / 10 * .pi / 2; return SIMD3(-9.9 + 3 * (1 - cos(a)), 50 + 3 * sin(a), z0) }; p += p.reversed().map { SIMD3(-$0.x, $0.y, $0.z) }
                let g = Self.tube(p, radius: 0.85, sides: 20); g.materials = [paint["mirror"]!]; let n = SCNNode(geometry: g); base.addChildNode(n) }
        }
        if tower { inside.eulerAngles.z = -.pi / 2; let n = SCNNode(); n.eulerAngles.y = .pi / 2; n.position = SCNVector3(-24, 0, 0); inside.addChildNode(n); stack(n, w: 38, d: 38, h: 8, copper: false); for (i, q) in fans.enumerated() where i == 0 { q.name = "big" } }
        else { stack(inside, w: w - 1.2, d: d - 1.2, h: h - foot - 0.8, copper: kind.body == .studio) }
        inside.opacity = 0; away = tower ? [16, 0, 0] : [0, h * 0.6 + 7, 0]
        spots[.whole] = [x, h / 2, z]; spots[.inside] = [w / 2, h, d / 2]
        let (px, py): (Double, Double) = switch kind.body { case .mini: (3.3, y); case .bigMini: (7, y); case .studio: (-0.4, 2.4); default: (6, 5) }
        cable(SCNVector3(x + px, py, z + B)); turnPlug()
        rings([x - w / 2 - 0.5, x + w / 2 + 0.5], h * 0.5, z + F - 2)
        // from the Mac to its monitor
        let a = SIMD3<Float>(Float(x - 2), Float(min(y, 3)), Float(z + B)), b = SIMD3<Float>(0, 9, -17), c = SIMD3<Float>(Float(x), 0.4, Float(z + B - 7))
        let g = Self.tube((0...30).map { i in let t = Float(i) / 30, u = 1 - t; return u * u * a + 2 * u * t * c + t * t * b }, radius: 0.24); g.materials = [solid(NSColor(white: 0.1, alpha: 1), rough: 0.7)]; root.addChildNode(SCNNode(geometry: g))
    }

    /// The 24-inch iMac: a slab as thin as a finger on a slim stand, paler in front.
    private func imac(_ trim: SCNMaterial) {
        let w = 54.7, h = 37.6, up = 8.5, z = -9.0, chinH = 5.75, silver = kind.finish == .silver
        lid.position = SCNVector3(0, up, z); screenSize = CGSize(width: 52.2, height: 29.35); size["W"] = w; size["LH"] = h; size["CHIN"] = chinH + 1.25
        func slab(_ a: Double, _ b: Double, _ t: Double, _ r: Double, _ m: SCNMaterial, _ y: Double, _ z: Double, in n: SCNNode, _ c: Double = 0.15) { let q = plate(a, b, t, r, m, chamfer: c); q.eulerAngles.x = .pi / 2; q.position = SCNVector3(0, y, z); n.addChildNode(q) }
        slab(w, h, 1.1, 1.3, paint["alu"]!, h / 2, -0.6, in: lid)
        let white = solid(silver ? NSColor(white: 0.9, alpha: 1) : NSColor(white: 0.95, alpha: 1), rough: 0.1), face = solid(MacFinish.color(kind.finish.pale), metal: 0.25, rough: 0.22)
        flat(w - 0.14, h - 0.14, white, [0, h / 2, 0], r: 1.2, in: lid)
        flat(52.2, 29.35, paint["screen"]!, [0, chinH + 1.25 + 29.35 / 2, 0.04], in: lid); lid.childNodes.last?.renderingOrder = 0
        flat(0.32, 0.32, paint["lens"]!, [0, h - 0.62, 0.05], r: 0.16, in: lid)
        // the chin comes off to look inside
        deck.position = SCNVector3(0, up, z); home = [0, up, z]; away = [0, 0, 7]; flat(w - 0.14, chinH, face, [0, chinH / 2 + 0.07, 0.05], in: deck)
        inside.position = SCNVector3(0, up + chinH / 2, z + 0.1); let n = SCNNode(); n.eulerAngles.x = .pi / 2; n.position.z = 0; inside.addChildNode(n); chin(n, w: w - 2, h: chinH - 0.4); inside.opacity = 0
        // stand and foot, with the hole for the cable
        let up2 = 24.0; let s = plate(13, up2, 0.5, 0.6, trim); s.eulerAngles.x = .pi / 2 + 0.16; s.position = SCNVector3(0, up2 / 2 + 0.2, z - 4.4); base.addChildNode(s)
        let foot = plate(13, 14.7, 0.5, 0.8, trim); foot.position = SCNVector3(0, 0.15, z + 1.2); base.addChildNode(foot)
        sign(oval(3.4, 3.4), paint["port"]!, [0, -0.27, -1.4], in: s); s.childNodes.last?.eulerAngles.x = -.pi / 2
        for (i, k) in [Hole.usbc, .usbc, .usbc, .usbc].enumerated() { hole(k, [17 + Double(i) * 1.7, 4.4, -1.17], back: true, in: lid) }
        hole(.jack, [-w / 2 + 0.6, 3, 0.06], in: SCNNode())
        shadows.append((0, z + 1.2, 13, 15)); spots[.whole] = [0, 20, z]; spots[.inside] = [w / 2, h, 8]
        cable(SCNVector3(0, 13.35, z - 4.95)); turnPlug(); rings([-w / 2 + 7, w / 2 - 7], up, z + 1)
    }
    /// The power cord goes in from behind.
    private func turnPlug() { let n = SCNNode(); for c in plug.childNodes { n.addChildNode(c) }; n.eulerAngles.y = -.pi / 2; plug.addChildNode(n); fromBehind = true }
}
