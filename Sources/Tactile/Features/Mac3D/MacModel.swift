import AppKit
import SceneKit

/// The Mac on the page: a MacBook out of Resources/Mac (written by scripts/make_mac_model.sh), or a desktop Mac built in MacDesktops.swift. Sizes are in cm.
final class MacModel {
    let root = SCNNode()      // everything, so it can shake
    let base = SCNNode()      // the metal and what is fixed to it
    let deck = SCNNode()      // keys, trackpad and grilles: lifts off to look inside
    let lid = SCNNode()       // turns around the hinge
    let inside = SCNNode()    // battery, fans, board
    var keys: [SCNNode] = []
    var fans: [SCNNode] = []
    /// The other screens, and what lies on the desk. Shown where they matter.
    let screens = SCNNode(), gear = SCNNode()
    var faces: [CGDirectDisplayID: SCNMaterial] = [:]
    let kind: MacKind
    var style = DeskConfig()
    /// Its measures: W, D, T, LH, SW, SH, CHIN and so on.
    var size: [String: Double]
    /// Where the part that comes off stands, and which way it goes to show the inside.
    var home = SIMD3<Double>(0, 0, 0), away = SIMD3<Double>(0, 6, 0), fromBehind = false
    /// What throws a shadow on the desk: where, how wide and how deep.
    var shadows: [(Double, Double, Double, Double)] = []
    /// Where things are, for desktop Macs: the middle of the keyboard, of the pointer, of the Mac, and how high its lid lifts.
    var spots: [MacSpot: SIMD3<Double>] = [:]
    /// Where the first monitor is while the MacBook is closed: the middle of the picture's lower edge, and its size.
    var dock: (at: SIMD3<Double>, cm: CGSize)?
    /// What each thing on the desk is, by the name of its node.
    var things: [String: MacGadget] = [:]
    /// The caps of the mechanical keyboard, and the colours they have.
    var knob: SCNNode?, caps: [SCNNode] = [], capLook: KeycapLook?, board: (look: ThingLook, plan: BoardPlan)?
    /// How deep they go, and where they stand.
    var dip = 0.34, rise = 0.12
    /// What can be moved over the desk with the pointer, by name; what moves by itself; and the desk under it all, which does not shake with the Mac.
    var movable: [String: SCNNode] = [:], alive: [(Double) -> Void] = []
    let ground = SCNNode()
    /// How far the desk goes: half its width, its front and its back edge. And whether somebody is arranging it.
    var bench = (72.0, 33.0, -54.0), arranged = false
    /// The soft shadow under the Mac.
    let shade = SCNNode()
    /// The notch grows out of the Mac's own screen, or out of the monitor of a closed Mac.
    var perch: (node: SCNNode, at: SCNVector3)?, nest = SCNVector3(0, 0, 0)
    /// Its reflection in the floor.
    var twins: SCNNode?, twinLid: SCNNode?, twinScreen: SCNMaterial?
    /// How big everything is, from its own middle; the side with the stickers; and what the camera looks at while the desk is being arranged.
    var extent: [String: (SIMD3<Double>, SIMD3<Double>)] = [:], back = CGSize(width: 31, height: 21), backNode: SCNNode?, focus: String?
    /// The row beside the Mac: where it starts, where it starts when iPads stand there too, which way it goes, and who is in it, how wide.
    var line: (from: Double, padded: Double, way: Double, all: [(name: String, w: Double)]) = (0, 0, 1, [])
    let notch = SCNNode()     // the notch on the screen, which can grow
    let plug = SCNNode(), waves = SCNNode(), shock = SCNNode()
    let light = SCNMaterial() // of the plug
    var paint: [String: SCNMaterial]
    var screenSize = CGSize(width: 30, height: 20)

