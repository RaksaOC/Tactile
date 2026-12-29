import AVFoundation
import AppKit
import Combine
import MetalKit
import SwiftUI
import UniformTypeIdentifiers

// MARK: - Settings

enum WallColours: String, Codable, CaseIterable, Identifiable { case look, own, night; var id: String { rawValue }
    var label: String { switch self { case .look: return "Tactile's look"; case .own: return "My own"; case .night: return "Muted" } } }
enum WallDetail: String, Codable, CaseIterable, Identifiable { case light, normal, fine; var id: String { rawValue }
    var label: String { rawValue.capitalized }
    /// Pixels drawn for every point of the screen.
    var scale: Double { self == .light ? 0.6 : self == .normal ? 1 : 2 } }

struct WallpaperConfig: Codable, Equatable {
    var enabled = false
    var scene = WallScene.dawn
    /// Screens that show something else, by the name macOS gives them.
    var screens: [String: WallScene] = [:]
    var follow = true
    var clicks = true
    var speed = 1.0
    var dim = 0.0
    var colours = WallColours.look
    var colour = "#2B62F5"
    var detail = WallDetail.normal
    var fps = 30.0
    var pauseOnBattery = false
    /// Minutes; 0 keeps one.
    var shuffle = 0.0
    var picture = ""
    var video = ""
    /// The screen saver: whether, after how many minutes, what, and with the time.
    var saver = false
    var saverAfter = 5.0
    var saverScene = WallScene.desk
    var saverClock = true

    func scene(on screen: String) -> WallScene { screens[screen] ?? scene }
    var palette: Palette {
        switch colours {
        case .look: return LookBook.shared.palette
        case .own: return Palette(Tone(hex: colour) ?? Tone(0.17, 0.38, 0.96))
        case .night: let t = LookBook.shared.palette.tone.hsv; return Palette(Tone(h: t.h, s: t.s * 0.55, v: t.v * 0.62))
        }
    }
}

// MARK: - Drawing

/// Turns a scene and what the pointer did into pixels. One is shared, since every view uses the same shaders.
final class WallPainter {
    static let shared = WallPainter()
    let device: MTLDevice?
    let queue: MTLCommandQueue?
    private(set) var pipeline: MTLRenderPipelineState?
    private(set) var problem: String?
    /// Seconds the chip spent on the last still.
    private(set) var cost = 0.0
    private var pictures: [String: (texture: MTLTexture, aspect: Float)] = [:]

    private init() {
        device = MTLCreateSystemDefaultDevice(); queue = device?.makeCommandQueue()
        guard let device else { problem = "No graphics chip found"; return }
        do {
            let lib = try device.makeLibrary(source: WallScene.library, options: nil), d = MTLRenderPipelineDescriptor()
            d.vertexFunction = lib.makeFunction(name: "full"); d.fragmentFunction = lib.makeFunction(name: "paint")
            d.colorAttachments[0].pixelFormat = .bgra8Unorm
            pipeline = try device.makeRenderPipelineState(descriptor: d)
        } catch { problem = "\(error)"; NSLog("Tactile: wallpaper: \(error)") }
    }

