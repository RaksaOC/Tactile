import AVFoundation
import AppKit
import SceneKit
import SwiftUI

/// `--screenshots DIR --film`: clicks through the app by itself and records it as DIR/tour.mp4. Only Tactile's own window is in the picture, with made-up data and a drawn pointer: the real one is left alone.
@MainActor enum Film {
    nonisolated static let on = CommandLine.arguments.contains("--film")
    private static let size = CGSize(width: 1520, height: 950)
    private static var w: NSWindow!, tape: Tape!, at = CGPoint(x: 760, y: 520), missed = 0
    private static var tell: Bool { CommandLine.arguments.contains("--labels") }

    // MARK: The hand

    private static func wait(_ t: Double) async { try? await Task.sleep(for: .seconds(t)) }
    private static func send(_ t: NSEvent.EventType, _ p: CGPoint) {
        if let e = NSEvent.mouseEvent(with: t, location: NSPoint(x: p.x, y: (w.contentView?.bounds.height ?? 0) - p.y), modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, eventNumber: 0, clickCount: 1, pressure: 1) { w.sendEvent(e) } }
    private static func glide(_ to: CGPoint, _ time: Double? = nil, _ step: (CGPoint) -> Void = { _ in }) async {
        let from = at, long = time ?? min(max(hypot(to.x - from.x, to.y - from.y) / 1300, 0.28), 0.75), start = CACurrentMediaTime()
        while true { let u = min((CACurrentMediaTime() - start) / long, 1), k = u * u * (3 - 2 * u); at = CGPoint(x: from.x + (to.x - from.x) * k, y: from.y + (to.y - from.y) * k); tape.point(at); step(at); if u >= 1 { break }; await wait(0.012) }
    }
    private static func click(_ p: CGPoint) async { await glide(p); await wait(0.12); tape.press(true); send(.leftMouseDown, p); send(.leftMouseUp, p); await wait(0.14); tape.press(false) }
    /// Turning the Mac: made-up events say nothing of how far the pointer went, so the stage is told.
    private static func turn(_ a: CGPoint, _ b: CGPoint, _ time: Double) async { await glide(a); await wait(0.15); tape.press(true); var l = a; await glide(b, time) { board?.stage?.drag(CGSize(width: $0.x - l.x, height: $0.y - l.y)); l = $0 }; tape.press(false); await wait(0.5) }
    private static func drag(_ a: CGPoint, _ b: CGPoint, _ time: Double = 1.1) async { await glide(a); await wait(0.15); tape.press(true); send(.leftMouseDown, a); await glide(b, time) { send(.leftMouseDragged, $0) }; await wait(0.2); send(.leftMouseUp, b); tape.press(false); await wait(0.5) }

    // MARK: Finding things by name

