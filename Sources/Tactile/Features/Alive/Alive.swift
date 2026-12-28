import AppKit
import MetalKit
import SwiftUI

/// Tells where in a panel the card really is; a panel has room around it for shadows.
struct CardProbe: NSViewRepresentable {
    let radius: CGFloat
    final class Mark: NSView {
        var radius: CGFloat = 0
        override func hitTest(_ point: NSPoint) -> NSView? { nil }
        override func setFrameSize(_ s: NSSize) { super.setFrameSize(s); if let w = window { Alive.shared.changed(w) } }
    }
    func makeNSView(context: Context) -> Mark { let m = Mark(); m.radius = radius; return m }
    func updateNSView(_ v: Mark, context: Context) { v.radius = radius }
    static func find(in v: NSView?) -> Mark? { guard let v else { return nil }; if let m = v as? Mark { return m }; for s in v.subviews { if let m = find(in: s) { return m } }; return nil }
}

/// Shows one actor, as fast as it needs and no faster.
final class AliveView: MTKView, MTKViewDelegate {
    let actor: AliveActor, brush: AliveBrush
    /// Asked before every picture: where the card and its window are now, and the pointer.
    var look: (() -> (CGRect?, CGRect?, P2?))?
    var onGone: (() -> Void)?, onStill: (() -> Void)?
    private(set) var frames = 0
    private var last = 0.0, quiet = 0.0

    init(_ y: AliveActor, _ b: AliveBrush, frame: CGRect) {
        actor = y; brush = b
        super.init(frame: frame, device: AlivePainter.shared.device)
        colorPixelFormat = .bgra8Unorm; clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0); layer?.isOpaque = false; delegate = self
        (layer as? CAMetalLayer)?.colorspace = CGColorSpace(name: CGColorSpace.sRGB)
        wake()
    }
    required init(coder: NSCoder) { fatalError() }
    override var isOpaque: Bool { false }
    override func hitTest(_ point: NSPoint) -> NSView? { nil }

    func wake() { quiet = 0; last = 0; preferredFramesPerSecond = 120; enableSetNeedsDisplay = false; isPaused = false }
    func rest() { isPaused = true; enableSetNeedsDisplay = true }

    /// Full speed while it moves, a slow breath while the panel is open, and still when nobody has touched anything for a while.
    private func pace(_ dt: Double) {
        guard actor.settled else { quiet = 0; if preferredFramesPerSecond != 120 { preferredFramesPerSecond = 120 }; return }
        quiet += dt; let f = actor.near ? 60 : 30
        if preferredFramesPerSecond != f { preferredFramesPerSecond = f }
        if !actor.breathes || quiet > 45 || ProcessInfo.processInfo.isLowPowerModeEnabled { rest() }
    }
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {}
    func draw(in view: MTKView) {
        let t = CACurrentMediaTime(), dt = last == 0 ? 1 / 120 : min(t - last, 1 / 20); last = t
        if let l = look?() { if let c = l.0, actor.card != c { actor.card = c }; if let f = l.1, actor.frame != f { actor.frame = f }; actor.pointer = l.2 }
        actor.advance(Float(dt))
        if actor.gone { rest(); onGone?(); return }
        pace(dt)
        guard let pass = currentRenderPassDescriptor, let d = currentDrawable, let b = AlivePainter.shared.queue?.makeCommandBuffer() else { return }
        brush.draw(scale: drawableSize.width / max(Double(actor.size.x), 1), pass, b)
        b.present(d); b.commit(); frames += 1
        if isPaused, actor.settled, !actor.breathes { onStill?() }
    }
}

