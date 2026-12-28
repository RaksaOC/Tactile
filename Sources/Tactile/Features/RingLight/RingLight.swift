import AppKit
import Combine
import CoreMediaIO
import MetalKit
import SwiftUI

// MARK: - Settings

/// `edge` is the ring: it follows the edge of the screen.
enum RingShape: String, Codable, CaseIterable, Identifiable { case edge = "ring", circle, heart, star, sides; var id: String { rawValue }
    var label: String { self == .edge ? "Screen edge" : rawValue.capitalized }
    /// A shape this version doesn't know must not cost anyone their settings.
    init(from d: Decoder) throws { self = RingShape(rawValue: (try? d.singleValueContainer().decode(String.self)) ?? "") ?? .edge } }
enum RingTone: String, Codable, CaseIterable, Identifiable { case white, colour, two, rainbow; var id: String { rawValue }
    var label: String { switch self { case .white: return "White"; case .colour: return "Colour"; case .two: return "Two colours"; case .rainbow: return "Rainbow" } } }
enum RingMotion: String, Codable, CaseIterable, Identifiable { case still, turn, breathe; var id: String { rawValue }; var label: String { rawValue.capitalized } }

struct RingConfig: Codable, Equatable {
    var shape = RingShape.edge
    var size = 0.94
    /// How round the band along the screen's edge is.
    var corners = 0.45
    var thickness = 0.5
    var softness = 0.55
    /// The light opens up around the pointer.
    var pointer = true
    var tone = RingTone.white
    var kelvin = 4300.0
    var colour = "#FF4F9A"
    var second = "#3D7BFF"
    var level = 1.0
    /// How dark the rest of the screen gets.
    var dim = 0.0
    var motion = RingMotion.still
    /// Empty: the main screen. "*": all of them. Else the screen's name.
    var screen = ""
    var fullBrightness = true
    /// Brighter than white, on screens that can.
    var extra = false
    var withCamera = false
    var mirror = false

    static let presets: [(name: String, tone: RingTone, kelvin: Double, a: String, b: String)] = [
        ("Candle", .white, 2300, "", ""), ("Warm", .white, 3400, "", ""), ("Daylight", .white, 5600, "", ""), ("Cool", .white, 8000, "", ""),
        ("Rose", .colour, 0, "#FF4F9A", ""), ("Gold", .colour, 0, "#FFB52E", ""), ("Mint", .colour, 0, "#3DF5B0", ""), ("Violet", .colour, 0, "#8B4DFF", ""),
        ("Sunset", .two, 0, "#FF5A1F", "#FF3D9A"), ("Neon", .two, 0, "#FF2FA0", "#28C8FF"), ("Rainbow", .rainbow, 0, "", ""),
    ]
    mutating func wear(_ i: Int) { let p = Self.presets[i]; tone = p.tone; if p.kelvin > 0 { kelvin = p.kelvin }; if !p.a.isEmpty { colour = p.a }; if !p.b.isEmpty { second = p.b } }
    func wears(_ i: Int) -> Bool { var c = self; c.wear(i); return c == self }

    /// The colour a lamp of this temperature has, brightest part at full.
    static func white(_ kelvin: Double) -> Tone {
        let t = min(max(kelvin, 1500), 12000) / 100
        let r = t <= 66 ? 255 : 329.7 * pow(t - 60, -0.1332)
        let g = t <= 66 ? 99.47 * log(t) - 161.12 : 288.12 * pow(t - 60, -0.0755)
        let b = t >= 66 ? 255 : t <= 19 ? 0 : 138.52 * log(t - 10) - 305.04
        func c(_ x: Double) -> Double { min(max(x / 255, 0), 1) }
        return Tone(c(r), c(g), c(b))
    }
    var tones: (Tone, Tone) {
        let a = Tone(hex: colour) ?? Tone(1, 1, 1)
        switch tone { case .white: let w = Self.white(kelvin); return (w, w); case .colour: return (a, a); default: return (a, Tone(hex: second) ?? a) }
    }
    var moves: Bool { motion == .breathe || (motion == .turn && (tone == .two || tone == .rainbow)) }
}