    private enum Area { case rail, tools, panel, any }
    private static func all(_ area: Area) -> [(String, CGRect)] {
        guard let v = w.contentView else { return [] }; var out: [(String, CGRect)] = []; let edge = size.width - (MainWindow.shared.model.page ?? .overview).place.width(size.width) - 14
        func ask(_ o: NSObject, _ k: String) -> Any? { o.responds(to: Selector((k))) ? o.value(forKey: k) : nil }
        func look(_ e: Any, _ d: Int) { guard d < 60, let o = e as? NSObject else { return }
            if let f = (ask(o, "accessibilityFrame") as? NSValue)?.rectValue, f.width > 0, f.height > 0 { let q = w.convertFromScreen(f), r = CGRect(x: q.minX, y: v.bounds.height - q.maxY, width: q.width, height: q.height)
                let inside = switch area { case .rail: r.maxX < 80; case .tools: r.minY > size.height - 80 && r.maxX < edge; case .panel: r.minX > edge; case .any: true }
                if inside { for k in ["accessibilityLabel", "accessibilityTitle", "accessibilityValue"] { if let t = ask(o, k) as? String, !t.isEmpty, t.count < 90 { out.append((t, r)) } } } }
            for c in ask(o, "accessibilityChildren") as? [Any] ?? [] { look(c, d + 1) } }
        look(v, 0); return out
    }
    private static func find(_ n: String, _ area: Area) -> CGRect? {
        let l = all(area), r = l.filter { $0.0 == n }.min { $0.1.width * $0.1.height < $1.1.width * $1.1.height } ?? l.filter { $0.0.hasPrefix(n) }.min { $0.0.count < $1.0.count }
        if r == nil { missed += 1; print("not found:", n, "| there is:", Set(l.map(\.0)).sorted().prefix(60).joined(separator: " / ")) }; return r?.1
    }
    @discardableResult private static func press(_ n: String, _ area: Area = .any, then: Double = 1.2) async -> Bool {
        guard let r = find(n, area) else { return false }; if area == .rail { for s in MacSpot.around where s.title == n { MacPageModel.open?.onName = s } }
        await click(CGPoint(x: r.midX, y: r.midY)); MacPageModel.open?.still(); await wait(then); return true
    }
    /// Scrolls the panel slowly down and back up.
    private static func read(_ far: CGFloat = 620, back: Bool = true) async {
        func longest(_ v: NSView?) -> NSScrollView? { guard let v else { return nil }; return ((v as? NSScrollView).map { [$0] } ?? [] + v.subviews.compactMap(longest)).filter { $0.contentSize.width > 300 }.max { ($0.documentView?.frame.height ?? 0) < ($1.documentView?.frame.height ?? 0) } }
        guard let s = longest(w.contentView), let d = s.documentView else { return }; let room = min(far, d.frame.height - s.contentView.bounds.height); guard room > 40 else { await wait(0.6); return }
        await glide(CGPoint(x: size.width - 300, y: 520)); let y0 = s.contentView.bounds.minY
        func roll(_ a: CGFloat, _ b: CGFloat) async { let t = CACurrentMediaTime(), long = max(abs(b - a) / 620, 0.5); while true { let u = min((CACurrentMediaTime() - t) / long, 1), k = u * u * (3 - 2 * u); s.contentView.setBoundsOrigin(NSPoint(x: s.contentView.bounds.minX, y: a + (b - a) * k)); s.reflectScrolledClipView(s.contentView); if u >= 1 { break }; await wait(0.012) } }
        await roll(y0, y0 + room); await wait(0.4); if back { await roll(y0 + room, y0); await wait(0.15) }
    }

    // MARK: In the room

    private static var board: MacSceneView.Board? { func f(_ v: NSView) -> MacSceneView.Board? { v as? MacSceneView.Board ?? v.subviews.lazy.compactMap(f).first }; return w.contentView.flatMap(f) }
    private static func spot(_ p: SCNVector3) -> CGPoint { guard let b = board else { return at }; let q = b.projectPoint(p), v = b.convert(NSPoint(x: q.x, y: q.y), to: nil); return CGPoint(x: v.x, y: (w.contentView?.bounds.height ?? 0) - v.y) }
    private static func thing(_ n: String, _ high: CGFloat = 0.4) -> CGPoint? { board?.stage?.mac.movable[n].map { let b = $0.boundingBox; return spot($0.convertPosition(SCNVector3((b.min.x + b.max.x) / 2, b.max.y * high, (b.min.z + b.max.z) / 2), to: nil)) } }
    private static func hold(_ keys: [UInt16], _ time: Double) async {
        func e(_ c: UInt16, _ t: NSEvent.EventType) { if let e = NSEvent.keyEvent(with: t, location: .zero, modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, characters: "w", charactersIgnoringModifiers: "w", isARepeat: false, keyCode: c) { _ = board?.key(e) } }
        for k in keys { e(k, .keyDown) }; await wait(time); for k in keys { e(k, .keyUp) }
    }
    private static func type(_ s: String) async { for i in s.indices { MainWindow.shared.model.search = String(s[...i]); await wait(0.09) } }

    // MARK: The tour

