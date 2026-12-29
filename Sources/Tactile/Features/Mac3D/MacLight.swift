import AppKit
import Metal
import SceneKit
import simd

/// What makes the 3D look real: a photo studio with true brightness, a lamp that throws shadows, dark where things meet, and the texture of every surface.
extension MacStage {
    static let device = MTLCreateSystemDefaultDevice()

    /// The studio, unrolled: a dim room with a few very bright soft boxes. Metal and glass show them as crisp highlights, which paint with a maximum of white never can.
    static let studio: MTLTexture? = {
        let N = 256; var px = [Float16](repeating: 1, count: N * N * 4 * 6)
        func soft(_ d: Double, _ e: Double) -> Double { let t = min(max(0.5 - d / e, 0), 1); return t * t * (3 - 2 * t) }
        /// Around in degrees, up in degrees, half its width and height, its edge, how bright, its colour.
        let lamps: [(Double, Double, Double, Double, Double, Double, SIMD3<Double>)] = [
            (-62, 50, 30, 9, 6, 6.0, [1, 0.97, 0.92]), (48, 56, 34, 8, 6, 5.0, [1, 0.98, 0.96]), (0, 88, 180, 5, 9, 1.8, [1, 1, 1]),
            (128, 26, 5, 26, 4, 7.5, [0.80, 0.90, 1]), (-140, 24, 6, 28, 4, 6.5, [1, 0.80, 0.60]), (8, 20, 3.2, 15, 3, 3.4, [1, 0.95, 0.9]), (5, 4, 60, 7, 18, 1.0, [1, 0.98, 0.95]), (180, 25, 62, 6, 20, 1.6, [1, 0.97, 0.94]), (178, 46, 24, 6, 6, 3.0, [1, 1, 1])]
        px.withUnsafeMutableBufferPointer { out in let o = out.baseAddress!
            DispatchQueue.concurrentPerform(iterations: N * 6) { row in
                let f = row / N, v = 1 - (Double(row % N) + 0.5) / Double(N) * 2
                for x in 0..<N {
                    let u = (Double(x) + 0.5) / Double(N) * 2 - 1
                    let d: SIMD3<Double> = switch f { case 0: [1, v, -u]; case 1: [-1, v, u]; case 2: [u, 1, -v]; case 3: [u, -1, v]; case 4: [u, v, 1]; default: [-u, v, -1] }
                    let n = simd_normalize(d), up = asin(n.y) * 180 / .pi, a = atan2(n.x, n.z) * 180 / .pi, h = up / 90
                    var c = h > 0 ? SIMD3(0.30, 0.30, 0.32) * (0.55 + 0.75 * h) : SIMD3(0.27, 0.23, 0.20) * (0.55 - 0.25 * h)
                    c += SIMD3(0.20, 0.185, 0.17) * exp(-up * up / 160) // the horizon
                    for l in lamps { var q = abs(a - l.0); if q > 180 { q = 360 - q }; let dx = (q - l.2) * max(cos(up * .pi / 180), 0.05), dy = abs(up - l.1) - l.3; c += l.6 * l.5 * soft(dx, l.4) * soft(dy, l.4) }
                    let i = (row * N + x) * 4; o[i] = Float16(c.x); o[i + 1] = Float16(c.y); o[i + 2] = Float16(c.z)
                }
            }
        }
        let d = MTLTextureDescriptor.textureCubeDescriptor(pixelFormat: .rgba16Float, size: N, mipmapped: false); d.usage = .shaderRead
        guard let t = device?.makeTexture(descriptor: d) else { return nil }
        px.withUnsafeBytes { for f in 0..<6 { t.replace(region: MTLRegionMake2D(0, 0, N, N), mipmapLevel: 0, slice: f, withBytes: $0.baseAddress! + f * N * N * 8, bytesPerRow: N * 8, bytesPerImage: N * N * 8) } }; return t
    }()