    private struct Head: Decodable {
        struct Part: Decodable { let name, mat: String, lid: Bool, m: [Float], v, n, i, k: Int, uv: Bool }
        let mac: [String: Double], hinge: [Double], caps: [[Double]], parts: [Part], pictures: [String: String]
    }

    static func file(_ n: String) -> URL? {
        if let u = Bundle.main.url(forResource: n, withExtension: "model", subdirectory: "Mac") { return u }
        #if DEBUG // run straight from the build folder
        return URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent("../../../../Resources/Mac/\(n).model").standardizedFileURL
        #else
        return nil
        #endif
    }

    /// The file is read once: the desk is built anew whenever something on it changes.
    private static var read: (name: String, data: Data)?
    private static func raw(_ n: String) -> Data? {
        if let r = read, r.name == n { return r.data }
        guard let u = file(n), let z = try? Data(contentsOf: u), let d = try? (z as NSData).decompressed(using: .zlib) as Data else { return nil }
        read = (n, d); return d
    }

    init?(_ kind: MacKind = .here, desk: MacDesk = MacDesk()) {
        // a desktop Mac borrows the keys
        guard let d = Self.raw(kind.laptop ? kind.body.rawValue : "pro14"), d.count > 16 else { return nil }
        self.kind = kind; style = desk.style
        func int(_ at: Int) -> Int { d.withUnsafeBytes { Int($0.loadUnaligned(fromByteOffset: at, as: UInt32.self)) } }
        let h = int(4), f = int(8), n = int(12)
        guard int(0) == 0x3343414d, d.count == 16 + h + (f + n) * 4, let head = try? JSONDecoder().decode(Head.self, from: d.subdata(in: 16..<16 + h)) else { return nil }
        func picture(_ k: String) -> NSImage? { head.pictures[k].flatMap { $0.split(separator: ",").last }.flatMap { Data(base64Encoded: String($0)) }.flatMap(NSImage.init(data:)) }

        var paint: [String: SCNMaterial] = [:]
        func metal(_ k: String, _ white: Double, _ metalness: Double, _ rough: Double, coat: Double = 0, tint: NSColor? = nil) {
            let m = SCNMaterial(); m.lightingModel = .physicallyBased
            m.diffuse.contents = tint ?? NSColor(white: white, alpha: 1); m.metalness.contents = metalness; m.roughness.contents = rough
            m.clearCoat.contents = coat; m.clearCoatRoughness.contents = 0.2; paint[k] = m
        }
        let skin = kind.finish.rgb, web = (head.mac["WEB"] ?? 0) > 0 && kind.laptop, neo = kind.body == .neo13
        metal("alu", 0, 1, 0.36, coat: 0.15, tint: MacFinish.color(skin)); metal("pad", 0, 1, 0.28, coat: 0.4, tint: MacFinish.color(skin, 1.04))
        metal("well", 0.02, web ? 1 : 0, web ? 0.4 : 0.9, tint: web ? MacFinish.color(skin, 0.9) : nil)
        metal("key", 0.045, 0, 0.62, tint: neo ? MacFinish.color(kind.finish.pale) : nil)
        metal("hinge", 0, 0.9, 0.42, tint: MacFinish.color(skin * 0.4 + SIMD3(repeating: 0.05))); metal("cut", 0, 1, 0.22, tint: MacFinish.color(skin, 0.72)); metal("glass", 0.015, 0, 0.08, coat: 1); metal("lens", 0, 0.6, 0.15, tint: NSColor(red: 0.08, green: 0.13, blue: 0.23, alpha: 1))
        metal("port", 0.02, 0, 0.7); metal("mirror", 1, 1, 0.05); metal("feet", 0.07, 0, 0.9); metal("black", 0, 0, 1)
        func flat(_ k: String, _ c: Any?) { let m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = c; m.isDoubleSided = true; paint[k] = m }
        flat("screen", NSColor.black); flat("grille", picture("grille")); flat("legends", picture("legends")); flat("black", NSColor.black); flat("glow", NSColor.white)
        paint["grille"]!.transparency = 0.6; paint["grille"]!.writesToDepthBuffer = false
        paint["legends"]!.writesToDepthBuffer = false; paint["legends"]!.diffuse.mipFilter = .linear; paint["legends"]!.diffuse.maxAnisotropy = 8; paint["grille"]!.diffuse.mipFilter = .linear
        if neo { paint["legends"]!.multiply.contents = MacFinish.color(skin * 0.42) }
        self.paint = paint; size = head.mac

        let floats = 16 + h, ints = floats + f * 4
        func geometry(_ p: Head.Part) -> SCNGeometry {
            let stride = (p.uv ? 8 : 6) * 4, block = d.subdata(in: floats + p.v * 4..<floats + p.v * 4 + p.n * stride)
            func source(_ s: SCNGeometrySource.Semantic, _ c: Int, _ at: Int) -> SCNGeometrySource { SCNGeometrySource(data: block, semantic: s, vectorCount: p.n, usesFloatComponents: true, componentsPerVector: c, bytesPerComponent: 4, dataOffset: at * 4, dataStride: stride) }
            let e = SCNGeometryElement(data: d.subdata(in: ints + p.i * 4..<ints + (p.i + p.k) * 4), primitiveType: .triangles, primitiveCount: p.k / 3, bytesPerIndex: 4)
            return SCNGeometry(sources: [source(.vertex, 3, 0), source(.normal, 3, 3)] + (p.uv ? [source(.texcoord, 2, 6)] : []), elements: [e])
        }
        for n in [base, deck, lid, inside, plug, waves, screens, gear] { root.addChildNode(n) }
        lid.position = SCNVector3(head.hinge[0], head.hinge[1], head.hinge[2])
        let board = kind.laptop ? deck : SCNNode()
        var cap: SCNGeometry?
        for p in head.parts {
            let g = geometry(p); g.materials = [paint[p.mat] ?? paint["alu"]!]
            if p.name == "key" { cap = g; continue }
            if !kind.laptop { continue }
            let n = SCNNode(geometry: g), m = p.m
            n.simdTransform = simd_float4x4(SIMD4(m[0], m[1], m[2], m[3]), SIMD4(m[4], m[5], m[6], m[7]), SIMD4(m[8], m[9], m[10], m[11]), SIMD4(m[12], m[13], m[14], m[15]))
            if p.mat == "grille" { n.renderingOrder = 3 }
            (p.lid ? lid : p.name == "pad" || p.mat == "grille" ? deck : base).addChildNode(n)
        }
        // every key on its own, with its letter, so it can go down
        let wide = 27.46, deep = head.mac["deep"] ?? 11.48, T = kind.laptop ? head.mac["T"] ?? 1.02 : 0, wellZ = kind.laptop ? head.mac["wellZ"] ?? 0 : 0
        for c in head.caps {
            let key = SCNNode(); key.position = SCNVector3(c[0] - wide / 2, 0, wellZ - deep / 2 + c[1])
            let body = SCNNode(geometry: cap); body.position.y = CGFloat(T - 0.15); body.scale = SCNVector3(c[2], 1, c[3]); key.addChildNode(body)
            let w = c[2] / 2, z = c[3] / 2, y = T + 0.009, corners = [(-w, -z), (w, -z), (w, z), (-w, z)]
            let g = SCNGeometry(sources: [SCNGeometrySource(vertices: corners.map { SCNVector3($0.0, y, $0.1) }), SCNGeometrySource(textureCoordinates: corners.map { CGPoint(x: (c[0] + $0.0) / wide, y: (c[1] + $0.1) / deep) })],
                                elements: [SCNGeometryElement(indices: [Int32](arrayLiteral: 0, 2, 1, 0, 3, 2), primitiveType: .triangles)])
            g.materials = [paint["legends"]!]; let sign = SCNNode(geometry: g); sign.renderingOrder = 2; key.addChildNode(sign)
            keys.append(key); board.addChildNode(key)
        }
        if kind.laptop {
            screenSize = CGSize(width: size["SW"] ?? 30, height: size["SH"] ?? 20)
            let W = size["W"]!, D = size["D"]!
            growingNotch(top: (size["CHIN"] ?? 1.32) + screenSize.height); laptopInsides()
            cable(SCNVector3(-W / 2, plugY, (size["PORT"] ?? 2.7) - D / 2)); rings([-W / 2 + 1, W / 2 - 1], T, wellZ)
            around(desk, keys: board); shadows = [(0, 0, W, D)]
        } else { desktop(board, desk) }
        rest(&stillKeys, keys); rest(&stillCaps, caps); furnish(desk)
    }

