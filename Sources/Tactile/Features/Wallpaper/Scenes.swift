import Foundation

/// The live wallpapers. The raw value is stored in the settings.
enum WallScene: String, Codable, CaseIterable, Identifiable {
    case dawn, silk, pond, lava, orb, aurora, hours, tide, grass, fireflies
    case eyes, tiles, needles, bubbles, party, stars, hills, halftone, rain, pulse
    case picture, video, desk
    var id: String { rawValue }

    var label: String {
        switch self {
        case .hours: return "Hours"
        case .hills: return "Contours"
        case .picture: return "Your picture"
        case .video: return "Your video"
        case .desk: return "Your desk"
        default: return rawValue.capitalized
        }
    }
    /// What the pointer and a click do.
    var blurb: String {
        switch self {
        case .dawn: return "Light drifts after the pointer. Click for a flare"
        case .silk: return "Threads bend around the pointer. Click to pluck them"
        case .pond: return "The pointer leaves a wake. Click to drop a stone"
        case .lava: return "A blob follows you. Click to add another"
        case .orb: return "Lit from where you point. Click to shake it"
        case .aurora: return "Curtains lean your way. Click for a surge"
        case .hours: return "The sky of the real time. Clouds part for you, a click is a shooting star"
        case .tide: return "Waves rise under the pointer. Click to splash"
        case .grass: return "Blades part around you. Click for a gust"
        case .fireflies: return "They gather at the pointer. Click to scare them off"
        case .eyes: return "They watch you. Click one to poke it"
        case .tiles: return "Tiles sink under the pointer. Click to flip them"
        case .needles: return "Compass needles follow you. Click to spin them"
        case .bubbles: return "Push them around. Click to pop them or blow new ones"
        case .party: return "Sparks trail behind. Click for confetti"
        case .stars: return "Stars join up near you. Click for a ripple"
        case .hills: return "A mountain follows you. Click for an earthquake"
        case .halftone: return "Dots swell near you. Click for a wave"
        case .rain: return "You are the umbrella. Click for a puddle"
        case .pulse: return "Beats faster when the Mac works harder"
        case .picture: return "Moves with the pointer. Click to ripple it"
        case .video: return "Any film, on a loop, without sound"
        case .desk: return "Your Mac and everything around it, in 3D"
        }
    }
    var isDrawn: Bool { self != .video && self != .desk }
    static let drawn = allCases.filter { $0.isDrawn && $0 != .picture }

    /// `u` as the shaders see it: every row is four numbers.
    ///  0 size.x size.y time drawnScale · 1 pointer.xy speed.xy · 2 follow load hour dim · 3 awake pictureAspect 0 0
    ///  4–9 main second third pale deep ink · 10–17 clicks x y age seed · 18–33 trail x y age 0
    static let rows = 34
    static let clicks = 8, trail = 16

    static let library = #"""
#include <metal_stdlib>
using namespace metal;
struct V { float4 at [[position]]; };
vertex V full(uint i [[vertex_id]]) { float2 p = float2((i << 1) & 2, i & 2); V o; o.at = float4(p * 2 - 1, 0, 1); return o; }

struct S { float2 p, m, v; float t, w, px, load, hour, awake, aspect; float3 a, b, c, pale, deep, ink; constant float4 *click, *trail; };

static float h1(float2 p) { p = fract(p * float2(123.34, 456.21)); p += dot(p, p + 45.32); return fract(p.x * p.y); }
static float2 h2(float2 p) { return float2(h1(p), h1(p + 17.17)); }
static float noise(float2 p) { float2 i = floor(p), f = fract(p); f = f * f * (3 - 2 * f); return mix(mix(h1(i), h1(i + float2(1, 0)), f.x), mix(h1(i + float2(0, 1)), h1(i + 1), f.x), f.y); }
static float fbm(float2 p, int n) { float s = 0, a = 0.5; for (int i = 0; i < n; i++) { s += a * noise(p); p = float2x2(0.8, 0.6, -0.6, 0.8) * p * 2.03; a *= 0.5; } return s; }
static float glow(float2 d, float r) { return exp(-dot(d, d) / (r * r)); }
static float2 turn(float2 p, float a) { float c = cos(a), s = sin(a); return float2(c * p.x - s * p.y, s * p.x + c * p.y); }
/// A ring running out from every click: + on the crest.
static float rings(S s, float2 p, float speed, float width, float life) {
    float r = 0;
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > life) continue; float d = length(p - k.xy) - k.z * speed; r += exp(-d * d / (width * width)) * (1 - k.z / life); }
    return r;
}
static float aa(float d, float px) { return smoothstep(px, -px, d); }

// MARK: drifting light
static float3 dawn(S s) {
    float t = s.t * 0.12; float3 c = mix(s.a, s.b, s.p.y * 0.35);
    c = mix(c, s.b, glow(s.p - float2(s.w * (0.15 + 0.1 * sin(t * 2.1)), 0.1 + 0.12 * cos(t * 1.7)), 0.55));
    c = mix(c, s.pale, 0.95 * glow(s.p - float2(s.w * (0.62 + 0.14 * cos(t * 1.3)), 0.55 + 0.18 * sin(t * 1.9)), 0.42));
    c = mix(c, s.c, 0.9 * glow(s.p - float2(s.w * (0.95 + 0.08 * sin(t * 1.1)), 0.95 + 0.1 * cos(t * 2.3)), 0.5));
    c = mix(c, s.deep, 0.5 * glow(s.p - float2(s.w * (0.38 + 0.2 * sin(t)), 1.05), 0.4));
    c = mix(c, s.pale, 0.75 * s.awake * glow(s.p - s.m, 0.26));
    return mix(c, float3(1), 0.7 * saturate(rings(s, s.p, 0.5, 0.09, 2.5)));
}