    func light() {
        scene.lightingEnvironment.contents = Self.studio; scene.lightingEnvironment.intensity = 0.8
        let c = eye.camera!
        c.wantsHDR = true; c.wantsExposureAdaptation = false; c.exposureOffset = 0; c.whitePoint = 1.0; c.averageGray = 0.18; c.contrast = 0.06; c.saturation = 1.06
        c.bloomIntensity = 0.12; c.bloomThreshold = 1.1; c.bloomBlurRadius = 9
        c.screenSpaceAmbientOcclusionIntensity = 0.7; c.screenSpaceAmbientOcclusionRadius = 2.4; c.screenSpaceAmbientOcclusionBias = 0.25; c.screenSpaceAmbientOcclusionDepthThreshold = 0.4; c.screenSpaceAmbientOcclusionNormalThreshold = 0.3
        // the lamp over the left shoulder
        let sun = SCNNode(), l = SCNLight(); sun.light = l; l.type = .directional; l.intensity = 560; l.color = NSColor(red: 1, green: 0.95, blue: 0.88, alpha: 1)
        l.castsShadow = true; l.shadowMode = .forward; l.shadowMapSize = CGSize(width: 4096, height: 4096); l.shadowSampleCount = 16; l.shadowRadius = 5; l.shadowColor = NSColor(white: 0, alpha: 0.72); l.shadowBias = 2
        l.automaticallyAdjustsShadowProjection = true; l.maximumShadowDistance = 700
        sun.eulerAngles = SCNVector3(-1.02, -0.62, 0); scene.rootNode.addChildNode(sun)
    }
}

extension MacModel {
    /// The Mac in a polished floor: the same shapes upside down, fading with the depth. A MacBook only; it hides when a desk stands there.
    func mirror() {
        guard kind.laptop else { return }
        let floor = -0.16, all = SCNNode(); all.name = "shadow"; all.scale = SCNVector3(1, -1, 1); all.position.y = CGFloat(2 * floor); var seen: [ObjectIdentifier: SCNMaterial] = [:]
        func faint(_ m: SCNMaterial) -> SCNMaterial {
            if let f = seen[ObjectIdentifier(m)] { return f }; let f = m.copy() as! SCNMaterial; f.isDoubleSided = true; var c = f.shaderModifiers ?? [:]
            c[.fragment] = "float wy = (scn_frame.inverseViewTransform * float4(_surface.position, 1.0)).y;\nfloat fk = 0.36 * exp((wy + 0.16) * 0.24); _output.color = float4(_output.color.rgb * fk * 0.34, _output.color.a * fk);"; f.shaderModifiers = c; seen[ObjectIdentifier(m)] = f; return f
        }
        func twin(_ n: SCNNode) -> SCNNode {
            let t = SCNNode(); t.simdTransform = n.simdTransform; t.renderingOrder = -4; t.castsShadow = false
            if let g = n.geometry, n.name != "shadow" { let c = g.copy() as! SCNGeometry; c.materials = g.materials.map(faint); t.geometry = c }
            for k in n.childNodes where !k.isHidden && k !== notch { t.addChildNode(twin(k)) }; return t
        }
        let l = twin(lid); all.addChildNode(twin(base)); all.addChildNode(l); twinLid = l; twins = all; root.addChildNode(all)
        // the picture on the screen changes: the twin shows the same one
        if let m = paint["screen"].flatMap({ seen[ObjectIdentifier($0)] }) { twinScreen = m }
    }
}

/// The feel of a surface, worked out for every point of it: no pictures, and no seams on any shape.
enum Finish {
    case beads, plastic, wood, cloth, leather, glass, gloss, fur, knit, paper, clay, leaf, grain, soil, satin