// MARK: - Drawing

final class RingPainter {
    static let shared = RingPainter()
    let device = MTLCreateSystemDefaultDevice()
    let queue: MTLCommandQueue?
    private(set) var pipeline: MTLRenderPipelineState?
    private(set) var problem: String?

    private static let source = #"""
#include <metal_stdlib>
using namespace metal;
struct V { float4 at [[position]]; };
vertex V full(uint i [[vertex_id]]) { float2 p = float2((i << 1) & 2, i & 2); V o; o.at = float4(p * 2 - 1, 0, 1); return o; }

static float heart(float2 p, float size) { // a square on its corner with a half disc on each upper side
    float a = size * 2 / 1.56; p = float2(abs(p.x), p.y + size); float2 q = float2(p.x + p.y, p.y - p.x) * 0.70711;
    float2 b = abs(q - a / 2) - a / 2; float box = length(max(b, 0.0)) + min(max(b.x, b.y), 0.0);
    float2 e = q - float2(a, a / 2); float line = length(q - float2(clamp(q.x, 0.0, a), 0)), arc = e.x > 0 ? abs(length(e) - a / 2) : min(length(q - float2(a, 0)), length(q - a));
    float d = min(line, arc); return min(box, length(e) - a / 2) < 0 ? -d : d; // to the outline itself, or the parts would show inside
}
static float star(float2 p, float size) {
    float n = M_PI_F / 5, a = atan2(p.x, p.y); a = abs(a - 2 * n * round(a / (2 * n))); float2 q = length(p) * float2(cos(a), sin(a)), A = float2(size, 0), e = size * 0.52 * float2(cos(n), sin(n)) - A, w = q - A;
    float d = length(w - e * saturate(dot(w, e) / dot(e, e))); return e.x * w.y - e.y * w.x > 0 ? -d : d;
}
// u: 0 size.xy time level · 1 shape size thick soft · 2 dim turn breathe rainbow · 3 colour gain · 4 second corners · 5 pointer.xy top white
fragment float4 light(V in [[stage_in]], constant float4 *u [[buffer(0)]]) {
    float2 S = u[0].xy; float m = min(S.x, S.y); float2 p = (in.at.xy * 2 - S) / m; p.y = -p.y; float2 edge = S / m;
    float size = u[1].y, t = 0.03 + 0.2 * u[1].z, soft = u[1].w, d; int shape = int(u[1].x);
    t = min(t, size * 0.45);
    if (shape == 2) d = heart(p, size); else if (shape == 3) d = star(p + float2(0, 0.06 * size), size * 1.06);
    else d = length(p) - size;
    if (shape == 4) d = edge.x - 2.6 * t * size - abs(p.x);
    else if (shape == 0) { // a band just inside the screen's edge and under the menu bar, round outside and in
        t = 0.018 + 0.13 * u[1].z; float r = min(2 * t + 0.02 + 0.5 * u[4].w, 0.9), top = u[5].z; float2 b = abs(p + float2(0, top)) - (edge - 0.045 - float2(0, top)) + r;
        d = abs(length(max(b, 0.0)) + min(max(b.x, b.y), 0.0) - r + t) - t;
    } else d = abs(d + t) - t;
    float fade = 0.004 + soft * t * 0.8, core = smoothstep(fade, -fade, d), far = max(d, 0.0), halo = saturate(soft * 5) * (0.6 * exp(-far / (0.012 + 0.07 * soft)) + 0.4 * soft * exp(-far / (0.03 + 0.3 * soft)));
    float a = saturate(max(core, halo)) * u[0].w * (1 - 0.4 * u[2].z * (0.5 - 0.5 * cos(u[0].z * 1.3)));
    float turn = atan2(p.y, p.x) + u[2].y * u[0].z * 0.6; float3 c = mix(u[3].rgb, u[4].rgb, 0.5 + 0.5 * sin(turn));
    if (u[2].w > 0.5) c = 0.12 + 0.88 * saturate(abs(fract(turn / (2 * M_PI_F) + float3(0, 2.0 / 3, 1.0 / 3)) * 6 - 3) - 1);
    // white hot in the middle, its own colour in the glow
    float3 hot = mix(c, float3(1), u[5].w * smoothstep(0.0, -t * 0.9, d)), warm = pow(c, 2.4); c = mix(warm, hot, core);
    if (u[5].x < 50) a *= 0.12 + 0.88 * smoothstep(0.1, 0.34, length(p - u[5].xy));
    return float4(c * a * u[3].w, 1 - (1 - a) * (1 - u[2].x));
}
"""#

    private init() {
        queue = device?.makeCommandQueue()
        guard let device else { problem = "No graphics chip found"; return }
        do {
            let lib = try device.makeLibrary(source: Self.source, options: nil), d = MTLRenderPipelineDescriptor()
            d.vertexFunction = lib.makeFunction(name: "full"); d.fragmentFunction = lib.makeFunction(name: "light"); d.colorAttachments[0].pixelFormat = .rgba16Float
            pipeline = try device.makeRenderPipelineState(descriptor: d)
        } catch { problem = "\(error)"; NSLog("Tactile: ring light: \(error)") }
    }

    static func rows(_ c: RingConfig, size: CGSize, time: Float, gain: Float, top: Double = 0, pointer: SIMD2<Float>? = nil) -> [SIMD4<Float>] {
        let (a, b) = c.tones
        return [SIMD4(Float(size.width), Float(size.height), time, Float(c.level)),
                SIMD4(Float(RingShape.allCases.firstIndex(of: c.shape) ?? 0), Float(c.size), Float(c.thickness), Float(c.softness)),
                SIMD4(Float(c.dim), c.motion == .turn ? 1 : 0, c.motion == .breathe ? 1 : 0, c.tone == .rainbow ? 1 : 0),
                SIMD4(Float(a.r), Float(a.g), Float(a.b), gain), SIMD4(Float(b.r), Float(b.g), Float(b.b), Float(c.corners)),
                SIMD4(pointer?.x ?? 99, pointer?.y ?? 99, Float(top * size.height / max(min(size.width, size.height), 1)), c.tone == .white ? 0.7 : 0.25)]
    }
    func draw(_ rows: [SIMD4<Float>], _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) {
        guard let pipeline, let e = b.makeRenderCommandEncoder(descriptor: pass) else { return }
        e.setRenderPipelineState(pipeline)
        rows.withUnsafeBytes { e.setFragmentBytes($0.baseAddress!, length: $0.count, index: 0) }
        e.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3); e.endEncoding()
    }

    /// One still picture with see-through parts, for tests and pictures of the page.
    func still(_ c: RingConfig, _ w: Int, _ h: Int, time: Float = 0, top: Double = 0, pointer: SIMD2<Float>? = nil) -> CGImage? {
        guard let device, let queue, pipeline != nil else { return nil }
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .rgba16Float, width: w, height: h, mipmapped: false); d.usage = [.renderTarget]; d.storageMode = .shared
        guard let t = device.makeTexture(descriptor: d), let b = queue.makeCommandBuffer() else { return nil }
        let pass = MTLRenderPassDescriptor(); pass.colorAttachments[0].texture = t; pass.colorAttachments[0].loadAction = .clear; pass.colorAttachments[0].storeAction = .store
        draw(Self.rows(c, size: CGSize(width: w, height: h), time: time, gain: 1, top: top, pointer: pointer), pass, b); b.commit(); b.waitUntilCompleted()
        var px = [Float16](repeating: 0, count: w * h * 4); t.getBytes(&px, bytesPerRow: w * 8, from: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0)
        let bytes = px.map { UInt8(min(max(Float($0), 0), 1) * 255 + 0.5) }
        guard let p = CGDataProvider(data: Data(bytes) as CFData) else { return nil }
        return CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue), provider: p, decode: nil, shouldInterpolate: true, intent: .defaultIntent)
    }
}

final class RingView: MTKView, MTKViewDelegate {
    var config = RingConfig() { didSet { if config != oldValue { tune() } } }
    /// The menu bar's part of the height, to stay under it.
    var top = 0.0 { didSet { if top != oldValue { needsDisplay = true } } }
    /// Set on the desktop only: opens up around the pointer.
    var makesWay = false { didSet { if makesWay != oldValue { listen() } } }
    private var monitors: [Any] = []
    private(set) var frames = 0
    private let began = CACurrentMediaTime()

    private func listen() {
        monitors.forEach(NSEvent.removeMonitor); monitors = []; needsDisplay = true
        guard makesWay else { return }
        let kinds: NSEvent.EventTypeMask = [.mouseMoved, .leftMouseDragged, .rightMouseDragged]
        if let m = NSEvent.addGlobalMonitorForEvents(matching: kinds, handler: { [weak self] _ in self?.needsDisplay = true }) { monitors.append(m) }
        if let m = NSEvent.addLocalMonitorForEvents(matching: kinds, handler: { [weak self] e in self?.needsDisplay = true; return e }) { monitors.append(m) }
    }
    deinit { monitors.forEach(NSEvent.removeMonitor) }
    private var pointer: SIMD2<Float>? {
        guard makesWay, let f = window?.frame, f.contains(NSEvent.mouseLocation) else { return nil }
        let p = NSEvent.mouseLocation, m = min(f.width, f.height) / 2
        return SIMD2(Float((p.x - f.midX) / m), Float((p.y - f.midY) / m))
    }

    init(frame: CGRect) {
        super.init(frame: frame, device: RingPainter.shared.device)
        colorPixelFormat = .rgba16Float; clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); delegate = self
        layer?.isOpaque = false; (layer as? CAMetalLayer)?.colorspace = CGColorSpace(name: CGColorSpace.extendedSRGB)
        tune()
    }
    required init(coder: NSCoder) { fatalError() }
    override var isOpaque: Bool { false }
    override func hitTest(_ point: NSPoint) -> NSView? { nil }

    /// A light that stays the same is drawn once and left alone.
    private func tune() {
        (layer as? CAMetalLayer)?.wantsExtendedDynamicRangeContent = config.extra
        let live = config.moves || config.extra // macOS opens up the extra brightness bit by bit
        preferredFramesPerSecond = config.moves ? 30 : 10
        enableSetNeedsDisplay = !live; isPaused = !live; needsDisplay = true
    }
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) { needsDisplay = true }
    func draw(in view: MTKView) {
        guard let pass = currentRenderPassDescriptor, let d = currentDrawable, let b = RingPainter.shared.queue?.makeCommandBuffer() else { return }
        let room = config.extra ? min(window?.screen?.maximumExtendedDynamicRangeColorComponentValue ?? 1, 2.5) : 1
        RingPainter.shared.draw(RingPainter.rows(config, size: drawableSize, time: Float(CACurrentMediaTime() - began), gain: Float(pow(max(room, 1), 1 / 2.2)), top: top, pointer: pointer), pass, b)
        b.present(d); b.commit(); frames += 1
    }
}

private struct RingLayer: NSViewRepresentable {
    let config: RingConfig, top: Double, makesWay: Bool
    func makeNSView(context: Context) -> RingView { RingView(frame: .zero) }
    func updateNSView(_ v: RingView, context: Context) { v.config = config; v.top = top; v.makesWay = makesWay }
    static func dismantleNSView(_ v: RingView, coordinator: ()) { v.makesWay = false }
}

/// The light, and you in the middle of it if you like.
struct RingScene: View {
    let config: RingConfig
    var mirror = false
    var top = 0.0
    var makesWay = false
    var body: some View {
        GeometryReader { g in
            ZStack {
                if mirror {
                    let m = min(g.size.width, g.size.height), side = config.shape == .circle ? m * (config.size - 2 * (0.03 + 0.2 * config.thickness)) * 0.96 : m * 0.5
                    CameraPreview(session: CameraHub.shared.session).frame(width: max(side, 80), height: max(side, 80)).clipShape(Circle())
                }
                if ConfigStore.pretend, let i = RingPainter.shared.still(config, Int(g.size.width) * 2, Int(g.size.height) * 2, top: top) { Image(decorative: i, scale: 2) } else { RingLayer(config: config, top: top, makesWay: makesWay) }
            }
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

// MARK: - On the screen

/// When the camera should switch the light. A hand always wins until the camera stops.
struct RingAuto {
    private var busy = false, lit = false
    mutating func step(_ now: Bool, on: Bool) -> Bool? {
        defer { busy = now }
        if now, !busy { if on { return nil }; lit = true; return true }
        if !now, busy, lit { lit = false; return on ? false : nil }
        return nil
    }
    mutating func byHand() { lit = false }
}

final class RingLight: ObservableObject {
    static let shared = RingLight()
    @Published private(set) var on = false

    private var windows: [String: NSWindow] = [:]
    private var cancellables = Set<AnyCancellable>()
    private var before: Double?
    private var awake: NSObjectProtocol?
    private var watch: Timer?
    private var auto = RingAuto()
    private var byCamera = false
    private var config: RingConfig { ConfigStore.shared.config.ring }

    func start() {
        ConfigStore.shared.$config.map(\.ring).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &cancellables)
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in self?.apply() }
    }

    func toggle() { set(!on) }
    func set(_ v: Bool) { auto.byHand(); byCamera = false; turn(v) }

    private func turn(_ v: Bool) {
        guard v != on else { return }
        on = v
        if v {
            awake = ProcessInfo.processInfo.beginActivity(options: .idleDisplaySleepDisabled, reason: "Ring light")
        } else if let a = awake { ProcessInfo.processInfo.endActivity(a); awake = nil }
        apply()
    }

    static func targets(_ want: String, _ all: [String]) -> [String] {
        want == "*" ? all : all.contains(want) ? [want] : Array(all.prefix(1))
    }

    private func apply() {
        let c = config
        if c.withCamera != (watch != nil) {
            watch?.invalidate(); watch = nil
            if c.withCamera, !ConfigStore.pretend { watch = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in self?.look() }; watch?.tolerance = 0.5 }
        }
        let screens = Dictionary(NSScreen.screens.map { ($0.localizedName, $0) }, uniquingKeysWith: { a, _ in a })
        let names = on ? Self.targets(c.screen, NSScreen.screens.map(\.localizedName)) : []
        for (k, w) in windows where !names.contains(k) {
            windows[k] = nil
            NSAnimationContext.runAnimationGroup({ $0.duration = 0.25; w.animator().alphaValue = 0 }) { w.leave() }
        }
        // Tactile's own mirror would keep the camera busy, and the light on for ever.
        let mirror = on && c.mirror && !byCamera
        if mirror { CameraHub.shared.acquire("ring") } else { CameraHub.shared.relinquish("ring") }
        for k in names {
            guard let s = screens[k] else { continue }
            let w = windows[k] ?? Self.window(s), fresh = windows[k] == nil
            windows[k] = w
            if w.frame != s.frame { w.setFrame(s.frame, display: false) }
            let scene = RingScene(config: c, mirror: mirror, top: max(0, s.frame.maxY - s.visibleFrame.maxY) / s.frame.height, makesWay: c.pointer)
            if let h = w.contentView as? NSHostingView<RingScene> { h.rootView = scene } else { w.contentView = NSHostingView(rootView: scene) }
            if fresh { w.alphaValue = 0; w.orderFrontRegardless(); if !Alive.shared.open(w, ring: true) { NSAnimationContext.runAnimationGroup { $0.duration = 0.35; w.animator().alphaValue = 1 } } }
        }
        let builtIn = names.contains { screens[$0]?.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID == DisplayBrightness.displayID }
        brighten(builtIn && c.fullBrightness)
    }

    private func brighten(_ v: Bool) {
        if v, before == nil, let b = DisplayBrightness.get(), b < 0.99 { before = b; DisplayBrightness.set(1) }
        if !v, let b = before { before = nil; if (DisplayBrightness.get() ?? 0) > 0.97 { DisplayBrightness.set(b) } } // unless you changed it meanwhile
    }

    static func window(_ s: NSScreen) -> NSWindow {
        let w = NSPanel(contentRect: s.frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        w.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.dockWindow)) - 1) // over every window, under the Dock, menus and the notch
        w.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        w.ignoresMouseEvents = true; w.isOpaque = false; w.backgroundColor = .clear; w.hasShadow = false
        w.hidesOnDeactivate = false; w.isReleasedWhenClosed = false; w.animationBehavior = .none
        w.setFrame(s.frame, display: false)
        return w
    }

    private func look() {
        guard !CameraHub.shared.active else { return }
        DispatchQueue.global(qos: .utility).async {
            let busy = Self.cameraBusy()
            DispatchQueue.main.async {
                guard !CameraHub.shared.active, let v = self.auto.step(busy, on: self.on) else { return }
                self.byCamera = v; self.turn(v)
            }
        }
    }

    /// Whether any app is using a camera. Looks only at that switch, never at pictures, so it needs no permission.
    static func cameraBusy() -> Bool {
        func address(_ s: Int) -> CMIOObjectPropertyAddress { CMIOObjectPropertyAddress(mSelector: CMIOObjectPropertySelector(s), mScope: CMIOObjectPropertyScope(kCMIOObjectPropertyScopeGlobal), mElement: CMIOObjectPropertyElement(kCMIOObjectPropertyElementMain)) }
        var a = address(kCMIOHardwarePropertyDevices), size: UInt32 = 0, used: UInt32 = 0
        guard CMIOObjectGetPropertyDataSize(CMIOObjectID(kCMIOObjectSystemObject), &a, 0, nil, &size) == 0, size > 0 else { return false }
        var ids = [CMIOObjectID](repeating: 0, count: Int(size) / MemoryLayout<CMIOObjectID>.size)
        guard CMIOObjectGetPropertyData(CMIOObjectID(kCMIOObjectSystemObject), &a, 0, nil, size, &used, &ids) == 0 else { return false }
        return ids.contains { id in
            var b = address(kCMIODevicePropertyDeviceIsRunningSomewhere), on: UInt32 = 0, n: UInt32 = 0
            return CMIOObjectGetPropertyData(id, &b, 0, nil, 4, &n, &on) == 0 && on != 0
        }
    }

    func shutdown() {
        watch?.invalidate(); watch = nil; brighten(false)
        windows.values.forEach { $0.orderOut(nil) }; windows = [:]; on = false
    }
}

// MARK: - Page

/// The ready-made lights, as little lamps.
struct RingSwatches: View {
    @Binding var config: RingConfig
    var size: CGFloat = 30
    var ink = Color.white
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: size + 8), spacing: 4)], spacing: 6) {
            ForEach(RingConfig.presets.indices, id: \.self) { i in
                let p = RingConfig.presets[i], on = config.wears(i)
                Button { withAnimation(.spring(duration: 0.3)) { config.wear(i) } } label: {
                    RoundedRectangle(cornerRadius: size * 0.24, style: .continuous).strokeBorder(Self.paint(p), lineWidth: size * 0.2).frame(width: size, height: size * 0.76)
                        .padding(4).overlay(RoundedRectangle(cornerRadius: size * 0.24 + 4, style: .continuous).strokeBorder(ink, lineWidth: on ? 2 : 0))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain).help(p.name).accessibilityLabel(p.name).accessibilityAddTraits(on ? .isSelected : [])
            }
        }
    }
    private static func paint(_ p: (name: String, tone: RingTone, kelvin: Double, a: String, b: String)) -> AnyShapeStyle {
        func c(_ h: String) -> Color { (Tone(hex: h) ?? Tone(1, 1, 1)).color }
        switch p.tone {
        case .white: return AnyShapeStyle(RingConfig.white(p.kelvin).color)
        case .colour: return AnyShapeStyle(c(p.a))
        case .two: return AnyShapeStyle(LinearGradient(colors: [c(p.a), c(p.b)], startPoint: .top, endPoint: .bottom))
        case .rainbow: return AnyShapeStyle(AngularGradient(colors: stride(from: 0, through: 1, by: 0.125).map { Color(hue: $0, saturation: 0.85, brightness: 1) }, center: .center))
        }
    }
}

struct RingPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var ring = RingLight.shared

    var body: some View {
        let c = store.config.ring
        PageForm(heroHeight: 300) {
            HStack(spacing: 24) {
                RingScene(config: c).aspectRatio(1.55, contentMode: .fit)
                    .background(Color(white: 0.16)).clipShape(RoundedRectangle(cornerRadius: corner(14), style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: corner(14), style: .continuous).strokeBorder(.white.opacity(0.18)))
                VStack(alignment: .leading, spacing: 18) {
                    RingSwatches(config: $store.config.ring)
                    Button(ring.on ? "Turn off" : "Turn on") { ring.toggle() }.buttonStyle(InkPill(fill: ring.on ? .white.opacity(0.2) : Dawn.tangerine, text: ring.on ? .white : Dawn.mark))
                }
                .frame(width: 180)
            }
            .padding(8)
        } content: {
            Section("Light") {
                Picker("Colour", selection: $store.config.ring.tone) { ForEach(RingTone.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                if c.tone == .white { SliderRow(title: "Warmth", value: $store.config.ring.kelvin, range: 2000...9000) { "\(Int($0 / 100) * 100) K" } }
                if c.tone == .colour || c.tone == .two { ColorPicker(c.tone == .two ? "First colour" : "Colour", selection: hex(\.colour), supportsOpacity: false) }
                if c.tone == .two { ColorPicker("Second colour", selection: hex(\.second), supportsOpacity: false) }
                SliderRow(title: "Brightness", value: $store.config.ring.level, range: 0.1...1) { "\(Int($0 * 100))%" }
                Picker("Movement", selection: $store.config.ring.motion) { ForEach(RingMotion.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
            }
            Section("Shape") {
                Picker("Shape", selection: $store.config.ring.shape) { ForEach(RingShape.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                if c.shape == .edge { SliderRow(title: "Corners", value: $store.config.ring.corners, range: 0...1) { "\(Int($0 * 100))%" } }
                else { SliderRow(title: "Size", value: $store.config.ring.size, range: 0.3...1) { "\(Int($0 * 100))%" } }
                SliderRow(title: "Thickness", value: $store.config.ring.thickness, range: 0...1) { "\(Int($0 * 100))%" }
                SliderRow(title: "Softness", value: $store.config.ring.softness, range: 0...1) { "\(Int($0 * 100))%" }
                SliderRow(title: "Darken the rest", value: $store.config.ring.dim, range: 0...0.95) { "\(Int($0 * 100))%" }
            }
            Section {
                if NSScreen.screens.count > 1 {
                    Picker("Screen", selection: $store.config.ring.screen) { Text("Main screen").tag(""); Text("Every screen").tag("*"); ForEach(NSScreen.screens.map(\.localizedName), id: \.self) { Text($0).tag($0) } }
                }
                Toggle("Screen at full brightness while it's on", isOn: $store.config.ring.fullBrightness)
                if NSScreen.screens.contains(where: { $0.maximumPotentialExtendedDynamicRangeColorComponentValue > 1.2 }) { Toggle("Extra bright", isOn: $store.config.ring.extra) }
                Toggle("Make way for the pointer", isOn: $store.config.ring.pointer)
                Toggle("Turn on with the camera", isOn: $store.config.ring.withCamera)
                Toggle("Show me in the middle", isOn: $store.config.ring.mirror)
            } footer: { Footnote("You can click and type through the light. It's also in the launcher, the menu bar widgets and every list of actions.") }
        }
    }
    private func hex(_ k: WritableKeyPath<RingConfig, String>) -> Binding<Color> {
        Binding(get: { (Tone(hex: store.config.ring[keyPath: k]) ?? Tone(1, 1, 1)).color }, set: { store.config.ring[keyPath: k] = Tone($0).hex })
    }
}

struct RingMenu: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var ring = RingLight.shared
    var body: some View {
        Toggle("Ring light", isOn: Binding(get: { ring.on }, set: { ring.set($0) }))
        RingSwatches(config: $store.config.ring, size: 24, ink: .primary)
        Slider(value: $store.config.ring.level, in: 0.1...1) { Image(systemName: "sun.max") }
        Slider(value: $store.config.ring.thickness, in: 0...1) { Image(systemName: "rectangle.inset.filled") }
    }
}
