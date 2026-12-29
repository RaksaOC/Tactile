import AppKit
import Combine
import CoreLocation
import Metal
import MetalKit
import SwiftUI

/// Weather for one screen. Knows no windows, only flat tops things can land on.
struct SkySim {
    struct Drop { var x: Double, y: Double, vx: Double, vy: Double, size: Double, spin: Double, turn: Double, tint: Double, alpha: Double, kind: Int, life: Double } // 0 streak 1 flake 2 leaf 3 petal 4 splash 5 bead
    struct Ledge { let id: UInt32; var rect: CGRect; var pile: [Double] } // y down
    static let step = 7.0
    var size: CGSize
    private(set) var drops: [Drop] = [], ledges: [Ledge] = [], floor: [Double] = [], flash = 0.0
    private var owed = 0.0, r = SeededRandom(seed: 21), time = 0.0, bolt = 5.0
    init(size: CGSize) { self.size = size; floor = [Double](repeating: 0, count: Int(size.width / Self.step) + 1) }
    private mutating func rnd(_ a: Double, _ b: Double) -> Double { a + r.next() * (b - a) }
    /// How high things may pile up.
    static func most(_ k: SkyKind) -> Double { switch k { case .snow: return 26; case .leaves: return 16; case .petals: return 9; default: return 0 } }

