import AppKit
import Combine
import SceneKit
import SwiftUI

/// The one desk all screens look at: built once, moved by one of them, seen by each with a camera of its own.
final class DeskHall {
    private static weak var open: DeskHall?
    static var shared: DeskHall { open ?? { let h = DeskHall(); open = h; return h }() }
    private(set) var stage: MacStage?
    private var bag: AnyCancellable?, clock: Timer?, minute = ""
    private var views: [DeskView] { all.allObjects }
    private let all = NSHashTable<DeskView>.weakObjects()

    private init() { bag = DeskBook.shared.$desk.removeDuplicates().debounce(for: 0.3, scheduler: RunLoop.main).sink { [weak self] d in self?.build(d) } }
    deinit { clock?.invalidate() }
    func join(_ v: DeskView) { all.add(v); if let stage { v.see(stage) }; sort() }

    private func build(_ d: MacDesk) {
        if let stage { stage.refit(d) { [weak stage] in if let stage { MacScreen.time(stage) } }; return }
        guard let s = MacStage(calm: false, desk: d) else { return }
        Self.pose(s); Self.walk(s); s.resized(Self.frame); stage = s; views.forEach { $0.see(s) }; sort()
    }
    static let frame = CGSize(width: 1600, height: 1000)
    static func pose(_ s: MacStage) { s.endless = true; s.show(.desk); MacScreen.time(s) }
    static func walk(_ s: MacStage) { s.resized(frame); s.start(); for _ in 0..<240 { s.advance(1 / 60) } }

    /// The first screen that plays moves everything. The clocks on the desk go while there is one.
    func sort() {
        guard let stage else { return }; let on = views.filter(\.playing), lead = on.first
        for v in views { v.lead(v === lead ? stage : nil) }
        if let c = lead?.config { stage.tempo = c.speed }
        // the pointer moves the camera a little, whichever screen it is on
        stage.gaze = lead?.config.follow == true ? { let p = NSEvent.mouseLocation; guard let f = Self.screens.first(where: { $0.contains(p) }), f.width > 0 else { return nil }; return [(p.x - f.midX) / f.width * 2, (p.y - f.midY) / f.height * 2] } : nil
        Self.screens = on.compactMap { $0.window?.frame }
        if lead == nil { clock?.invalidate(); clock = nil } else if clock == nil { tick(); clock = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in self?.tick() } }
    }
    private static var screens: [NSRect] = []
    private func tick() { let m = Date().formatted(date: .omitted, time: .shortened); if m != minute, let stage { minute = m; MacScreen.time(stage) } }
}

/// The desk in 3D over a floor in Tactile's colours: a wallpaper, and what the screen saver shows.
final class DeskView: NSView {
    private let floor = NSHostingView(rootView: AnyView(EmptyView())), view = SCNView(frame: .zero, options: [SCNView.Option.preferredRenderingAPI.rawValue: SCNRenderingAPI.metal.rawValue as NSNumber]), shade = NSView(), eye = SCNNode(), hall = DeskHall.shared
    private(set) var config = WallpaperConfig(), playing = false

    override init(frame: NSRect) {
        super.init(frame: frame); wantsLayer = true
        let c = SCNCamera(); c.projectionDirection = .vertical; c.zNear = 2; c.zFar = 1200; eye.camera = c
        view.backgroundColor = .clear; view.antialiasingMode = .multisampling2X; view.rendersContinuously = false; shade.wantsLayer = true; shade.layer?.backgroundColor = .black; shade.alphaValue = 0
        for v in [floor, view, shade] as [NSView] { v.frame = bounds; v.autoresizingMask = [.width, .height]; addSubview(v) }
        fit(); hall.join(self)
    }
    required init?(coder: NSCoder) { fatalError() }
    deinit { eye.removeFromParentNode(); let h = hall; DispatchQueue.main.async { h.sort() } }
    override func hitTest(_ p: NSPoint) -> NSView? { nil }

    func see(_ s: MacStage) { s.eye.addChildNode(eye); view.scene = s.scene; view.pointOfView = eye }
    func lead(_ s: MacStage?) { if view.delegate !== s { view.delegate = s } }
    /// A tall screen sees as much from left to right as a wide one.
    private func fit() { let a = bounds.width / max(bounds.height, 1), k = DeskHall.frame.width / DeskHall.frame.height; eye.camera?.fieldOfView = 2 * atan(tan(14 * .pi / 180) * max(k / max(a, 0.2), 1)) * 180 / .pi }
    override func setFrameSize(_ n: NSSize) { super.setFrameSize(n); fit(); sharp() }
    override func viewDidMoveToWindow() { super.viewDidMoveToWindow(); sharp(); hall.sort() }
    private func sharp() { view.layer?.contentsScale = min(config.detail.scale, Double(window?.backingScaleFactor ?? 2)) }

    func show(_ c: WallpaperConfig, playing on: Bool) {
        if c != config || !playing && on { config = c; let t = c.palette; floor.rootView = AnyView(PageFloor(tint: c.colours == .look ? Dawn.amber : t.main, night: c.colours == .night)); shade.alphaValue = c.dim }
        playing = on; sharp(); view.preferredFramesPerSecond = Int(min(c.fps, 60)); view.rendersContinuously = on; view.isPlaying = on; hall.sort()
    }
    func click() { hall.stage?.kick() }