    /// The keys in few pieces, there as long as none of them moves: that is a lot less to draw.
    private(set) var stillKeys: [SCNNode] = [], stillCaps: [SCNNode] = []
    private func rest(_ out: inout [SCNNode], _ all: [SCNNode]) {
        guard let p = all.first?.parent, all.allSatisfy({ $0.parent === p }) else { return }
        out = Self.fused(all); out.forEach(p.addChildNode); all.forEach { $0.isHidden = true }
    }
    static func moving(_ yes: Bool, _ all: [SCNNode], _ still: [SCNNode]) { guard let s = still.first, s.isHidden != yes else { return }; still.forEach { $0.isHidden = yes }; all.forEach { $0.isHidden = !yes } }

    /// All shapes of some nodes as one shape for every material, where their parent is.
    static func fused(_ nodes: [SCNNode]) -> [SCNNode] {
        struct Part { var v: [SIMD3<Float>] = [], n: [SIMD3<Float>] = [], t: [SIMD2<Float>] = [], i: [Int32] = [], m: SCNMaterial, order: Int }
        var parts: [Part] = []
        func floats(_ s: SCNGeometrySource, _ k: Int) -> SIMD3<Float> {
            let o = s.dataOffset + k * s.dataStride, c = min(s.componentsPerVector, 3); var r = SIMD3<Float>()
            s.data.withUnsafeBytes { b in for j in 0..<c { r[j] = s.bytesPerComponent == 8 ? Float(b.loadUnaligned(fromByteOffset: o + j * 8, as: Double.self)) : b.loadUnaligned(fromByteOffset: o + j * 4, as: Float.self) } }; return r
        }
        func walk(_ n: SCNNode, _ up: simd_float4x4) {
            if n.isHidden { return }; let x = up * n.simdTransform
            if let g = n.geometry, let m = g.firstMaterial, let v = g.sources(for: .vertex).first {
                let i = parts.firstIndex { $0.m === m && $0.order == n.renderingOrder } ?? { parts.append(Part(m: m, order: n.renderingOrder)); return parts.count - 1 }()
                let base = Int32(parts[i].v.count), nn = g.sources(for: .normal).first, tt = g.sources(for: .texcoord).first, q = simd_float3x3(SIMD3(x.columns.0.x, x.columns.0.y, x.columns.0.z), SIMD3(x.columns.1.x, x.columns.1.y, x.columns.1.z), SIMD3(x.columns.2.x, x.columns.2.y, x.columns.2.z)).inverse.transpose
                for k in 0..<v.vectorCount { let p = x * SIMD4(floats(v, k), 1); parts[i].v.append(SIMD3(p.x, p.y, p.z)); parts[i].n.append(nn.map { simd_normalize(q * floats($0, k)) } ?? simd_normalize(q * SIMD3(0, 1, 0))); let t = tt.map { floats($0, k) } ?? .zero; parts[i].t.append(SIMD2(t.x, t.y)) }
                for e in g.elements where e.primitiveType == .triangles { e.data.withUnsafeBytes { b in for k in 0..<(e.primitiveCount * 3) { parts[i].i.append(base + (e.bytesPerIndex == 2 ? Int32(b.loadUnaligned(fromByteOffset: k * 2, as: UInt16.self)) : e.bytesPerIndex == 1 ? Int32(b[k]) : b.loadUnaligned(fromByteOffset: k * 4, as: Int32.self))) } } }
            }
            n.childNodes.forEach { walk($0, x) }
        }
        nodes.forEach { walk($0, matrix_identity_float4x4) }
        return parts.map { p in
            let g = SCNGeometry(sources: [SCNGeometrySource(vertices: p.v.map { SCNVector3($0) }), SCNGeometrySource(normals: p.n.map { SCNVector3($0) }), SCNGeometrySource(textureCoordinates: p.t.map { CGPoint(x: Double($0.x), y: Double($0.y)) })], elements: [SCNGeometryElement(indices: p.i, primitiveType: .triangles)])
            g.materials = [p.m]; let n = SCNNode(geometry: g); n.renderingOrder = p.order; return n
        }
    }