    /// The picture for "Your picture": the chosen one, or what is on the desktop anyway.
    func picture(_ path: String) -> (texture: MTLTexture, aspect: Float)? {
        let file = path.isEmpty ? NSScreen.main.flatMap { NSWorkspace.shared.desktopImageURL(for: $0)?.path } ?? "" : path
        if let p = pictures[file] { return p }
        guard let device, !file.isEmpty, let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: file) as CFURL, nil),
              let img = CGImageSourceCreateThumbnailAtIndex(src, 0, [kCGImageSourceCreateThumbnailFromImageAlways: true, kCGImageSourceCreateThumbnailWithTransform: true, kCGImageSourceThumbnailMaxPixelSize: 3840] as CFDictionary),
              let t = try? MTKTextureLoader(device: device).newTexture(cgImage: img, options: [.SRGB: false, .generateMipmaps: true]) else { return nil }
        pictures = [file: (t, Float(img.width) / Float(max(img.height, 1)))]
        return pictures[file]
    }

    func draw(_ scene: WallScene, _ rows: [SIMD4<Float>], picture: MTLTexture?, into pass: MTLRenderPassDescriptor, _ buffer: MTLCommandBuffer) {
        guard let pipeline, let e = buffer.makeRenderCommandEncoder(descriptor: pass) else { return }
        var which = Int32(WallScene.allCases.firstIndex(of: scene) ?? 0)
        e.setRenderPipelineState(pipeline)
        rows.withUnsafeBytes { e.setFragmentBytes($0.baseAddress!, length: $0.count, index: 0) }
        e.setFragmentBytes(&which, length: 4, index: 1)
        e.setFragmentTexture(scene == .picture ? picture : nil, index: 0)
        e.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
        e.endEncoding()
    }

    /// One still frame, for the gallery and the tests.
    func still(_ scene: WallScene, _ w: Int, _ h: Int, palette: Palette, time: Float = 21, touch: WallTouch? = nil, picture path: String = "") -> CGImage? {
        guard let device, let queue, pipeline != nil, scene.isDrawn else { return nil }
        let d = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: w, height: h, mipmapped: false); d.usage = [.renderTarget]; d.storageMode = .shared
        guard let t = device.makeTexture(descriptor: d), let b = queue.makeCommandBuffer() else { return nil }
        let pass = MTLRenderPassDescriptor(); pass.colorAttachments[0].texture = t; pass.colorAttachments[0].loadAction = .clear; pass.colorAttachments[0].storeAction = .store
        let pic = scene == .picture ? picture(path) : nil
        draw(scene, (touch ?? WallTouch()).rows(size: SIMD2(Float(w), Float(h)), time: time, palette: palette, follow: 1, load: 0.4, dim: 0, aspect: pic?.aspect ?? 1), picture: pic?.texture, into: pass, b)
        b.commit(); b.waitUntilCompleted()
        guard b.status == .completed else { return nil }
        cost = b.gpuEndTime - b.gpuStartTime
        var px = [UInt8](repeating: 0, count: w * h * 4)
        t.getBytes(&px, bytesPerRow: w * 4, from: MTLRegionMake2D(0, 0, w, h), mipmapLevel: 0)
        guard let p = CGDataProvider(data: Data(px) as CFData) else { return nil }
        return CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGBitmapInfo(rawValue: CGBitmapInfo.byteOrder32Little.rawValue | CGImageAlphaInfo.noneSkipFirst.rawValue), provider: p, decode: nil, shouldInterpolate: true, intent: .defaultIntent)
    }
}

/// What the pointer did lately. Places are in parts of the height, from the bottom left.
struct WallTouch {
    var at = SIMD2<Float>(0.8, 0.5), speed = SIMD2<Float>(0, 0)
    /// Fades in when the pointer moves and out when it rests elsewhere.
    var awake: Float = 0
    private(set) var clicks: [(at: SIMD2<Float>, t: Double, seed: Float)] = []
    private(set) var trail: [(at: SIMD2<Float>, t: Double)] = []
    private var lastSeen = -100.0, started = false

    mutating func click(_ p: SIMD2<Float>, now: Double) { clicks.append((p, now, Float.random(in: 0..<1))); if clicks.count > WallScene.clicks { clicks.removeFirst() } }