static float3 silk(S s) {
    float3 c = mix(s.ink, s.deep * 0.35, s.p.y);
    for (int i = 0; i < 14; i++) {
        float f = i / 13.0, x = s.p.x;
        float y = 0.5 + 0.2 * sin(x * 1.7 + s.t * 0.25 + f * 2.2) + 0.12 * sin(x * 3.1 - s.t * 0.33 + f * 4) + (f - 0.5) * (0.16 + 0.3 * sin(x * 0.9 + s.t * 0.17));
        float2 d = float2(x, y) - s.m; y += s.awake * 0.13 * sign(d.y + 0.0001) * exp(-dot(d, d) / 0.03);
        for (int k = 0; k < 8; k++) { float4 q = s.click[k]; if (q.z < 0 || q.z > 3) continue; float dx = x - q.x; y += 0.07 * exp(-q.z * 1.6) * exp(-dx * dx / (0.04 + q.z * 0.25)) * sin(q.z * 26 - abs(dx) * 16); }
        float g = abs(s.p.y - y), l = exp(-g / 0.0035) + 0.16 * exp(-g / 0.03);
        c += mix(mix(s.a, s.b, f * 1.4), s.c, saturate(f * 2 - 1)) * l * (0.35 + 0.65 * noise(float2(x * 2 + f * 9, s.t * 0.3)));
    }
    return c;
}

static float water(S s, float2 p) {
    float h = 0.012 * (fbm(p * 5 + s.t * 0.18, 3) + fbm(p * 7 - s.t * 0.14, 3));
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 7) continue; float d = length(p - k.xy), f = k.z * 0.32; h += 0.03 * exp(-k.z * 0.6) * sin((d - f) * 62) * exp(-pow((d - f) / (0.05 + k.z * 0.03), 2)); }
    for (int i = 0; i < 16; i++) { float4 k = s.trail[i]; if (k.z < 0 || k.z > 2) continue; float d = length(p - k.xy), f = k.z * 0.2; h += 0.007 * (1 - k.z / 2) * sin((d - f) * 80) * exp(-pow((d - f) / 0.03, 2)); }
    return h;
}
static float3 pond(S s) {
    float e = 0.0035, h = water(s, s.p);
    float2 n = float2(water(s, s.p + float2(e, 0)) - h, water(s, s.p + float2(0, e)) - h) / e;
    float2 q = s.p + n * 0.09;
    float3 deep = mix(s.ink, s.c, 0.35 + 0.25 * q.y), c = mix(deep, s.c, 0.55 * fbm(q * 2.4 + s.t * 0.04, 4));
    float st = 0; for (int y = -1; y <= 1; y++) for (int x = -1; x <= 1; x++) { float2 g = floor(q * 9) + float2(x, y), o = (g + 0.2 + 0.6 * h2(g)) / 9; st = max(st, aa(length((q - o) * float2(1, 1.25)) - 0.022 - 0.022 * h1(g + 3), 0.004) * (0.3 + 0.5 * h1(g + 5))); }
    c = mix(c, mix(s.ink, s.pale, 0.45), st * 0.32);
    float3 N = normalize(float3(-n * 1.6, 1)), L = normalize(float3(0.4, 0.7, 0.75));
    c += s.pale * pow(saturate(dot(reflect(-L, N), float3(0, 0, 1))), 26) * 0.9;
    c += s.b * 0.16 * pow(saturate(1 - abs(fbm(q * 6 + s.t * 0.12, 3) - 0.45) * 9), 3);
    return c;
}

static float3 lava(S s) {
    float f = 0;
    for (int i = 0; i < 11; i++) { float k = i + 1, r = 0.055 + 0.07 * h1(float2(k, 2)); float2 o = float2(s.w * (0.5 + 0.46 * sin(s.t * 0.06 * (0.6 + h1(float2(k, 5))) + k * 2.4)), 0.5 + 0.58 * sin(s.t * 0.11 * (0.5 + h1(float2(k, 9))) + k * 1.3)); f += r * r / (dot(s.p - o, s.p - o) + 0.0004); }
    f += s.awake * 0.009 / (dot(s.p - s.m, s.p - s.m) + 0.0004);
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 9) continue; float r = 0.085 * smoothstep(0, 0.4, k.z) * smoothstep(9, 5, k.z); float2 o = k.xy + float2(0.05 * sin(k.z + k.w * 9), 0.04 * k.z); f += r * r / (dot(s.p - o, s.p - o) + 0.0004); }
    float3 bg = mix(s.ink, s.deep * 0.42, 0.35 + 0.5 * s.p.y), c = mix(bg, s.deep, 0.55 * smoothstep(0.35, 1, f));
    float in = smoothstep(0.97, 1.06, f);
    float3 body = mix(s.a, s.b, smoothstep(1, 2.6, f)); body = mix(body, s.pale, 0.8 * smoothstep(2.4, 7, f));
    return mix(c, body, in);
}

static float3 orb(S s) {
    float2 o = float2(s.w * 0.5, 0.5) + (s.m - float2(s.w * 0.5, 0.5)) * 0.03 * s.awake, d = s.p - o; float r = 0.31, l = length(d);
    float3 c = mix(s.ink, s.deep * 0.4, glow(d, 0.75)); float2 g = floor(s.p * 70); float sp = h1(g); c += s.pale * step(0.985, sp) * smoothstep(0.35, 0, length(fract(s.p * 70) - 0.5)) * (0.4 + 0.6 * sin(s.t * 0.7 + sp * 400));
    float shake = rings(s, s.p, 0.5, 0.08, 3);
    c += s.a * 0.5 * exp(-max(l - r, 0.0) * 11);
    if (l < r + 0.01) {
        float z = sqrt(max(r * r - l * l, 0.0)); float3 n = float3(d, z) / r; float2 q = float2(atan2(n.x, n.z) + s.t * 0.05, asin(clamp(n.y, -1.0, 1.0)));
        float f = fbm(q * 2.6 + fbm(q * 3 + s.t * 0.05, 3) * 1.6, 5), fx = fbm((q + float2(0.02, 0)) * 2.6 + fbm(q * 3 + s.t * 0.05, 3) * 1.6, 5);
        n = normalize(n + float3(f - fx, shake * 0.4, 0) * 3);
        float2 to = mix(float2(0.5, 0.7), (s.m - o) * 2.4, s.awake); float3 L = normalize(float3(to, 0.65));
        float lit = saturate(dot(n, L)); float3 b = mix(s.deep, s.a, smoothstep(0.25, 0.5, f)); b = mix(b, s.b, smoothstep(0.48, 0.62, f)); b = mix(b, s.pale, smoothstep(0.62, 0.8, f));
        float3 k = b * (0.06 + 1.05 * lit) + s.pale * pow(saturate(dot(reflect(-L, n), float3(0, 0, 1))), 30) * 0.5 + s.c * 0.55 * pow(1 - z / r, 3.0);
        c = mix(c, k, aa(l - r, s.px * 1.2));
    }
    return c + s.b * shake * 0.25;
}

