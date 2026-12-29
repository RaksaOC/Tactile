import AppKit
import SceneKit
import SwiftUI

/// The desk under the Mac, what lies on it for no other reason than being nice, and the stickers on the lid. Sizes in cm.
extension MacModel {
    // MARK: Desk and mat

    /// How high the desk is: a mat lies between it and the Mac.
    static func level(_ c: DeskConfig) -> Double { c.mat != .none ? -0.46 : -0.16 }

    func furnish(_ desk: MacDesk) {
        let c = desk.style, low = Self.level(c)
        for n in gear.childNodes { guard let k = n.name, k != "drive", things[k]?.shape != .charger else { continue }; movable[k] = n }
        for n in screens.childNodes { if let k = n.name { movable[k] = n } }
        // where its owner put it
        for (k, n) in movable { if let p = c.places[place(k, desk)] { n.position.x = CGFloat(p.x); n.position.z = CGFloat(p.z); n.eulerAngles.y = CGFloat(p.turn * .pi / 180); line.all.removeAll { $0.name == k }; if perch?.node === n { dock?.at.x = p.x; dock?.at.z = p.z } } }
        for e in c.extras { let n = thing(e, low); gear.addChildNode(n); movable[e.node] = n }
        for (k, n) in (gear.childNodes + screens.childNodes).compactMap({ n in n.name.map { ($0, n) } }) + movable.map({ ($0.key, $0.value) }) { let off = n.isHidden; n.isHidden = false; let b = n.boundingBox; n.isHidden = off; extent[k] = (P3(b.min), P3(b.max)) }
        measure()
        // the shadow of the keyboard and the mouse of a desktop Mac is painted for where they first were
        if !kind.laptop { for (i, k) in ["keyboard", "mouse"].enumerated() where i < shadows.count { if let n = movable[k] { shadows[i].0 = Double(n.position.x); shadows[i].1 = Double(n.position.z) } } }
        ground(c); stickers(c)
    }
    /// The desk itself, new.
    func ground(_ c: DeskConfig) {
        let low = Self.level(c), was = ground.childNodes
        if c.mat != .none { mat(c, low) }
        if c.top != .none { top(c, low - 0.02) }
        was.forEach { $0.removeFromParentNode() }
    }
    /// The room something takes on the desk: a turned rectangle, a little smaller than the thing, because corners are mostly air.
    private struct Room {
        var at: SIMD2<Double>, half: SIMD2<Double>, x: SIMD2<Double>, z: SIMD2<Double>
        init(_ s: DeskSpot, _ lo: SIMD3<Double>, _ hi: SIMD3<Double>, _ k: Double = 0.88) {
            let a = s.turn * .pi / 180; x = [cos(a), -sin(a)]; z = [sin(a), cos(a)]; half = SIMD2(hi.x - lo.x, hi.z - lo.z) / 2 * k; let m = SIMD2(lo.x + hi.x, lo.z + hi.z) / 2; at = SIMD2(s.x, s.z) + x * m.x + z * m.y }
        func reach(_ d: SIMD2<Double>) -> Double { abs(simd_dot(x, d)) * half.x + abs(simd_dot(z, d)) * half.y }
        /// The shortest way out of another one.
        func out(of o: Room) -> SIMD2<Double>? {
            var best = Double.infinity, way = SIMD2<Double>.zero
            for d in [x, z, o.x, o.z] { let far = simd_dot(at - o.at, d), deep = reach(d) + o.reach(d) - abs(far); if deep <= 0.02 { return nil }; if deep < best { best = deep; way = d * (far < 0 ? -deep : deep) } }
            return way
        }
    }
    private func room(_ k: String, _ s: DeskSpot) -> Room? {
        guard let e = extent[k] else { return nil }
        // of a monitor only its foot
        return k.hasPrefix("screen") ? Room(s, [-11, 0, -9], [11, 0, 8]) : Room(s, e.0, e.1)
    }
    /// The nearest place to one that is on the desk and that nothing else takes.
    /// `over`: only on the desk, also over other things, as it is while somebody carries it.
    func clear(_ k: String, _ want: DeskSpot, over: Bool = false) -> DeskSpot {
        guard extent[k] != nil else { return want }
        let (half, front, back) = style.top == .none ? (120.0, 60.0, -70.0) : bench
        func inside(_ s: DeskSpot) -> DeskSpot { guard let r = room(k, s) else { return s }; var s = s; let w = r.reach([1, 0]) + 0.5, d = r.reach([0, 1]) + 0.5
            if w < half { s.x += min(max(r.at.x, w - half), half - w) - r.at.x }; if d * 2 < front - back { s.z += min(max(r.at.y, back + d), front - d) - r.at.y }; return s }
        if over { return inside(want) }
        var things: [Room] = movable.compactMap { n, q in n == k || q.isHidden ? nil : room(n, DeskSpot(x: Double(q.position.x), z: Double(q.position.z), turn: Double(q.eulerAngles.y) * 180 / .pi)) }, own: [Room] = []
        for n in gear.childNodes where self.things[n.name ?? ""]?.shape == .charger { things.append(Room(DeskSpot(x: Double(n.position.x), z: Double(n.position.z)), [-10, 0, -3], [10, 0, 3], 1)) }
        if kind.laptop { let w = (size["W"] ?? 31) / 2, d = (size["D"] ?? 22) / 2; own = [Room(DeskSpot(), [-w, 0, -d], [w, 0, d], 1)] } else if kind.body != .imac, let m = spots[.whole], let h = spots[.inside] { own = [Room(DeskSpot(x: m.x, z: m.z), -h, h, 1)] }
        for all in [own + things, own] {
            func fits(_ s: DeskSpot) -> Bool { guard let r = room(k, s) else { return true }; return !all.contains { r.out(of: $0) != nil } }
            // out of what is in the way, by the shortest way
            var s = inside(want)
            for _ in 0..<5 { if fits(s) { return s }; for o in all { if let w = room(k, s)?.out(of: o) { s.x += w.x; s.z += w.y } }; s = inside(s) }
            if fits(s) { return s }
            // between several things: the nearest place around where it was wanted
            for i in 1...45 { for j in 0..<16 { let a = Double(j) / 8 * .pi, far = Double(i) * 1.5; var t = want; t.x += cos(a) * far; t.z += sin(a) * far; if inside(t) == t, fits(t) { return t } } }
        }
        return inside(want)
    }
    func restyle(_ c: DeskConfig) { style = c }
    /// Tablets have no name of their own on the desk, so their place goes by the device.
    func place(_ node: String, _ desk: MacDesk) -> String { node.hasPrefix("tablet:") ? desk.ids["screen:" + node.dropFirst(7)] ?? node : node.hasPrefix("screen:") ? desk.ids[node] ?? node : node }

    private func lay(_ n: SCNNode, _ order: Int) { n.renderingOrder = order; n.childNodes.forEach { lay($0, order) }; if n.parent == nil { ground.addChildNode(n) } }