    /// `target` is nil when the pointer is on another screen or following is off.
    mutating func step(_ target: SIMD2<Float>?, dt: Float, now: Double) {
        if let g = target {
            if !started { at = g; started = true }
            let k = 1 - exp(-dt * 9), old = at
            at += (g - at) * k; speed = (at - old) / max(dt, 0.001)
            if simd_length(g - old) > 0.004 { lastSeen = now }
            if trail.last.map({ simd_length($0.at - at) > 0.018 || now - $0.t > 0.5 }) ?? true, simd_length(speed) > 0.05 { trail.append((at, now)); if trail.count > WallScene.trail { trail.removeFirst() } }
        }
        let want: Float = target != nil && now - lastSeen < 12 ? 1 : 0
        awake += (want - awake) * (1 - exp(-dt * (want > awake ? 5 : 1.2)))
    }

    func rows(size: SIMD2<Float>, time: Float, palette p: Palette, follow: Float, load: Float, dim: Float, aspect: Float, now: Double = CACurrentMediaTime()) -> [SIMD4<Float>] {
        func c(_ c: Color) -> SIMD4<Float> { let t = Tone(c); return SIMD4(Float(t.r), Float(t.g), Float(t.b), 1) }
        let day = Calendar.current.dateComponents([.hour, .minute, .second], from: Date()), hour = Float(day.hour ?? 12) + Float(day.minute ?? 0) / 60 + Float(day.second ?? 0) / 3600
        var r = [SIMD4<Float>(size.x, size.y, time, 1), SIMD4(at.x, at.y, speed.x, speed.y), SIMD4(follow, load, hour, dim), SIMD4(awake, aspect, 0, 0), c(p.main), c(p.second), c(p.third), c(p.pale), c(p.deep), c(p.ink)]
        for i in 0..<WallScene.clicks { r.append(i < clicks.count ? SIMD4(clicks[i].at.x, clicks[i].at.y, Float(now - clicks[i].t), clicks[i].seed) : SIMD4(0, 0, -1, 0)) }
        for i in 0..<WallScene.trail { r.append(i < trail.count ? SIMD4(trail[i].at.x, trail[i].at.y, Float(now - trail[i].t), 0) : SIMD4(0, 0, -1, 0)) }
        return r
    }
}

/// A view that shows one scene. On the desktop it follows the real pointer; in Tactile's window it does too, inside the view.
final class WallView: MTKView, MTKViewDelegate {
    var scene = WallScene.dawn { didSet { if scene != oldValue { picture = nil } } }
    var config = WallpaperConfig() { didSet { if config.picture != oldValue.picture { picture = nil }; colours = config.palette; tune() } }
    private(set) var frames = 0
    private var colours = Palette(Tone(hex: "#FF5A1F")!)
    private var touch = WallTouch(), clock: Float = 21, last = 0.0
    private var picture: (texture: MTLTexture, aspect: Float)?

    init(frame: CGRect) {
        super.init(frame: frame, device: WallPainter.shared.device)
        colorPixelFormat = .bgra8Unorm; framebufferOnly = true; autoResizeDrawable = false; delegate = self
        layer?.isOpaque = true; (layer as? CAMetalLayer)?.colorspace = CGColorSpace(name: CGColorSpace.sRGB)
        tune()
    }
    required init(coder: NSCoder) { fatalError() }

    private func tune() {
        preferredFramesPerSecond = Int(config.fps)
        let k = min(config.detail.scale, Double(window?.backingScaleFactor ?? 2)), want = CGSize(width: max((bounds.width * k).rounded(), 1), height: max((bounds.height * k).rounded(), 1))
        if drawableSize != want { drawableSize = want }
    }
    override func setFrameSize(_ s: NSSize) { super.setFrameSize(s); tune() }
    override func viewDidMoveToWindow() { super.viewDidMoveToWindow(); tune() }