static float3 aurora(S s) {
    float3 c = mix(s.ink * 1.6, s.ink * 0.5 + s.c * 0.09, s.p.y);
    float2 g = floor(s.p * 90); float k = h1(g); c += step(0.988, k) * step(0.3, s.p.y) * smoothstep(0.4, 0, length(fract(s.p * 90) - 0.5)) * (0.35 + 0.5 * sin(s.t + k * 900));
    float surge = rings(s, float2(s.p.x, 0.6), 0.55, 0.16, 3);
    for (int i = 0; i < 4; i++) {
        float f = i, x = s.p.x + 0.12 * s.awake * (s.m.x - s.p.x) * glow(s.p - s.m, 0.5);
        float base = 0.42 + 0.09 * f + 0.1 * sin(x * (1.6 + f * 0.5) + s.t * 0.13 + f * 2) + 0.05 * (fbm(float2(x * 3 + f * 7, s.t * 0.1), 3) - 0.5) * 2;
        float y = s.p.y - base, fold = 0.35 + 0.65 * fbm(float2(x * 9 + f * 13 + 0.5 * sin(s.t * 0.2), s.t * 0.16), 3);
        float l = smoothstep(-0.02, 0.02, y) * exp(-max(y, 0.0) * (5 - 0.6 * f)) * fold * (1 + 1.2 * surge) * (1 + 0.3 * s.awake * glow(s.p - s.m, 0.3));
        c += mix(mix(s.c, s.b, saturate(y * 3)), s.a, f / 5) * l * 0.5;
    }
    c = c / (1 + 0.35 * max(c.r, max(c.g, c.b)));
    float m = 0.13 + 0.12 * fbm(float2(s.p.x * 2.4, 3), 4) + 0.02 * abs(sin(s.p.x * 9)); c = mix(c, s.ink * 0.55, aa(s.p.y - m, s.px * 1.5));
    float m2 = 0.04 + 0.11 * fbm(float2(s.p.x * 3.7 + 9, 7), 4); return mix(c, s.ink * 0.25, aa(s.p.y - m2, s.px * 1.5));
}

static float3 hours(S s) {
    float h = s.hour, day = smoothstep(5.5, 8, h) * smoothstep(20, 17.5, h), low = exp(-pow((h - 6.6) / 1.3, 2)) + exp(-pow((h - 18.4) / 1.3, 2));
    float3 night = mix(float3(0.07, 0.09, 0.2), float3(0.02, 0.025, 0.07), s.p.y), noon = mix(float3(0.72, 0.88, 1), float3(0.25, 0.56, 0.93), s.p.y);
    float3 c = mix(night, noon, day); c = mix(c, mix(s.b, mix(s.a, s.deep * 0.6, s.p.y), smoothstep(0.1, 0.8, s.p.y)), saturate(low) * 0.85);
    float2 q = s.p + (s.m - 0.5) * 0.015 * s.awake; float2 g = floor(q * 80); float k = h1(g); c += (1 - day) * (1 - 0.7 * saturate(low)) * step(0.985, k) * smoothstep(0.4, 0, length(fract(q * 80) - 0.5)) * (0.5 + 0.4 * sin(s.t * 1.3 + k * 700));
    float a = (h - 6) / 12 * M_PI_F; float2 sun = float2(s.w * 0.5 - cos(a) * s.w * 0.42, 0.18 + sin(a) * 0.62); float a2 = (fmod(h + 6, 24.0)) / 12 * M_PI_F; float2 moon = float2(s.w * 0.5 - cos(a2) * s.w * 0.42, 0.18 + sin(a2) * 0.62);
    c += s.b * 0.5 * glow(s.p - sun, 0.3) * step(0.0, sin(a) + 0.25); c = mix(c, mix(float3(1, 0.97, 0.88), s.b, saturate(low)), aa(length(s.p - sun) - 0.055, s.px * 1.5));
    float mo = aa(length(s.p - moon) - 0.042, s.px * 1.5) * (1 - 0.9 * aa(length(s.p - moon - float2(0.018, 0.01)) - 0.036, s.px * 2)) * (1 - day); c = mix(c, float3(0.96, 0.95, 0.88), mo);
    float2 away = s.p - s.m; float open = s.awake * glow(away, 0.2); q += away * open * -0.8;
    float cl = smoothstep(0.4, 0.72, fbm(float2(q.x * 1.6 + s.t * 0.012, q.y * 4.2), 5)) * smoothstep(0.25, 0.6, s.p.y) * (1 - 0.9 * open); c += (1 - cl) * open * mix(float3(0.1, 0.11, 0.2), float3(0.12, 0.1, 0.04), day); c = mix(c, mix(mix(float3(0.12, 0.14, 0.25), float3(1), day), s.pale, saturate(low)), cl * 0.6);
    for (int i = 0; i < 8; i++) { float4 e = s.click[i]; if (e.z < 0 || e.z > 1.6) continue; float2 dir = normalize(float2(0.9 - 1.8 * e.w, -0.45)), d = s.p - e.xy; float al = dot(d, dir), ac = abs(dot(d, float2(-dir.y, dir.x))), hd = e.z * 0.9; c += 1.6 * (1 - e.z / 1.6) * exp(-ac / 0.0035) * smoothstep(hd - 0.32, hd, al) * step(al, hd) * float3(1, 0.97, 0.9); }
    for (int i = 0; i < 4; i++) { float f = i, y = 0.3 - 0.075 * f + 0.09 * fbm(float2((s.p.x + (s.m.x - 0.8) * 0.012 * (f + 1) * s.awake) * (1.3 + f * 0.7) + f * 11, f), 4); float3 hill = mix(mix(s.ink, s.deep * 0.4, 0.5 - f * 0.13), mix(s.c * 0.8, s.ink, 0.25 + f * 0.2), day * 0.75); c = mix(c, mix(hill, c, 0.35 - f * 0.1), aa(s.p.y - y, s.px * 1.5)); }
    return c;
}