    /// One picture of it, for the gallery.
    private static var last: (desk: MacDesk, image: CGImage?)?
    static func still(_ w: Int, _ h: Int) -> CGImage? {
        let d = DeskBook.shared.desk; if let l = last, l.desk == d { return l.image }
        // calm: it stands there at once
        guard let s = MacStage(calm: true, desk: d) else { return nil }
        DeskHall.pose(s); s.resized(DeskHall.frame); s.advance(0)
        let r = SCNRenderer(device: MTLCreateSystemDefaultDevice(), options: nil); r.scene = s.scene; r.pointOfView = s.eye; let i = r.snapshot(atTime: 0, with: CGSize(width: w, height: h), antialiasingMode: .multisampling4X).cgImage(forProposedRect: nil, context: nil, hints: nil)
        let out = MainActor.assumeIsolated { let v = ImageRenderer(content: ZStack { PageFloor(tint: Dawn.amber); if let i { Image(decorative: i, scale: 1).resizable() } }.frame(width: CGFloat(w), height: CGFloat(h))); return v.cgImage }
        last = (d, out); return out
    }
}

extension MacScreen {
    /// The screens on the desk tell the time.
    static func time(_ s: MacStage) {
        MainActor.assumeIsolated {
            @MainActor func paint(_ v: some View, _ z: CGSize) -> CGImage? { let r = ImageRenderer(content: v.frame(width: z.width, height: z.height)); r.scale = 1.5; return r.cgImage }
            let lead = s.mac.paint["screen"]!; lead.multiply.contents = NSColor.white; lead.diffuse.contents = paint(Clock(big: true), MacDemo.size(s.pictureSize))
            for (k, old) in [("phone", false), ("phone.old", true)] { s.mac.paint[k]?.diffuse.contents = phone(old: old, now: Date()) }
            for (i, d) in s.desk.displays.enumerated() { if let m = s.mac.faces[d.id], m !== lead { m.multiply.contents = NSColor.white; m.diffuse.contents = paint(Clock(big: false, tint: [Dawn.sky, Dawn.tangerine, Dawn.amber][i % 3]), MacDemo.size(d.cm)) } }
        }
    }
    private struct Clock: View {
        let big: Bool; var tint = Dawn.tangerine
        var body: some View {
            let n = Date(), ink = LookBook.shared.dark ? Dawn.cream : Dawn.ink
            ZStack {
                PageFloor(tint: tint)
                VStack(spacing: big ? 0 : 4) {
                    if big { Text(n.formatted(.dateTime.weekday(.wide).day().month(.wide))).font(.system(size: 34, weight: .bold)); Text(n.formatted(date: .omitted, time: .shortened)).font(.giant(170)).tracking(-6).lineLimit(1).minimumScaleFactor(0.4) }
                    else { Text(n.formatted(.dateTime.weekday(.wide))).font(.system(size: 60, weight: .bold)); Text(n.formatted(.dateTime.day())).font(.giant(280)).tracking(-8) }
                }.foregroundStyle(ink).padding(30)
            }
        }
    }
}

/// Which view draws a scene, and how it starts and stops: the same for the desktop and the screen saver.
enum WallArt {
    static func view(_ s: WallScene, again v: NSView?, _ f: NSRect) -> NSView {
        switch s { case .video: v as? FilmView ?? FilmView(frame: f); case .desk: v as? DeskView ?? DeskView(frame: f); default: v as? WallView ?? WallView(frame: f) }
    }
    static func feed(_ v: NSView, _ s: WallScene, _ c: WallpaperConfig, playing: Bool) {
        (v as? FilmView)?.show(c, playing: playing); (v as? DeskView)?.show(c, playing: playing)
        if let v = v as? WallView { v.scene = s; v.config = c; if v.isPaused == playing { v.isPaused = !playing } }
    }
    static func stop(_ v: NSView?) { (v as? FilmView)?.show(WallpaperConfig(), playing: false); (v as? DeskView)?.show(WallpaperConfig(), playing: false); (v as? WallView)?.isPaused = true }
}

/// Plays a scene over every screen once nobody has touched the Mac for a while. The first move, click or key ends it.
final class ScreenSaver: ObservableObject {
    static let shared = ScreenSaver()
    @Published private(set) var showing = false
    private var panels: [(panel: NSPanel, art: NSView)] = [], clock: Timer?, watch: [Any] = [], bag = Set<AnyCancellable>(), from = NSPoint.zero, began = Date.distantPast
    private var c: WallpaperConfig { ConfigStore.shared.config.wallpaper }