    /// Windows from front to back. A pile whose window went away or moved falls down.
    mutating func stand(_ now: [(id: UInt32, rect: CGRect)], _ k: SkyKind) {
        var next: [Ledge] = []
        for w in now {
            let n = max(1, Int(w.rect.width / Self.step))
            if let o = ledges.first(where: { $0.id == w.id }) {
                if hypot(o.rect.minX - w.rect.minX, o.rect.minY - w.rect.minY) > 14 || abs(o.rect.width - w.rect.width) > 14 { shed(o, k); next.append(Ledge(id: w.id, rect: w.rect, pile: [Double](repeating: 0, count: n))) }
                else { next.append(Ledge(id: w.id, rect: w.rect, pile: o.pile)) }
            } else { next.append(Ledge(id: w.id, rect: w.rect, pile: [Double](repeating: 0, count: n))) }
        }
        for o in ledges where !next.contains(where: { $0.id == o.id }) { shed(o, k) }
        ledges = next
    }
    private mutating func shed(_ o: Ledge, _ k: SkyKind) {
        guard Self.most(k) > 0 else { return }
        for (i, h) in o.pile.enumerated() where h > 1.5 && drops.count < 2600 { drops.append(make(k, x: o.rect.minX + Double(i) * Self.step, y: o.rect.minY - h / 2, vx: rnd(-40, 40), vy: rnd(0, 60))) }
    }
    private mutating func make(_ k: SkyKind, x: Double, y: Double, vx: Double = 0, vy: Double = 0) -> Drop {
        let t = r.next()
        switch k {
        case .rain, .storm: let d = rnd(0.55, 1); return Drop(x: x, y: y, vx: k == .storm ? 190 * d : 50 * d, vy: 980 * d, size: 23 * d, spin: 0, turn: 0, tint: t, alpha: 0.62 * d, kind: 0, life: 9)
        case .snow: let d = rnd(1.4, 4.2); return Drop(x: x, y: y, vx: vx, vy: max(vy, 26 + d * 15), size: d, spin: rnd(0.5, 1.6), turn: rnd(0, 6.3), tint: t, alpha: 0.92, kind: 1, life: 60)
        case .leaves: return Drop(x: x, y: y, vx: vx, vy: max(vy, rnd(55, 95)), size: rnd(8, 13), spin: rnd(-2, 2), turn: rnd(0, 6.3), tint: t, alpha: 1, kind: 2, life: 60)
        case .petals: return Drop(x: x, y: y, vx: vx, vy: max(vy, rnd(38, 66)), size: rnd(5, 8.5), spin: rnd(-2, 2), turn: rnd(0, 6.3), tint: t, alpha: 0.95, kind: 3, life: 60)
        }
    }
    mutating func step(_ dt: Double, _ k: SkyKind, amount: Double, piles: Bool) {
        time += dt; let wide = size.width / 1500, rate: Double; switch k { case .rain: rate = 420; case .storm: rate = 700; case .snow: rate = 46; case .leaves: rate = 7; case .petals: rate = 14 }
        owed += rate * amount * 1.6 * wide * dt; while owed >= 1 { owed -= 1; if drops.count < 2600 { drops.append(make(k, x: rnd(-size.width * (k == .storm ? 0.25 : 0.04), size.width * 1.04), y: -20)) } }
        flash = max(0, flash - dt * 3.2); if k == .storm { bolt -= dt; if bolt <= 0 { flash = 1; bolt = rnd(6, 17) } }
        let wind = sin(time * 0.37) * 16 + sin(time * 0.91) * 9, most = Self.most(k); var new: [Drop] = []
        for i in drops.indices {
            var d = drops[i]; d.life -= dt; let was = d.y
            switch d.kind {
            case 0: d.x += d.vx * dt; d.y += d.vy * dt
            case 4: d.vy += 620 * dt; d.x += d.vx * dt; d.y += d.vy * dt; d.alpha = max(0, d.life * 1.6)
            case 5: d.vy = min(d.vy + 26 * dt, 90); d.y += d.vy * dt * (0.4 + 0.6 * abs(sin(d.turn + time * 2))); d.alpha = min(0.55, d.life * 0.5)
            default: let sway = sin(time * d.spin + d.turn) * (d.kind == 1 ? 12 : 34); d.turn += d.spin * dt * (d.kind == 1 ? 0 : 1.4); d.x += (d.vx + sway + wind) * dt; d.vx *= pow(0.4, dt); d.y += d.vy * dt
            }
            if d.kind != 4, d.kind != 5 {
                if let j = land(d.x, was, d.y) {
                    let top = j < 0 ? size.height : ledges[j].rect.minY
                    if d.kind == 0 {
                        if r.next() < 0.3 { for _ in 0..<2 { new.append(Drop(x: d.x, y: top - 1, vx: rnd(-60, 60), vy: rnd(-130, -50), size: rnd(1, 2), spin: 0, turn: 0, tint: d.tint, alpha: 0.5, kind: 4, life: 0.32)) } }
                        if j >= 0, r.next() < 0.012 { new.append(Drop(x: d.x, y: top + 3, vx: 0, vy: rnd(12, 40), size: rnd(2, 3.4), spin: 0, turn: rnd(0, 6), tint: d.tint, alpha: 0.5, kind: 5, life: rnd(2, 5))) } // runs down the glass
                    } else if piles { settle(j, d.x, d.kind == 1 ? d.size * 0.5 : d.size * 0.42, most) }
                    d.life = 0
                }
            } else if d.kind == 5, let l = ledges.first(where: { $0.rect.minX <= d.x && $0.rect.maxX >= d.x && $0.rect.minY <= d.y }), d.y > l.rect.maxY { d.life = 0 }
            if d.y > size.height + 30 { d.life = 0 }; drops[i] = d
        }
        drops.removeAll { $0.life <= 0 }; drops += new
        melt(k, dt)
    }
    /// The first top passed on the way from `a` to `b`; -1 is the floor.
    private func land(_ x: Double, _ a: Double, _ b: Double) -> Int? {
        for (j, l) in ledges.enumerated() where x >= l.rect.minX + 6 && x < l.rect.maxX - 6 {
            let i = min(Int((x - l.rect.minX) / Self.step), l.pile.count - 1), top = l.rect.minY - (l.pile.isEmpty ? 0 : l.pile[max(i, 0)])
            if a <= top, b >= top, top > 4, !ledges[..<j].contains(where: { $0.rect.contains(CGPoint(x: x, y: l.rect.minY)) }) { return j }
        }
        let i = min(max(Int(x / Self.step), 0), floor.count - 1); return b >= size.height - floor[i] ? -1 : nil
    }
    private mutating func settle(_ j: Int, _ x: Double, _ h: Double, _ most: Double) {
        func add(_ p: inout [Double], _ i: Int) {
            guard p.indices.contains(i) else { return }; var i = i
            for _ in 0..<4 { let l = i > 0 ? p[i - 1] : 0, q = i + 1 < p.count ? p[i + 1] : 0; if p[i] - l > 3, i > 0, l <= q { i -= 1 } else if p[i] - q > 3, i + 1 < p.count { i += 1 } else { break } } // rolls downhill
            let edge = Double(min(i, p.count - 1 - i)) * 2.2 + 2; p[i] = min(p[i] + h, min(most, edge))
        }
        if j < 0 { add(&floor, Int(x / Self.step)) } else { add(&ledges[j].pile, Int((x - ledges[j].rect.minX) / Self.step)) }
    }
    private mutating func melt(_ k: SkyKind, _ dt: Double) {
        let v = Self.most(k) == 0 ? 6 * dt : 0.012 * dt
        for i in floor.indices { floor[i] = max(0, floor[i] - v) }; for j in ledges.indices { for i in ledges[j].pile.indices { ledges[j].pile[i] = max(0, ledges[j].pile[i] - v) } }
    }
    /// Two rows for each thing to draw: where and how big; turn, light, tint, what.
    func rows(_ k: SkyKind) -> [SIMD4<Float>] {
        var o: [SIMD4<Float>] = []; o.reserveCapacity(drops.count * 2 + 900)
        if flash > 0.02 { o.append(SIMD4(Float(size.width / 2), Float(size.height / 2), Float(size.width / 2), Float(size.height / 2))); o.append(SIMD4(0, Float(flash * 0.22), 0, 7)) }
        func pile(_ p: [Double], _ x: Double, _ y: Double) { for (i, h) in p.enumerated() where h > 0.5 { let a = i > 0 ? p[i - 1] : 0, b = i + 1 < p.count ? p[i + 1] : 0, s = (a + 2 * h + b) / 4; o.append(SIMD4(Float(x + (Double(i) + 0.5) * Self.step), Float(y - s / 2), Float(Self.step / 2 + 2.2), Float(s / 2 + 1.5))); o.append(SIMD4(0, 1, Float((Double(i) * 0.37).truncatingRemainder(dividingBy: 1)), k == .snow ? 6 : k == .leaves ? 8 : 9)) } }
        pile(floor, 0, size.height); for (j, l) in ledges.enumerated() { if !ledges[..<j].contains(where: { $0.rect.intersects(CGRect(x: l.rect.minX, y: l.rect.minY - 4, width: l.rect.width, height: 4)) }) { pile(l.pile, l.rect.minX, l.rect.minY) } }
        for d in drops {
            let a = d.kind == 0 ? atan2(-d.vx, d.vy) : d.turn, w = d.kind == 0 ? 1.5 : d.kind == 2 ? d.size * 0.62 : d.kind == 3 ? d.size * 0.75 : d.size
            o.append(SIMD4(Float(d.x), Float(d.y), Float(w), Float(d.size))); o.append(SIMD4(Float(a), Float(d.alpha), Float(d.tint), Float(d.kind)))
        }
        return o
    }
}