    static func run(_ dir: URL) async {
        MainWindow.shared.show(.overview); w = MainWindow.shared.window; guard w != nil, let sc = NSScreen.main else { exit(1) }
        w.setFrame(NSRect(x: sc.visibleFrame.midX - size.width / 2, y: sc.visibleFrame.midY - size.height / 2, width: size.width, height: size.height), display: true); w.level = .floating; NSApp.activate(ignoringOtherApps: true); w.makeKeyAndOrderFront(nil); w.orderFrontRegardless()
        tape = Tape(dir.appendingPathComponent("tour.mp4"), window: w.windowNumber, size: size); await wait(4); print("in front:", NSApp.isActive, w.isKeyWindow); tape.start(); tape.point(at)
        let part = CommandLine.arguments.firstIndex(of: "--part").map { CommandLine.arguments[$0 + 1] } ?? "abcde", m = MainWindow.shared.model

        if part.contains("a") {
            tape.say("Your Mac"); await wait(1.4)
            await turn(CGPoint(x: 330, y: 560), CGPoint(x: 640, y: 540), 1.6); tape.say("From behind, only the parts you can see have names"); await turn(CGPoint(x: 330, y: 560), CGPoint(x: 560, y: 560), 1.3); await wait(1.4)
            await turn(CGPoint(x: 660, y: 560), CGPoint(x: 160, y: 580), 1.7); await wait(0.6)
            tape.say("The dashboard"); await read(760); if let r = find("Disk light", .panel) { _ = r }
            tape.say("Customize the dashboard"); await press("Customize the dashboard", then: 0.8)
            func card(_ k: DashKind) -> CGRect { let l = ConfigStore.shared.config.dashboard.all, r = DashPack.rects(l, DashEditor.width); return l.firstIndex { $0.kind == k }.map { r[$0].offsetBy(dx: DashEditor.origin.x, dy: DashEditor.origin.y) } ?? .zero }
            func mid(_ r: CGRect) -> CGPoint { CGPoint(x: r.midX, y: r.midY) }
            tape.say("Drag a card somewhere else"); await drag(mid(card(.battery)), mid(card(.storage)), 1.4)
            tape.say("Change its size"); let b = card(.battery); await click(CGPoint(x: b.maxX - 5, y: b.maxY - 5)); await wait(0.9)
            tape.say("Take one off"); let n = card(.network); await click(CGPoint(x: n.minX + 5, y: n.minY + 5)); await wait(0.9)
            tape.say("Add another one"); if let c = DashEditor.chips[.clock] { await drag(mid(c), CGPoint(x: DashEditor.origin.x + 90, y: DashEditor.origin.y + 70), 1.4) }; await wait(0.5)
            tape.say("Start over"); await press("Start over", .panel, then: 1); await press("Done", .panel, then: 1)
        }
        if part.contains("b") {
            for (name, tools, scroll) in [("Notch & camera", ["Calls", "Games & Pet"], 560.0), ("Screen", ["Switcher", "Capture", "Displays", "Wallpaper"], 420), ("Keyboard", ["Launcher", "Clipboard"], 420), ("Trackpad", ["Finger Tricks", "Haptics & Force", "Mouse & Scroll"], 380)] as [(String, [String], CGFloat)] { await tour(name, tools, scroll) }
        }
        if part.contains("c") {
            for (name, tools, scroll) in [("Speakers & mic", ["Voice & Claps", "Focus"], 200.0), ("Body", ["Motion & Body", "Lid", "Connections", "Security"], 420), ("Storage", ["Files & Apps"], 420), ("Inside", ["Fans & Heat", "Stats"], 420)] as [(String, [String], CGFloat)] { await tour(name, tools, scroll) }
            tape.say("Search every page and setting"); await press("Search", .rail, then: 0.7); await type("hover delay"); await wait(1.2); if tell { print("SEARCH", all(.any).map(\.0).joined(separator: " / ")) }
            if let r = find("Hover delay", .any) { await click(CGPoint(x: r.midX, y: r.midY)); await wait(2.4) }
        }
        if part.contains("d") {
            tape.say("Your Desk"); await press("Overview", .rail, then: 1.0); await press("Your Desk", .tools, then: 3.2)
            tape.say("Walk around with W, A, S, D"); await hold([13], 0.45); await wait(0.3); await hold([2], 0.7); await wait(0.2); await turn(CGPoint(x: 760, y: 500), CGPoint(x: 880, y: 500), 1.0); await hold([0], 0.8); await wait(0.2); await hold([13, 0], 0.35); await turn(CGPoint(x: 760, y: 500), CGPoint(x: 640, y: 500), 0.9); await hold([1], 0.6); await wait(0.8)
            tape.say("Esc goes back"); board?.stage?.stand(); DeskEditor.shared.walking = false; await wait(2.2)
            tape.say("Customize the desk: the camera locks to the front"); await press("Customize the desk", then: 2.4)
            tape.say("Drag things to where they stand"); if let p = thing("mouse") { await drag(p, spot(SCNVector3(44, 1, 26)), 1.5); await wait(0.6) }
            if tell { print("DEVICES", all(.panel).map(\.0).joined(separator: " / ")) }
            tape.say("Every device can look like yours"); await press("Keyboard", .panel, then: 1.8); await press("Mechanical", .panel, then: 2.0); await read(300)
            tape.say("Another desk, another mat"); await press("Desk", .panel, then: 0.9); if tell { print("DESK", all(.panel).map(\.0).joined(separator: " / ")) }; for t in ["Oak", "Glass", "Walnut"] { await press(t, .panel, then: 1.3) }
            tape.say("Plants, lamps, a duck"); await press("Extras", .panel, then: 0.9); if tell { print("EXTRAS", all(.panel).map(\.0).joined(separator: " / ")) }; await press("Add: Rubber duck", .panel, then: 2.0)
            if let k = board?.stage?.mac.movable.keys.first(where: { $0.hasPrefix("extra:") }), let p = thing(k, 0.7) { tape.say("Move the duck, then turn it with the knob"); await drag(p, CGPoint(x: p.x - 40, y: p.y + 190), 1.5); await wait(0.6)
                if let q = board?.stage?.knob { let a = spot(q); await drag(a, CGPoint(x: a.x + 90, y: a.y - 50), 1.2) }; await wait(0.8) }
            tape.say("Stickers for the lid"); await press("Stickers", .panel, then: 2.4); if tell { print("STICKERS", all(.panel).map(\.0).joined(separator: " / ")) }; await press("Sticker: flame", .panel, then: 1.2); await press("Sticker: star", .panel, then: 1.6)
            await press("Done", then: 2.6)
        }
        if part.contains("e") {
            tape.say("Settings, with the permissions inside"); await press("Settings", .rail, then: 1.6); await press("Permissions", .panel, then: 1.8); tape.say("Settings: Look"); await press("Look", .tools, then: 1.6); if tell { print("LOOKS", all(.any).map(\.0).joined(separator: " / ")) }; await read(900); tape.say("Settings: Menu Bar & Widgets"); await press("Menu Bar & Widgets", .tools, then: 1.6); await read(400); _ = m
            tape.say("And back to your Mac"); await press("Overview", .rail, then: 2.6)
        }
        await tape.end(); print("missed", missed); exit(0)
    }
    private static func tour(_ name: String, _ tools: [String], _ far: CGFloat) async {
        tape.say(name); guard await press(name, .rail, then: 1.9) else { return }; await extra(name); if tell { print(name.uppercased(), all(.tools).map(\.0).joined(separator: " / ")) }; await read(far)
        for t in tools { tape.say("\(name): \(t)"); if await press(t, .tools, then: 1.5) { await extra(t); await read(min(far, 260)) } }
    }
    /// Something to pick on a page: the Mac shows it.
    private static func extra(_ n: String) async { for t in ["Notch & camera": ["Island", "Bubbles", "Notch"], "Wallpaper": ["Aurora", "Tide"], "Haptics & Force": ["Zip", "Ribs"]][n] ?? [] { await press(t, .panel, then: 1.1) } }
}