    /// Where a point of the screen is in the scene.
    private func place(_ p: NSPoint) -> SIMD2<Float>? {
        guard let window, bounds.height > 0 else { return nil }
        let v = convert(window.convertPoint(fromScreen: p), from: nil)
        guard bounds.contains(v) else { return nil }
        return SIMD2(Float(v.x / bounds.height), Float((isFlipped ? bounds.height - v.y : v.y) / bounds.height))
    }
    func click(at p: NSPoint) { if config.clicks, let q = place(p) { touch.click(q, now: CACurrentMediaTime()) } }
    override func mouseDown(with e: NSEvent) { click(at: NSEvent.mouseLocation) } // only in Tactile's window; the desktop one lets clicks through

    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {}
    func draw(in view: MTKView) {
        let now = CACurrentMediaTime(), dt = last == 0 ? 1.0 / 60 : min(now - last, 0.1)
        last = now; clock += Float(dt * config.speed); if clock > 9000 { clock -= 9000 }
        touch.step(config.follow ? place(NSEvent.mouseLocation) : nil, dt: Float(dt), now: now)
        if scene == .picture, picture == nil { picture = WallPainter.shared.picture(config.picture) }
        guard let pass = currentRenderPassDescriptor, let d = currentDrawable, let b = WallPainter.shared.queue?.makeCommandBuffer() else { return }
        WallPainter.shared.draw(scene, touch.rows(size: SIMD2(Float(drawableSize.width), Float(drawableSize.height)), time: clock, palette: colours, follow: config.follow ? 1 : 0, load: Float(StatsSampler.shared.cpu), dim: Float(config.dim), aspect: picture?.aspect ?? 1, now: now), picture: picture?.texture, into: pass, b)
        b.present(d); b.commit(); frames += 1
    }
}

/// A film on a loop.
final class FilmView: NSView {
    private let player = AVQueuePlayer()
    private var looper: AVPlayerLooper?
    private let film = AVPlayerLayer()
    private let shade = CALayer()
    private var path = ""
    override init(frame: NSRect) {
        super.init(frame: frame)
        wantsLayer = true; layer?.backgroundColor = .black
        film.player = player; film.videoGravity = .resizeAspectFill; layer?.addSublayer(film)
        shade.backgroundColor = .black; shade.opacity = 0; layer?.addSublayer(shade)
        player.isMuted = true; player.preventsDisplaySleepDuringVideoPlayback = false
    }
    required init?(coder: NSCoder) { fatalError() }
    override func layout() { super.layout(); CATransaction.begin(); CATransaction.setDisableActions(true); film.frame = bounds; shade.frame = bounds; CATransaction.commit() }
    func show(_ c: WallpaperConfig, playing: Bool) {
        if c.video != path {
            path = c.video; looper = nil; player.removeAllItems()
            if !path.isEmpty { looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: URL(fileURLWithPath: path))) }
        }
        shade.opacity = Float(c.dim)
        if playing { player.rate = Float(min(max(c.speed, 0.25), 2)) } else { player.pause() }
    }
}

// MARK: - The desktop

/// Keeps a window under the desktop icons of every screen, and stops drawing when nobody can see it.
final class WallpaperController: ObservableObject {
    static let shared = WallpaperController()

    private final class Desk { let window: NSWindow; var art: NSView?; init(_ w: NSWindow) { window = w } }
    private var desks: [String: Desk] = [:]
    private var cancellables = Set<AnyCancellable>()
    private var observers: [NSObjectProtocol] = []
    private var monitor: Any?
    private var asleep = false, sampling = false
    private var shuffle: Timer?
    private var config: WallpaperConfig { ConfigStore.shared.config.wallpaper }
    @Published private(set) var paused: String?