final class SkyPainter {
    static let shared = SkyPainter()
    let device = MTLCreateSystemDefaultDevice(); private(set) var queue: MTLCommandQueue?, pipeline: MTLRenderPipelineState?, problem: String?
    private static let source = """
    #include <metal_stdlib>
    using namespace metal;
    struct V { float4 at [[position]]; float2 p; float a, tint; int kind; };
    vertex V drop(uint v [[vertex_id]], uint i [[instance_id]], const device float4 *u [[buffer(0)]], constant float2 &size [[buffer(1)]]) {
        float2 c = float2(v & 1 ? 1 : -1, v & 2 ? 1 : -1); float4 a = u[i * 2], b = u[i * 2 + 1]; float2 q = c * a.zw; float s = sin(b.x), k = cos(b.x);
        q = float2(q.x * k - q.y * s, q.x * s + q.y * k) + a.xy; V o; o.at = float4(q.x / size.x * 2 - 1, 1 - q.y / size.y * 2, 0, 1); o.p = c; o.a = b.y; o.tint = b.z; o.kind = int(b.w); return o;
    }
    fragment float4 paint(V v [[stage_in]]) {
        float r = length(v.p), e = 0; float3 c = 1;
        if (v.kind == 0) { e = (1 - abs(v.p.x)) * smoothstep(-1.0, 0.7, v.p.y) * smoothstep(1.0, 0.85, v.p.y); c = float3(0.7, 0.84, 1); }
        else if (v.kind == 1 || v.kind == 4) { e = smoothstep(1.0, 0.35, r); c = v.kind == 1 ? float3(1) : float3(0.8, 0.9, 1); }
        else if (v.kind == 5) { e = smoothstep(1.0, 0.7, r); c = mix(float3(0.55, 0.68, 0.85), float3(1), smoothstep(0.7, 0.0, length(v.p - float2(-0.3, -0.35)))); }
        else if (v.kind == 2) { float w = 1 - v.p.y * v.p.y; e = smoothstep(w, w - 0.22, abs(v.p.x)); c = mix(float3(0.86, 0.25, 0.08), float3(0.98, 0.7, 0.16), v.tint); c *= 0.82 + 0.18 * step(0.07, abs(v.p.x)) + 0.1 * v.p.x; }
        else if (v.kind == 3) { float w = sqrt(max(0.0, 1 - v.p.y * v.p.y)) * (0.72 + 0.28 * v.p.y); e = smoothstep(w, w - 0.25, abs(v.p.x)) * smoothstep(1.0, 0.86, v.p.y + 0.3 * (1 - abs(v.p.x) * 4) * step(abs(v.p.x), 0.25)); c = mix(float3(1, 0.72, 0.82), float3(1, 0.9, 0.94), v.tint + 0.3 * v.p.y); }
        else if (v.kind == 7) { e = 1; c = float3(0.9, 0.93, 1); }
        else { e = smoothstep(1.0, 0.8, abs(v.p.x)) * smoothstep(-1.0, -0.55, v.p.y); if (v.kind == 6) c = mix(float3(1), float3(0.8, 0.88, 0.97), smoothstep(-0.6, 1.0, v.p.y)); else if (v.kind == 8) c = mix(float3(0.78, 0.24, 0.08), float3(0.96, 0.62, 0.15), fract(v.tint * 5.3)); else c = mix(float3(0.98, 0.68, 0.79), float3(1, 0.88, 0.92), fract(v.tint * 4.1)); }
        float a = saturate(e) * v.a; return float4(c * a, a);
    }
    """
    private init() {
        guard let device else { return }; queue = device.makeCommandQueue()
        do { let l = try device.makeLibrary(source: Self.source, options: nil), d = MTLRenderPipelineDescriptor(); d.vertexFunction = l.makeFunction(name: "drop"); d.fragmentFunction = l.makeFunction(name: "paint"); let c = d.colorAttachments[0]!; c.pixelFormat = .bgra8Unorm; c.isBlendingEnabled = true; c.sourceRGBBlendFactor = .one; c.sourceAlphaBlendFactor = .one; c.destinationRGBBlendFactor = .oneMinusSourceAlpha; c.destinationAlphaBlendFactor = .oneMinusSourceAlpha; pipeline = try device.makeRenderPipelineState(descriptor: d) } catch { problem = "\(error)" }
    }
    func draw(_ rows: [SIMD4<Float>], _ size: CGSize, _ pass: MTLRenderPassDescriptor, _ b: MTLCommandBuffer) {
        guard let pipeline, let e = b.makeRenderCommandEncoder(descriptor: pass) else { return }
        if !rows.isEmpty, let m = device?.makeBuffer(bytes: rows, length: rows.count * 16) { var s = SIMD2(Float(size.width), Float(size.height)); e.setRenderPipelineState(pipeline); e.setVertexBuffer(m, offset: 0, index: 0); e.setVertexBytes(&s, length: 8, index: 1); e.drawPrimitives(type: .triangleStrip, vertexStart: 0, vertexCount: 4, instanceCount: rows.count / 2) }
        e.endEncoding()
    }
    func still(_ sim: SkySim, _ k: SkyKind, scale: Double = 2) -> CGImage? {
        guard let device, let q = queue else { return nil }; let w = Int(sim.size.width * scale), h = Int(sim.size.height * scale)
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: w, height: h, mipmapped: false); d.usage = .renderTarget; d.storageMode = .shared
        guard let t = device.makeTexture(descriptor: d), let b = q.makeCommandBuffer() else { return nil }; let p = MTLRenderPassDescriptor(); p.colorAttachments[0].texture = t; p.colorAttachments[0].loadAction = .clear; p.colorAttachments[0].clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); p.colorAttachments[0].storeAction = .store
        draw(sim.rows(k), sim.size, p, b); b.commit(); b.waitUntilCompleted(); var px = [UInt8](repeating: 0, count: w * h * 4); t.getBytes(&px, bytesPerRow: w * 4, from: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0)
        return CGDataProvider(data: Data(px) as CFData).flatMap { CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue), provider: $0, decode: nil, shouldInterpolate: true, intent: .defaultIntent) }
    }
}
final class SkyView: MTKView, MTKViewDelegate {
    var sim: SkySim; private var last = 0.0, looked = 0.0; let place: CGRect // the screen in AX coordinates
    init(frame: CGRect, place: CGRect) { sim = SkySim(size: frame.size); self.place = place; super.init(frame: frame, device: SkyPainter.shared.device); colorPixelFormat = .bgra8Unorm; clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); layer?.isOpaque = false; preferredFramesPerSecond = 40; delegate = self }
    required init(coder: NSCoder) { fatalError() }
    override var isOpaque: Bool { false }
    override func hitTest(_ point: NSPoint) -> NSView? { nil }
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {}
    func draw(in view: MTKView) {
        let c = Sky.shared.now, t = CACurrentMediaTime(), dt = min(last == 0 ? 0.02 : t - last, 0.06); last = t
        if t - looked > 0.2 { looked = t; sim.stand(Sky.shared.tops(place), c.kind) }
        sim.step(dt, c.kind, amount: c.amount, piles: c.piles)
        guard let p = currentRenderPassDescriptor, let d = currentDrawable, let b = SkyPainter.shared.queue?.makeCommandBuffer() else { return }
        SkyPainter.shared.draw(sim.rows(c.kind), sim.size, p, b); b.present(d); b.commit()
    }
}
final class Sky: NSObject, ObservableObject, CLLocationManagerDelegate {
    static let shared = Sky()
    private(set) var now = (kind: SkyKind.rain, amount: 0.5, piles: true)
    @Published private(set) var outside: String?
    private var panels: [NSPanel] = [], bag = Set<AnyCancellable>(), manager: CLLocationManager?, timer: Timer?, real: (kind: SkyKind, amount: Double)?, seen = (list: [(id: UInt32, rect: CGRect)](), at: -10.0)