    func thing(_ e: DeskExtra, _ low: Double) -> SCNNode { let n = SCNNode(), q = extra(e); q.scale = SCNVector3(e.size, e.size, e.size); n.addChildNode(q); n.name = e.node; n.position = SCNVector3(e.x, low, e.z); n.eulerAngles.y = CGFloat(e.turn * .pi / 180); return n }

    /// As wide as what stands on it.
    func measure() {
        var half = 80.0, front = 33.0, back = -54.0
        for n in movable.values { let r = extent[n.name ?? ""].map { max($0.1.x - $0.0.x, $0.1.z - $0.0.z) / 2 } ?? 10, x = Double(n.position.x), z = Double(n.position.z), screen = n.name?.hasPrefix("screen") == true
            half = max(half, abs(x) + min(r, 30) + 1); if screen { back = min(back, z - 16); front = max(front, z + 14) } else { front = max(front, z + min(r, 14) + 1); back = min(back, z - min(r, 20) - 1) } }
        bench = ((half * 2).rounded() / 2, (front * 2).rounded() / 2, (back * 2).rounded() / 2)
    }
    private func top(_ c: DeskConfig, _ y: Double) {
        let (half, front, back) = bench
        let w = half * 2, d = front - back, m = SCNMaterial(); m.lightingModel = .physicallyBased; m.roughness.contents = 0.5
        let legs: SCNMaterial
        switch c.top {
        case .oak, .walnut, .birch: m.diffuse.contents = Self.grain(c.top)
        case .white: m.diffuse.contents = NSColor(white: 0.94, alpha: 1); m.roughness.contents = 0.35
        case .black: m.diffuse.contents = NSColor(white: 0.045, alpha: 1); m.roughness.contents = 0.42
        case .glass: m.diffuse.contents = NSColor(srgbRed: 0.75, green: 0.88, blue: 0.86, alpha: 1); m.roughness.contents = 0.04; m.transparency = 0.32; m.writesToDepthBuffer = false
        default: m.diffuse.contents = NSColor((Tone(hex: c.topColour) ?? Tone(0.5, 0.5, 0.5)).color)
        }
        m.diffuse.wrapS = .repeat; m.diffuse.wrapT = .repeat; m.diffuse.maxAnisotropy = 8; m.diffuse.mipFilter = .linear
        if [.oak, .walnut, .birch].contains(c.top) { Finish.wood.put(on: m) } else if c.top != .glass { Finish.plastic.put(on: m) }
        legs = solid(NSColor(white: [.white, .birch, .own].contains(c.top) ? 0.9 : 0.06, alpha: 1), metal: 0.2, rough: 0.5)
        let t = c.top == .glass ? 1.2 : 2.8, p = NSBezierPath(roundedRect: NSRect(x: -w / 2, y: -d / 2, width: w, height: d), xRadius: 3.5, yRadius: 3.5); p.flatness = 0.02
        let g = SCNShape(path: p, extrusionDepth: t); g.chamferRadius = 0.35; g.materials = [m]
        // the grain runs along the desk: its picture covers 150 by 75 cm
        if [.oak, .walnut, .birch].contains(c.top) { m.diffuse.contentsTransform = SCNMatrix4MakeScale(1 / 150 * (Self.unitUV(g) ? w : 1), 1 / 75 * (Self.unitUV(g) ? d : 1), 1) }
        let n = SCNNode(geometry: g); n.eulerAngles.x = -.pi / 2; n.position = SCNVector3(0, y - t / 2, (front + back) / 2); lay(n, -10)
        // two frames of steel
        for s in [-1.0, 1] { let f = SCNNode(), x = s * (half - 14); for z in [back + 9, front - 9] { box(5, 70, 5, 0.4, legs, x, y - t - 35, z, in: f) }; box(5, 4, d - 14, 0.4, legs, x, y - t - 2, (front + back) / 2, in: f); box(6, 3, d - 6, 0.6, legs, x, y - t - 69.5, (front + back) / 2, in: f); lay(f, -11) }
    }
    /// Whether SceneKit gave the shape coordinates from 0 to 1 or in the units of its path.
    private static func unitUV(_ g: SCNGeometry) -> Bool {
        guard let s = g.sources(for: .texcoord).first else { return true }
        return s.data.withUnsafeBytes { b in var hi: Float = 0; for i in 0..<s.vectorCount { hi = max(hi, abs(b.loadUnaligned(fromByteOffset: s.dataOffset + i * s.dataStride, as: Float.self))) }; return hi <= 1.001 }
    }