/// The one way every panel comes onto the screen and leaves it, in the style the person picked.
final class Alive {
    static let shared = Alive()
    private final class Life {
        let window: NSPanel, view: AliveView, panel: NSWindow, style: AliveStyle, hold: Bool
        /// The panel is on its way out: still seen, but no longer there for anybody.
        var leaving = false, deaf = false, after: (() -> Void)?
        weak var probe: CardProbe.Mark?
        init(_ w: NSPanel, _ v: AliveView, _ p: NSWindow, _ s: AliveStyle, _ h: Bool) { window = w; view = v; panel = p; style = s; hold = h }
    }
    private var lives: [Int: Life] = [:]
    var config: AliveConfig { ConfigStore.shared.config.alive }
    static var possible: Bool { !NSWorkspace.shared.accessibilityDisplayShouldReduceMotion }
    var on: Bool { config.enabled && !ConfigStore.pretend && Self.possible && (config.style == .symbiote ? SymbiotePainter.shared.pipeline != nil : AlivePainter.shared.ready) }
    var count: Int { lives.count }
    /// Nearly nothing in the live test, so nobody is disturbed.
    var full: CGFloat = 1
    func frames(_ p: NSWindow) -> Int { lives[p.windowNumber]?.view.frames ?? 0 }
    func leaving(_ p: NSWindow) -> Bool { lives[p.windowNumber]?.leaving ?? false }
    /// Whether anything is still lying over the screen for this panel.
    func covers(_ p: NSWindow) -> Bool { lives[p.windowNumber]?.window.isVisible ?? false }
    /// Ready before the first panel.
    func prepare() { guard config.enabled else { return }; let goo = config.style == .symbiote; DispatchQueue.global(qos: .userInitiated).async { _ = AlivePainter.shared; if goo { _ = SymbiotePainter.shared } } }

    static func notch(_ s: NSScreen) -> CGSize {
        if s.safeAreaInsets.top > 0, let l = s.auxiliaryTopLeftArea?.width, let r = s.auxiliaryTopRightArea?.width { return CGSize(width: s.frame.width - l - r, height: s.safeAreaInsets.top) }
        return CGSize(width: 150, height: 6)
    }
    /// From the screen's own sums (y up) to a picture's (y down).
    static func flip(_ r: NSRect, in s: NSRect) -> CGRect { CGRect(x: r.minX - s.minX, y: s.maxY - r.maxY, width: r.width, height: r.height) }
    static func colours() -> SymbioteColours { SymbioteColours(main: Tone(NSColor(Dawn.tangerine)), second: Tone(NSColor(Dawn.amber)), ink: Tone(NSColor(Dawn.ink))) }

    private func card(_ p: NSWindow, _ m: CardProbe.Mark?, _ s: NSRect) -> CGRect {
        guard let m, m.window === p, m.bounds.width > 20, m.bounds.height > 10 else { return Self.flip(p.frame, in: s) }
        return Self.flip(p.convertToScreen(m.convert(m.bounds, to: nil)), in: s)
    }