    func start() {
        ConfigStore.shared.$config.map(\.wallpaper.saver).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in self?.wait(on) }.store(in: &bag)
        for n in [NSWorkspace.screensDidSleepNotification, NSWorkspace.sessionDidResignActiveNotification] { NSWorkspace.shared.notificationCenter.publisher(for: n).receive(on: RunLoop.main).sink { [weak self] _ in self?.end() }.store(in: &bag) }
        NotificationCenter.default.publisher(for: NSApplication.didChangeScreenParametersNotification).sink { [weak self] _ in self?.end() }.store(in: &bag)
    }
    private func wait(_ on: Bool) {
        clock?.invalidate(); clock = nil; guard on, !ConfigStore.pretend else { return }
        clock = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in guard let self, !self.showing, Self.due(idle: Self.idle, after: self.c.saverAfter, busy: Self.watching) else { return }; self.play() }; clock?.tolerance = 1
    }
    /// Seconds since anybody touched the Mac.
    static var idle: Double { CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: CGEventType(rawValue: ~0)!) }
    static func due(idle: Double, after minutes: Double, busy: @autoclosure () -> Bool) -> Bool { idle >= max(minutes, 0.5) * 60 && !busy() }
    /// A film or a call keeps the screen on: another app has asked macOS for that.
    static var watching: Bool {
        var d: Unmanaged<CFDictionary>?; guard IOPMCopyAssertionsByProcess(&d) == kIOReturnSuccess, let all = d?.takeRetainedValue() as? [NSNumber: [[String: Any]]] else { return false }
        return holds(all.mapValues { $0.compactMap { ($0["AssertLevel"] as? Int ?? 255) == 0 ? nil : $0["AssertType"] as? String } }.reduce(into: [:]) { $0[$1.key.int32Value] = $1.value }, own: getpid())
    }
    static func holds(_ all: [Int32: [String]], own: Int32) -> Bool { all.contains { p, t in p != own && t.contains { $0 == "PreventUserIdleDisplaySleep" || $0 == "NoDisplaySleepAssertion" } } }

    func play() {
        guard !showing, !NSScreen.screens.isEmpty else { return }
        showing = true; from = NSEvent.mouseLocation; began = Date(); let c = c
        for s in NSScreen.screens {
            let p = KeyPanel.make(s.frame, level: .screenSaver); p.backgroundColor = .black; p.isOpaque = true; p.onEscape = { [weak self] in self?.end() }
            let box = NSView(frame: NSRect(origin: .zero, size: s.frame.size)), art = WallArt.view(c.saverScene, again: nil, box.bounds); art.autoresizingMask = [.width, .height]; box.addSubview(art)
            if c.saverClock { let h = NSHostingView(rootView: SaverClock()); h.frame = box.bounds; h.autoresizingMask = [.width, .height]; box.addSubview(h) }
            p.contentView = box; p.alphaValue = 0; p.orderFrontRegardless(); WallArt.feed(art, c.saverScene, c, playing: true); panels.append((p, art))
            NSAnimationContext.runAnimationGroup { $0.duration = 0.9; p.animator().alphaValue = 1 }
        }
        panels.first?.panel.makeKey(); NSCursor.setHiddenUntilMouseMoves(true)
        // keys end it and go nowhere else
        let what: NSEvent.EventTypeMask = [.mouseMoved, .leftMouseDown, .rightMouseDown, .scrollWheel, .keyDown, .flagsChanged, .leftMouseDragged]
        if let m = NSEvent.addLocalMonitorForEvents(matching: what, handler: { [weak self] e in self?.felt(e); return nil }) { watch.append(m) }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: what, handler: { [weak self] e in self?.felt(e) }) { watch.append(m) }
    }
    private func felt(_ e: NSEvent) {
        let p = NSEvent.mouseLocation, moved = [.mouseMoved, .leftMouseDragged].contains(e.type)
        if Self.ends(moved: moved ? hypot(p.x - from.x, p.y - from.y) : nil, after: -began.timeIntervalSinceNow) { end() }
    }
    /// A hand that just clicked the button still moves a little.
    static func ends(moved: Double?, after t: Double) -> Bool { t > 0.8 && (moved ?? 99) > 12 }
    func end() {
        guard showing else { return }; showing = false; watch.forEach(NSEvent.removeMonitor); watch = []
        let old = panels; panels = []
        NSAnimationContext.runAnimationGroup({ $0.duration = 0.25; old.forEach { $0.panel.animator().alphaValue = 0 } }, completionHandler: { old.forEach { WallArt.stop($0.art); $0.panel.orderOut(nil); $0.panel.contentView = nil } })
    }
}

/// The time in a corner that changes now and then, so nothing burns in.
struct SaverClock: View {
    var body: some View {
        TimelineView(.everyMinute) { t in
            let n = Calendar.current.component(.minute, from: t.date) / 3 % 4
            VStack(alignment: n % 2 == 0 ? .leading : .trailing, spacing: 0) {
                Text(t.date.formatted(date: .omitted, time: .shortened)).font(.giant(92)).tracking(-3); Text(t.date.formatted(.dateTime.weekday(.wide).day().month(.wide))).font(.system(size: 24, weight: .bold))
            }
            .foregroundStyle(.white).shadow(color: .black.opacity(0.45), radius: 18).padding(64).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: [.bottomLeading, .bottomTrailing, .topLeading, .topTrailing][n])
        }
    }
}