    private static let noise = """
    static float tk_h(float3 p) { p = fract(p * 0.3183099 + 0.1); p *= 17.0; return fract(p.x * p.y * p.z * (p.x + p.y + p.z)); }
    static float tk_n(float3 x) { float3 i = floor(x), f = fract(x); f = f * f * (3.0 - 2.0 * f); return mix(mix(mix(tk_h(i), tk_h(i + float3(1,0,0)), f.x), mix(tk_h(i + float3(0,1,0)), tk_h(i + float3(1,1,0)), f.x), f.y), mix(mix(tk_h(i + float3(0,0,1)), tk_h(i + float3(1,0,1)), f.x), mix(tk_h(i + float3(0,1,1)), tk_h(i + float3(1,1,1)), f.x), f.y), f.z); }
    #pragma body
    float3 q = (scn_node.inverseModelViewTransform * float4(_surface.position, 1.0)).xyz;
    float px = max(length(fwidth(q)), 1e-5);

    """
    /// Bumps of a size in cm. Where one is smaller than a pixel it fades, so nothing glitters.
    private static func bump(_ size: Double, _ deep: Double) -> String { "{ float k = clamp(\(size) / px * 0.7 - 0.35, 0.0, 1.0); float3 g = q / \(size); float3 b = float3(tk_n(g), tk_n(g + 31.7), tk_n(g + 71.3)) - 0.5; _surface.normal = normalize(_surface.normal + b * \(deep) * k); }\n" }
    private var code: String {
        switch self {
        case .beads: Self.bump(0.045, 0.16) + "_surface.roughness *= 0.97 + 0.06 * tk_n(q * 0.9);\n"
        case .plastic: Self.bump(0.05, 0.13) + "_surface.roughness *= 0.94 + 0.12 * tk_n(q * 0.8);\n"
        case .leather: Self.bump(0.22, 0.42) + Self.bump(0.06, 0.2) + "_surface.roughness *= 0.85 + 0.35 * tk_n(q * 4.0);\n"
        // paint and glaze are never quite even
        case .gloss: Self.bump(0.5, 0.03) + "_surface.roughness = clamp(_surface.roughness * (0.8 + 0.4 * tk_n(q * 0.7)), 0.04, 1.0);\n"
        // hair lies in one direction, and its tips catch the light at the edges
        case .fur: "{ float k = clamp(0.12 / px * 0.7 - 0.25, 0.0, 1.0); float3 g = q * float3(9.0, 9.0, 2.6); float a = tk_n(g), b = tk_n(g * 2.3 + 17.0); _surface.normal = normalize(_surface.normal + (float3(a, b, tk_n(g + 41.0)) - 0.5) * 0.75 * k); _surface.diffuse.rgb *= 0.8 + 0.4 * mix(0.5, a * 0.6 + b * 0.4, k); _surface.diffuse.rgb *= 0.88 + 0.24 * tk_n(q * 0.35); float e = pow(1.0 - saturate(dot(_surface.normal, _surface.view)), 3.0); _surface.emission.rgb += _surface.diffuse.rgb * e * 0.28; }\n"
        case .knit: "{ float k = clamp(0.14 / px * 0.7 - 0.3, 0.0, 1.0); float3 on = abs((scn_node.inverseModelViewTransform * float4(_surface.normal, 0.0)).xyz); float2 w = (on.y > max(on.x, on.z) ? q.xz : on.x > on.z ? q.zy : q.xy) * 22.0; float h = sin(w.x + w.y) * sin(w.x - w.y); _surface.diffuse.rgb *= mix(1.0, 0.72 + 0.5 * h * h, k); _surface.normal = normalize(_surface.normal + float3(cos(w.x + w.y), cos(w.x - w.y), 0.0) * 0.22 * k); }\n"
        case .paper: "{ float k = clamp(0.05 / px * 0.7 - 0.3, 0.0, 1.0); float l = tk_n(float3(1.3, q.y * 38.0, 2.1)); _surface.diffuse.rgb *= mix(0.95, 0.8 + 0.28 * l, k); }\n"
        case .clay: Self.bump(0.3, 0.1) + Self.bump(0.07, 0.16) + "_surface.diffuse.rgb *= 0.9 + 0.2 * tk_n(q * float3(0.6, 2.4, 0.6));\n"
        case .leaf: Self.bump(0.5, 0.12) + "_surface.diffuse.rgb *= 0.78 + 0.44 * tk_n(q * 0.55);\n"
        case .grain: "{ float3 g = q * float3(2.6, 0.22, 2.6); float r = tk_n(g) * 5.0 + q.x * 0.6; float l = 0.5 + 0.5 * sin(r * 6.2832); float f = tk_n(q * float3(16.0, 0.8, 16.0)); _surface.diffuse.rgb *= 0.74 + 0.26 * l + 0.14 * f; _surface.roughness = clamp(_surface.roughness * (1.2 - 0.35 * l), 0.1, 1.0); }\n"
        case .satin: Self.bump(0.03, 0.06) + "_surface.roughness *= 0.96 + 0.08 * tk_n(q * 0.9);\n"
        case .soil: Self.bump(0.35, 0.9) + "_surface.diffuse.rgb *= 0.55 + 0.9 * tk_n(q * 3.0);\n"
        case .glass: "_surface.roughness = clamp(_surface.roughness + 0.018 * tk_n(q * 0.5), 0.0, 1.0);\n"
        // light and dark fibres are not equally smooth, and not equally high
        case .wood: "float lum = dot(_surface.diffuse.rgb, float3(0.3, 0.59, 0.11)); float3 dp1 = dfdx(_surface.position), dp2 = dfdy(_surface.position); float2 dl = float2(dfdx(lum), dfdy(lum)); float3 nn = _surface.normal; float3 r1 = cross(dp2, nn), r2 = cross(nn, dp1); float det = dot(dp1, r1); float3 gr = sign(det) * (dl.x * r1 + dl.y * r2); float ff = clamp(0.12 / px, 0.0, 1.0); _surface.normal = normalize(abs(det) * nn - gr * 0.22 * ff);\n_surface.roughness = clamp(_surface.roughness * (1.45 - lum * 0.95) + 0.1 * (tk_n(q * 0.6) - 0.5), 0.08, 1.0);\n"
        case .cloth: "float k = clamp(0.09 / px * 0.7 - 0.3, 0.0, 1.0); float2 w = q.xy * 34.0; float warp = sin(w.x) * 0.5 + 0.5, weft = sin(w.y) * 0.5 + 0.5; float over = step(0.5, fract((floor(w.x / 6.2832) + floor(w.y / 6.2832)) * 0.5)); _surface.diffuse.rgb *= mix(1.0, 0.72 + 0.42 * mix(warp, weft, over), k); _surface.diffuse.rgb *= 0.93 + 0.14 * tk_n(q * 1.7);\n"
        }
    }
    func put(on m: SCNMaterial) { var s = m.shaderModifiers ?? [:]; s[.surface] = Self.noise + code; m.shaderModifiers = s }
}