    /// What the panel looks like now. Glass can't be photographed, so its place is filled with something close to it.
    static func picture(_ p: NSWindow, card: CGRect, frame: CGRect, radius: CGFloat, hold: Bool) -> CGImage? {
        guard let v = p.contentView, v.bounds.width >= 1, v.bounds.height >= 1 else { return nil }
        let k = min(p.backingScaleFactor, 8000 / max(v.bounds.width, v.bounds.height)), w = Int(v.bounds.width * k), h = Int(v.bounds.height * k)
        guard let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: w, pixelsHigh: h, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0),
              let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        rep.size = v.bounds.size; v.cacheDisplay(in: v.bounds, to: rep); guard let i = rep.cgImage else { return nil }
        let r = CGRect(x: (card.minX - frame.minX) * k, y: (frame.maxY - card.maxY) * k, width: card.width * k, height: card.height * k), dark = p.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) != .aqua
        if !hold { let q = min(radius * k, r.width / 2, r.height / 2); c.addPath(CGPath(roundedRect: r, cornerWidth: q, cornerHeight: q, transform: nil)); c.setFillColor(dark ? CGColor(red: 0.13, green: 0.13, blue: 0.145, alpha: 0.9) : CGColor(red: 0.95, green: 0.95, blue: 0.96, alpha: 0.88)); c.fillPath() }
        c.draw(i, in: CGRect(x: 0, y: 0, width: w, height: h))
        return c.makeImage()
    }

    /// For a panel that was just put on the screen in its place. `ring` goes around the screen, `hold` is for see-through frames.
    /// False when the effect is off and nothing was touched.
    @discardableResult func open(_ p: NSWindow, ring: Bool = false, hold: Bool = false) -> Bool {
        guard on, let s = p.screen ?? NSScreen.main else { return false }
        let key = p.windowNumber, style = config.style
        if ring, style == .mist || style == .fold { return false } // a plain fade suits those
        p.contentView?.layoutSubtreeIfNeeded()
        let m = ring ? nil : CardProbe.find(in: p.contentView), c = ring ? .zero : card(p, m, s.frame), route: SymbioteRoute = ring ? .ring : .to(c, in: s.frame.size), whole = Self.flip(p.frame, in: s.frame)
        if let old = lives[key] {
            if old.style == style, old.window.frame == s.frame, old.view.actor.isRing == ring, (old.view.actor as? SymbioteBody).map({ $0.route == route }) ?? true { // caught on the way home
                if old.leaving { old.leaving = false; old.after = nil; if old.deaf { p.ignoresMouseEvents = false; old.deaf = false } }
                old.probe = m; if !ring { old.view.actor.card = c; old.view.actor.frame = whole }
                old.view.actor.opening = true
                if !old.view.actor.shown { p.alphaValue = 0 }
                old.window.order(.above, relativeTo: key); old.view.wake()
                return true
            }
            if old.leaving { let f = old.after; old.after = nil; if old.deaf { p.ignoresMouseEvents = false }; f?() }
            old.view.rest(); old.window.orderOut(nil); lives[key] = nil
        }
        guard lives.count < 4 else { return false }
        let actor: AliveActor, brush: AliveBrush, colours = Self.colours(), radius = m?.radius ?? 20
        if style == .symbiote {
            let y = SymbioteBody(size: s.frame.size, notch: Self.notch(s), card: c, radius: Double(radius), route: route, amount: config.strength.amount, seed: .random(in: 0..<60), covers: !hold)
            actor = y; brush = SymbioteBrush(y, colours)
        } else {
            let y = AliveBody(style, size: s.frame.size, notch: Self.notch(s), card: c, frame: whole, radius: Double(radius), ring: ring, amount: config.strength.amount, seed: .random(in: 0..<60)); var t: MTLTexture?
            if !ring { guard let i = Self.picture(p, card: c, frame: whole, radius: radius, hold: hold), let made = AlivePainter.shared.texture(i) else { return false }; t = made }
            if hold { y.linger = 0.16 }
            actor = y; brush = PictureBrush(y, colours, t)
        }
        actor.pace = Float(config.speed.factor)
        let w = NSPanel(contentRect: s.frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        w.isOpaque = false; w.backgroundColor = .clear; w.hasShadow = false; w.ignoresMouseEvents = true; w.hidesOnDeactivate = false; w.isReleasedWhenClosed = false; w.animationBehavior = .none
        w.level = p.level; w.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        let v = AliveView(actor, brush, frame: NSRect(origin: .zero, size: s.frame.size)), full = full, frame = s.frame
        w.contentView = v; w.setFrame(frame, display: false); w.alphaValue = full
        let life = Life(w, v, p, style, hold); life.probe = m; lives[key] = life
        p.alphaValue = 0
        actor.onShow = { [weak p] in guard let p else { return }; NSAnimationContext.runAnimationGroup { $0.duration = ring ? 0.35 : hold ? 0.15 : 0.07; p.animator().alphaValue = full } }
        actor.onHide = { [weak self, weak life] in guard let self, let life else { return }; self.vanish(life) }
        v.onGone = { [weak self, weak life] in guard let self, let life, self.lives[key] === life else { return }; self.vanish(life); life.window.orderOut(nil); self.lives[key] = nil }
        v.onStill = { [weak life] in life?.window.orderOut(nil) } // nothing left to draw: nothing lies over the screen either
        v.look = { [weak self, weak life] in
            guard let self, let life else { return (nil, nil, nil) }
            let m = NSEvent.mouseLocation, at = P2(Float(m.x - frame.minX), Float(frame.maxY - m.y)), there = !ring && !life.leaving && life.panel.isVisible
            return (there ? self.card(life.panel, life.probe, frame) : nil, there ? Self.flip(life.panel.frame, in: frame) : nil, at)
        }
        w.order(.above, relativeTo: key)
        return true
    }

    /// Now it is really off the screen, hidden under its picture.
    private func vanish(_ l: Life) {
        guard l.leaving else { return }
        l.leaving = false; l.panel.orderOut(nil); l.panel.alphaValue = 1; if l.deaf { l.panel.ignoresMouseEvents = false; l.deaf = false }
        let f = l.after; l.after = nil; f?()
    }

    /// Takes the panel off the screen, back to where it came from. `then` runs once it can't be seen any more.
    func close(_ p: NSWindow, then: (() -> Void)? = nil) {
        guard let l = lives[p.windowNumber], p.isVisible else { p.orderOut(nil); then?(); return }
        guard !l.leaving else { return }
        l.leaving = true; l.after = then; l.deaf = !p.ignoresMouseEvents; p.ignoresMouseEvents = true
        let y = l.view.actor
        if let b = l.view.brush as? PictureBrush, !y.isRing, y.shown { // it may have changed a lot since it opened
            let s = l.window.frame, c = card(p, l.probe, s), f = Self.flip(p.frame, in: s); y.card = c; y.frame = f
            if let i = Self.picture(p, card: c, frame: f, radius: l.probe?.radius ?? 20, hold: l.hold), let t = AlivePainter.shared.texture(i) { b.picture = t }
        }
        // the keyboard goes back to where it was at once; only the picture stays a moment longer
        if p.isKeyWindow { p.orderOut(nil); p.orderFrontRegardless() }
        l.window.order(.above, relativeTo: p.windowNumber)
        y.opening = false
        if !y.shown { vanish(l) }
        l.view.wake()
    }
    /// The card grew or moved after it had gone still.
    func changed(_ p: NSWindow) { if let l = lives[p.windowNumber], l.view.isPaused, !l.leaving, l.view.actor.breathes { l.view.wake() } }

    // MARK: Show me

    private var samples: [NSPanel] = []
    func demo() {
        guard on, samples.isEmpty, let s = NSScreen.main else { return }
        func sample(_ y: CGFloat, _ text: String) -> NSPanel {
            let p = makeOverlayPanel(frame: NSRect(x: s.frame.midX - 230, y: y, width: 460, height: 240), level: .popUpMenu)
            p.contentView = NSHostingView(rootView: Text(text).font(.giant(34)).foregroundStyle(.white).frame(width: 400, height: 180).panelGlass(30).frame(width: 460, height: 240)); p.appearance = NSAppearance(named: .darkAqua)
            return p
        }
        let l = [sample(s.frame.midY + 20, "Hello"), sample(s.visibleFrame.minY + 10, "And down here")]; samples = l
        for (i, p) in l.enumerated() { DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.5) { p.orderFrontRegardless(); self.open(p) } }
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) { l.forEach { self.close($0) }; self.samples = [] }
    }
}

extension NSWindow {
    /// `orderOut`, by way of the effect when there is one.
    func leave(then: (() -> Void)? = nil) { Alive.shared.close(self, then: then) }
    /// On the screen and not already on its way out.
    var isUp: Bool { isVisible && !Alive.shared.leaving(self) }
}
