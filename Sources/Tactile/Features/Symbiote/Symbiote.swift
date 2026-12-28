import AppKit
import MetalKit

struct SymbioteColours { var main = Tone(1, 0.35, 0.12), second = Tone(1, 0.7, 0.28), ink = Tone(0.05, 0.05, 0.06) }

/// Draws the body in two steps: every piece adds itself to a soft field, and the field's surface is lit like wet, dark liquid.
final class SymbiotePainter {
    static let shared = SymbiotePainter()
    let device = MTLCreateSystemDefaultDevice()
    let queue: MTLCommandQueue?
    private(set) var fields: MTLRenderPipelineState?, pipeline: MTLRenderPipelineState?
    private(set) var problem: String?

    private static let source = #"""
#include <metal_stdlib>
using namespace metal;
constant float K = 5.0, NIL = 0.0024788; // how far pieces melt into each other; what is left six K away
struct Splat { float2 a, b; float ra, rb, kind, extra; };
struct U { float4 size, card, skin, notch, main, second, ink, more; float4 holes[15]; }; // size: w h scale time · skin: radius flood tear shiver · notch: middle half height amount · more: churn burn alpha seed

static float2 lean(float2 p) { uint2 q = uint2(int2(p)) * uint2(1597334673u, 3812015801u); uint n = (q.x ^ q.y) * 1597334673u; n ^= n >> 15; return float2(n & 0xffffu, n >> 16) / 32767.5 - 1; }
static float noise(float2 p) { float2 i = floor(p), f = fract(p); f = f * f * f * (f * (f * 6 - 15) + 10); float2 o = float2(0, 1), g = p - i;
    return saturate(0.5 + 0.72 * mix(mix(dot(lean(i), g), dot(lean(i + o.yx), g - o.yx), f.x), mix(dot(lean(i + o), g - o), dot(lean(i + 1), g - 1), f.x), f.y)); }
static float box(float2 p, float2 h, float r) { r = min(r, min(h.x, h.y)); float2 b = abs(p) - h + r; return length(max(b, 0.0)) + min(max(b.x, b.y), 0.0) - r; }
static float most(float a, float b, float k) { float h = max(k - abs(a - b), 0.0) / k; return max(a, b) + h * h * k * 0.25; }

struct F { float4 at [[position]]; float2 p; uint i [[flat]]; };
vertex F spread(uint v [[vertex_id]], uint i [[instance_id]], const device Splat *l [[buffer(0)]], constant U &u [[buffer(1)]]) {
    Splat s = l[i]; float2 lo, hi; float far = 6 * K;
    if (s.kind < 0.5) { float r = max(s.ra, s.rb) + far; lo = min(s.a, s.b) - r; hi = max(s.a, s.b) + r; }
    else if (s.kind < 1.5) { lo = s.a - s.b - far; hi = s.a + s.b + far; } else { lo = u.card.xy - u.card.zw - far - 14; hi = u.card.xy + u.card.zw + far + 14; }
    F o; o.p = mix(lo, hi, float2(v & 1, v >> 1)); o.at = float4(o.p / u.size.xy * float2(2, -2) + float2(-1, 1), 0, 1); o.i = i; return o;
}
static float skin(float2 P, constant U &u) {
    float T = u.size.w, flood = u.skin.y, tear = u.skin.z, small = min(u.card.z, u.card.w); float2 q = P - u.card.xy; float a = atan2(q.y, q.x);
    float d = box(q, u.card.zw, u.skin.x) - 2.5 - u.skin.w * (0.6 * sin(a * 5 + T * 17) + 0.4 * sin(a * 9 - T * 23)), in = -d;
    if (flood < 1) { // closes from the rim, in fingers
        float n = noise(q / 34 + float2(T * 0.7, 9)) * 0.65 + noise(q / 13 - float2(3, T * 0.9)) * 0.35; d = most(d, in - flood * flood * (3 - 2 * flood) * (small * 1.5 + 40) * (0.72 + 0.7 * n), 7);
    }
    if (tear > 0) { // and gives way in holes with strings between them
        float2 w = q + 9 * (float2(noise(q / 40 + 5), noise(q / 40 + 17)) - 0.5); float f1 = 1e5, f2 = 1e5, e = tear * tear * (3 - 2 * tear);
        for (int i = 0; i < 15; i++) { float f = length(w - u.holes[i].xy * u.card.zw) - (60 * u.holes[i].z) * e; if (f < f1) { f2 = f1; f1 = f; } else if (f < f2) f2 = f; }
        float rim = 1 - saturate(in / small), local = saturate(tear * 1.75 - 0.72 * rim - 0.2 * noise(q / 34 + 40)), string = mix(12.0, -44.0, local * local) + 7 * (noise(q / 26) - 0.5) * (1 - local);
        d = most(d, -most(f1 + 42 - (length(u.card.zw) * 0.95 + 100) * local, string - (f2 - f1) * 0.5, 16), 4);
    }
    return d;
}
fragment float4 field(F in [[stage_in]], const device Splat *l [[buffer(0)]], constant U &u [[buffer(1)]]) {
    Splat s = l[in.i]; float d;
    if (s.kind < 0.5 && s.extra < 0.5) { // a link of a chain: links hand over to each other softly, so no joint shows
        float2 v = s.b - s.a, q = in.p - s.a; float L = max(length(v), 0.01), x = dot(q, v) / L, y = abs(q.x * v.y - q.y * v.x) / L, r = mix(s.ra, s.rb, saturate(x / L));
        float part = 1 / (1 + exp(clamp((x - L) / K, -30.0, 30.0))) - 1 / (1 + exp(clamp(x / K, -30.0, 30.0)));
        return max(exp(-max(y - r, -8 * K) / K) * part - NIL * 0.5, 0.0);
    }
    if (s.kind < 0.5) { float2 v = s.b - s.a, q = in.p - s.a; float h = saturate(dot(q, v) / max(dot(v, v), 1e-4)); d = length(q - v * h) - mix(s.ra, s.rb, h); }
    else if (s.kind < 1.5) d = box(in.p - s.a, s.b, s.ra); else d = skin(in.p, u);
    return max(exp(-max(d, -8 * K) / K) - NIL, 0.0);
}

struct V { float4 at [[position]]; };
vertex V full(uint i [[vertex_id]]) { float2 p = float2((i << 1) & 2, i & 2); V o; o.at = float4(p * 2 - 1, 0, 1); return o; }
constexpr sampler S(filter::linear, address::clamp_to_edge);
static float deep(float v) { return K * log(v + NIL); } // how far below the surface
static float smooth(texture2d<float> t, float2 p) { // four soft samples in place of sixteen, so the light has no corners
    float2 size = float2(t.get_width(), t.get_height()); p = p * size - 0.5; float2 f = fract(p); p -= f;
    float2 a = f * f, b = a * f, w0 = (1 - f) * (1 - f) * (1 - f) / 6, w1 = (4 - 6 * a + 3 * b) / 6, w3 = b / 6, w2 = 1 - w0 - w1 - w3, g0 = w0 + w1, g1 = w2 + w3, h0 = (p - 0.5 + w1 / g0) / size, h1 = (p + 1.5 + w3 / g1) / size;
    return (t.sample(S, h0).r * g0.x + t.sample(S, float2(h1.x, h0.y)).r * g1.x) * g0.y + (t.sample(S, float2(h0.x, h1.y)).r * g0.x + t.sample(S, h1).r * g1.x) * g1.y;
}
static float height(float in) { float x = saturate(in / 11); return 10 * sqrt(x * (2 - x)); }
static float flesh(float2 p, float2 w, float t) { return noise(p * float2(0.8, 1.25) + w + float2(0, t * 0.25)) * 0.8 + noise(p * 2.1 - w + 3) * 0.2; } // slow sinews under the surface
static float lamp(float2 r, float2 c, float2 h, float soft) { float2 d = smoothstep(h + soft, h - soft, abs(r - c)); return d.x * d.y; }
fragment float4 wet(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(1)]]) {
    float2 size = u.size.xy, P = in.at.xy / u.size.z, uv = P / size; float T = u.size.w;
    float rough = t.sample(S, uv).r, over = t.sample(S, uv - float2(1.5, 7) / size).r; if (rough < 0.002 && over < 0.002) return 0;
    float shade = 0.4 * pow(saturate(over - 0.01), 1.25);
    float depth = deep(smooth(t, uv)), a = smoothstep(-0.55, 0.55, depth * min(u.size.z, 2.0) * 0.6); if (a <= 0) return float4(0, 0, 0, shade) * u.more.z;
    float2 e = 1.2 / size; float2 g = float2(height(deep(smooth(t, uv + float2(e.x, 0)))) - height(deep(smooth(t, uv - float2(e.x, 0)))), height(deep(smooth(t, uv + float2(0, e.y)))) - height(deep(smooth(t, uv - float2(0, e.y))))) / 2.4;
    float2 q = P / 78, w = float2(noise(q * 0.6 + T * 0.4), noise(q * 0.6 + 7 - T * 0.34)) * 1.5; float f = flesh(q, w, T), body = saturate(depth / 14); float2 relief = float2(flesh(q + float2(0.03, 0), w, T) - f, flesh(q + float2(0, 0.03), w, T) - f) / 0.03 * 0.5 * body * (0.35 + 0.65 * u.more.x); g += relief;
    float3 n = normalize(float3(-g, 1)), r = float3(2 * n.z * n.xy, 2 * n.z * n.z - 1); float edge = 1 - n.z, fres = 0.05 + 0.95 * pow(edge, 3.0);
    // a studio around it: a long window above, a small one to the right, colour from below
    float window = lamp(r.xy, float2(-0.26, -0.6), float2(0.34, 0.07), 0.17) * (0.55 + 0.75 * saturate(0.5 - r.x)) + 0.4 * lamp(r.xy, float2(0.6, -0.3), float2(0.03, 0.14), 0.11) + 0.9 * pow(saturate(dot(r, normalize(float3(-0.35, -0.62, 0.7)))), 70.0), sky = pow(saturate(-r.y), 2.0) * 0.16 + 0.03 * f * body;
    float below = pow(saturate(dot(n.xy, normalize(float2(0.45, 0.9)))), 1.6), above = pow(saturate(dot(n.xy, normalize(float2(-0.6, -0.8)))), 2.0);
    float3 film = 0.5 + 0.5 * cos(6.283 * (edge * 1.3 + f * 0.35 + float3(0.0, 0.33, 0.67)));
    float3 c = u.ink.rgb * (0.35 + 0.5 * f) + window * (0.55 + 0.45 * fres) * mix(float3(1), u.second.rgb, 0.07) + sky * mix(float3(1), u.main.rgb, 0.35);
    c += u.main.rgb * (1.9 * below * fres + 0.3 * exp(-max(depth, 0.0) / 1.4)) + u.second.rgb * 0.5 * above * fres + film * u.main.rgb * 0.16 * edge;
    float veins = pow(1 - abs(2 * f - 1), 34.0) * body * u.more.x * smoothstep(0.45, 0.8, w.x / 1.5) * 1.6; c = mix(c, c + u.main.rgb * 0.5 * sky, 0.5) + u.main.rgb * veins * (0.13 + 0.1 * sin(T * 6 + P.y * 0.02)); // a glow from inside while it works
    float loose = max(smoothstep(u.notch.z - 1, u.notch.z + 11, P.y), smoothstep(u.notch.y - 3, u.notch.y + 20, abs(P.x - u.notch.x))); c *= loose; // black where it is still the notch
    c = mix(c, float3(1), u.more.y * 0.9);
    return float4(saturate(c) * a, a + shade * (1 - a)) * u.more.z;
}
"""#

    /// The same numbers the drawing code reads, in the same order.
    private struct Uniforms { var size, card, skin, notch, main, second, ink, more: SIMD4<Float> }

    private init() {
        queue = device?.makeCommandQueue()
        guard let device else { problem = "No graphics chip found"; return }
        do {
            let lib = try device.makeLibrary(source: Self.source, options: nil), f = MTLRenderPipelineDescriptor(), d = MTLRenderPipelineDescriptor()
            f.vertexFunction = lib.makeFunction(name: "spread"); f.fragmentFunction = lib.makeFunction(name: "field")
            let c = f.colorAttachments[0]!; c.pixelFormat = .r16Float; c.isBlendingEnabled = true; c.sourceRGBBlendFactor = .one; c.destinationRGBBlendFactor = .one; c.sourceAlphaBlendFactor = .one; c.destinationAlphaBlendFactor = .one
            fields = try device.makeRenderPipelineState(descriptor: f)
            d.vertexFunction = lib.makeFunction(name: "full"); d.fragmentFunction = lib.makeFunction(name: "wet"); d.colorAttachments[0].pixelFormat = .bgra8Unorm
            pipeline = try device.makeRenderPipelineState(descriptor: d)
        } catch { problem = "\(error)"; NSLog("Tactile: symbiote: \(error)") }
    }

    /// One number for each point of the screen; that is plenty for something this soft.
    func canvas(_ size: P2) -> MTLTexture? {
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .r16Float, width: max(Int(size.x), 1), height: max(Int(size.y), 1), mipmapped: false); d.usage = [.renderTarget, .shaderRead]; d.storageMode = .private
        return device?.makeTexture(descriptor: d)
    }

    func draw(_ y: SymbioteBody, _ c: SymbioteColours, scale: Double, on canvas: MTLTexture, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) {
        guard let device, let fields, let pipeline else { return }
        func v(_ a: Float, _ b: Float, _ c: Float, _ d: Float) -> SIMD4<Float> { SIMD4(a, b, c, d) }
        func t(_ t: Tone) -> SIMD4<Float> { v(Float(t.r), Float(t.g), Float(t.b), 0) }
        let l = y.splats(), (card, r) = y.held
        let u = Uniforms(size: v(y.size.x, y.size.y, Float(scale), y.clock), card: card, skin: v(r, y.flood, y.tear, y.shiver), notch: v(y.size.x / 2, y.notch.x / 2, y.notch.y, y.amount), main: t(c.main), second: t(c.second), ink: t(c.ink), more: v(y.churn, y.route == .ring ? y.fade : 0, y.route == .ring ? 1 - y.fade : 1, y.seed))
        var bytes = withUnsafeBytes(of: u) { Data($0) }; y.holes.withUnsafeBytes { bytes.append(contentsOf: $0) }
        let first = MTLRenderPassDescriptor(); first.colorAttachments[0].texture = canvas; first.colorAttachments[0].loadAction = .clear; first.colorAttachments[0].clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); first.colorAttachments[0].storeAction = .store
        if let e = b.makeRenderCommandEncoder(descriptor: first) {
            if !l.isEmpty, let buffer = l.withUnsafeBytes({ device.makeBuffer(bytes: $0.baseAddress!, length: $0.count, options: .storageModeShared) }) {
                e.setRenderPipelineState(fields); e.setVertexBuffer(buffer, offset: 0, index: 0); e.setFragmentBuffer(buffer, offset: 0, index: 0)
                bytes.withUnsafeBytes { e.setVertexBytes($0.baseAddress!, length: $0.count, index: 1); e.setFragmentBytes($0.baseAddress!, length: $0.count, index: 1) }
                e.drawPrimitives(type: .triangleStrip, vertexStart: 0, vertexCount: 4, instanceCount: l.count)
            }
            e.endEncoding()
        }
        guard let e = b.makeRenderCommandEncoder(descriptor: pass) else { return }
        e.setRenderPipelineState(pipeline); e.setFragmentTexture(canvas, index: 0)
        bytes.withUnsafeBytes { e.setFragmentBytes($0.baseAddress!, length: $0.count, index: 1) }
        e.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3); e.endEncoding()
    }

    /// One moment as a picture (blue, green, red, alpha), for tests.
    func still(_ y: SymbioteBody, _ c: SymbioteColours = SymbioteColours(), scale: Double = 1) -> (data: [UInt8], image: CGImage, seconds: Double)? {
        let w = Int(Double(y.size.x) * scale), h = Int(Double(y.size.y) * scale)
        guard let device, let queue, pipeline != nil, let field = canvas(y.size) else { return nil }
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: w, height: h, mipmapped: false); d.usage = [.renderTarget]; d.storageMode = .shared
        guard let t = device.makeTexture(descriptor: d), let b = queue.makeCommandBuffer() else { return nil }
        let pass = MTLRenderPassDescriptor(); pass.colorAttachments[0].texture = t; pass.colorAttachments[0].loadAction = .clear; pass.colorAttachments[0].clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); pass.colorAttachments[0].storeAction = .store
        draw(y, c, scale: scale, on: field, pass, b); b.commit(); b.waitUntilCompleted()
        var px = [UInt8](repeating: 0, count: w * h * 4); t.getBytes(&px, bytesPerRow: w * 4, from: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0)
        guard let p = CGDataProvider(data: Data(px) as CFData), let i = CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue), provider: p, decode: nil, shouldInterpolate: true, intent: .defaultIntent) else { return nil }
        return (px, i, b.gpuEndTime - b.gpuStartTime)
    }
}