    static func grain(_ t: DeskTop) -> CGImage? { switch t { case .oak: wood([0.80, 0.62, 0.42], [0.60, 0.42, 0.25], 3); case .walnut: wood([0.42, 0.27, 0.18], [0.24, 0.14, 0.09], 7); case .birch: wood([0.93, 0.84, 0.70], [0.84, 0.72, 0.55], 11); default: nil } }
    private static var woods: [Int: CGImage] = [:]
    /// Planks with rings and pores, painted once.
    private static func wood(_ a: P3, _ b: P3, _ seed: Int) -> CGImage? {
        if let i = woods[seed] { return i }
        let W = 1500, H = 750; var px = [UInt8](repeating: 255, count: W * H * 4)
        func hash(_ x: Int, _ y: Int) -> Double { var h = UInt64(bitPattern: Int64(x &* 374761393 &+ y &* 668265263 &+ seed &* 982451653)); h = (h ^ (h >> 13)) &* 1274126177; return Double((h ^ (h >> 16)) & 0xFFFF) / 65535 }
        func noise(_ x: Double, _ y: Double) -> Double { let i = Int(floor(x)), j = Int(floor(y)), u = x - floor(x), v = y - floor(y), s = u * u * (3 - 2 * u), t = v * v * (3 - 2 * v); return (hash(i, j) * (1 - s) + hash(i + 1, j) * s) * (1 - t) + (hash(i, j + 1) * (1 - s) + hash(i + 1, j + 1) * s) * t }
        let planks = 6
        px.withUnsafeMutableBufferPointer { out in let o = out.baseAddress!
            DispatchQueue.concurrentPerform(iterations: H) { y in
                let p = y * planks / H, off = Double(p) * 37.7, yy = Double(y) / Double(H) * 12
                for x in 0..<W {
                    let xx = Double(x) / Double(W) * 6 + off, warp = noise(xx * 0.7, yy * 0.9 + off) * 2.6 + noise(xx * 2, yy * 2) * 0.5, ring = abs(sin((yy * 2.2 + warp * 2.4) * 1.9)), pore = noise(xx * 5, yy * 60), fine = noise(xx * 1.4, yy * 24)
                    var k = 0.18 + 0.42 * pow(ring, 3) + 0.25 * (fine - 0.5) + (pore > 0.78 ? 0.16 : 0) + (hash(p, 99) - 0.5) * 0.3
                    if y % (H / planks) < 1 { k += 0.35 }; k = min(max(k, 0), 1)
                    let c = a + (b - a) * k, i = (y * W + x) * 4; o[i] = UInt8(c.x * 255); o[i + 1] = UInt8(c.y * 255); o[i + 2] = UInt8(c.z * 255)
                }
            }
        }
        guard let d = CGDataProvider(data: Data(px) as CFData) else { return nil }
        let i = CGImage(width: W, height: H, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: W * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.noneSkipLast.rawValue), provider: d, decode: nil, shouldInterpolate: true, intent: .defaultIntent)
        woods[seed] = i; return i
    }

    /// Under everything in front, or just under the mouse.
    private func mat(_ c: DeskConfig, _ y: Double) {
        let hand = movable["mouse"] ?? movable["trackpad"], w = c.matWide ? 92.0 : 25, d = c.matWide ? 42.0 : 21, keys = movable["keyboard"].map { Double($0.position.z) } ?? 14
        let x = c.matWide ? 6 : hand.map { Double($0.position.x) } ?? 26, z = c.matWide ? kind.laptop ? 12 : keys + 1 : hand.map { Double($0.position.z) } ?? 6
        let m = SCNMaterial(); m.lightingModel = .physicallyBased; m.roughness.contents = c.mat == .leather ? 0.45 : 0.92; m.diffuse.maxAnisotropy = 8; m.diffuse.mipFilter = .linear
        m.diffuse.contents = MainActor.assumeIsolated { let r = ImageRenderer(content: MatArt(mat: c.mat, colour: Tone(hex: c.matColour) ?? Tone(1, 0.35, 0.1), picture: c.matPicture).frame(width: w * 10, height: d * 10)); r.scale = c.matWide ? 1.6 : 3; return r.cgImage }
        (c.mat == .leather ? Finish.leather : .cloth).put(on: m)
        let edge = solid(NSColor(white: 0.08, alpha: 1), rough: 0.9), n = SCNNode(), b = plate(w, d, 0.3, 1.4, edge, chamfer: 0.08); b.position.y = 0.15; n.addChildNode(b)
        let f = SCNPlane(width: w - 0.12, height: d - 0.12); f.cornerRadius = 1.35; f.materials = [m]; let q = SCNNode(geometry: f); q.eulerAngles.x = -.pi / 2; q.position.y = 0.31; n.addChildNode(q)
        n.position = SCNVector3(x, y, z); lay(n, -9)
    }

    // MARK: Stickers

    /// The side for stickers: the back of the lid, the top of a small Mac.
    private func stickers(_ c: DeskConfig) {
        let W: Double, H: Double, n = SCNNode()
        switch kind.body {
        case .mini, .bigMini, .studio: let h = spots[.inside] ?? [6, 5, 6]; W = h.x * 2; H = h.z * 2; n.eulerAngles.x = -.pi / 2; n.position = SCNVector3(0, h.y - 0.06, 0); deck.addChildNode(n)
        case .tower: W = 43; H = 42; n.eulerAngles.y = -.pi / 2; n.position = SCNVector3(-10.95, 25, 0); deck.addChildNode(n)
        default:
            var z = 0.0; for q in lid.childNodes where q !== notch { let b = q.boundingBox; for p in [b.min, b.max] { z = min(z, Double(q.convertPosition(p, to: lid).z)) } }
            W = size["W"] ?? 31; H = size["LH"] ?? 21; n.eulerAngles.y = .pi; n.position = SCNVector3(0, H / 2, z - 0.02); lid.addChildNode(n) }
        back = CGSize(width: W, height: H); backNode = n
        paste(c.stickers)
    }
    /// Only the picture is new, so it can follow the pointer.
    func paste(_ all: [MacSticker]) {
        guard let n = backNode else { return }
        if all.isEmpty { n.geometry = nil; return }
        let g = n.geometry as? SCNPlane ?? { let g = SCNPlane(width: back.width - 0.1, height: back.height - 0.1); g.cornerRadius = 1.0; let m = SCNMaterial(); m.lightingModel = .physicallyBased; m.roughness.contents = 0.4; m.writesToDepthBuffer = false; m.diffuse.mipFilter = .linear; m.diffuse.maxAnisotropy = 8; g.materials = [m]; n.renderingOrder = 3; return g }()
        MainActor.assumeIsolated { let r = ImageRenderer(content: StickerSheet(all: all, size: back, unit: 20).frame(width: back.width * 20, height: back.height * 20)); r.scale = 2.4; r.isOpaque = false; g.firstMaterial?.diffuse.contents = r.cgImage }
        n.geometry = g
    }

    // MARK: Nice things

    private func tone(_ e: DeskExtra, _ d: P3) -> P3 { Tone(hex: e.colour).map { e.colour.isEmpty ? d : [$0.r, $0.g, $0.b] } ?? d }
    private func skin(_ e: DeskExtra, _ d: P3, rough: Double = 0.5, metal: Double = 0) -> SCNMaterial { solid(MacFinish.color(tone(e, d)), metal: metal, rough: rough) }

    private func extra(_ e: DeskExtra) -> SCNNode {
        let n = SCNNode()
        func round(_ r: Double, _ h: Double, _ m: SCNMaterial, _ at: P3) -> SCNNode { let g = SCNCylinder(radius: r, height: h); g.radialSegmentCount = 48; return put(g, m, at, in: n) }
        switch e.kind {
        case .plant:
            pot(8.5, 9, skin(e, [0.93, 0.90, 0.85], rough: 0.7), in: n); let a = solid(NSColor(srgbRed: 0.13, green: 0.36, blue: 0.17, alpha: 1), rough: 0.42), b = solid(NSColor(srgbRed: 0.22, green: 0.48, blue: 0.22, alpha: 1), rough: 0.42), stem = solid(NSColor(srgbRed: 0.2, green: 0.38, blue: 0.17, alpha: 1), rough: 0.7)
            for m in [a, b] { m.isDoubleSided = true; m.name = "leaf" }
            for i in 0..<15 { let t = Double(i) / 14, turn = Double(i) * 2.399, out = 3.5 + 6.5 * (1 - t) + Double(i % 3), y = 13 + t * 17 + Double(i % 4) * 0.8, k = SCNNode(), l = leaf(10.5 - t * 2.5, 7.2 - t * 1.6, i % 2 == 0 ? a : b)
                k.eulerAngles.y = CGFloat(turn); n.addChildNode(k); l.position = SCNVector3(0, y, out); l.eulerAngles.x = CGFloat(0.5 - t * 1.05); k.addChildNode(l)
                wire((0...10).map { j in let s = Float(j) / 10; return SIMD3(0, 7.5 + (Float(y) - 7.5) * s, Float(out) * s * s) }, 0.16, stem, in: k) }
        case .cactus:
            pot(5.6, 6, skin(e, [0.86, 0.45, 0.28], rough: 0.8), in: n); let g = solid(NSColor(srgbRed: 0.24, green: 0.5, blue: 0.28, alpha: 1), rough: 0.6)
            g.name = "leaf"; func arm(_ r: Double, _ h: Double) -> SCNNode { let p: [(r: Double, y: Double)] = (0...24).map { i in let t = Double(i) / 24, y = t * h, d = max(y - (h - r), 0) / r; return (r * (t < 0.06 ? 0.8 + t * 3.3 : 1) * (max(1 - d * d, 0)).squareRoot(), y) }; return turned(p, g, folds: 11) }
            let main = arm(2.5, 13); main.position.y = 5; n.addChildNode(main)
            for (s, y, h) in [(-1.0, 9.0, 6.0), (1, 11.5, 4.6)] { let j = put(SCNCapsule(capRadius: 1.15, height: 4.4), g, [s * 3.1, y, 0], in: n); j.eulerAngles.z = .pi / 2; let u = arm(1.25, h); u.position = SCNVector3(s * 4.5, y - 0.6, 0); n.addChildNode(u) }
            for a in 0..<6 { let t = Double(a) / 6 * 2 * .pi, p = put(SCNSphere(radius: 0.62), solid(NSColor(srgbRed: 1, green: 0.45, blue: 0.55, alpha: 1), rough: 0.6), [cos(t) * 0.7, 18.1, sin(t) * 0.7], in: n); p.scale = SCNVector3(1, 0.55, 1) }; _ = put(SCNSphere(radius: 0.45), solid(.systemYellow, rough: 0.6), [0, 18.4, 0], in: n)
        case .lamp:
            let m = skin(e, [0.98, 0.42, 0.17], rough: 0.4), steel = solid(NSColor(white: 0.75, alpha: 1), metal: 1, rough: 0.3); _ = round(7.5, 1.2, m, [0, 0.6, 0]); wire([SIMD3(0, 1, 0), SIMD3(-4.5, 22, 0)], 0.42, steel, in: n); wire([SIMD3(-4.5, 22, 0), SIMD3(9, 36, 0)], 0.42, steel, in: n); _ = put(SCNSphere(radius: 1.0), m, [-4.5, 22, 0], in: n)
            let h = SCNNode(); h.position = SCNVector3(9.6, 36, 0); h.eulerAngles.z = 0.42; n.addChildNode(h); m.isDoubleSided = true; h.addChildNode({ let s = turned([(6.2, -7.5), (6.0, -6.8), (4.6, -3), (2.4, 0.4), (1.7, 1.2), (0.01, 1.4)], m); return s }())
            _ = put(SCNSphere(radius: 2.2), lit(NSColor(srgbRed: 1, green: 0.93, blue: 0.74, alpha: 1)), [0, -5.4, 0], in: h); shine([9.6 - 2.6, 29.5, 0], 420, in: n)
        case .lava:
            let steel = skin(e, [0.80, 0.80, 0.83], rough: 0.25, metal: 1), glass = solid(NSColor(srgbRed: 1, green: 0.62, blue: 0.35, alpha: 1), rough: 0.05); glass.transparency = 0.3; glass.writesToDepthBuffer = false
            n.addChildNode(turned([(4.6, 0), (4.6, 0.4), (3.0, 5.4), (3.9, 9.4)], steel)); n.addChildNode(turned([(2.2, 27.4), (2.3, 27.6), (1.6, 31.6), (0.01, 31.8)], steel)); let body = turned([(3.8, 9.2), (4.1, 11), (2.3, 27.5)], glass); body.renderingOrder = 4; n.addChildNode(body)
            let wax = lit(NSColor(srgbRed: 1, green: 0.38, blue: 0.12, alpha: 1)); let blobs = (0..<6).map { i in put(SCNSphere(radius: [1.7, 1.3, 1.0, 1.5, 0.8, 1.2][i]), wax, [0, 12, 0], in: n) }; let foot = put(SCNSphere(radius: 3.3), wax, [0, 10.0, 0], in: n); foot.scale.y = 0.42
            alive.append { t in for (i, b) in blobs.enumerated() { let u = sin(t * (0.13 + Double(i) * 0.021) + Double(i) * 1.9) * 0.5 + 0.5, y = 11 + u * 14.4; b.position = SCNVector3(sin(t * 0.2 + Double(i) * 2.2) * 0.9 * (1 - u * 0.6), y, cos(t * 0.17 + Double(i)) * 0.7 * (1 - u * 0.6)); let s = (1 - u * 0.38); b.scale = SCNVector3(s, s * (1.1 + 0.25 * cos(t * 0.6 + Double(i))), s) } }; shine([0, 18, 6], 90, in: n)
        case .mug:
            let m = skin(e, [0.97, 0.95, 0.91], rough: 0.25); m.isDoubleSided = true; n.addChildNode(turned([(0.01, 0), (3.6, 0), (4.1, 0.5), (4.1, 9.4), (3.95, 9.6), (3.8, 9.4), (3.8, 1)], m)); _ = round(3.8, 0.05, solid(NSColor(srgbRed: 0.2, green: 0.1, blue: 0.05, alpha: 1), rough: 0.12), [0, 8.3, 0])
            wire((0...24).map { i in let a = -Float.pi / 2 + Float(i) / 24 * .pi; return SIMD3(3.9 + cos(a) * 2.7, 5 + sin(a) * 2.9, 0) }, 0.5, m, in: n)
        case .books:
            let c: [P3] = [tone(e, [0.98, 0.42, 0.17]), [0.17, 0.32, 0.72], [0.95, 0.75, 0.3], [0.12, 0.13, 0.15]]; var y = 0.0; let pages = solid(NSColor(srgbRed: 0.97, green: 0.94, blue: 0.87, alpha: 1), rough: 0.9)
            pages.name = "paper"; for (i, (w, d, h)) in [(20.0, 14.5, 3.0), (18.5, 13.5, 2.2), (19.0, 13, 2.6), (15.5, 11, 1.7)].enumerated() { let b = SCNNode(), m = solid(MacFinish.color(c[i]), rough: 0.6); box(w, 0.25, d, 0.06, m, 0, 0.12, 0, in: b); box(w, 0.25, d, 0.06, m, 0, h - 0.12, 0, in: b); box(w - 0.7, h - 0.4, d - 0.8, 0.02, pages, 0, h / 2, -0.1, in: b); box(w, h, 0.3, 0.12, m, 0, h / 2, d / 2 - 0.1, in: b); box(w * 0.5, h * 0.22, 0.02, 0, solid(NSColor(white: 1, alpha: 1), rough: 0.5), -w * 0.12, h / 2, d / 2 + 0.06, in: b); b.position.y = CGFloat(y); b.eulerAngles.y = [0.05, -0.16, 0.12, -0.3][i]; n.addChildNode(b); y += h }
        case .frame:
            let q = SCNNode(); q.eulerAngles.x = -0.2; n.addChildNode(q); let oak = skin(e, [0.62, 0.43, 0.27], rough: 0.5); oak.name = "grain"; up(15.5, 20, 1.2, 0.3, oak, [0, 10, 0], chamfer: 0.15, in: q); flat(13.4, 17.9, solid(.white, rough: 0.9), [0, 10, 0.62], in: q)
            let p = lit(.gray); p.diffuse.contents = NSImage(contentsOfFile: e.picture) ?? MacScreen.phone(old: false).map { NSImage(cgImage: $0, size: .zero) }; if let i = p.diffuse.contents as? NSImage, i.size.width > 0 { // fills the frame, cut at the sides
                let a = i.size.width / i.size.height, b = 10.4 / 14.9; p.diffuse.contentsTransform = a > b ? SCNMatrix4Translate(SCNMatrix4MakeScale(b / a, 1, 1), (1 - b / a) / 2, 0, 0) : SCNMatrix4Translate(SCNMatrix4MakeScale(1, a / b, 1), 0, (1 - a / b) / 2, 0) }
            flat(10.4, 14.9, p, [0, 10, 0.66], in: q); box(5, 13, 0.4, 0.1, solid(NSColor(white: 0.1, alpha: 1), rough: 0.8), 0, 6.4, -4.4, in: n).eulerAngles.x = 0.36
        case .clock:
            let b = plate(20, 6.5, 10.5, 1.6, skin(e, [0.1, 0.1, 0.11], rough: 0.45), chamfer: 0.5); b.position.y = 5.3; n.addChildNode(b); let f = lit(.black); flat(17.6, 8.2, f, [0, 5.3, 3.28], r: 0.8, in: n); var shown = ""
            alive.append { _ in let s = Self.hour.string(from: Date()); if s != shown { shown = s; f.diffuse.contents = Self.flip(s) } }
        case .candle:
            let glass = solid(NSColor(white: 0.95, alpha: 1), rough: 0.05); glass.transparency = 0.28; glass.writesToDepthBuffer = false; glass.isDoubleSided = true; _ = round(3.7, 6.4, skin(e, [0.98, 0.93, 0.82], rough: 0.6), [0, 3.4, 0]); let jar = turned([(3.9, 0), (3.95, 0.3), (3.95, 9.4)], glass); jar.renderingOrder = 4; n.addChildNode(jar)
            _ = round(0.1, 1.0, solid(NSColor(white: 0.05, alpha: 1), rough: 0.9), [0, 7, 0]); let f = put(SCNSphere(radius: 0.5), lit(NSColor(srgbRed: 1, green: 0.78, blue: 0.32, alpha: 1)), [0, 8.3, 0], in: n), l = shine([0, 10, 0], 130, in: n)
            alive.append { t in let k = 1 + 0.12 * sin(t * 9.3) + 0.08 * sin(t * 15.1 + 1); f.scale = SCNVector3(0.8, 1.8 * k, 0.8); f.eulerAngles.z = CGFloat(sin(t * 3.1) * 0.08); l.light?.intensity = 130 * k }
        case .speaker:
            let m = skin(e, [0.14, 0.14, 0.15], rough: 0.6), b = plate(15, 18, 24, 0.8, m, chamfer: 0.25); b.position.y = 12; n.addChildNode(b); let dark = solid(NSColor(white: 0.03, alpha: 1), rough: 0.7), ring = solid(NSColor(white: 0.55, alpha: 1), metal: 1, rough: 0.3)
            for (r, y) in [(5.4, 8.0), (2.2, 18.4)] { let t = put(SCNTorus(ringRadius: r, pipeRadius: 0.32), ring, [0, y, 9.05], in: n); t.eulerAngles.x = .pi / 2; let c = put(SCNCylinder(radius: r - 0.1, height: 0.2), dark, [0, y, 9], in: n); c.eulerAngles.x = .pi / 2; let d = put(SCNSphere(radius: r * 0.42), skin(e, [0.98, 0.42, 0.17], rough: 0.35), [0, y, 9], in: n); d.scale.z = 0.5 }
        case .mic:
            let dark = skin(e, [0.09, 0.09, 0.1], rough: 0.45), steel = solid(NSColor(white: 0.6, alpha: 1), metal: 1, rough: 0.35); _ = round(5.6, 1.2, dark, [0, 0.6, 0]); wire([SIMD3(0, 1, 0), SIMD3(0, 9, 0)], 0.5, steel, in: n)
            let b = SCNNode(); b.position = SCNVector3(0, 16, 0); b.eulerAngles.x = -0.12; n.addChildNode(b); _ = put(SCNCapsule(capRadius: 2.7, height: 15), dark, [0, 0, 0], in: b); let mesh = put(SCNCapsule(capRadius: 2.78, height: 8.4), steel, [0, 3.35, 0], in: b); mesh.geometry?.firstMaterial?.diffuse.contents = dots(9, 9, pitch: 0.7, hole: 0.5).diffuse.contents; mesh.geometry?.firstMaterial?.multiply.contents = NSColor(white: 0.9, alpha: 1)
            let t = put(SCNTorus(ringRadius: 2.8, pipeRadius: 0.16), lit(NSColor(srgbRed: 1, green: 0.42, blue: 0.17, alpha: 1)), [0, -0.9, 0], in: b); t.renderingOrder = 1
        case .tower:
            let m = skin(e, [0.07, 0.07, 0.08], rough: 0.45), glass = solid(NSColor(white: 0.05, alpha: 1), rough: 0.05); glass.transparency = 0.32; glass.writesToDepthBuffer = false
            for (w, h, d, x, y, z) in [(21.0, 1.2, 44.0, 0.0, 1.8, 0.0), (21, 1.2, 44, 0, 44.4, 0), (21, 42, 1.2, 0, 23, -21.4), (1.0, 42, 44, 10, 23, 0)] { box(w, h, d, 0.3, m, x, y, z, in: n) }; for x in [-8.0, 8] { for z in [-18.0, 18] { box(3, 1.4, 5, 0.3, m, x, 0.6, z, in: n) } }
            let w = SCNNode(); w.position = SCNVector3(-10.3, 23, 0); w.eulerAngles.y = -.pi / 2; n.addChildNode(w); flat(43, 41, glass, [0, 0, 0], r: 0.5, in: w); w.childNodes.last?.renderingOrder = 5; flat(20, 41, glass, [0, 23, 21.9], r: 0.4, in: n); n.childNodes.last?.renderingOrder = 5
            let dark = solid(NSColor(white: 0.09, alpha: 1), rough: 0.6), c: [NSColor] = [NSColor(srgbRed: 1, green: 0.36, blue: 0.1, alpha: 1), NSColor(srgbRed: 1, green: 0.7, blue: 0.25, alpha: 1), NSColor(srgbRed: 0.2, green: 0.5, blue: 1, alpha: 1)]; box(1, 34, 30, 0.1, dark, 8.6, 24, -3, in: n); box(11, 4.6, 26, 0.5, solid(NSColor(white: 0.16, alpha: 1), metal: 0.6, rough: 0.35), 2, 17, -4, in: n); box(11.1, 0.4, 20, 0.1, lit(c[0]), 2, 19.5, -4, in: n)
            for i in 0..<4 { box(0.6, 8, 3.2, 0.1, lit(c[i % 3]), 5.6, 31, 3 + Double(i) * 1.1, in: n).scale.z = 0.2 }
            var spin: [SCNNode] = []; for (i, y) in [9.8, 23, 36.2].enumerated() { let f = SCNNode(); f.position = SCNVector3(0, y, 20.2); n.addChildNode(f); let r = put(SCNTorus(ringRadius: 5.6, pipeRadius: 0.4), lit(c[i]), [0, 0, 0], in: f); r.eulerAngles.x = .pi / 2; let hub = SCNNode(); f.addChildNode(hub); _ = put(SCNSphere(radius: 1.5), dark, [0, 0, 0], in: hub); for j in 0..<7 { let b = SCNNode(); b.eulerAngles.z = CGFloat(Double(j) / 7 * 2 * .pi); box(1.7, 3.8, 0.15, 0.05, solid(NSColor(white: 0.35, alpha: 1), rough: 0.5), 0, 3.1, 0, in: b).eulerAngles.y = 0.5; hub.addChildNode(b) }; spin.append(hub) }
            alive.append { t in for (i, s) in spin.enumerated() { s.eulerAngles.z = CGFloat(-t * (5 + Double(i) * 0.3)) } }
        case .pens:
            let m = skin(e, [0.17, 0.32, 0.72], rough: 0.5); m.isDoubleSided = true; n.addChildNode(turned([(0.01, 0), (3.9, 0), (4.1, 0.4), (4.1, 10), (3.8, 10), (3.8, 0.8)], m))
            for (i, c) in [NSColor.systemYellow, .systemRed, .white, .black, NSColor(srgbRed: 1, green: 0.5, blue: 0.2, alpha: 1)].enumerated() { let a = Double(i) * 1.257, p = SCNNode(); p.position = SCNVector3(cos(a) * 1.4, 2, sin(a) * 1.4); p.eulerAngles = SCNVector3(sin(a) * 0.17, 0, -cos(a) * 0.17); n.addChildNode(p); let l = 14 + Double(i % 3) * 1.6; _ = put(SCNCylinder(radius: 0.4, height: l), solid(c, rough: 0.4), [0, l / 2, 0], in: p); _ = put(SCNCone(topRadius: 0.05, bottomRadius: 0.4, height: 1.5), solid(NSColor(srgbRed: 0.9, green: 0.75, blue: 0.55, alpha: 1), rough: 0.7), [0, l + 0.75, 0], in: p) }
        case .duck:
            let y = skin(e, [1.0, 0.80, 0.12], rough: 0.28), o = solid(NSColor(srgbRed: 1, green: 0.45, blue: 0.08, alpha: 1), rough: 0.35); let b = put(SCNSphere(radius: 4), y, [0, 3.0, 0], in: n); b.scale = SCNVector3(0.95, 0.78, 1.2); let t = put(SCNCone(topRadius: 0.1, bottomRadius: 2.2, height: 3.4), y, [0, 4.7, -4.4], in: n); t.eulerAngles.x = -0.9
            _ = put(SCNSphere(radius: 2.75), y, [0, 7.6, 2.0], in: n); let k = put(SCNSphere(radius: 1.2), o, [0, 7.2, 4.7], in: n); k.scale = SCNVector3(1.15, 0.38, 1.0); for x in [-1.0, 1] { _ = put(SCNSphere(radius: 0.42), ink(0.02, 0.1), [x * 1.25, 8.4, 4.25], in: n); let w = put(SCNSphere(radius: 2.2), y, [x * 3.4, 3.6, -0.6], in: n); w.scale = SCNVector3(0.35, 0.7, 1.2) }
        case .stand:
            let m = skin(e, [0.62, 0.43, 0.27], rough: 0.5), f = plate(13, 11, 1.4, 2.5, m); m.name = "grain"; f.position.y = 0.7; n.addChildNode(f); box(2.4, 26, 1.6, 0.4, m, 0, 13.6, -2, in: n); let bar = put(SCNCapsule(capRadius: 1.5, height: 6.5), m, [0, 26.8, -0.4], in: n); bar.eulerAngles.x = .pi / 2
            let h = headphones(max: false, nil), b = h.boundingBox; h.position = SCNVector3(0, 28.6 - Double(b.max.y), 0); n.addChildNode(h)
        case .cat:
            let c = tone(e, [0.93, 0.56, 0.26]), fur = solid(MacFinish.color(c), rough: 0.95), pale = solid(MacFinish.color(c + (SIMD3(repeating: 1) - c) * 0.6), rough: 0.95), pink = solid(NSColor(srgbRed: 0.95, green: 0.6, blue: 0.58, alpha: 1), rough: 0.8)
            for m in [fur, pale] { m.name = "fur" }
            // curled up: the back in an arc, the tail around the paws, the head on it
            let body = pebble(25, 19, 9.5, fur, soft: 2.1, crown: 0.5); n.addChildNode(body); wire((0...40).map { i in let a = 0.1 + Float(i) / 40 * 2.9; return SIMD3(cos(a) * 12.2, 1.7, sin(a) * 9.6 + 0.4) }, 1.6, fur, in: n); _ = put(SCNSphere(radius: 1.66), pale, [cos(3.0) * 12.2, 1.7, sin(3.0) * 9.6 + 0.4], in: n)
            let h = SCNNode(); h.position = SCNVector3(6.6, 4.6, 5.6); h.eulerAngles = SCNVector3(0.15, 0.5, -0.25); n.addChildNode(h); let s = put(SCNSphere(radius: 4.3), fur, [0, 0, 0], in: h); s.scale = SCNVector3(1.08, 0.88, 0.95)
            let z = put(SCNSphere(radius: 1.8), pale, [0, -0.9, 3.0], in: h); z.scale = SCNVector3(1.15, 0.75, 0.9); let nose = put(SCNSphere(radius: 0.42), pink, [0, -0.25, 4.5], in: h); nose.scale.y = 0.7
            for x in [-1.0, 1] { let e = put(SCNCone(topRadius: 0.12, bottomRadius: 1.55, height: 2.9), fur, [x * 2.6, 3.9, -0.2], in: h); e.eulerAngles.z = CGFloat(-x * 0.32); e.scale.z = 0.55; let i = put(SCNCone(topRadius: 0.05, bottomRadius: 0.95, height: 1.9), pink, [x * 2.55, 3.7, 0.42], in: h); i.eulerAngles.z = CGFloat(-x * 0.32); i.scale.z = 0.3
                wire((0...10).map { j in let a = Float(j) / 10 * .pi; return SIMD3(Float(x) * 1.75 + cos(a) * 0.8, 0.45 - sin(a) * 0.42, 3.85 - abs(cos(a) * 0.25)) }, 0.1, ink(0.08, 0.8), in: h) }
            alive.append { t in let k = sin(t * 1.5); body.scale = SCNVector3(1 + k * 0.006, 1 + k * 0.03, 1 + k * 0.01); h.position.y = CGFloat(4.6 + k * 0.06) }
        }
        return n
    }

    private func pot(_ r: Double, _ h: Double, _ m: SCNMaterial, in n: SCNNode) {
        m.name = "clay"; m.isDoubleSided = true; n.addChildNode(turned([(0.01, 0), (r * 0.66, 0), (r * 0.72, 0.4), (r * 0.98, h - 1.6), (r, h - 0.3), (r * 0.96, h), (r * 0.9, h - 0.3), (r * 0.88, h - 2)], m))
        let earth = SCNCylinder(radius: r * 0.89, height: 0.2); let dirt = solid(NSColor(srgbRed: 0.16, green: 0.1, blue: 0.07, alpha: 1), rough: 1); dirt.name = "soil"; _ = put(earth, dirt, [0, h - 1.2, 0], in: n)
    }
    /// A leaf that starts at its stem, goes forward and hangs a little.
    private func leaf(_ l: Double, _ w: Double, _ m: SCNMaterial) -> SCNNode {
        let N = 14, K = 6; var v: [SIMD3<Float>] = [], idx: [Int32] = []
        for i in 0...N { let t = Double(i) / Double(N), half = w / 2 * pow(sin(pow(t, 0.62) * .pi), 0.85) + 0.02; for j in 0...K { let s = Double(j) / Double(K) * 2 - 1; v.append(SIMD3(Float(s * half), Float(-t * t * l * 0.34 + abs(s) * half * 0.28), Float(t * l))) } }
        for i in 0..<N { for j in 0..<K { let a = Int32(i * (K + 1) + j), b = a + 1, c = a + Int32(K + 1), d = c + 1; idx += [a, c, b, b, c, d] } }
        var nn = [SIMD3<Float>](repeating: .zero, count: v.count); for t in stride(from: 0, to: idx.count, by: 3) { let (a, b, c) = (Int(idx[t]), Int(idx[t + 1]), Int(idx[t + 2])), q = simd_cross(v[b] - v[a], v[c] - v[a]); nn[a] += q; nn[b] += q; nn[c] += q }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v.map { SCNVector3($0) }), SCNGeometrySource(normals: nn.map { SCNVector3(simd_length($0) > 0 ? simd_normalize($0) : SIMD3(0, 1, 0)) })], elements: [SCNGeometryElement(indices: idx, primitiveType: .triangles)]); g.materials = [m]; return SCNNode(geometry: g)
    }
    @discardableResult private func shine(_ at: P3, _ power: Double, in n: SCNNode) -> SCNNode {
        let l = SCNNode(); l.light = SCNLight(); l.light!.type = .omni; l.light!.color = NSColor(srgbRed: 1, green: 0.8, blue: 0.55, alpha: 1); l.light!.intensity = power; l.light!.attenuationStartDistance = 4; l.light!.attenuationEndDistance = 62; l.position = SCNVector3(at); n.addChildNode(l); return l
    }
    private static let hour: DateFormatter = { let f = DateFormatter(); f.dateStyle = .none; f.timeStyle = .short; return f }()
    /// The time on two cards. Called while a frame is drawn, so it paints by itself.
    static func flip(_ s: String) -> CGImage? {
        let p = s.split(whereSeparator: { !$0.isNumber }).map(String.init), a = p.first ?? "9", b = p.count > 1 ? p[1] : "41"
        guard let c = CGContext(data: nil, width: 528, height: 246, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        c.setFillColor(CGColor(gray: 0.02, alpha: 1)); c.fill(CGRect(x: 0, y: 0, width: 528, height: 246))
        for (i, t) in [a, b].enumerated() {
            let r = CGRect(x: 12 + i * 256, y: 12, width: 248, height: 222); c.setFillColor(CGColor(gray: 0.13, alpha: 1)); c.addPath(CGPath(roundedRect: r, cornerWidth: 26, cornerHeight: 26, transform: nil)); c.fillPath()
            let l = CTLineCreateWithAttributedString(NSAttributedString(string: t, attributes: [.font: NSFont.monospacedDigitSystemFont(ofSize: 176, weight: .bold), .foregroundColor: NSColor(srgbRed: 0.98, green: 0.95, blue: 0.89, alpha: 1)])), w = CTLineGetBoundsWithOptions(l, .useOpticalBounds)
            c.textPosition = CGPoint(x: r.midX - w.width / 2, y: r.midY - 62); CTLineDraw(l, c); c.setFillColor(CGColor(gray: 0.02, alpha: 1)); c.fill(CGRect(x: r.minX, y: r.midY - 2, width: r.width, height: 4))
        }
        return c.makeImage()
    }

    // MARK: Room for one more

    /// The nearest free place on the desk where it can also be seen: behind a screen only when there is no other.
    func free(_ room: Double) -> DeskSpot { free(room, seen: true) ?? free(room, seen: false) ?? DeskSpot(x: 48, z: -14) }
    private func free(_ room: Double, seen: Bool) -> DeskSpot? {
        var taken: [(P3, P3)] = [([-(size["W"] ?? 31) / 2, 0, -(size["D"] ?? 22) / 2], [(size["W"] ?? 31) / 2, 0, (size["D"] ?? 22) / 2])]
        var tall: Set<Int> = []
        if !kind.laptop { let w = screenSize.width / 2; taken = [([-w, 0, -26], [w, 0, -2])]; if let m = spots[.whole], let h = spots[.inside], kind.body != .imac { taken.append((m - h, m + h)) } }
        for (k, e) in extent { guard let n = movable[k] ?? gear.childNodes.first(where: { $0.name == k }) ?? screens.childNodes.first(where: { $0.name == k }) else { continue }
            let x = Double(n.position.x), z = Double(n.position.z), up = k.hasPrefix("screen"); if up || e.1.y > 10 { tall.insert(taken.count) }; taken.append(([x + e.0.x, 0, z + (up ? -14 : e.0.z)], [x + e.1.x, 0, z + (up ? 6 : e.1.z)])) }
        if seen { for i in taken.indices where i == 0 || tall.contains(i) { taken[i].0.z = -90 } }
        var best: DeskSpot?, least = Double.infinity
        for z in stride(from: -30.0, through: 20, by: 4) { for x in stride(from: -96.0, through: 96, by: 3) {
            let cost = abs(x) + 0.9 * abs(z + 12) + (x > 0 ? 0 : 1); guard cost < least else { continue }
            if !taken.contains(where: { x + room > $0.0.x && x - room < $0.1.x && z + room > $0.0.z && z - room < $0.1.z }) { least = cost; best = DeskSpot(x: x, z: z) }
        } }
        return best
    }
}