    static func name(_ s: NSScreen) -> String { ConfigStore.pretend ? "Display \((NSScreen.screens.firstIndex(of: s) ?? 0) + 1)" : s.localizedName }
    static var level: NSWindow.Level { NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)) + 1) }

    func start() {
        ConfigStore.shared.$config.map(\.wallpaper).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &cancellables)
        ConfigStore.shared.$config.map(\.look).removeDuplicates().dropFirst().debounce(for: 0.1, scheduler: RunLoop.main).sink { [weak self] _ in self?.apply() }.store(in: &cancellables)
        PortMonitor.shared.$battery.map(\.external).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &cancellables)
        let c = NotificationCenter.default, w = NSWorkspace.shared.notificationCenter
        func on(_ c: NotificationCenter, _ n: Notification.Name, _ f: @escaping () -> Void) { observers.append(c.addObserver(forName: n, object: nil, queue: .main) { _ in f() }) }
        on(c, NSApplication.didChangeScreenParametersNotification) { [weak self] in self?.apply() }
        on(c, .NSProcessInfoPowerStateDidChange) { [weak self] in DispatchQueue.main.async { self?.apply() } }
        on(c, NSWindow.didChangeOcclusionStateNotification) { [weak self] in self?.breathe() }
        on(w, NSWorkspace.screensDidSleepNotification) { [weak self] in self?.asleep = true; self?.breathe() }
        on(w, NSWorkspace.screensDidWakeNotification) { [weak self] in self?.asleep = false; self?.breathe() }
    }

    private func apply() {
        let c = config
        guard c.enabled, !ConfigStore.pretend else { close(); return }
        let screens = Dictionary(NSScreen.screens.map { (Self.name($0), $0) }, uniquingKeysWith: { a, _ in a })
        for (k, d) in desks where screens[k] == nil { d.window.orderOut(nil); desks[k] = nil }
        for (k, s) in screens {
            let d = desks[k] ?? { let d = Desk(Self.window(s)); desks[k] = d; return d }()
            if d.window.frame != s.frame { d.window.setFrame(s.frame, display: true) }
            show(c.scene(on: k), on: d, c)
            d.window.orderFront(nil)
        }
        listen(c.clicks)
        let wants = screens.keys.contains { c.scene(on: $0) == .pulse }
        if wants != sampling { sampling = wants; if wants { StatsSampler.shared.retain() } else { StatsSampler.shared.release() } }
        shuffle?.invalidate(); shuffle = nil
        if c.shuffle >= 1 { shuffle = Timer.scheduledTimer(withTimeInterval: c.shuffle * 60, repeats: true) { [weak self] _ in self?.next() } }
        breathe()
    }

    private func show(_ scene: WallScene, on d: Desk, _ c: WallpaperConfig) {
        let v = WallArt.view(scene, again: d.art, d.window.contentLayoutRect); place(v, d); WallArt.feed(v, scene, c, playing: true)
    }
    private func place(_ v: NSView, _ d: Desk) { guard d.art !== v else { return }; WallArt.stop(d.art); d.art = v; v.autoresizingMask = [.width, .height]; d.window.contentView = v }

    static func window(_ s: NSScreen) -> NSWindow {
        let w = NSWindow(contentRect: s.frame, styleMask: .borderless, backing: .buffered, defer: false)
        w.level = level
        w.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
        w.ignoresMouseEvents = true // icons and the desktop work as ever
        w.isReleasedWhenClosed = false; w.hasShadow = false; w.isOpaque = true; w.backgroundColor = .black
        w.isExcludedFromWindowsMenu = true; w.animationBehavior = .none
        w.setFrame(s.frame, display: false)
        return w
    }

    /// Why nothing moves, if so. Knows no hardware.
    static func reason(asleep: Bool, lowPower: Bool, battery: Bool, _ c: WallpaperConfig) -> String? {
        asleep ? "The screen is off" : lowPower ? "Low Power Mode is on" : battery && c.pauseOnBattery ? "On battery" : nil
    }
    private func breathe() {
        guard !desks.isEmpty else { return }
        let why = Self.reason(asleep: asleep, lowPower: ProcessInfo.processInfo.isLowPowerModeEnabled, battery: !PortMonitor.shared.battery.external, config)
        if paused != why { paused = why }
        for d in desks.values {
            let go = why == nil && d.window.occlusionState.contains(.visible)
            if let v = d.art as? WallView, v.isPaused == go { v.isPaused = !go }
            (d.art as? FilmView)?.show(config, playing: go); (d.art as? DeskView)?.show(config, playing: go)
        }
    }

    private func listen(_ on: Bool) {
        if !on { if let m = monitor { NSEvent.removeMonitor(m) }; monitor = nil; return }
        guard monitor == nil else { return }
        monitor = NSEvent.addGlobalMonitorForEvents(matching: .leftMouseDown) { [weak self] _ in
            let p = NSEvent.mouseLocation
            guard let self, Self.onDesktop(p) else { return }
            for d in self.desks.values where d.window.frame.contains(p) { (d.art as? WallView)?.click(at: p); (d.art as? DeskView)?.click() }
        }
    }

    /// Whether nothing but the desktop is under this point.
    static func onDesktop(_ p: NSPoint) -> Bool {
        let top = NSScreen.screens.first?.frame.maxY ?? 0, q = CGPoint(x: p.x, y: top - p.y)
        let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
        return clear(q, list, own: getpid())
    }
    static func clear(_ q: CGPoint, _ list: [[String: Any]], own: Int32) -> Bool {
        !list.contains { w in
            guard let b = w[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b), r.contains(q) else { return false }
            let layer = w[kCGWindowLayer as String] as? Int ?? 0, who = w[kCGWindowOwnerName as String] as? String ?? ""
            if layer < 0 || (w[kCGWindowAlpha as String] as? Double ?? 1) < 0.02 { return false }
            // these put clear sheets over the whole screen
            if ["Dock", "Window Server", "Notification Center", "Notification Centre", "Control Center", "Control Centre"].contains(who), r.width > 500, r.height > 300 { return false }
            return !((w[kCGWindowOwnerPID as String] as? Int32) == own && layer > 0)
        }
    }

    func next() {
        let all = WallScene.drawn, i = all.firstIndex(of: config.scene) ?? 0
        ConfigStore.shared.config.wallpaper.scene = config.shuffle > 0 ? all.filter { $0 != config.scene }.randomElement()! : all[(i + 1) % all.count]
    }
    private func close() {
        listen(false); shuffle?.invalidate(); shuffle = nil
        if sampling { sampling = false; StatsSampler.shared.release() }
        desks.values.forEach { WallArt.stop($0.art); $0.window.orderOut(nil) }
        desks = [:]; if paused != nil { paused = nil }
    }
    func shutdown() { close() }
}