/// Takes thirty pictures a second of one window, and puts the pointer and a line of words on them.
final class Tape: @unchecked Sendable {
    private let out: AVAssetWriter, input: AVAssetWriterInput, pixels: AVAssetWriterInputPixelBufferAdaptor, number: Int, size: CGSize, frame = CGSize(width: 1600, height: 1080)
    private let q = DispatchQueue(label: "film", qos: .userInteractive), lock = NSLock(); private var clock: DispatchSourceTimer?, began = 0.0, count = 0
    private var spot = CGPoint.zero, down = false, pressed = 0.0, words = "", said = 0.0
    private let arrow = NSCursor.arrow.image.cgImage(forProposedRect: nil, context: nil, hints: nil), hot = NSCursor.arrow.hotSpot, arrowSize = NSCursor.arrow.image.size
    private typealias Make = @convention(c) (CGRect, CFArray, UInt32) -> Unmanaged<CGImage>?
    private let make: Make?

    init(_ url: URL, window: Int, size: CGSize) {
        try? FileManager.default.removeItem(at: url); out = try! AVAssetWriter(outputURL: url, fileType: .mp4); number = window; self.size = size
        input = AVAssetWriterInput(mediaType: .video, outputSettings: [AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: 1600, AVVideoHeightKey: 1080, AVVideoCompressionPropertiesKey: [AVVideoAverageBitRateKey: 7_000_000, AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel]]); input.expectsMediaDataInRealTime = true
        pixels = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA, kCVPixelBufferWidthKey as String: 1600, kCVPixelBufferHeightKey as String: 1080]); out.add(input)
        make = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "CGWindowListCreateImageFromArray").map { unsafeBitCast($0, to: Make.self) }
    }
    func point(_ p: CGPoint) { lock.withLock { spot = p } }
    func press(_ v: Bool) { lock.withLock { down = v; if v { pressed = CACurrentMediaTime() } } }
    func say(_ s: String) { lock.withLock { words = s; said = CACurrentMediaTime() } }
    func start() { out.startWriting(); out.startSession(atSourceTime: .zero); began = CACurrentMediaTime(); let t = DispatchSource.makeTimerSource(queue: q); t.schedule(deadline: .now(), repeating: 1.0 / 30, leeway: .milliseconds(1)); t.setEventHandler { [weak self] in self?.take() }; t.resume(); clock = t }
    func end() async { clock?.cancel(); q.sync {}; input.markAsFinished(); await out.finishWriting(); print("frames", count, "seconds", Int(CACurrentMediaTime() - began), out.status == .completed ? "written" : "failed \(String(describing: out.error))") }

    private func take() {
        guard input.isReadyForMoreMediaData, let pool = pixels.pixelBufferPool else { return }; var refs = [UnsafeRawPointer(bitPattern: number)]
        guard let l = CFArrayCreate(nil, &refs, 1, nil), let i = make?(.null, l, 1 << 0 | 1 << 4)?.takeRetainedValue() else { return }
        let now = CACurrentMediaTime(); var b: CVPixelBuffer?; CVPixelBufferPoolCreatePixelBuffer(nil, pool, &b); guard let b else { return }; CVPixelBufferLockBaseAddress(b, []); defer { CVPixelBufferUnlockBaseAddress(b, []) }
        guard let c = CGContext(data: CVPixelBufferGetBaseAddress(b), width: 1600, height: 1080, bitsPerComponent: 8, bytesPerRow: CVPixelBufferGetBytesPerRow(b), space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue) else { return }
        let (p, d, t, s, st) = lock.withLock { (spot, down, pressed, words, said) }, x0 = (frame.width - size.width) / 2, y0 = frame.height - 26 - size.height
        c.setFillColor(CGColor(srgbRed: 0.075, green: 0.07, blue: 0.065, alpha: 1)); c.fill(CGRect(origin: .zero, size: frame)); c.draw(i, in: CGRect(x: x0, y: y0, width: size.width, height: size.height))
        let at = CGPoint(x: x0 + p.x, y: y0 + size.height - p.y), age = now - t
        if d || age < 0.45 { let r = d ? 17.0 : 17 + age * 34; c.setStrokeColor(CGColor(srgbRed: 1, green: 0.42, blue: 0.17, alpha: d ? 0.95 : max(0, 0.95 - age * 2.1))); c.setLineWidth(3.5); c.strokeEllipse(in: CGRect(x: at.x - r, y: at.y - r, width: r * 2, height: r * 2)) }
        if let arrow { let k = 1.5; c.draw(arrow, in: CGRect(x: at.x - hot.x * k, y: at.y - (arrowSize.height - hot.y) * k, width: arrowSize.width * k, height: arrowSize.height * k)) }
        let line = CTLineCreateWithAttributedString(NSAttributedString(string: s, attributes: [.font: NSFont.systemFont(ofSize: 30, weight: .bold), .foregroundColor: NSColor(srgbRed: 1, green: 0.93, blue: 0.82, alpha: min((now - st) * 5, 1))])), wide = CTLineGetTypographicBounds(line, nil, nil, nil)
        c.textPosition = CGPoint(x: (frame.width - wide) / 2, y: 41); CTLineDraw(line, c)
        if pixels.append(b, withPresentationTime: CMTime(seconds: now - began, preferredTimescale: 600)) { count += 1 }
    }
}