/// The pattern of the mat.
struct MatArt: View {
    let mat: DeskMat, colour: Tone, picture: String
    var body: some View {
        ZStack {
            switch mat {
            case .felt: Color(red: 0.36, green: 0.37, blue: 0.39); specks(0.05, 9000)
            case .leather: LinearGradient(colors: [Color(red: 0.52, green: 0.32, blue: 0.2), Color(red: 0.44, green: 0.26, blue: 0.16)], startPoint: .top, endPoint: .bottom); specks(0.03, 5000); RoundedRectangle(cornerRadius: 9).inset(by: 9).stroke(Color(red: 0.86, green: 0.7, blue: 0.5), style: StrokeStyle(lineWidth: 1.6, dash: [6, 4]))
            case .cork: Color(red: 0.79, green: 0.62, blue: 0.43); specks(0.22, 9000)
            case .sunrise: LinearGradient(colors: [Dawn.sky, Color(red: 1, green: 0.93, blue: 0.82), Dawn.amber, Dawn.tangerine], startPoint: .topLeading, endPoint: .bottomTrailing)
            case .waves: colour.mix(Tone(0, 0, 0), 0.45).color; scales
            case .grid: Color(red: 0.07, green: 0.075, blue: 0.085); lines
            case .peaks: colour.mix(Tone(0, 0, 0), 0.8).color; peaks
            case .picture: if let i = NSImage(contentsOfFile: picture) { GeometryReader { g in Image(nsImage: i).resizable().aspectRatio(contentMode: .fill).frame(width: g.size.width, height: g.size.height).clipped() } } else { colour.color }
            default: colour.color; specks(0.04, 6000) }
        }
    }
    private func specks(_ a: Double, _ n: Int) -> some View {
        Canvas { g, s in var r: UInt64 = 5; func next() -> Double { r = r &* 6364136223846793005 &+ 1442695040888963407; return Double(r >> 33) / Double(1 << 31) }
            for i in 0..<n { let w = 0.6 + next() * 2.2; g.fill(Path(ellipseIn: CGRect(x: next() * s.width, y: next() * s.height, width: w, height: w * 0.8)), with: .color((i % 2 == 0 ? Color.white : .black).opacity(a * next()))) } }
    }
    private var scales: some View {
        Canvas { g, s in let r = 46.0; var row = 0; for y in stride(from: 0.0, through: s.height + r * 2, by: r / 2) { for x in stride(from: row % 2 == 0 ? 0.0 : r, through: s.width + r, by: r * 2) { for (i, k) in [1.0, 0.72, 0.44, 0.18].enumerated() { let q = r * k; g.fill(Path(ellipseIn: CGRect(x: x - q, y: y - q, width: q * 2, height: q * 2)), with: .color(i % 2 == 0 ? colour.mix(Tone(0, 0, 0), 0.3).color : colour.mix(Tone(1, 1, 1), 0.25).color)) } }; row += 1 } }
    }
    private var lines: some View {
        Canvas { g, s in for (step, a) in [(20.0, 0.14), (100, 0.45)] { var p = Path(); for x in stride(from: 0, through: s.width, by: step) { p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: s.height)) }; for y in stride(from: 0, through: s.height, by: step) { p.move(to: CGPoint(x: 0, y: y)); p.addLine(to: CGPoint(x: s.width, y: y)) }; g.stroke(p, with: .color(colour.color.opacity(a)), lineWidth: 1) } }
    }
    /// Lines of the same height on a map.
    private var peaks: some View {
        Canvas { g, s in for (cx, cy, big, n) in [(0.2, 0.35, 0.34, 11), (0.68, 0.62, 0.42, 14), (0.95, 0.1, 0.22, 7)] { for i in 0..<n { let r = s.width * big * Double(i + 1) / Double(n); var p = Path(); for j in 0...120 { let a = Double(j) / 120 * 2 * .pi, k = r * (1 + 0.13 * sin(a * 3 + cx * 9) + 0.07 * sin(a * 5 + Double(i) * 0.25)), q = CGPoint(x: cx * s.width + cos(a) * k, y: cy * s.height + sin(a) * k * 0.72); if j == 0 { p.move(to: q) } else { p.addLine(to: q) } }; g.stroke(p, with: .color(colour.mix(Tone(1, 1, 1), 0.15).color.opacity(0.75)), lineWidth: 1.6) } } }
    }
}