// MARK: - Page

private struct LiveScene: NSViewRepresentable {
    let scene: WallScene, config: WallpaperConfig
    func makeNSView(context: Context) -> WallView { WallView(frame: .zero) }
    func updateNSView(_ v: WallView, context: Context) { v.scene = scene; v.config = config }
    static func dismantleNSView(_ v: WallView, coordinator: ()) { v.isPaused = true }
}
private struct LiveFilm: NSViewRepresentable {
    let config: WallpaperConfig
    func makeNSView(context: Context) -> FilmView { FilmView(frame: .zero) }
    func updateNSView(_ v: FilmView, context: Context) { v.show(config, playing: true) }
    static func dismantleNSView(_ v: FilmView, coordinator: ()) { v.show(WallpaperConfig(), playing: false) }
}

private struct LiveDesk: NSViewRepresentable {
    let config: WallpaperConfig
    func makeNSView(context: Context) -> DeskView { DeskView(frame: .zero) }
    func updateNSView(_ v: DeskView, context: Context) { v.show(config, playing: true) }
    static func dismantleNSView(_ v: DeskView, coordinator: ()) { WallArt.stop(v) }
}

struct WallpaperPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var wall = WallpaperController.shared
    @State private var stills: [WallScene: CGImage] = [:]
    @State private var screen = ""

    private var names: [String] { NSScreen.screens.map(WallpaperController.name) }
    private var scene: WallScene { screen.isEmpty ? store.config.wallpaper.scene : store.config.wallpaper.scene(on: screen) }

    var body: some View {
        let c = store.config.wallpaper
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                hero(c)
                if names.count > 1 { Picker("Screen", selection: $screen) { Text("Every screen").tag(""); ForEach(names, id: \.self) { Text($0).tag($0) } }.pickerStyle(.segmented).labelsHidden() }
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 14) { ForEach([WallScene.desk] + WallScene.allCases.filter { $0 != .desk }) { tile($0) } }
                settings(c)
            }
            .padding(24)
        }
        .task(id: c.palette) { await paint(c.palette) }
        .onChange(of: c.picture) { stills[.picture] = WallPainter.shared.still(.picture, 320, 200, palette: c.palette, picture: c.picture) }
    }

    private func hero(_ c: WallpaperConfig) -> some View {
        let shape = RoundedRectangle(cornerRadius: corner(26), style: .continuous)
        return ZStack(alignment: .bottomLeading) {
            Group { if scene == .video { if c.video.isEmpty { Dawn.ink } else { LiveFilm(config: c) } } else if ConfigStore.pretend, CommandLine.arguments.contains("--screenshots"), let i = stills[scene] { Image(decorative: i, scale: 1).resizable() } else if scene == .desk { LiveDesk(config: c) } else { LiveScene(scene: scene, config: c) } }
            LinearGradient(colors: [.black.opacity(0.62), .clear], startPoint: .bottom, endPoint: .center).allowsHitTesting(false)
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(scene.label.uppercased()).font(.giant(34)).tracking(-1)
                    Text(wall.paused.map { "Paused. \($0)." } ?? scene.blurb).font(.system(size: 13, weight: .medium)).opacity(0.85)
                }
                .allowsHitTesting(false)
                Spacer()
                if scene == .video { Button("Choose a video…") { choose([.movie]) { store.config.wallpaper.video = $0 } }.buttonStyle(InkPill(fill: .white.opacity(0.22), text: .white)) }
                if scene == .desk { Button("Arrange it") { MainWindow.shared.show(.desk) }.buttonStyle(InkPill(fill: .white.opacity(0.22), text: .white)) }
                if scene == .picture { Button("Choose a picture…") { choose([.image]) { store.config.wallpaper.picture = $0 } }.buttonStyle(InkPill(fill: .white.opacity(0.22), text: .white)) }
                Button(c.enabled ? "Turn off" : "Put it on the desktop") { store.config.wallpaper.enabled.toggle() }.buttonStyle(InkPill(fill: c.enabled ? .white.opacity(0.22) : Dawn.tangerine, text: c.enabled ? .white : Dawn.mark))
            }
            .padding(20).foregroundStyle(.white)
        }
        .frame(height: 260).clipShape(shape)
        .overlay(shape.strokeBorder(LookBook.shared.theme.surface == .sharp ? Dawn.ink : .white.opacity(0.15), lineWidth: LookBook.shared.theme.surface == .sharp ? 2 : 1).allowsHitTesting(false))
    }

    private func tile(_ s: WallScene) -> some View {
        let on = scene == s, r = corner(14)
        return Button {
            if screen.isEmpty { store.config.wallpaper.scene = s; store.config.wallpaper.screens = [:] } else { store.config.wallpaper.screens[screen] = s }
            if s == .video, store.config.wallpaper.video.isEmpty { choose([.movie]) { store.config.wallpaper.video = $0 } }
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                ZStack {
                    if let i = stills[s] { Image(decorative: i, scale: 1).resizable().aspectRatio(contentMode: .fill) } else { Dawn.ink; Image(systemName: s == .video ? "film" : "photo").font(.system(size: 24, weight: .bold)).foregroundStyle(.white.opacity(0.7)) }
                }
                .frame(height: 96).frame(maxWidth: .infinity).clipShape(RoundedRectangle(cornerRadius: r, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: r + corner(4), style: .continuous).strokeBorder(Dawn.text, lineWidth: on ? 3 : 0).padding(-5))
                Text(s.label).font(.system(size: 12, weight: on ? .heavy : .semibold)).foregroundStyle(Dawn.text)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).help(s.blurb).accessibilityAddTraits(on ? .isSelected : []).tryOn { if s.isDrawn { $0.wallpaper.scene = s } }
    }

    private func settings(_ c: WallpaperConfig) -> some View {
        Form {
            Section("Screen saver") {
                Toggle("Play it when nobody uses the Mac", isOn: $store.config.wallpaper.saver)
                Picker("Start after", selection: $store.config.wallpaper.saverAfter) { ForEach([1.0, 2, 5, 10, 20, 30, 60], id: \.self) { m in Text(m == 1 ? "1 minute" : m == 60 ? "1 hour" : "\(Int(m)) minutes").tag(m) } }
                Picker("Screen saver scene", selection: $store.config.wallpaper.saverScene) { ForEach([WallScene.desk] + WallScene.allCases.filter { $0 != .desk && ($0 != .video || !c.video.isEmpty) }) { Text($0.label).tag($0) } }
                Toggle("Show the time", isOn: $store.config.wallpaper.saverClock)
                Button("Try the screen saver") { ScreenSaver.shared.play() }
                
            }
            Section {
                Toggle("Follow the pointer", isOn: $store.config.wallpaper.follow)
                Toggle("React to clicks on the desktop", isOn: $store.config.wallpaper.clicks)
                if c.clicks { LabeledContent { Button("Open Settings") { NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.Desktop-Settings.extension")!) } } label: { Text("Windows jump aside?") } }
            }
            Section {
                ChipPicker("Colours", WallColours.allCases, \.wallpaper.colours, store, name: \.label)
                if c.colours == .own { ColorPicker("Colour", selection: Binding(get: { (Tone(hex: c.colour) ?? Tone(0, 0, 1)).color }, set: { store.config.wallpaper.colour = Tone($0).hex }), supportsOpacity: false) }
                SliderRow(title: "Speed", value: $store.config.wallpaper.speed, range: 0.1...2.5) { String(format: "%.1f×", $0) }
                SliderRow(title: "Dim", value: $store.config.wallpaper.dim, range: 0...0.8) { "\(Int($0 * 100))%" }
                Picker("Change by itself", selection: $store.config.wallpaper.shuffle) { Text("Never").tag(0.0); Text("Every 10 minutes").tag(10.0); Text("Every hour").tag(60.0); Text("Every day").tag(1440.0) }
            }
            Section {
                Picker("Detail", selection: $store.config.wallpaper.detail) { ForEach(WallDetail.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                Picker("Smoothness", selection: $store.config.wallpaper.fps) { Text("30").tag(30.0); Text("60").tag(60.0); Text("120").tag(120.0) }.pickerStyle(.segmented)
                Toggle("Pause on battery", isOn: $store.config.wallpaper.pauseOnBattery)
            }
        }
        .formStyle(.grouped).scrollContentBackground(.hidden).scrollDisabled(true).fixedSize(horizontal: false, vertical: true).padding(.horizontal, -20)
    }

    private func choose(_ types: [UTType], _ take: (String) -> Void) {
        let p = NSOpenPanel(); p.allowedContentTypes = types
        if p.runModal() == .OK, let u = p.url { take(u.path) }
    }
    /// Last, when the page stands still: this one is built on the main thread.
    private func deskStill() { guard !Task.isCancelled else { return }; DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { stills[.desk] = DeskView.still(320, 200) } }
    private func paint(_ p: Palette) async {
        defer { deskStill() }
        for s in WallScene.allCases where s.isDrawn {
            if Task.isCancelled { return }
            stills[s] = WallPainter.shared.still(s, 320, 200, palette: p, picture: store.config.wallpaper.picture)
            await Task.yield()
        }
    }
}