    // MARK: Extras the landing page doesn't have

    func solid(_ c: NSColor, metal: Double = 0, rough: Double = 0.5, glow: NSColor? = nil) -> SCNMaterial {
        let m = SCNMaterial(); m.lightingModel = .physicallyBased; m.diffuse.contents = c; m.metalness.contents = metal; m.roughness.contents = rough
        if let glow { m.emission.contents = glow }
        return m
    }
    @discardableResult func box(_ w: Double, _ h: Double, _ d: Double, _ r: Double, _ m: SCNMaterial, _ x: Double, _ y: Double, _ z: Double, in parent: SCNNode) -> SCNNode {
        let g = SCNBox(width: w, height: h, length: d, chamferRadius: r); g.materials = [m]; let n = SCNNode(geometry: g); n.position = SCNVector3(x, y, z); parent.addChildNode(n); return n
    }

    func growingNotch(top: Double) {
        let p = SCNPlane(width: 1, height: 1); p.materials = [SCNMaterial()]; p.firstMaterial?.lightingModel = .constant
        notch.geometry = p; notch.pivot = SCNMatrix4MakeTranslation(0, 0.5, 0); notch.position = SCNVector3(0, top + 0.12, 0.07); notch.scale = SCNVector3(kind.oled ? 1.9 : 2.6, 0.55, 1); notch.opacity = 0; notch.renderingOrder = 4
        lid.addChildNode(notch)
    }