static float3 tide(S s) {
    float2 sun = float2(s.w * 0.68, 0.62) + (s.m - 0.5) * 0.02 * s.awake;
    float3 c = mix(s.pale, s.b, smoothstep(0.4, 1.0, s.p.y)); c = mix(c, s.a, 0.55 * smoothstep(0.7, 1.15, s.p.y)); c = mix(c, s.a, aa(length(s.p - sun) - 0.13, s.px * 1.5)); c += s.pale * 0.25 * glow(s.p - sun, 0.4);
    for (int i = 0; i < 7; i++) {
        float f = i, x = s.p.x, y = 0.52 - f * 0.082 + 0.016 * (1 + f * 0.28) * sin(x * (7 - f * 0.5) + s.t * (0.5 + 0.1 * f) + f * 1.9) + 0.01 * sin(x * 15 - s.t * 0.7 + f * 4);
        float2 d = float2(x, y) - s.m; y += 0.05 * s.awake * exp(-d.x * d.x / 0.02) * exp(-d.y * d.y / 0.05);
        for (int k = 0; k < 8; k++) { float4 q = s.click[k]; if (q.z < 0 || q.z > 3.5) continue; float e = abs(x - q.x) - q.z * 0.35, near = exp(-pow((q.y - (0.52 - f * 0.082)) / 0.2, 2)); y += 0.075 * exp(-q.z * 1.2) * exp(-e * e / 0.004) * near; }
        float3 w = mix(mix(s.c, s.pale, 0.35 - f * 0.05), mix(s.c, s.ink, 0.72), f / 6);
        c = mix(c, w, aa(s.p.y - y, s.px * 1.5)); c = mix(c, s.pale, 0.75 * exp(-abs(s.p.y - y) / 0.0028) * (0.45 + 0.55 * noise(float2(x * 26 + f * 9, s.t))));
    }
    return c;
}

static float3 grass(S s) {
    float3 c = mix(s.pale, s.b, smoothstep(0.35, 1.05, s.p.y)); c = mix(c, s.a, 0.5 * smoothstep(0.75, 1.2, s.p.y)); c = mix(c, float3(1), 0.7 * aa(length(s.p - float2(s.w * 0.24, 0.73)) - 0.07, s.px * 2));
    for (int layer = 0; layer < 4; layer++) {
        float L = layer, n = 46 + L * -7.0, tall = 0.24 + 0.055 * L, base = 0.24 - 0.09 * L; float3 col = mix(mix(s.c, s.pale, 0.35), s.ink, 0.16 + L * 0.25);
        float ground = base + 0.02 * sin(s.p.x * 3 + L); c = mix(c, col, aa(s.p.y - ground, s.px * 2));
        float id0 = floor(s.p.x * n);
        for (int k = -5; k <= 5; k++) {
            float id = id0 + k, r = h1(float2(id, L + 3)), x0 = (id + 0.5 + (r - 0.5) * 0.9) / n, y0 = base + 0.02 * sin(x0 * 3 + L) - 0.01, len = tall * (0.55 + 0.6 * h1(float2(id, L + 8)));
            float u = (s.p.y - y0) / len; if (u < 0 || u > 1) continue;
            float bend = 0.035 * sin(s.t * 0.9 + x0 * 5 + L) + 0.02 * sin(s.t * 2.1 + id);
            float2 d = float2(x0, y0 + len * 0.7) - s.m; bend += s.awake * 0.13 * sign(d.x + 0.0001) * exp(-dot(d, d) / 0.018);
            for (int q = 0; q < 8; q++) { float4 e = s.click[q]; if (e.z < 0 || e.z > 3) continue; float dx = x0 - e.x, f = abs(dx) - e.z * 0.7; bend += 0.14 * sign(dx) * exp(-f * f / 0.02) * exp(-e.z * 0.9); }
            float x = x0 + bend * u * u, w = 0.0062 * (1 - u) * (1 + 0.12 * L); c = mix(c, mix(col, mix(col, s.b, 0.5), u * (0.35 + 0.5 * r)), aa(abs(s.p.x - x) - w, s.px));
        }
    }
    return c;
}

static float3 fireflies(S s) {
    float3 c = mix(s.ink * 0.8 + s.c * 0.07, s.ink * 0.7 + s.deep * 0.12, s.p.y); c += s.c * 0.09 * fbm(s.p * 3 + s.t * 0.03, 4);
    for (int i = 0; i < 3; i++) { float f = i, y = 0.1 + 0.16 * (2 - f) * 0.6 + 0.1 * fbm(float2(s.p.x * (2.5 + f * 2) + f * 5, f), 4) + 0.03 * pow(abs(noise(float2(s.p.x * (30 + f * 14), f)) - 0.5) * 2, 2); c = mix(c, s.ink * (0.75 - f * 0.25), aa(s.p.y - y, s.px * 2)); }
    for (int i = 0; i < 34; i++) {
        float k = i; float2 r = h2(float2(k, 4)), o = float2(s.w * (0.5 + 0.55 * sin(s.t * 0.05 * (0.5 + r.x) + k * 2.7)), 0.45 + 0.4 * sin(s.t * 0.07 * (0.5 + r.y) + k * 1.9)) + 0.03 * float2(sin(s.t * 0.6 + k), cos(s.t * 0.5 + k * 2));
        if (dot(s.p - o, s.p - o) > 0.36) continue; // too far to end up here
        float2 d = s.m - o; o += d * s.awake * 0.75 * exp(-dot(d, d) / 0.09) + s.awake * 0.045 * float2(sin(s.t * 0.9 + k * 3), cos(s.t * 0.8 + k * 5)) * exp(-dot(d, d) / 0.05);
        for (int q = 0; q < 8; q++) { float4 e = s.click[q]; if (e.z < 0 || e.z > 4) continue; float2 a = o - e.xy; float l = length(a) + 0.001; o += a / l * 0.34 * exp(-l * 3) * smoothstep(0, 0.35, e.z) * smoothstep(4, 1.2, e.z); }
        float b = 0.25 + 0.75 * pow(0.5 + 0.5 * sin(s.t * (0.7 + r.x) + k * 7), 2.0); float2 v = s.p - o; float l2 = dot(v, v);
        c += b * (s.pale * exp(-l2 / 0.000012) + s.b * 0.55 * exp(-l2 / 0.0004) + s.b * 0.07 * exp(-l2 / 0.006));
    }
    return c;
}