    func start() {
        ConfigStore.shared.$config.map(\.fun).map { [$0.weather ? "1" : "0", $0.sky.rawValue, "\($0.skyAmount)", "\($0.skyPiles)", "\($0.skyReal)"] }.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &bag)
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in guard let self, !self.panels.isEmpty else { return }; self.close(); self.apply() }
        for (n, on) in [(NSWorkspace.screensDidSleepNotification, false), (NSWorkspace.screensDidWakeNotification, true)] { NSWorkspace.shared.notificationCenter.addObserver(forName: n, object: nil, queue: .main) { [weak self] _ in self?.panels.forEach { ($0.contentView as? MTKView)?.isPaused = !on } } }
    }
    private func apply() {
        let f = ConfigStore.shared.config.fun; guard !ConfigStore.pretend else { return }
        timer?.invalidate(); timer = nil
        if f.weather, f.skyReal { ask(); timer = Timer.scheduledTimer(withTimeInterval: 1200, repeats: true) { [weak self] _ in self?.ask() } } else { real = nil; outside = nil }
        now = f.skyReal ? (real?.kind ?? f.sky, real?.amount ?? 0, f.skyPiles) : (f.sky, f.skyAmount, f.skyPiles)
        f.weather && now.amount > 0 ? open() : close()
    }
    private func open() {
        guard panels.isEmpty else { return }
        panels = NSScreen.screens.map { s in let p = makeOverlayPanel(frame: s.frame, level: .floating); p.contentView = SkyView(frame: CGRect(origin: .zero, size: s.frame.size), place: AXWindow.toAX(s.frame)); p.orderFrontRegardless(); return p }
    }
    private func close() { panels.forEach { ($0.contentView as? MTKView)?.isPaused = true; $0.orderOut(nil) }; panels = [] }
    /// The windows of one screen, front to back, measured from its corner.
    func tops(_ place: CGRect) -> [(id: UInt32, rect: CGRect)] {
        let t = CACurrentMediaTime()
        if t - seen.at > 0.15 { seen = ((CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []).compactMap { w in guard (w[kCGWindowLayer as String] as? Int) == 0, (w[kCGWindowAlpha as String] as? Double ?? 1) > 0.5, let i = w[kCGWindowNumber as String] as? UInt32, let b = w[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b), r.width > 140, r.height > 60 else { return nil }; return (i, r) }, t) }
        return seen.list.filter { $0.rect.intersects(place) }.prefix(24).map { ($0.id, $0.rect.offsetBy(dx: -place.minX, dy: -place.minY)) }
    }

    // MARK: Real weather

    /// WMO weather codes, as open-meteo gives them.
    static func read(_ code: Int) -> (SkyKind, Double)? {
        switch code { case 51, 53, 55, 56, 57: return (.rain, 0.2); case 61, 66, 80: return (.rain, 0.4); case 63, 81: return (.rain, 0.65); case 65, 67, 82: return (.rain, 1); case 71, 77, 85: return (.snow, 0.35); case 73: return (.snow, 0.65); case 75, 86: return (.snow, 1); case 95, 96, 99: return (.storm, 0.9); default: return nil }
    }
    private func ask() { let m = manager ?? CLLocationManager(); manager = m; m.delegate = self; m.desiredAccuracy = kCLLocationAccuracyThreeKilometers; if m.authorizationStatus == .notDetermined { m.requestWhenInUseAuthorization() } else { m.requestLocation() } }
    func locationManagerDidChangeAuthorization(_ m: CLLocationManager) { if m.authorizationStatus == .authorizedAlways || m.authorizationStatus == .authorized { m.requestLocation() } else if m.authorizationStatus != .notDetermined { outside = "Allow Location for Tactile" } }
    func locationManager(_ m: CLLocationManager, didFailWithError error: Error) { if real == nil { outside = "Can't tell where you are" } }
    func locationManager(_ m: CLLocationManager, didUpdateLocations l: [CLLocation]) {
        guard let c = l.last?.coordinate else { return }
        // about ten kilometres are enough to know if it rains
        guard let u = URL(string: String(format: "https://api.open-meteo.com/v1/forecast?latitude=%.1f&longitude=%.1f&current=weather_code", c.latitude, c.longitude)) else { return }
        URLSession.shared.dataTask(with: u) { d, _, _ in
            struct A: Decodable { struct C: Decodable { let weather_code: Int }; let current: C }
            guard let d, let a = try? JSONDecoder().decode(A.self, from: d) else { return }; let k = Self.read(a.current.weather_code)
            DispatchQueue.main.async { self.real = k.map { ($0.0, $0.1) } ?? (.rain, 0); self.outside = k.map { $0.0.label } ?? "Dry outside"; let f = ConfigStore.shared.config.fun; guard f.weather, f.skyReal else { return }; self.now = (self.real!.kind, self.real!.amount, f.skyPiles); self.now.amount > 0 ? self.open() : self.close() }
        }.resume()
    }
}
struct SkyPreview: View {
    let kind: SkyKind, amount: Double, piles: Bool
    @State private var sim = SkySim(size: CGSize(width: 520, height: 190))
    var body: some View {
        let s: SkySim = { var s = SkySim(size: CGSize(width: 520, height: 190)); s.stand([(1, CGRect(x: 70, y: 84, width: 170, height: 130)), (2, CGRect(x: 290, y: 60, width: 180, height: 150))], kind); for _ in 0..<(SkySim.most(kind) > 0 ? 1500 : 240) { s.step(1 / 30, kind, amount: max(amount, 0.1) * (SkySim.most(kind) > 0 ? 3 : 1.2), piles: piles) }; return s }()
        ZStack(alignment: .topLeading) {
            ForEach([CGRect(x: 70, y: 84, width: 170, height: 130), CGRect(x: 290, y: 60, width: 180, height: 150)], id: \.minX) { r in RoundedRectangle(cornerRadius: 9).fill(.white.opacity(0.17)).overlay(alignment: .topLeading) { HStack(spacing: 5) { ForEach([Color.red, .yellow, .green], id: \.self) { Circle().fill($0.opacity(0.8)).frame(width: 7) } }.padding(8) }.frame(width: r.width, height: r.height).offset(x: r.minX, y: r.minY) }
            if let i = SkyPainter.shared.still(s, kind) { Image(decorative: i, scale: 2) }
        }
        .frame(width: 520, height: 190).clipped()
    }
}
struct WeatherPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var sky = Sky.shared
    var body: some View {
        let f = store.config.fun
        PageForm(heroHeight: 190) { SkyPreview(kind: f.sky, amount: f.skyAmount, piles: f.skyPiles).frame(maxWidth: .infinity) } content: {
            Section {
                Toggle("Weather on my desktop", isOn: $store.config.fun.weather)
                PickGrid(items: SkyKind.allCases, pick: $store.config.fun.sky, title: \.label, symbol: \.symbol, key: \.fun.sky).disabled(f.skyReal)
                SliderRow(title: "How much", value: $store.config.fun.skyAmount, range: 0.1...1) { "\(Int($0 * 100))%" }.disabled(f.skyReal)
                Toggle("Let it pile up on windows", isOn: $store.config.fun.skyPiles)
            }
            Section { Toggle("The same as outside", isOn: $store.config.fun.skyReal); if let o = sky.outside { LabeledContent("Now", value: o) } } footer: { Footnote("Sends your rough place to a weather service.") }
        }
    }
}