    /// The charger's cable, waiting beside its port.
    func cable(_ at: SCNVector3, round: Bool = false) {
        plug.opacity = 0; plug.position = at; rest = at
        let head = solid(MacFinish.color(kind.cable.rgb), metal: 1, rough: 0.34), cord = solid(MacFinish.color(kind.cable == .silver ? [0.93, 0.93, 0.93] : kind.cable.rgb * 0.92 + SIMD3(repeating: 0.05)), rough: 0.72)
        light.lightingModel = .constant; light.diffuse.contents = NSColor.orange
        if kind.magSafe {
            // the wide head of MagSafe with its light, and the neck where the cord goes in
            box(0.62, 0.42, 1.98, 0.2, head, -0.33, 0, 0, in: plug); box(0.16, 0.02, 0.16, 0.01, light, -0.36, 0.212, 0.66, in: plug)
            let neck = SCNCylinder(radius: 0.21, height: 0.7); neck.materials = [cord]; let n = SCNNode(geometry: neck); n.eulerAngles.z = .pi / 2; n.position = SCNVector3(-0.95, 0, 0); plug.addChildNode(n)
        } else if !kind.laptop {
            // a thick plug at the back, on the iMac a flat round one
            if kind.body == .imac { let c = SCNCylinder(radius: 1.45, height: 0.9); c.materials = [solid(NSColor(white: 0.93, alpha: 1), rough: 0.4)]; let n = SCNNode(geometry: c); n.eulerAngles.z = .pi / 2; n.position = SCNVector3(-0.45, 0, 0); plug.addChildNode(n) }
            else { cord.diffuse.contents = NSColor(white: 0.07, alpha: 1); box(2.2, 1.05, 1.85, 0.35, solid(NSColor(white: 0.06, alpha: 1), rough: 0.55), -0.95, 0, 0, in: plug) }
            light.diffuse.contents = NSColor.clear
        } else {
            let white = solid(NSColor(white: 0.93, alpha: 1), rough: 0.45)
            box(0.7, 0.24, 0.82, 0.11, head, 0.1, 0, 0, in: plug); box(1.9, 0.62, 1.16, 0.28, white, -1.1, 0, 0, in: plug); box(0.12, 0.02, 0.12, 0.01, light, -1.3, 0.31, 0, in: plug)
        }
        let path = (0...48).map { i -> SIMD3<Float> in let t = Float(i) / 48; return SIMD3(-0.9 - t * 17, -(Float(at.y) - 0.16) * smooth(min(t * (at.y > 5 ? 1.6 : 3), 1)), sin(t * 2.6) * -4.2 * t) }
        let g = Self.tube(path, radius: kind.laptop ? 0.165 : 0.3); g.materials = [cord]; plug.addChildNode(SCNNode(geometry: g))
    }
    /// Where the plug sits when it is in.
    private(set) var rest = SCNVector3(-15.65, 0.6, -8.3), waveY = 1.1