static float3 eyes(S s) {
    float n = 5; float2 g0 = floor(s.p * n); float3 c = s.a;
    float2 id = g0, o = (id + 0.5) / n; float r = 0.5 / n; float3 bg = fmod(id.x + id.y, 2.0) < 0.5 ? s.a : mix(s.a, s.deep, 0.45); c = bg;
    float2 d = s.p - o, to = s.m - o; float l = length(to), hu = h1(id + 1);
    float2 look = to / max(l, 0.001) * min(l * 0.35, r * 0.4) * s.awake + (1 - s.awake) * r * 0.35 * float2(sin(s.t * 0.4 + hu * 9), cos(s.t * 0.3 + hu * 5));
    float shut = smoothstep(0.96, 0.985, sin(s.t * (0.5 + 0.3 * hu) + hu * 40)), poke = 0;
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 2.2) continue; float2 a = floor(k.xy * n) - id; if (dot(a, a) < 0.5) poke = max(poke, smoothstep(0, 0.08, k.z) * smoothstep(2.2, 1.7, k.z)); else shut = max(shut, 0.35 * exp(-dot(a, a) * 0.6) * smoothstep(1, 0.2, k.z)); }
    shut = max(shut, poke); float wide = 1 + 0.12 * s.awake * exp(-l * l / 0.05);
    float R = r * 0.74 * wide, open = 1 - shut; float2 e = d / float2(1, max(open, 0.04));
    float w = aa(length(e) - R, s.px * 1.5 / max(open, 0.2)); float3 white = mix(float3(1), s.pale, 0.35 + 0.5 * smoothstep(R * 0.4, R, length(d)));
    float3 iris = hu < 0.33 ? s.c : hu < 0.66 ? s.b : mix(s.c, s.ink, 0.35); float2 q = d - look; float pr = r * (0.2 + 0.06 * sin(s.t * 0.7 + hu * 8) + 0.05 * exp(-l * 6) * s.awake);
    float3 k = mix(white, iris * (0.75 + 0.4 * noise(float2(atan2(q.y, q.x) * 7, hu * 50))), aa(length(q) - r * 0.4, s.px * 1.5)); k = mix(k, s.ink, aa(length(q) - pr, s.px * 1.5)); k = mix(k, float3(1), aa(length(q - r * float2(0.12, 0.15)) - r * 0.075, s.px * 1.5));
    c = mix(c, s.ink, 0.25 * aa(length(d - float2(0, -r * 0.08)) - R * 1.06, s.px * 6)); c = mix(c, k, w * step(0.08, open));
    if (open < 0.3) c = mix(c, s.ink, aa(abs(d.y + 0.2 * r - d.x * d.x * 2.4) - r * 0.05, s.px * 1.5) * aa(abs(d.x) - R * 0.8, s.px * 2) * smoothstep(0.3, 0.1, open));
    return c;
}

static float3 tiles(S s) {
    float n = 11; float3 c = s.ink; float2 id = floor(s.p * n), o = (id + 0.5) / n, d = (s.p - o) * n; float hu = h1(id + 4);
    float flip = 0; for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 9) continue; float at = length(o - k.xy) / 0.75; if (at > 1.5) continue; flip += smoothstep(at, at + 0.45, k.z) + smoothstep(at + 5, at + 5.45, k.z); }
    float turnv = fract(flip), side = fmod(floor(flip + 0.5), 2.0), sq = abs(cos(turnv * M_PI_F)); d.x /= max(sq, 0.02);
    float dip = s.awake * exp(-dot(o - s.m, o - s.m) / 0.022), up = 0.5 + 0.5 * sin(s.t * 0.5 + o.x * 5 + sin(s.t * 0.3 + o.y * 6) * 1.5);
    float sz = 0.455 - 0.12 * dip, k = length(max(abs(d) - sz + 0.09, 0.0)) - 0.09;
    float3 one = mix(mix(s.a, s.deep, hu * 0.6), s.b, up * 0.55), two = mix(mix(s.c, s.pale, hu * 0.45), s.c, up * 0.4), t = mix(one, two, side); t = mix(t, s.pale, 0.12 * up);
    t *= 1 - 0.38 * dip; t += 0.14 * smoothstep(0.25, 0.5, d.y + d.x * 0.25) * (1 - dip) - 0.1 * smoothstep(0.25, 0.5, -d.y); t = mix(t, t * 0.55, 1 - sq);
    c = mix(c, c * 0.3, aa(length(max(abs(d + float2(0, 0.05)) - sz + 0.09, 0.0)) - 0.11, 0.06)); return mix(c, t, aa(k, s.px * n));
}

