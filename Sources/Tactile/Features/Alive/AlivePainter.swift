import AppKit
import MetalKit
import TactileKit

/// What draws one actor.
protocol AliveBrush: AnyObject { func draw(scale: Double, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) }

/// Draws a picture of a panel on its way in or out.
final class AlivePainter {
    static let shared = AlivePainter()
    let device = MTLCreateSystemDefaultDevice()
    let queue: MTLCommandQueue?
    private(set) var pipes: [AliveStyle: MTLRenderPipelineState] = [:]
    private(set) var problem: String?
    var ready: Bool { pipes.count == AliveStyle.allCases.count - 1 }

    private static let source = #"""
#include <metal_stdlib>
using namespace metal;
// size: w h scale time · card: middle and halves · frame: x y w h · notch: middle half height, card's corner · anim: p veil amount seed · more: below ring grain clear · area: corners · point: x y there
struct U { float4 size, card, frame, notch, anim, main, second, ink, more, area, point, blob, neck; };
struct V { float4 at [[position]]; float2 p; float2 uv; float4 tone; };
constexpr sampler S(filter::linear, mip_filter::linear, address::clamp_to_zero);

static float2 lean(float2 p) { uint2 q = uint2(int2(p)) * uint2(1597334673u, 3812015801u); uint n = (q.x ^ q.y) * 1597334673u; n ^= n >> 15; return float2(n & 0xffffu, n >> 16) / 32767.5 - 1; }
static float noise(float2 p) { float2 i = floor(p), f = fract(p); f = f * f * f * (f * (f * 6 - 15) + 10); float2 o = float2(0, 1), g = p - i;
    return saturate(0.5 + 0.72 * mix(mix(dot(lean(i), g), dot(lean(i + o.yx), g - o.yx), f.x), mix(dot(lean(i + o), g - o), dot(lean(i + 1), g - 1), f.x), f.y)); }
static float box(float2 p, float2 h, float r) { r = min(r, min(h.x, h.y)); float2 b = abs(p) - h + r; return length(max(b, 0.0)) + min(max(b.x, b.y), 0.0) - r; }
static float ease(float t) { t = saturate(t); return t * t * (3 - 2 * t); }
static float spring(float s, float freq, float damp) { s = saturate(s); return mix(1 - exp(-damp * s) * cos(freq * s), 1.0, ease((s - 0.75) / 0.25)); }
static float melt(float a, float b, float k) { float h = max(k - abs(a - b), 0.0) / k; return min(a, b) - h * h * k * 0.25; }
static float4 place(float2 P, constant U &u) { return float4(P / u.size.xy * float2(2, -2) + float2(-1, 1), 0, 1); }
static float4 look(texture2d<float> t, float2 P, constant U &u) { return t.sample(S, (P - u.frame.xy) / u.frame.zw, level(0)); }

vertex V sheet(uint v [[vertex_id]], constant U &u [[buffer(0)]]) { V o; o.p = mix(u.area.xy, u.area.zw, float2(v & 1, v >> 1)); o.at = place(o.p, u); o.uv = 0; o.tone = 0; return o; }

// Out of focus, and condensing
fragment float4 mist(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float e = ease(u.anim.x), off = 1 - e, way = u.more.x > 0.5 ? 1 : -1; float2 c = u.card.xy, P = c + (in.p - c - float2(0, way * 22 * off * u.anim.z)) / mix(0.93, 1.0, e);
    float R = 30 * off * off * u.anim.z + 0.01, turn = noise(in.p / 3) * 0.6, lod = max(log2(R * u.size.z / 4), 0.0); float4 s = 0;
    P += (float2(noise(in.p / 60 + u.size.w * 0.5), noise(in.p / 60 + 9 - u.size.w * 0.5)) - 0.5) * 46 * off * u.anim.z;
    if (R < 0.3) s = look(t, P, u); else { for (int i = 0; i < 20; i++) { float r = sqrt((i + 0.5) / 20), a = i * 2.39996 + turn; s += t.sample(S, (P + R * r * float2(cos(a), sin(a)) - u.frame.xy) / u.frame.zw, level(lod)); } s /= 20; }
    float n = noise(in.p / 90 + float2(u.anim.w, u.size.w * 0.25)) * 0.7 + noise(in.p / 31 - u.size.w * 0.3) * 0.3; s *= smoothstep(n * 0.62, n * 0.62 + 0.36, e);
    float d = box(in.p - c, u.card.zw, u.notch.w), halo = exp(-max(d, 0.0) / 26) * smoothstep(-50.0, 10.0, d) * 4 * e * off * n * 0.55 * u.anim.z; float3 glow = mix(u.main.rgb, u.second.rgb, n) * halo;
    return (s + float4(glow, halo * 0.6) * (1 - s.a)) * u.anim.y;
}

// A light runs down from the notch, around the panel, and the panel develops behind it
fragment float4 beam(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float p = u.anim.x, T = u.size.w, w = u.anim.z; bool ring = u.more.y > 0.5; float2 h = u.card.zw, q = in.p - u.card.xy; float d = box(q, h, u.notch.w);
    float reach = ring ? 1 : ease(p / 0.3), run = ring ? ease(p / 0.92) : ease((p - 0.24) / 0.46), fill = ring ? 0 : ease((p - 0.5) / 0.46);
    // where along the outline, counted from the middle of the top down both sides
    float2 a = abs(q); float s = a.x - h.x > a.y - h.y ? h.x + q.y + h.y : q.y < 0 ? a.x : 2 * h.x + 2 * h.y - a.x, all = 2 * h.x + 2 * h.y, head = run * (all + 30), back = head - s;
    float on = smoothstep(0.0, 8.0, back), tail = mix(exp(-max(back, 0.0) / 150), 1.0, 0.42), spot = exp(-(back * back) / 420) * step(0.001, run) * (1 - ease((p - 0.68) / 0.12)), close = exp(-abs(d) / 1.1), far = exp(-abs(d) / (9 + 5 * w));
    float late = 1 - ease((p - 0.72) / 0.28), line = on * tail * (run > 0 ? 1 : 0) * late;
    float flash = ring ? 0 : exp(-pow((p - 0.72) / 0.07, 2.0));
    float light = line * (close + far * 0.42 * w) + spot * (close * 1.5 + exp(-abs(d) / 11) * 0.9) + flash * far * 0.5;
    // the thread itself: a soft bend down to the panel
    float2 from = float2(u.notch.x, u.notch.z - 2), to = float2(u.card.x, u.card.y - h.y); float tall = max(to.y - from.y, 1.0), k = (in.p.y - from.y) / tall;
    if (!ring && k >= -0.02 && k <= 1.0) {
        float bend = (to.x - from.x), x = from.x + bend * ease(k) + sin(k * 9 - T * 11) * 7 * w * sin(saturate(k) * 3.1416) * (1 - 0.4 * reach), slope = bend * 6 * k * (1 - k) / tall, e = abs(in.p.x - x) / sqrt(1 + slope * slope);
        float gone = ease((p - 0.3) / 0.34), lit = smoothstep(reach + 0.01, reach - 0.02, k) * smoothstep(gone - 0.1, gone + 0.06, k + 0.0001) * (1 - step(0.999, gone)) * ease(p / 0.05), tip = exp(-pow((k - reach) * tall / 13, 2.0)) * (1 - ease((p - 0.27) / 0.08)) * ease(p / 0.05);
        light += lit * (exp(-e / 1.2) + 0.4 * w * exp(-e / 10)) + tip * exp(-e / 9) * 1.4;
    }
    // while it is open: a glint now and then, and warmth where the pointer is
    float rest = ring ? 0 : 1 - u.anim.y, go = fract(T * 0.16) * (all + 700) - 200; float glint = exp(-pow((s - go) / 95, 2.0));
    float hot = u.point.z * exp(-dot(in.p - u.point.xy, in.p - u.point.xy) / 9000); float calm = rest * ((0.1 + 0.62 * glint + 0.8 * hot) * (close + 0.3 * far));
    float3 c = u.main.rgb * light * 1.15 + u.second.rgb * light * light * 0.35 + float3(1) * pow(light, 3.0) * 0.32 + mix(u.main.rgb, u.second.rgb, glint) * calm; float glow = saturate(max(c.r, max(c.g, c.b)));
    float4 o = 0;
    if (fill > 0 && u.anim.y > 0) { float in2 = max(-d, 0.0), lip = fill * (min(h.x, h.y) + 90) - in2 + 60 * (noise(in.p / 26) - 1); float m = p >= 1 ? 1 : d > 0 ? fill : smoothstep(0.0, 34.0, lip); o = look(t, in.p, u) * m; float edge = d < 0 ? smoothstep(-14.0, 4.0, lip) * smoothstep(40.0, 6.0, lip) : 0; o.rgb += u.main.rgb * edge * 0.6 * (1 - fill); o.a = max(o.a, edge * 0.45 * (1 - fill)); o *= u.anim.y; }
    return float4(saturate(c + o.rgb * (1 - glow * 0.25)), saturate(o.a + glow * (1 - o.a) * 0.85));
}

// A drop leaves the notch, falls, and lands as the panel
static float liquid(float2 P, constant U &u) {
    float2 q = P - u.blob.xy; float d = box(q, u.blob.zw, u.neck.z), a = atan2(q.y / u.blob.w, q.x / u.blob.z); d += u.neck.w * (0.6 * sin(a * 3 + u.size.w * 21) + 0.4 * sin(a * 5 - u.size.w * 27));
    float k = u.neck.y, bottom = u.notch.z - 1;
    if (u.neck.x > 0.3) { float2 A = float2(u.notch.x, bottom - 6), B = u.blob.xy, v = B - A, w = P - A; float h = saturate(dot(w, v) / max(dot(v, v), 1.0)); d = melt(d, length(w - v * h) - u.neck.x * (0.3 + 0.7 * pow(abs(2 * h - 1), 1.5)), k); }
    if (k > 1.5) d = melt(d, box(P - float2(u.notch.x, bottom - 30), float2(u.notch.y - 3, 30), 9), k);
    return d;
}
static float dome(float2 P, float R, constant U &u) { float x = saturate(-liquid(P, u) / R); return sqrt(x * (2 - x)) * R; }
static float lamp(float2 r, float2 c, float2 h, float soft) { float2 d = smoothstep(h + soft, h - soft, abs(r - c)); return d.x * d.y; }
fragment float4 droplet(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float clear = u.more.w, d = liquid(in.p, u), start = ease(u.anim.x / 0.05); float2 Q = u.card.xy + (in.p - u.blob.xy) / u.blob.zw * u.card.zw;
    float shade = 0.3 * exp(-max(liquid(in.p - float2(1, 9), u), 0.0) / 11) * (1 - clear) * start;
    if (d > 1.5 && clear <= 0) return float4(0, 0, 0, shade) * smoothstep(u.notch.z, u.notch.z + 30, in.p.y);
    float R = clamp(min(u.blob.z, u.blob.w) * 0.8, 6.0, 26.0); float2 e = float2(0.8, 0);
    float2 g = float2(dome(in.p + e.xy, R, u) - dome(in.p - e.xy, R, u), dome(in.p + e.yx, R, u) - dome(in.p - e.yx, R, u)) / 1.6; float3 n = normalize(float3(-g, 1)), r = float3(2 * n.z * n.xy, 2 * n.z * n.z - 1);
    float edge = 1 - n.z, fres = pow(edge, 2.5), a = smoothstep(0.7, -0.7, d) * start; float2 f = (in.p - u.blob.xy) / u.blob.zw;
    float3 c = mix(u.main.rgb, u.second.rgb, saturate(0.42 + 0.3 * f.y + 0.4 * n.y)); c *= 0.62 + 0.5 * n.z; c += u.second.rgb * 0.75 * pow(saturate(dot(n.xy, normalize(float2(0.35, 0.94)))), 1.6) * edge; // light gathers at the far side, as in a real drop
    c += lamp(r.xy, float2(-0.3, -0.55), float2(0.26, 0.09), 0.12) * 0.95 + 0.4 * lamp(r.xy, float2(0.55, 0.42), float2(0.1, 0.05), 0.12) + fres * 0.25;
    c *= mix(1.0, smoothstep(u.notch.z - 2, u.notch.z + 34, in.p.y), u.neck.y > 1.5 ? 1.0 : 0.0); // black where it is still the notch
    float4 wet = float4(saturate(c) * a, a); wet.a += shade * (1 - wet.a);
    float4 s = look(t, Q + n.xy * 26 * (1 - clear) * smoothstep(0.0, -R, d) , u);
    return mix(wet, s, clear) * u.anim.y;
}

// Pulled out of the notch like cloth
constant int COLS = 12, ROWS = 56;
vertex V drape(uint v [[vertex_id]], uint i [[instance_id]], constant U &u [[buffer(0)]]) {
    float2 uv = float2((int(i) % COLS + int(v & 1)) / float(COLS), (int(i) / COLS + int(v >> 1)) / float(ROWS)); float p = u.anim.x, T = u.size.w, w = u.anim.z;
    float flow = ease(p / 0.78), flat = ease((p - 0.36) / 0.64); float2 A = u.frame.xy, B = A + u.frame.zw; float top = u.notch.z - 2, y = max(mix(A.y, B.y, uv.y) - (1 - flow) * (B.y - top), min(top, A.y)), k = saturate((y - top) / max(B.y - top, 1.0)), f = ease(k);
    if (y < top && p < 1) y = mix(top, y, flat);
    float slit = u.notch.y - 14, l = mix(mix(u.notch.x - slit, A.x, f), A.x, flat), r = mix(mix(u.notch.x + slit, B.x, f), B.x, flat), loose = (1 - flat) * w, wave = y * 0.021 - T * 10;
    V o; float x = mix(l, r, uv.x) + loose * k * 17 * sin(wave); y += loose * k * 8 * sin(uv.x * 7 + T * 8) * f; o.p = float2(x, y); o.at = place(o.p, u); o.uv = uv;
    float pleat = sin(uv.x * 22 + y * 0.012 + sin(T * 5) * 0.6) * (1 - 0.75 * f); o.tone = float4(loose * (0.5 * cos(wave + uv.x * 2.2) + 0.55 * pleat), (1 - flat) * (1 - f), y < top + 0.5 && flow < 1 ? 0 : 1, 0); return o;
}
fragment float4 ribbon(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float4 c = t.sample(S, in.uv, level(0)); float s = in.tone.x; c.rgb *= 1 + min(s, 0.0) * 0.55; c.rgb += (u.main.rgb * (pow(saturate(s), 1.6) * 0.75) + pow(saturate(s), 5.0) * 0.35) * c.a; c.rgb *= mix(1.0, smoothstep(u.notch.z, u.notch.z + 46, in.p.y), saturate(in.tone.y * 2)); return saturate(c) * in.tone.z * u.anim.y;
}

// Unfolds like a paper map
constant int SLATS = 5;
vertex V crease(uint v [[vertex_id]], uint i [[instance_id]], constant U &u [[buffer(0)]]) {
    float p = u.anim.x, go = ease(p / 0.34), q = saturate((p - 0.16) / 0.84), h = u.frame.w / SLATS; bool up = u.more.x > 0.5; float y = 0, z = 0, a = 0; int at = int(i) + int(v >> 1);
    for (int j = 0; j < SLATS; j++) { float s = saturate((q - 0.11 * j) / (1 - 0.11 * (SLATS - 1))); float b = 1.46 * (1 - spring(s, 7.5, 5.2 / (0.6 + 0.4 * u.anim.z))) * (j % 2 == 0 ? 1 : -1); if (j == int(i)) a = b; if (j < at) { y += cos(b) * h; z += sin(b) * h; } }
    float deep = 1 + z / 950, X = (float(v & 1) - 0.5) * u.frame.z, mid = u.frame.x + u.frame.z / 2, wide = mix(min(2 * u.notch.y / u.frame.z, 1.0), 1.0, go);
    float2 from = up ? float2(mid, u.size.y) : float2(u.notch.x, u.notch.z), to = float2(mid, up ? u.frame.y + u.frame.w : u.frame.y); float2 hinge = float2(mix(from.x, to.x, go), mix(from.y, to.y, go));
    V o; o.p = float2(hinge.x + X * wide / deep, hinge.y + (up ? -1 : 1) * y / deep); o.at = place(o.p, u) * deep; float k = float(at) / SLATS; o.uv = float2(v & 1, up ? 1 - k : k); o.tone = float4(sin(a), v >> 1, ease(p / 0.1), 0); return o;
}
fragment float4 fold(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float4 c = t.sample(S, in.uv, level(0)); float s = in.tone.x, dark = s > 0 ? 0.62 * s : 0.1 * -s, crease = exp(-min(in.tone.y, 1 - in.tone.y) * 26) * abs(s);
    c.rgb *= 1 - dark; c.rgb += (mix(u.main.rgb, u.second.rgb, in.tone.y) * 0.22 * saturate(-s) + u.main.rgb * crease * 0.4) * c.a; return saturate(c) * in.tone.z * u.anim.y;
}

// Every grain knows its place
vertex V grain(uint v [[vertex_id]], uint i [[instance_id]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float g = u.more.z, p = u.anim.x, w = u.anim.z; int cols = int(ceil(u.frame.z / g)); int2 c = int2(int(i) % cols, int(i) / cols); float2 home = u.frame.xy + (float2(c) + 0.5) * g, uv = (home - u.frame.xy) / u.frame.zw;
    float4 look = t.sample(S, uv, level(2)); float2 a = lean(float2(c) + 3 + u.anim.w), b = lean(float2(c.yx) + 71); V o; o.p = home; o.tone = 0; o.uv = uv; o.at = float4(2, 2, 2, 1); if (look.a < 0.02 && p < 1) return o;
    float2 far = (home - float2(u.notch.x, u.notch.z)) / float2(u.size.x, u.size.y); float wait = 0.44 * saturate(0.55 * length(far * float2(1.4, 1)) + 0.3 + 0.32 * a.x), q = saturate((p - wait) / (1 - 0.44 - 0.02)), e = 1 - pow(1 - q, 2.6);
    float2 from = float2(u.notch.x + b.x * (u.notch.y - 12), u.notch.z - 5), way = home - from, side = float2(-way.y, way.x) / max(length(way), 1.0); float bow = sin(e * 3.1416);
    float2 P = mix(from, home, float2(ease(e), e)) + side * bow * (a.y * 0.5 + 0.28 * sin(p * 6 + b.y * 2)) * min(length(way) * 0.42, 210.0) * w + float2(sin(u.size.w * 7 + b.y * 9), cos(u.size.w * 6 + a.y * 9)) * 7 * (1 - e) * w;
    float land = ease((e - 0.86) / 0.14), size = mix((1.3 + 1.7 * abs(b.y)) * (0.6 + 0.4 * w), g * 0.5 + 0.02, land); float2 k = float2(v & 1, v >> 1) * 2 - 1;
    o.p = k; o.at = place(P + k * mix(size * 2.2, size, land), u); o.uv = (home + k * g * 0.5 - u.frame.xy) / u.frame.zw; o.tone = float4(land, 0.5 + 0.5 * a.x, ease(q / 0.05), 0.6 + 0.4 * sin(u.size.w * 16 + a.y * 20)); return o;
}
fragment float4 stardust(V in [[stage_in]], texture2d<float> t [[texture(0)]], constant U &u [[buffer(0)]]) {
    float land = in.tone.x; float4 s = t.sample(S, in.uv, level(0)); if (land >= 1) return s * u.anim.y; float r = length(in.p), core = smoothstep(0.55, 0.3, r), halo = exp(-r * r * 3.5) * 0.55; float3 c = mix(u.main.rgb, u.second.rgb, in.tone.y) * (core + halo) + core * 0.35 * in.tone.w;
    float4 fly = float4(saturate(c * (0.7 + 0.5 * in.tone.w)), saturate(core * 0.9 + halo * 0.35)) * in.tone.z * smoothstep(1.0, 0.85, r); return mix(fly, s, land * land) * u.anim.y;
}
"""#

    private struct Uniforms { var size, card, frame, notch, anim, main, second, ink, more, area, point, blob, neck: SIMD4<Float> }

    private init() {
        queue = device?.makeCommandQueue()
        guard let device else { problem = "No graphics chip found"; return }
        do {
            let lib = try device.makeLibrary(source: Self.source, options: nil)
            for (s, v, f) in [(AliveStyle.mist, "sheet", "mist"), (.thread, "sheet", "beam"), (.droplet, "sheet", "droplet"), (.ribbon, "drape", "ribbon"), (.fold, "crease", "fold"), (.stardust, "grain", "stardust")] {
                let d = MTLRenderPipelineDescriptor(); d.vertexFunction = lib.makeFunction(name: v); d.fragmentFunction = lib.makeFunction(name: f)
                let c = d.colorAttachments[0]!; c.pixelFormat = .bgra8Unorm; c.isBlendingEnabled = true; c.sourceRGBBlendFactor = .one; c.sourceAlphaBlendFactor = .one; c.destinationRGBBlendFactor = .oneMinusSourceAlpha; c.destinationAlphaBlendFactor = .oneMinusSourceAlpha
                pipes[s] = try device.makeRenderPipelineState(descriptor: d)
            }
        } catch { problem = "\(error)"; NSLog("Tactile: effects: \(error)") }
    }

    /// The panel's picture, with smaller ones of itself for the blur.
    func texture(_ i: CGImage) -> MTLTexture? {
        let w = i.width, h = i.height; guard w > 0, h > 0, w <= 16000, h <= 16000 else { return nil }
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: w, height: h, mipmapped: true); d.usage = [.shaderRead]
        guard let t = device?.makeTexture(descriptor: d), let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue) else { return nil }
        c.draw(i, in: CGRect(x: 0, y: 0, width: w, height: h)); guard let bytes = c.data else { return nil }
        t.replace(region: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0, withBytes: bytes, bytesPerRow: w * 4)
        if let b = queue?.makeCommandBuffer(), let e = b.makeBlitCommandEncoder() { e.generateMipmaps(for: t); e.endEncoding(); b.commit() }
        return t
    }

    func draw(_ y: AliveBody, _ c: SymbioteColours, _ picture: MTLTexture?, scale: Double, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) {
        guard let e = b.makeRenderCommandEncoder(descriptor: pass) else { return }
        defer { e.endEncoding() }
        guard let pipe = pipes[y.style], y.p > 0, y.veil > 0 || y.breathes, let picture = picture ?? blank else { return }
        func v(_ a: Float, _ b: Float, _ c: Float, _ d: Float) -> SIMD4<Float> { SIMD4(a, b, c, d) }
        func t(_ t: Tone) -> SIMD4<Float> { v(Float(t.r), Float(t.g), Float(t.b), 0) }
        let f = y.frame, k = y.card, drop = y.style == .droplet ? y.drop : (blob: SIMD4<Float>(), neck: SIMD4<Float>(), clear: 0)
        var area = f.union(k).insetBy(dx: -70, dy: -70); if y.style != .mist { area = area.union(CGRect(x: CGFloat(y.size.x / 2 - y.notch.x), y: 0, width: CGFloat(y.notch.x * 2), height: CGFloat(y.notch.y) + 60)) }
        if y.style == .thread, y.p == 1, !y.isRing { area = k.insetBy(dx: -60, dy: -60).union(f) }
        area = area.intersection(CGRect(x: 0, y: 0, width: CGFloat(y.size.x), height: CGFloat(y.size.y))); guard !area.isNull else { return }
        var u = Uniforms(size: v(y.size.x, y.size.y, Float(scale), y.clock), card: v(Float(k.midX), Float(k.midY), Float(k.width) / 2, Float(k.height) / 2), frame: v(Float(f.minX), Float(f.minY), max(Float(f.width), 1), max(Float(f.height), 1)), notch: v(y.size.x / 2, y.notch.x / 2, y.notch.y, y.radius), anim: v(y.p, y.veil, y.amount, y.seed),
                         main: t(c.main), second: t(c.second), ink: t(c.ink), more: v(y.below ? 1 : 0, y.isRing ? 1 : 0, y.grain, drop.clear), area: v(Float(area.minX), Float(area.minY), Float(area.maxX), Float(area.maxY)), point: v(y.pointer?.x ?? 0, y.pointer?.y ?? 0, y.pointer == nil ? 0 : 1, 0), blob: drop.blob, neck: drop.neck)
        e.setRenderPipelineState(pipe); e.setVertexBytes(&u, length: MemoryLayout<Uniforms>.stride, index: 0); e.setFragmentBytes(&u, length: MemoryLayout<Uniforms>.stride, index: 0); e.setFragmentTexture(picture, index: 0); e.setVertexTexture(picture, index: 0)
        let n: Int
        switch y.style { case .ribbon: n = 12 * 56; case .fold: n = 5; case .stardust: n = Int(ceil(u.frame.z / y.grain)) * Int(ceil(u.frame.w / y.grain)); default: n = 1 }
        e.drawPrimitives(type: .triangleStrip, vertexStart: 0, vertexCount: 4, instanceCount: n)
    }
    private lazy var blank: MTLTexture? = { let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: 1, height: 1, mipmapped: false); let t = device?.makeTexture(descriptor: d); t?.replace(region: MTLRegionMake2D(0, 0, 1, 1), mipmapLevel: 0, withBytes: [UInt8](repeating: 0, count: 4), bytesPerRow: 4); return t }()

    /// One moment as a picture, for tests and the small ones on the page.
    func still(_ y: AliveBody, _ picture: MTLTexture?, _ c: SymbioteColours = SymbioteColours(), scale: Double = 1) -> (data: [UInt8], image: CGImage, seconds: Double)? {
        guard ready else { return nil }
        return Self.still(CGSize(width: Double(y.size.x), height: Double(y.size.y)), scale, device, queue) { draw(y, c, picture, scale: scale, $0, $1) }
    }
    static func still(_ size: CGSize, _ scale: Double, _ device: MTLDevice?, _ queue: MTLCommandQueue?, _ draw: (MTLRenderPassDescriptor, MTLCommandBuffer) -> Void) -> (data: [UInt8], image: CGImage, seconds: Double)? {
        let w = Int(size.width * scale), h = Int(size.height * scale), d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: w, height: h, mipmapped: false); d.usage = [.renderTarget]; d.storageMode = .shared
        guard let t = device?.makeTexture(descriptor: d), let b = queue?.makeCommandBuffer() else { return nil }
        let pass = MTLRenderPassDescriptor(); pass.colorAttachments[0].texture = t; pass.colorAttachments[0].loadAction = .clear; pass.colorAttachments[0].clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); pass.colorAttachments[0].storeAction = .store
        draw(pass, b); b.commit(); b.waitUntilCompleted()
        var px = [UInt8](repeating: 0, count: w * h * 4); t.getBytes(&px, bytesPerRow: w * 4, from: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0)
        guard let p = CGDataProvider(data: Data(px) as CFData), let i = CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue), provider: p, decode: nil, shouldInterpolate: true, intent: .defaultIntent) else { return nil }
        return (px, i, b.gpuEndTime - b.gpuStartTime)
    }
}

final class PictureBrush: AliveBrush {
    let body: AliveBody, colours: SymbioteColours
    var picture: MTLTexture?
    init(_ y: AliveBody, _ c: SymbioteColours, _ t: MTLTexture?) { body = y; colours = c; picture = t }
    func draw(scale: Double, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) { AlivePainter.shared.draw(body, colours, picture, scale: scale, pass, b) }
}
final class SymbioteBrush: AliveBrush {
    let body: SymbioteBody, colours: SymbioteColours
    private let canvas: MTLTexture?
    init(_ y: SymbioteBody, _ c: SymbioteColours) { body = y; colours = c; canvas = SymbiotePainter.shared.canvas(y.size) }
    func draw(scale: Double, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) { if let canvas { SymbiotePainter.shared.draw(body, colours, scale: scale, on: canvas, pass, b) } }
}