    /// Sound rising from the speakers, and the ring a knock sends over the desk.
    func rings(_ xs: [Double], _ y: Double, _ z: Double) {
        func ring(_ r: Double, _ pipe: Double) -> SCNNode { let g = SCNTorus(ringRadius: r, pipeRadius: pipe); g.ringSegmentCount = 96; let m = SCNMaterial(); m.lightingModel = .constant; m.diffuse.contents = NSColor(red: 1, green: 0.42, blue: 0.14, alpha: 1); m.writesToDepthBuffer = false; g.materials = [m]; let n = SCNNode(geometry: g); n.opacity = 0; return n }
        for x in xs { for _ in 0..<4 { let n = ring(1, 0.035); waveY = y + 0.1; n.position = SCNVector3(x, waveY, z); waves.addChildNode(n) } }
        for _ in 0..<2 { shock.addChildNode(ring(1, 0.012)) }
    }

    /// How high the ports of a MacBook are.
    var plugY: Double { (size["T"] ?? 1) * (size["py"] ?? 0.62) + ((size["wedge"] ?? 0) > 0 ? 0.06 : 0) }
    func smooth(_ t: Float) -> Float { t * t * (3 - 2 * t) }

    static func tube(_ p: [SIMD3<Float>], radius r: Float, sides: Int = 14) -> SCNGeometry {
        var v: [SCNVector3] = [], n: [SCNVector3] = [], idx: [Int32] = []
        for i in p.indices {
            let along = simd_normalize(p[min(i + 1, p.count - 1)] - p[max(i - 1, 0)]), a = simd_normalize(simd_cross(along, SIMD3(0, 1, 0.01))), b = simd_cross(along, a)
            for s in 0..<sides { let w = Float(s) / Float(sides) * 2 * .pi, d = a * cos(w) + b * sin(w); v.append(SCNVector3(p[i] + d * r)); n.append(SCNVector3(d)) }
        }
        for i in 0..<p.count - 1 { for s in 0..<sides { let a = Int32(i * sides + s), b = Int32(i * sides + (s + 1) % sides), k = Int32(sides); idx += [a, b, a + k, b, b + k, a + k] } }
        let g = SCNGeometry(sources: [SCNGeometrySource(vertices: v), SCNGeometrySource(normals: n)], elements: [SCNGeometryElement(indices: idx, primitiveType: .triangles)]); return g
    }
}