static float3 needles(S s) {
    float n = 17; float2 id = floor(s.p * n), o = (id + 0.5) / n, d = (s.p - o) * n, to = s.m - o; float l = length(to);
    float idle = fbm(o * 2 + s.t * 0.05, 3) * 12, a = atan2(to.y, to.x); float2 dir = normalize(mix(float2(cos(idle), sin(idle)), float2(cos(a), sin(a)), s.awake * exp(-l * 0.9)));
    float spin = 0; for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 5) continue; float w = k.z - length(o - k.xy) / 0.8; if (w > 0) spin += 9.5 * exp(-w * 1.3) * sin(w * 7); }
    d = turn(d, -atan2(dir.y, dir.x) - spin); float len = 0.36 + 0.08 * s.awake * exp(-l * 4), w = 0.12 * (1 - saturate((d.x + len) / (2 * len)) * 0.75);
    float near = s.awake * exp(-l * 3.2) + saturate(abs(spin) * 0.3); float3 c = mix(s.ink, s.deep * 0.3, 0.6 * s.p.y), k = d.x > 0 ? mix(s.a, s.b, saturate(near)) : mix(s.ink + 0.2, s.pale, 0.35 + 0.5 * saturate(near));
    c = mix(c, k, aa(length(float2(max(abs(d.x) - len, 0.0), d.y)) - w, s.px * n)); return mix(c, s.pale, aa(length(d) - 0.05, s.px * n));
}

static float2 bubble(float k, float t, float w, thread float &r) { float2 q = h2(float2(k, 11)); r = 0.022 + 0.06 * q.x * q.x; float life = fract(t * (0.018 + 0.02 * q.y) + q.x * 7.3); return float2(w * fract(q.y * 5.7 + 0.13 * floor(t * (0.018 + 0.02 * q.y) + q.x * 7.3)) + 0.03 * sin(t * 0.7 + k), -0.12 + 1.24 * life); }
static float3 bubbles(S s) {
    float3 c = mix(mix(s.c, s.ink, 0.45), mix(s.c, s.pale, 0.5), s.p.y); c = mix(c, s.a, 0.35 * glow(s.p - float2(s.w * 0.9, 0), 0.7)); c += 0.06 * s.pale * pow(noise(float2(s.p.x * 5 + s.p.y * 1.4 + s.t * 0.05, 1)), 2.0) * s.p.y;
    for (int i = 0; i < 30; i++) {
        float k = i, r; float2 o = bubble(k, s.t, s.w, r); if (dot(s.p - o, s.p - o) > 0.07) continue; float2 d0 = o - s.m; o += s.awake * normalize(d0 + 0.0001) * 0.11 * exp(-dot(d0, d0) / 0.02); float gone = -1;
        for (int q = 0; q < 8; q++) { float4 e = s.click[q]; if (e.z < 0 || e.z > 12) continue; float r2; float2 then = bubble(k, s.t - e.z, s.w, r2); if (o.y < then.y) continue; if (length(then - e.xy) < r2 + 0.07) gone = max(gone, e.z); }
        float2 d = s.p - o; float l = length(d);
        if (gone >= 0) { if (gone < 0.35) { float a = atan2(d.y, d.x), R = r * (1 + gone * 2.4); c += s.pale * (1 - gone / 0.35) * exp(-abs(l - R) / 0.004) * step(0.2, sin(a * 9 + k)); } continue; }
        if (l > r * 1.15) continue; float e = l / r, rim = smoothstep(0.55, 1.0, e) * aa(l - r, s.px * 1.5); float3 film = mix(s.pale, mix(s.a, s.b, 0.5 + 0.5 * sin(atan2(d.y, d.x) * 2 + s.t + k)), 0.45);
        c = mix(c, film, rim * 0.62); c = mix(c, s.pale, 0.08 * aa(l - r, s.px * 1.5)); c = mix(c, float3(1), 0.9 * aa(length((d - r * float2(-0.38, 0.42)) * float2(1, 1.4)) - r * 0.13, s.px * 1.5));
    }
    for (int q = 0; q < 8; q++) { // every click also breathes out a few small ones
        float4 e = s.click[q]; if (e.z < 0 || e.z > 3) continue;
        for (int i = 0; i < 7; i++) {
            float2 h = h2(float2(i, e.w * 91)); float r = (0.006 + 0.012 * h.x) * smoothstep(0, 0.2, e.z); float2 o = e.xy + float2((h.y - 0.5) * 0.16 * (1 - exp(-e.z * 3)) + 0.008 * sin(e.z * 5 + i), e.z * (0.1 + 0.12 * h.x)); float l = length(s.p - o);
            c = mix(c, s.pale, (smoothstep(0.5, 1.0, l / r) * 0.6 + 0.15) * aa(l - r, s.px * 1.5) * smoothstep(3, 2.2, e.z));
        }
    }
    return c;
}

static float3 party(S s) {
    float3 c = mix(mix(s.a, s.deep, 0.35), s.a, s.p.y); c = mix(c, s.b, 0.3 * glow(s.p - float2(s.w * 0.5, 0.5), 0.8));
    float2 b = turn(s.p, 0.5) * 6; float st = smoothstep(0.02, -0.02, abs(fract(b.x + s.t * 0.03) - 0.5) - 0.24); c = mix(c, mix(c, s.pale, 0.14), st);
    for (int i = 0; i < 26; i++) { float k = i; float2 r = h2(float2(k, 21)); float2 o = float2(s.w * r.x + 0.04 * sin(s.t * 0.8 + k), 1.05 - 1.15 * fract(r.y + s.t * (0.02 + 0.02 * r.x))), d = turn(s.p - o, s.t * (0.5 + r.y) + k); d.y /= max(abs(cos(s.t * (1 + r.x) + k)), 0.15); float3 q = fmod(k, 4.0) < 1 ? s.b : fmod(k, 4.0) < 2 ? s.c : fmod(k, 4.0) < 3 ? s.pale : s.ink; c = mix(c, q, aa(max(abs(d.x) - 0.009, abs(d.y) - 0.015), s.px * 1.5)); }
    for (int i = 0; i < 16; i++) { float4 k = s.trail[i]; if (k.z < 0 || k.z > 1.1) continue; float a = 1 - k.z / 1.1; float2 d = s.p - k.xy - float2(0.02 * sin(i * 4.0), -0.1 * k.z * k.z); c += s.pale * a * (exp(-(abs(d.x) * 30 + abs(d.y) * 260)) + exp(-(abs(d.x) * 260 + abs(d.y) * 30))); }
    for (int j = 0; j < 8; j++) { float4 e = s.click[j]; if (e.z < 0 || e.z > 3.4) continue; if (length(s.p - e.xy) > 0.75 + e.z * 0.3) continue;
        for (int i = 0; i < 30; i++) { float k = i + e.w * 97; float2 r = h2(float2(k, 31)); float an = r.x * 6.283, sp = 0.28 + 0.55 * r.y, dr = (1 - exp(-e.z * 2.6)) / 2.6; float2 o = e.xy + float2(cos(an), sin(an) + 0.45) * sp * dr * 1.9 - float2(0, 0.13 * e.z * e.z) + float2(0.02 * sin(e.z * 5 + k), 0), d = turn(s.p - o, e.z * (3 + 5 * r.x) + k); d.y /= max(abs(cos(e.z * (5 + 4 * r.y) + k)), 0.15);
            int m = i % 4; float3 q = m == 0 ? s.b : m == 1 ? s.c : m == 2 ? s.pale : s.ink; float sh = i % 3 == 0 ? length(d) - 0.012 : max(abs(d.x) - 0.01, abs(d.y) - 0.017); c = mix(c, q, aa(sh, s.px * 1.5) * smoothstep(3.4, 2.4, e.z)); } }
    return c;
}