extension Finish {
    /// By the name of a material, or by how it shines.
    static func of(_ m: SCNMaterial) -> Finish? {
        if let n = m.name, let f = named[n] { return f }
        guard m.transparency > 0.99, let r = m.roughness.contents as? Double else { return nil }
        if (m.metalness.contents as? Double ?? 0) > 0.5 { return r > 0.25 ? .satin : nil }
        return r < 0.2 ? .glass : r < 0.36 ? .gloss : .plastic
    }
    private static let named: [String: Finish] = ["fur": .fur, "knit": .knit, "paper": .paper, "clay": .clay, "leaf": .leaf, "grain": .grain, "soil": .soil, "leather": .leather]
}

extension MacModel {
    /// Everything on the desk gets the feel of what it is made of.
    func dress(_ n: SCNNode) {
        let own = Set(paint.filter { $0.key != "caps" && $0.key != "shell" }.values.map(ObjectIdentifier.init)); var seen = Set<ObjectIdentifier>()
        n.enumerateHierarchy { k, _ in for m in k.geometry?.materials ?? [] where m.lightingModel == .physicallyBased && !own.contains(ObjectIdentifier(m)) && seen.insert(ObjectIdentifier(m)).inserted && m.shaderModifiers?[.surface] == nil { Finish.of(m)?.put(on: m) } }
    }

    /// Many small pieces that never move by themselves become one for each material: less to draw, the same to see.
    func join(_ t: SCNNode) {
        var same: [String: SCNMaterial] = [:], all: [String: [SCNNode]] = [:]
        func one(_ m: SCNMaterial) -> SCNMaterial {
            guard m.shaderModifiers?[.fragment] == nil, let d = m.diffuse.contents as? NSColor, !paint.values.contains(where: { $0 === m }) else { return m }
            for p in [m.normal, m.emission, m.multiply] where p.contents != nil && !(p.contents is NSColor) { return m }
            let k = "\(d)|\(m.metalness.contents ?? 0)|\(m.roughness.contents ?? 0)|\(m.clearCoat.contents ?? 0)|\(m.emission.contents ?? 0)|\(m.multiply.contents ?? 0)|\(m.isDoubleSided)|\(m.name ?? "")|\(m.diffuse.intensity)"
            if let o = same[k] { return o }; same[k] = m; return m
        }
        func walk(_ n: SCNNode) {
            guard n === t || !n.isHidden && n.opacity > 0.999 else { return }
            if n !== t, let g = n.geometry, n.renderingOrder == 0, n.morpher == nil, !g.materials.isEmpty, g.materials.allSatisfy({ $0.lightingModel == .physicallyBased && $0.transparency > 0.99 && $0.writesToDepthBuffer && $0.blendMode == .alpha }) {
                // only shapes that are made up alike, or some of them get lost
                let made = g.sources.map { "\($0.semantic.rawValue)\($0.componentsPerVector)\($0.bytesPerComponent)\($0.dataStride)" }.sorted().joined() + "\(g.elements.map { "\($0.primitiveType.rawValue)" }.joined())\(n.castsShadow)"
                all[made, default: []].append(n) }
            n.childNodes.forEach(walk)
        }
        walk(t)
        for (_, l) in all where l.count > 1 {
            let h = SCNNode()
            for n in l { let g = n.geometry!.copy() as! SCNGeometry; g.materials = n.geometry!.materials.map(one); let c = SCNNode(geometry: g); c.simdTransform = t.simdConvertTransform(matrix_identity_float4x4, from: n); h.addChildNode(c); n.geometry = nil }
            let f = h.flattenedClone(); f.castsShadow = l[0].castsShadow; t.addChildNode(f)
        }
    }
}