/// All stickers of the lid, where they are.
struct StickerSheet: View {
    let all: [MacSticker], size: CGSize, unit: Double
    var body: some View { ZStack { Color.clear; ForEach(all) { s in StickerArt(s: s, side: s.size * unit).rotationEffect(.degrees(s.turn)).position(x: s.x * size.width * unit, y: s.y * size.height * unit) } } }
}

/// One sticker with its white edge, as if cut out.
struct StickerArt: View {
    let s: MacSticker, side: Double
    static let art = ["flame.fill", "bolt.fill", "heart.fill", "star.fill", "moon.stars.fill", "sun.max.fill", "leaf.fill", "pawprint.fill", "gamecontroller.fill", "headphones", "cup.and.saucer.fill", "paperplane.fill", "camera.fill", "music.note", "globe.americas.fill", "hammer.fill", "terminal.fill", "cat.fill", "bird.fill", "fish.fill"]
    static let hues = ["#FF5A1F", "#FFB43A", "#2B62F5", "#1FA971", "#EC4B7B", "#7A4DE8", "#111214"]
    private var tint: Color { Tone(hex: s.colour.isEmpty ? "#FF5A1F" : s.colour)?.color ?? Dawn.tangerine }

    @ViewBuilder private var plain: some View {
        switch s.kind {
        case .art: Image(systemName: s.value).resizable().scaledToFit().foregroundStyle(LinearGradient(colors: [Tone(tint).color, Tone(tint).mix(Tone(0, 0, 0), 0.18).color], startPoint: .top, endPoint: .bottom)).frame(width: side * 0.86, height: side * 0.86)
        case .emoji: Text(s.value).font(.system(size: side * 0.78)).fixedSize()
        case .words: Text(s.value).font(.giant(side * 0.36)).lineLimit(1).fixedSize().foregroundStyle(tint)
        case .picture: if let i = NSImage(contentsOfFile: s.value) { Image(nsImage: i).resizable().scaledToFit().frame(maxWidth: side, maxHeight: side).clipShape(RoundedRectangle(cornerRadius: side * 0.06, style: .continuous)) } else { Image(systemName: "photo").resizable().scaledToFit().frame(width: side * 0.6) }
        }
    }
    var body: some View {
        let e = max(side * 0.045, 1.5)
        ZStack {
            ForEach(0..<16, id: \.self) { i in let a = Double(i) / 16 * 2 * .pi; plain.colorMultiply(.white).brightness(1).offset(x: cos(a) * e, y: sin(a) * e) }
            plain
        }
        .compositingGroup().shadow(color: .black.opacity(0.28), radius: side * 0.012, y: side * 0.008)
    }
}