static float2 star(float2 id, float t) { float2 r = h2(id); return id + 0.5 + 0.36 * sin(t * 0.22 * (0.5 + r) + r.yx * 40); }
static float seg(float2 p, float2 a, float2 b) { float2 q = p - a, d = b - a; return length(q - d * saturate(dot(q, d) / dot(d, d))); }
static float3 stars(S s) {
    float n = 7; float3 c = mix(s.ink, s.ink * 0.6 + s.deep * 0.16, s.p.y); c += 0.1 * s.c * fbm(s.p * 2 + s.t * 0.02, 4); float2 p = s.p * n, g = floor(p); float2 pt[9]; int m = 0;
    for (int y = -1; y <= 1; y++) for (int x = -1; x <= 1; x++) pt[m++] = star(g + float2(x, y), s.t);
    float near = 0.12 + s.awake * exp(-dot(s.p - s.m, s.p - s.m) / 0.05), wave = rings(s, s.p, 0.6, 0.08, 2.6); near += wave;
    for (int i = 0; i < 9; i++) { for (int j = i + 1; j < 9; j++) { float L = length(pt[i] - pt[j]); if (L > 1.35) continue; c += mix(s.c, s.b, saturate(near)) * exp(-seg(p, pt[i], pt[j]) / 0.014) * smoothstep(1.35, 0.6, L) * 0.6 * near; }
        float d = length(p - pt[i]); c += s.pale * exp(-d * d / 0.0022) + s.b * 0.3 * near * exp(-d * d / 0.03); if (s.awake > 0.01) { float L = length(pt[i] - s.m * n); if (L < 1.5) c += s.a * s.awake * exp(-seg(p, pt[i], s.m * n) / 0.016) * smoothstep(1.5, 0.3, L) * 0.8; } }
    return c;
}

static float3 hills(S s) {
    float h = fbm(s.p * 1.9 + float2(s.t * 0.014, 3), 5) * 1.15 + 0.42 * s.awake * glow(s.p - s.m, 0.24);
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 4) continue; float d = length(s.p - k.xy); h += 0.13 * exp(-k.z * 0.9) * sin(d * 34 - k.z * 9) * exp(-d * 2.6); }
    float v = h * 15, f = abs(fract(v) - 0.5) , w = fwidth(v) * 0.9, l = smoothstep(0.5 - w * 1.3, 0.5, f), big = step(fmod(floor(v + 0.5), 5.0), 0.5);
    float b = floor(v) / 15; float3 c = mix(s.ink, s.deep * 0.75, smoothstep(0.2, 0.55, b)); c = mix(c, s.a, smoothstep(0.5, 0.85, b)); c = mix(c, s.b, smoothstep(0.85, 1.2, b));
    return mix(c, s.pale, l * (big > 0.5 ? 0.95 : 0.32));
}

static float3 halftone(S s) {
    float n = 34; float2 q = turn(s.p, 0.42) * n, id = floor(q) + 0.5, o = turn(id / n, -0.42);
    float v = 0.32 + 0.3 * sin(o.x * 3.4 + s.t * 0.28 + 1.7 * sin(o.y * 2.8 - s.t * 0.19)) + 0.18 * sin(o.y * 5 + s.t * 0.23); v += 0.75 * s.awake * exp(-dot(o - s.m, o - s.m) / 0.026) + 0.8 * rings(s, o, 0.6, 0.07, 2.6);
    float3 bg = mix(s.pale, s.b, 0.25 * s.p.y), k = mix(s.a, s.deep, smoothstep(0.5, 1.1, v)); k = mix(k, s.c, smoothstep(0.62, 0.9, fbm(o * 1.7 + s.t * 0.03, 3) + 0.12)); return mix(bg, k, aa(length(q - id) - 0.68 * sqrt(saturate(v)), s.px * n));
}

static float3 rain(S s) {
    float3 c = mix(mix(s.ink, s.c, 0.32), mix(s.ink, s.c, 0.1), s.p.y); c = mix(c, s.a, 0.24 * glow(s.p - float2(s.w * 0.2, 0.3), 0.32)); c = mix(c, s.b, 0.24 * glow(s.p - float2(s.w * 0.75, 0.36), 0.28));
    for (int i = 0; i < 9; i++) { float k = i; float2 o = float2(s.w * h1(float2(k, 2)), 0.3 + 0.3 * h1(float2(k, 6))); c = mix(c, k < 4 ? s.b : s.a, 0.2 * aa(length(s.p - o) - 0.025 - 0.035 * h1(float2(k, 9)), 0.012)); }
    float ground = 0.16; float2 u = s.p - s.m; float shield = s.awake * aa(abs(u.x) - 0.12, 0.004) * step(u.y, 0.03);
    for (int i = 0; i < 4; i++) { float f = i, n = 34 + f * 22; float2 q = float2(s.p.x + s.p.y * 0.07, s.p.y); float id = floor(q.x * n), r = h1(float2(id, f)), y = fract(q.y * (0.8 + 0.2 * f) + s.t * (0.85 + 0.35 * r) + r * 9), x = abs(fract(q.x * n) - 0.5); c += s.pale * (0.34 - 0.06 * f) * smoothstep(0.1, 0, x) * smoothstep(0, 0.02, y) * smoothstep(0.17, 0.02, y) * step(0.35, r) * (1 - shield) * step(ground * (0.3 + 0.7 * r), s.p.y); }
    float2 g = float2(s.p.x * 11, s.p.y / ground * 4); if (s.p.y < ground) { c = mix(c, s.ink, 0.35); for (int y = -1; y <= 1; y++) for (int x = -1; x <= 1; x++) { float2 id = floor(g) + float2(x, y); float r = h1(id), a = fract(s.t * 0.9 + r * 7), d = length((g - id - 0.2 - 0.6 * h2(id + floor(s.t * 0.9 + r * 7))) * float2(1, 1.6)); c += s.pale * 0.3 * (1 - a) * exp(-abs(d - a * 0.7) / 0.05); } }
    for (int i = 0; i < 8; i++) { float4 k = s.click[i]; if (k.z < 0 || k.z > 3) continue; float d = length((s.p - k.xy) * float2(1, 2.4)); for (int j = 0; j < 3; j++) { float z = k.z - j * 0.22; if (z > 0) c += s.pale * 0.6 * exp(-z * 1.5) * exp(-abs(d - z * 0.24) / 0.005); } }
    if (s.awake > 0.01) { float R = 0.14; float dome = max(length(u - float2(0, -0.06)) - R, -(u.y - 0.02 - 0.012 * abs(sin(u.x * 67)))); float3 cl = mix(s.a, s.deep, step(0.0, sin(u.x * 45))); c = mix(c, cl, s.awake * aa(dome, s.px * 1.5)); c = mix(c, s.pale, s.awake * aa(max(abs(u.x) - 0.003, max(u.y - 0.03, -u.y - 0.12)), s.px)); }
    return c;
}

static float3 pulse(S s) {
    float2 o = mix(float2(s.w * 0.5, 0.5), s.m, 0.18 * s.awake), d = s.p - o; float l = length(d), a = atan2(d.y, d.x), k = 0.25 + s.load;
    float3 c = mix(s.ink, s.deep * 0.4, exp(-l * 3)); float hot = saturate(s.load * 1.5);
    for (int i = 0; i < 9; i++) { float f = i, r = 0.09 + 0.055 * f, w = 0.006 + 0.028 * k * noise(float2(a * 1.5 + f * 3, s.t * 0.6 + f)) + 0.02 * k * sin(a * (3 + f) + s.t * (0.5 + 0.12 * f)); float beat = 0.5 + 0.5 * sin(s.t * 2 - f * 0.7); float e = abs(l - r - w - 0.25 * rings(s, s.p, 0.5, 0.07, 2.4) * 0.12); c += mix(mix(s.c, s.b, f / 9), s.a, hot) * (exp(-e / 0.0022) + 0.18 * exp(-e / 0.016)) * (0.3 + 0.7 * beat) * (1 - f * 0.07); }
    return mix(c, mix(s.b, s.a, hot), aa(l - 0.045 - 0.012 * k * sin(s.t * 2), s.px * 2));
}

fragment float4 paint(V in [[stage_in]], constant float4 *u [[buffer(0)]], constant int &which [[buffer(1)]], texture2d<float> pic [[texture(0)]]) {
    S s; float H = u[0].y; s.w = u[0].x / H; s.px = 1 / H; s.p = float2(in.at.x, H - in.at.y) / H; s.t = u[0].z; s.m = u[1].xy; s.v = u[1].zw; s.load = u[2].y; s.hour = u[2].z; s.awake = u[3].x * u[2].x; s.aspect = u[3].y;
    s.a = u[4].rgb; s.b = u[5].rgb; s.c = u[6].rgb; s.pale = u[7].rgb; s.deep = u[8].rgb; s.ink = u[9].rgb; s.click = u + 10; s.trail = u + 18;
    float3 c;
    switch (which) {
        case 0: c = dawn(s); break; case 1: c = silk(s); break; case 2: c = pond(s); break; case 3: c = lava(s); break; case 4: c = orb(s); break;
        case 5: c = aurora(s); break; case 6: c = hours(s); break; case 7: c = tide(s); break; case 8: c = grass(s); break; case 9: c = fireflies(s); break;
        case 10: c = eyes(s); break; case 11: c = tiles(s); break; case 12: c = needles(s); break; case 13: c = bubbles(s); break; case 14: c = party(s); break;
        case 15: c = stars(s); break; case 16: c = hills(s); break; case 17: c = halftone(s); break; case 18: c = rain(s); break; case 19: c = pulse(s); break;
        default: {
            if (is_null_texture(pic)) { c = dawn(s); break; }
            constexpr sampler sm(filter::linear, mip_filter::linear, address::mirrored_repeat);
            float2 q = s.p / float2(s.w, 1) - 0.5; float e = 0.004, h = water(s, s.p); float2 n = float2(water(s, s.p + float2(e, 0)) - h, water(s, s.p + float2(0, e)) - h) / e;
            q += n * 0.02 - (s.m / float2(s.w, 1) - 0.5) * 0.022 * s.awake; q *= 0.94; // room to move
            if (s.aspect > s.w) q.x *= s.w / s.aspect; else q.y *= s.aspect / s.w;
            c = pic.sample(sm, float2(q.x + 0.5, 0.5 - q.y)).rgb;
        }
    }
    c *= 1 - u[2].w; c += (h1(in.at.xy + fract(s.t)) - 0.5) / 255; // hides banding
    return float4(saturate(c), 1);
}
"""#
}
