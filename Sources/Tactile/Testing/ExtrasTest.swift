import AppKit
import AVFoundation
import PDFKit
import SwiftUI

/// The newer features: everything that can be decided without hands, faces or a second Mac.
enum ExtrasTest {
    typealias Check = (String, Bool, Any) -> Void
    static func run(_ report: @escaping Check) {
        func ok(_ n: String, _ v: Bool, _ g: Any = "") { report(n, v, g) }
        // `--new a`, `--new b`: halves that can run beside each other
        let i = CommandLine.arguments.firstIndex(of: "--new"), half = i.flatMap { CommandLine.arguments.indices.contains($0 + 1) ? CommandLine.arguments[$0 + 1] : nil }
        if half != "b" { screen(ok); keys(ok); body(ok); fingers(ok); sound(ok) }
        if half != "a" { face(ok); machine(ok); files(ok); fun(ok) }
    }
    private static func bitmap(_ w: Int, _ h: Int, _ f: (CGContext) -> Void) -> CGImage {
        let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        c.setFillColor(.white); c.fill(CGRect(x: 0, y: 0, width: w, height: h)); f(c); return c.makeImage()!
    }

    private static func screen(_ ok: Check) {
        for (f, w) in [(ColourFormat.hex, "#FF7A3D"), (.rgb, "rgb(255, 122, 61)"), (.hsl, "hsl(19, 100%, 62%)")] { let s = ColourPicker.write(1, 122 / 255, 61 / 255, f); ok("colour \(f)", s == w, s) }
        ok("grey hsl", ColourPicker.write(0.5, 0.5, 0.5, .hsl) == "hsl(0, 0%, 50%)", "")
        // a page of noise, scrolled under a fixed bar
        var r = SeededRandom(seed: 3); let page = bitmap(300, 1500) { c in for i in 0..<900 { c.setFillColor(gray: r.next(), alpha: 1); c.fill(CGRect(x: r.next() * 280, y: Double(i) * 1.66, width: 20 + r.next() * 120, height: 5 + r.next() * 9)) } }
        func shot(_ y: Int) -> CGImage { bitmap(300, 500) { c in c.draw(page.cropping(to: CGRect(x: 0, y: y, width: 300, height: 440))!, in: CGRect(x: 0, y: 20, width: 300, height: 440)); c.setFillColor(gray: 0.2, alpha: 1); c.fill(CGRect(x: 0, y: 460, width: 300, height: 40)); c.fill(CGRect(x: 0, y: 0, width: 300, height: 20)) } }
        let shots = [0, 170, 390].map(shot), maps = shots.compactMap { RowMap($0) }, st = Stitcher.still(maps[0], maps[1])
        ok("stitch finds the bars", abs(st.top - 40) < 6 && abs(st.bottom - 20) < 6, st)
        let m1 = Stitcher.moved(maps[0], maps[1], top: st.top, bottom: st.bottom), m2 = Stitcher.moved(maps[1], maps[2], top: st.top, bottom: st.bottom)
        ok("stitch finds the way", m1 == 170 && m2 == 220, "\(m1 ?? -1) \(m2 ?? -1)"); ok("stitch stands still", Stitcher.moved(maps[0], maps[0], top: st.top, bottom: st.bottom) == 0, "")
        if let j = Stitcher.join(shots, moves: [170, 220], top: st.top, bottom: st.bottom) { ok("stitch height", j.height == 890, j.height); let want = bitmap(300, 890) { c in c.draw(page.cropping(to: CGRect(x: 0, y: 0, width: 300, height: 830))!, in: CGRect(x: 0, y: 20, width: 300, height: 830)); c.setFillColor(gray: 0.2, alpha: 1); c.fill(CGRect(x: 0, y: 850, width: 300, height: 40)); c.fill(CGRect(x: 0, y: 0, width: 300, height: 20)) }
            let a = PixelGrid(j)!, b = PixelGrid(want)!; let bad = zip(a.px, b.px).filter { abs(Int($0) - Int($1)) > 8 }.count; ok("stitch is seamless", bad < a.px.count / 500, bad) } else { ok("stitch joins", false, "") }
        let box = PixelGrid(bitmap(200, 100) { c in c.setFillColor(.black); c.fill(CGRect(x: 40, y: 0, width: 4, height: 100)); c.fill(CGRect(x: 150, y: 0, width: 4, height: 100)); c.fill(CGRect(x: 0, y: 80, width: 200, height: 2)) })!
        ok("measures a gap", box.space(100, 60) == CGRect(x: 44, y: 20, width: 106, height: 80), box.space(100, 60) as Any); ok("measures nothing outside", box.space(-1, 5) == nil, "")
        ok("wifi code", FoundCode.wifi("WIFI:T:WPA;S:My Home;P:a\\;b\\:c;;") == ["T": "WPA", "S": "My Home", "P": "a;b:c"], FoundCode.wifi("WIFI:T:WPA;S:My Home;P:a\\;b\\:c;;"))
        let q = CIFilter(name: "CIQRCodeGenerator")!; q.setValue(Data("https://example.com/a?b=1".utf8), forKey: "inputMessage"); let ci = q.outputImage!.transformed(by: CGAffineTransform(scaleX: 8, y: 8))
        let code = CodeReader.read(bitmap(500, 500) { c in c.interpolationQuality = .none; c.draw(CIContext().createCGImage(ci, from: ci.extent)!, in: CGRect(x: 80, y: 80, width: 340, height: 340)) })
        ok("reads a QR code", code.first?.text == "https://example.com/a?b=1" && code.first?.story.link?.host == "example.com", code)
        let words = bitmap(900, 200) { c in NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(cgContext: c, flipped: false); ("Tactile reads this line" as NSString).draw(at: NSPoint(x: 40, y: 80), withAttributes: [.font: NSFont.systemFont(ofSize: 54), .foregroundColor: NSColor.black]); NSGraphicsContext.restoreGraphicsState() }
        ok("reads text", TextReader.text(TextReader.read(words)).contains("Tactile reads this line"), TextReader.text(TextReader.read(words)))
        let sheet = Scanner.Sheet(raw: words); if let d = Scanner.pdf([sheet, sheet]), let p = PDFDocument(data: d) { ok("scan makes a PDF", p.pageCount == 2, p.pageCount); ok("scan can be searched", p.string?.contains("Tactile") == true, p.string ?? "") } else { ok("scan makes a PDF", false, "") }
        ok("ddc packet", DDC.packet([0x01, 0x10]) == [0x82, 0x01, 0x10, 0xAC] && DDC.packet([0x03, 0x10, 0, 50]) == [0x84, 0x03, 0x10, 0, 50, 0x9A], DDC.packet([0x01, 0x10]))
        var a: [UInt8] = [0x6E, 0x88, 0x02, 0, 0x10, 0, 0, 100, 0, 62]; a.append(a.reduce(0x50, ^)); let v = DDC.parse(a, 0x10); ok("ddc answer", v?.now == 62 && v?.most == 100, v as Any); a[9] = 63; ok("ddc bad answer", DDC.parse(a, 0x10) == nil, "")
        ok("ddc port", DDC.port("IOService:/A/disp0@1/dispext0@89/x") != nil, "")
        let sc = NSRect(x: 0, y: 0, width: 1000, height: 700)
        ok("near a hidden Dock", DockPreviews.nearDock(NSPoint(x: 500, y: 50), sc, sc, side: "bottom", tile: 72) && !DockPreviews.nearDock(NSPoint(x: 500, y: 90), sc, sc, side: "bottom", tile: 72) && DockPreviews.nearDock(NSPoint(x: 980, y: 400), sc, sc, side: "right", tile: 72) && !DockPreviews.nearDock(NSPoint(x: 10, y: 400), sc, sc, side: "right", tile: 72), "")
        ok("green button corner", GreenButton.inCorner(CGPoint(x: 60, y: 15), CGRect(x: 0, y: 0, width: 800, height: 600)) && !GreenButton.inCorner(CGPoint(x: 400, y: 15), CGRect(x: 0, y: 0, width: 800, height: 600)), "")
    }
    private static func keys(_ ok: Check) {
        ok("keyboard has every key once", Set(KeyMap.keys.map(\.code)).count == KeyMap.keys.count && KeyMap.keys.count == 77, KeyMap.keys.count)
        for y in Set(KeyMap.keys.map(\.y)) where y != 5.22 { let e = KeyMap.keys.filter { $0.y == y }.map { $0.x + $0.w }.max()!; ok("row \(y) is full", abs(e - (y == 0 ? 13.5 : 14.5)) < 0.01, e) }
        ok("left and right", KeyMap.place(0)! < 0.3 && KeyMap.place(36)! > 0.8 && KeyMap.place(999) == nil, "")
        ok("modifier signs", KeyMap.modifiers([.maskCommand, .maskShift]) == ["⇧", "⌘"], KeyMap.modifiers([.maskCommand, .maskShift]))
        for p in KeySoundPack.allCases { for k in KeyVoice.Key.allCases { let s = KeyVoice.make(p, k, down: true, seed: 1); ok("sound \(p) \(k)", s.count > 400 && s.allSatisfy { $0.isFinite && abs($0) <= 1 } && (s.map { abs($0) }.max() ?? 0) > 0.08 && abs(s.last!) < 0.05, "\(s.count) \(s.map { abs($0) }.max() ?? 0) \(s.last ?? 0)") } }
        for s in KeyLightStyle.allCases { let l = stride(from: 0.0, to: 4, by: 0.05).map { KeyLights.level(s, since: $0, energy: 0.6, base: 0.5) }; ok("light \(s)", l.allSatisfy { $0 >= 0 && $0 <= 1 }, l) }
        ok("hold quit skips", HoldQuit.skipped("Finder, notes ", "Notes") && !HoldQuit.skipped("Finder", "Mail") && !HoldQuit.skipped("", "Mail"), "")
        ok("force words", TypingForce.score(0) == 0 && TypingForce.score(250) > 99 && TypingForce.word(TypingForce.score(20)) == "Feather" || TypingForce.score(20) < 50, TypingForce.score(20))
        // the whole way from a key to the screen, with keys nobody pressed
        do {
            let was = ConfigStore.shared.config.keyboard, x = KeyboardExtras.shared; func rest(_ t: Double) { RunLoop.main.run(until: Date().addingTimeInterval(t)) }
            func key(_ c: CGKeyCode, _ f: CGEventFlags, _ down: Bool = true) { if let e = CGEvent(keyboardEventSource: nil, virtualKey: c, keyDown: down) { e.flags = f; _ = KeyTap.shared.handle(down ? .keyDown : .keyUp, e) } }
            ConfigStore.shared.config.keyboard.showKeys = true; ConfigStore.shared.config.keyboard.board = true; x.start(); rest(0.3)
            key(0, []); ok("plain letters stay private", x.chips.isEmpty, x.chips); key(21, [.maskCommand, .maskShift]); ok("a shortcut is shown", x.chips.last?.keys == ["⇧", "⌘", "4"], x.chips.last?.keys as Any)
            ok("the screen keyboard sinks a key", x.pressed.contains(21), x.pressed); key(21, [], false); ok("and lets it up", !x.pressed.contains(21), x.pressed); ConfigStore.shared.config.keyboard = was; rest(0.2)
        }
        let long = "Hello 👩‍👩‍👧 world, this is a fairly long line é"; let p = Dictation.pieces(long); ok("typing in pieces", String(decoding: p.flatMap { $0 }, as: UTF16.self) == long && p.allSatisfy { $0.count <= 18 && !$0.isEmpty }, p.map(\.count))
        for x in VoiceEffect.allCases { let e = AVAudioEngine(), n = AVAudioPlayerNode(), f = AVAudioFormat(standardFormatWithSampleRate: 48000, channels: 1)!; e.attach(n); ok("voice \(x) wires up", VoiceChanger.wire(e, from: n, format: f, x, 0.6), "")
            // plays a hum through it without a loudspeaker
            guard (try? e.enableManualRenderingMode(.offline, format: AVAudioFormat(standardFormatWithSampleRate: 48000, channels: 2)!, maximumFrameCount: 4096)) != nil, (try? e.start()) != nil else { ok("voice \(x) renders", false, ""); continue }
            let b = AVAudioPCMBuffer(pcmFormat: f, frameCapacity: 48000)!; b.frameLength = 48000; for i in 0..<48000 { b.floatChannelData![0][i] = Float(sin(Double(i) * 2 * .pi * 180 / 48000) * 0.4) }
            n.scheduleBuffer(b, at: nil); n.play(); let o = AVAudioPCMBuffer(pcmFormat: e.manualRenderingFormat, frameCapacity: 4096)!; var peak: Float = 0
            for _ in 0..<11 { _ = try? e.renderOffline(4096, to: o); for i in 0..<Int(o.frameLength) { peak = max(peak, abs(o.floatChannelData![0][i])) } }; ok("voice \(x) can be heard", peak > 0.02 && peak.isFinite, peak); e.stop() }
        let sc = VoiceMic.script("/Applications/It's/x"); ok("microphone script", sc.contains("'/Applications/It'\\''s/x'") && sc.contains("root:wheel"), sc)
    }
    private static func body(_ ok: Check) {
        var r = SeededRandom(seed: 5); let rate = 100.0
        for bpm in [54.0, 72, 96, 130] {
            var ax = [[Double]](repeating: [], count: 3); for i in 0..<Int(rate * 20) { let t = Double(i) / rate, p = (t * bpm / 60).truncatingRemainder(dividingBy: 1) * 60 / bpm; let beat = exp(-pow((p - 0.1) / 0.03, 2)) * sin(p * 2 * .pi * 9) * 0.0012; for k in 0..<3 { ax[k].append((k == 2 ? -1 : 0) + (k == 2 ? beat : beat * 0.3) + (r.next() - 0.5) * 0.0006 + sin(t * 1.6) * 0.002) } }
            let f = Heartbeat.rate(ax, rate: rate); ok("pulse of \(Int(bpm))", f.map { abs($0.bpm - bpm) < 4 } ?? false, f as Any)
        }
        let still = (0..<3).map { _ in (0..<2000).map { _ in (r.next() - 0.5) * 0.0006 } }; ok("a desk has no pulse", Heartbeat.rate(still, rate: rate).map { $0.sure < 0.3 } ?? true, Heartbeat.rate(still, rate: rate) as Any)
        var d = DropBrain(); var hits: [(force: Double, fall: Double)] = []
        for i in 0..<400 { let t = Double(i) / 200, falling = t > 0.5 && t < 0.8, land = t >= 0.8 && t < 0.83; if let h = d.step(falling ? 0.05 : land ? 4 : 1, change: falling ? 0.95 : land ? 3 : 0.01, t: t) { hits.append(h) } }
        ok("sees a fall", hits.count == 1 && abs(hits[0].fall - 0.3) < 0.03 && hits[0].force == 3, hits); ok("knows how far", abs(Knockdown(at: Date(), force: 3, fall: 0.3).height - 44) < 1, "")
        var bus = BumpyBrain(), when: Double?; for i in 0..<200 { let t = Double(i) / 2; if bus.step(40, t), when == nil { when = t } }; ok("takes a while to call it bumpy", (when ?? 0) > 7 && (when ?? 99) < 14, when as Any); var off: Double?; for i in 200..<400 { let t = Double(i) / 2; if !bus.step(1, t), off == nil { off = t } }; ok("and longer to call it smooth", (off ?? 0) > 120, off as Any)
        ok("bigger mode", BodyLab.bigger((1728, 1117, 3456), [(1728, 1117, 3456), (1496, 967, 2992), (1312, 848, 2624), (1024, 768, 2048), (1496, 967, 1496)]) == 1, "")
    }
    private static func fingers(_ ok: Check) {
        ok("soft and hard", SqueezeBrain.hard([20, 90, 22]) == [false, true, false], SqueezeBrain.hard([20, 90, 22]) as Any); ok("light hands too", SqueezeBrain.hard([5, 6, 14, 5]) == [false, false, true, false], ""); ok("all the same is nothing", SqueezeBrain.hard([50, 55, 52]) == nil && SqueezeBrain.hard([10, 90]) == nil, "")
        var s = SqueezeBrain(), row: [Double]?; for (k, p) in [30.0, 120, 28].enumerated() { let t = Double(k) * 0.4; _ = s.step(fingers: 2, pressure: p * 0.5, t: t); _ = s.step(fingers: 2, pressure: p, t: t + 0.05); if let r = s.step(fingers: 0, pressure: 0, t: t + 0.15) { row = r } }; ok("not finished yet", row == nil, ""); row = s.step(fingers: 0, pressure: 0, t: 2.2); ok("reads a squeeze", row == [30, 120, 28], row as Any)
        var w = WheelBrain(); let five = (0..<5).map { CGPoint(x: 0.3 + Double($0) * 0.1, y: 0.5) }; var opened = 0; for i in 0..<60 { if w.step(five, Double(i) / 60) { opened += 1 } }; ok("wheel opens once", opened == 1, opened)
        w = WheelBrain(); opened = 0; for i in 0..<60 { if w.step(five.map { CGPoint(x: $0.x, y: $0.y + Double(i) * 0.01) }, Double(i) / 60) { opened += 1 } }; ok("not for a swipe", opened == 0, opened); _ = w.step([], 2)
        ok("slices", AppWheel.slice(CGPoint(x: 0, y: -100), 8) == 0 && AppWheel.slice(CGPoint(x: 100, y: 0), 8) == 2 && AppWheel.slice(CGPoint(x: 0, y: 100), 8) == 4 && AppWheel.slice(CGPoint(x: -100, y: 0), 8) == 6 && AppWheel.slice(CGPoint(x: 10, y: 10), 8) == nil, "")
        let scr = CGRect(x: 0, y: 0, width: 1000, height: 800), l = LineUp.lines(CGRect(x: 401, y: 100, width: 200, height: 200), [CGRect(x: 100, y: 100, width: 300, height: 500)], scr); ok("lines up", l == [.init(vertical: true, at: 400), .init(vertical: false, at: 100), .init(vertical: true, at: 500)], l); ok("not lined up", LineUp.lines(CGRect(x: 420, y: 130, width: 211, height: 200), [CGRect(x: 100, y: 100, width: 300, height: 500)], scr).isEmpty, "")
        for t in HapticTexture.allCases where t.beat == nil && t != .off { var k = TextureWalker(); var n = 0; for i in 0..<400 { if k.move(to: CGPoint(x: Double(i) * 0.004, y: 0.5), dt: 0.008, texture: t, spacing: 1, strength: 0.7) != nil { n += 1 } }; ok("texture \(t) can be felt", n > 3 && n < 260, n) }
        func P(_ l: [(Double, Double)]) -> [CGPoint] { l.map { CGPoint(x: $0.0, y: $0.1) } }
        let o: [CGPoint] = (0...24).map { k in let a = Double(k) / 24 * 2 * Double.pi; return CGPoint(x: 1.02 + 0.09 * cos(a), y: 0.5 + 0.2 * sin(a)) }
        var hello: [[CGPoint]] = [P([(0.1, 0.3), (0.105, 0.7)]), P([(0.1, 0.5), (0.24, 0.49)]), P([(0.24, 0.3), (0.245, 0.7)])]
        hello += [P([(0.35, 0.3), (0.35, 0.7), (0.49, 0.7)]), P([(0.35, 0.3), (0.48, 0.3)]), P([(0.35, 0.5), (0.46, 0.5)])]
        hello += [P([(0.58, 0.3), (0.585, 0.7), (0.7, 0.695)]), P([(0.78, 0.3), (0.78, 0.7), (0.9, 0.7)]), o]
        ok("handwriting is read", Handwriting.read(hello)?.uppercased() == "HELLO", Handwriting.read(hello) as Any); let hi = [P([(0.1, 0.2), (0.1, 0.8)]), P([(0.1, 0.5), (0.3, 0.5)]), P([(0.3, 0.2), (0.3, 0.8)]), P([(0.42, 0.45), (0.42, 0.8)]), P([(0.42, 0.27), (0.42, 0.29)])]; ok("two letters are read", Handwriting.read(hi) == "Hi", Handwriting.read(hi) as Any); ok("no strokes, no words", Handwriting.read([]) == nil, "")
    }
    private static func face(_ ok: Check) {
        var s = Steady(up: 1, down: 2), flips: [Double] = []; for i in 0..<100 { let t = Double(i) / 10; if s.step(t > 1 && t < 5 || t == 0.5, t) { flips.append(t) } }; ok("steady", flips.count == 2 && abs(flips[0] - 2.1) < 0.15 && abs(flips[1] - 7) < 0.15, flips)
        ok("distance", abs(FaceReader.distance(0.12, scale: 6) - 50) < 0.01 && FaceReader.distance(0, scale: 6) == 0, "")
        var h = HeadStick(); for _ in 0..<20 { _ = h.step(CGPoint(x: 0.02, y: -0.7), speed: 1) }; ok("head at rest", h.ready && h.step(CGPoint(x: 0.03, y: -0.7), speed: 1) == .zero, ""); var v = CGPoint.zero; for _ in 0..<10 { v = h.step(CGPoint(x: 0.3, y: -0.7), speed: 1) }; ok("head turned right", v.x > 200 && v.y == 0, v); for _ in 0..<30 { v = h.step(CGPoint(x: 0.02, y: -0.5), speed: 1) }; ok("head up", v.y < -100 && abs(v.x) < 1, v)
        func sign(_ p: (Double) -> Double, _ y: (Double) -> Double) -> [NodBrain.Sign] { var b = NodBrain(), o: [NodBrain.Sign] = []; for i in 0..<125 { let t = Double(i) / 25; if let s = b.step(pitch: t > 1 && t < 2.4 ? p(t - 1) : 0, yaw: t > 1 && t < 2.4 ? y(t - 1) : 0, t: t) { o.append(s) } }; return o }
        ok("nod", sign({ sin($0 * 9) * 0.2 }, { _ in 0.01 }) == [.nod], sign({ sin($0 * 9) * 0.2 }, { _ in 0.01 })); ok("shake", sign({ _ in 0.02 }, { sin($0 * 9) * 0.3 }) == [.shake], ""); ok("looking down isn't a nod", sign({ min($0, 0.5) }, { _ in 0 }).isEmpty, ""); ok("looking round isn't a shake", sign({ _ in 0 }, { sin($0 * 2.2) * 0.6 }).isEmpty, "")
        ok("air ink is mirrored", AirDraw.place(CGPoint(x: 0.7, y: 0.5)).x < 0.3 && AirDraw.place(CGPoint(x: 0.5, y: 0.8)).y < 0.2 && AirDraw.place(CGPoint(x: 0.5, y: 0.5)) == CGPoint(x: 0.5, y: 0.5), "")
        ok("hands", Hand.of(index: true, middle: true, ring: false, little: false) == .scissors && Hand.of(index: false, middle: false, ring: false, little: false) == .rock && Hand.of(index: true, middle: true, ring: true, little: true) == .paper && Hand.of(index: true, middle: false, ring: false, little: false) == nil, "")
        ok("who wins", Hand.allCases.allSatisfy { a in Hand.allCases.filter { a.beats($0) }.count == 1 && !a.beats(a) }, "")
        let t = DailyPhoto.fit(CGPoint(x: 200, y: 300), CGPoint(x: 320, y: 340), side: 720), a = CGPoint(x: 200, y: 300).applying(t), b = CGPoint(x: 320, y: 340).applying(t); ok("eyes stay put", hypot(a.x - 273.6, a.y - 417.6) < 0.5 && hypot(b.x - 446.4, b.y - 417.6) < 0.5, "\(a) \(b)")
        var cal = Calendar(identifier: .gregorian); cal.timeZone = .current; let noon = cal.date(from: DateComponents(year: 2026, month: 12, day: 28, hour: 12))!; ok("daily picture", DailyPhoto.due(noon, hour: 9, has: [], asked: "") && !DailyPhoto.due(noon, hour: 13, has: [], asked: "") && !DailyPhoto.due(noon, hour: 9, has: ["2026-12-28"], asked: "") && !DailyPhoto.due(noon, hour: 9, has: [], asked: "2026-12-28"), "")
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-\(UUID())"); try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); defer { try? FileManager.default.removeItem(at: dir) }
        let pics = (0..<4).map { i in bitmap(240, 240) { c in c.setFillColor(red: Double(i) / 4, green: 0.4, blue: 0.7, alpha: 1); c.fill(CGRect(x: 0, y: 0, width: 240, height: 240)) } }, u = dir.appendingPathComponent("a.mp4"); ok("time-lapse film", DailyPhoto.write(pics, to: u) && ((try? FileManager.default.attributesOfItem(atPath: u.path)[.size] as? Int) ?? 0)! > 800, "")
        for f in BoothFilter.allCases { let i = Booth.dress(CIImage(cgImage: pics[2]), f); ok("booth look \(f)", !i.extent.isEmpty, "") }
    }
    private static func machine(_ ok: Check) {
        for t in FanTune.all { let s = t.notes.compactMap(\.0).map { FanTune.share($0, min: 1200, max: 5700) }; ok("tune \(t.id)", s.allSatisfy { $0 >= 0 && $0 <= 1 }, s); let top = t.notes.compactMap(\.0).max()!; ok("tune \(t.id) fits", max(1200 * 1.15, 5700 * 0.42) * pow(2, Double(top) / 12) <= 5700 * 1.001, top) }
        let a = HomeNetwork.arp("? (192.168.1.1) at 3c:22:fb:1:2:3 on en0 ifscope [ethernet]\n? (192.168.1.9) at (incomplete) on en0 ifscope [ethernet]\n? (224.0.0.251) at 1:0:5e:0:0:fb on en0 ifscope permanent [ethernet]\n? (10.0.0.4) at aa:bb:cc:dd:ee:f on en5 ifscope [ethernet]", on: "en0"); ok("neighbours", a.map(\.mac) == ["3c:22:fb:01:02:03"] && a[0].ip == "192.168.1.1", a)
        ok("hidden address", HomeNetwork.hidden("aa:bb:cc:dd:ee:0f") && !HomeNetwork.hidden("3c:22:fb:01:02:03"), ""); ok("small network only", HomeNetwork.range("10.1.2.3").count == 253 && HomeNetwork.range("fe80::1").isEmpty, "")
        let c = AppTraffic.parse("p12\nf5\nn192.168.1.5:51234->17.57.146.20:443\nn[2001:db8::1]:5->[2001:db8::2]:443\nn*:7000\nn127.0.0.1:1->127.0.0.1:2"); ok("connections", c.map(\.ip) == ["17.57.146.20", "2001:db8::2"] && c[0].port == "443", c)
        let p = PodSignal([0x4C, 0, 7, 0x19, 1, 0x0E, 0x20, 0x2B, 0x98, 0x06, 0]); ok("airpods", p?.model == "AirPods Pro" && p?.left == 80 && p?.right == 90 && p?.box == 60, p as Any); ok("other things aren't airpods", PodSignal([0x4C, 0, 0x10, 5, 1, 2, 3, 4, 5, 6, 7]) == nil && PodSignal([1, 2]) == nil, "")
        ok("nearer is hotter", PodFinder.near(-40) == 1 && PodFinder.near(-95) == 0 && PodFinder.near(-60) > PodFinder.near(-80), "")
        var b = [UInt8](repeating: 0, count: 512); b[1] = 0x36; b[2] = 1; b[3] = 100; b[5] = 7; b[48] = 2; b[160] = 0; let h = DriveHealth(b); ok("drive health", h?.heat == 37 && h?.left == 93 && h?.written == 1_024_000 && h?.word == "Healthy", h as Any); b[160] = 3; ok("drive in trouble", DriveHealth(b)?.word == "Make a backup now", ""); ok("no answer", DriveHealth([UInt8](repeating: 0, count: 512)) == nil, "")
    }
    private static func files(_ ok: Check) {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-\(UUID())"); try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); defer { try? FileManager.default.removeItem(at: dir) }
        let png = dir.appendingPathComponent("Holiday.png"); let img = bitmap(1200, 800) { c in c.setFillColor(red: 1, green: 0.5, blue: 0.2, alpha: 1); c.fill(CGRect(x: 100, y: 100, width: 600, height: 400)) }; try? NSBitmapImageRep(cgImage: img).representation(using: .png, properties: [:])!.write(to: png)
        let txt = dir.appendingPathComponent("Letter.txt"); try? String(repeating: "Dear reader, this is a line of a letter.\n", count: 90).write(to: txt, atomically: true, encoding: .utf8)
        let film = dir.appendingPathComponent("Clip.mp4"); _ = DailyPhoto.write((0..<5).map { i in bitmap(320, 240) { c in c.setFillColor(red: 0, green: Double(i) / 5, blue: 1, alpha: 1); c.fill(CGRect(x: i * 40, y: 40, width: 80, height: 80)) } }, to: film)
        let wav = dir.appendingPathComponent("Hum.wav"); do { let f = AVAudioFormat(standardFormatWithSampleRate: 44100, channels: 1)!, o = try AVAudioFile(forWriting: wav, settings: f.settings); let b = SoundPool.buffer((0..<44100).map { Float(sin(Double($0) * 0.05) * 0.3) }); try o.write(from: b) } catch {}
        func go(_ u: URL, _ t: Target, side: Double = 0) -> [URL]? { var r: [URL]?, done = false; Task.detached { r = try? await Converter.run(u, to: t, quality: 0.7, side: side); done = true }; let end = Date().addingTimeInterval(25); while !done, Date() < end { RunLoop.main.run(until: Date().addingTimeInterval(0.01)) }; return r }
        for t in Kind.picture.targets where t != .txt { let r = go(png, t); ok("picture to \(t.label)", r?.count == 1 && FileManager.default.fileExists(atPath: r![0].path) && r![0].pathExtension == t.ext, r as Any) }
        if let r = go(png, .jpg, side: 300)?.first, let i = CGImage.load(r) { ok("made smaller", max(i.width, i.height) == 300, i.width); ok("never over another", r.lastPathComponent == "Holiday 2.jpg", r.lastPathComponent) } else { ok("made smaller", false, "") }
        for t in Kind.paper.targets where t != .txt { let r = go(txt, t); ok("letter to \(t.label)", r?.count == 1, r as Any); if t == .pdf, let u = r?.first, let d = PDFDocument(url: u) { ok("letter has pages", d.pageCount > 1 && d.string?.contains("Dear reader") == true, d.pageCount); let g = go(u, .pages)?.first; ok("pdf to pictures", g.map { ((try? FileManager.default.contentsOfDirectory(atPath: $0.path)) ?? []).count == d.pageCount } ?? false, g as Any); ok("pdf to text", go(u, .txt).flatMap { try? String(contentsOf: $0[0], encoding: .utf8) }?.contains("Dear reader") == true, "") } }
        for t in [Target.gif, .small] { ok("film to \(t.label)", go(film, t)?.count == 1, "") }; ok("sound to M4A", go(wav, .m4a)?.count == 1, ""); ok("originals stay", FileManager.default.fileExists(atPath: png.path) && FileManager.default.fileExists(atPath: txt.path), ""); ok("no nonsense", go(png, .mp4) == nil && Kind.of(URL(fileURLWithPath: "/a.zip")) == nil, "")
        for (f, w) in [("com.example.app", true), ("com.example.app.plist", true), ("ABCDE12345.com.example.app", true), ("group.com.example.app", true), ("Example", false), ("com.example.apple", nil), ("com.example", nil), ("Examples", nil), ("com.other.app", nil)] as [(String, Bool?)] { ok("leftover \(f)", Leftovers.match(f, id: "com.example.app", name: "Example") == w, "") }
        ok("no wide matches", Leftovers.match("Go", id: "x", name: "Go") == nil && Leftovers.match("com.apple.x", id: "com", name: "Zed") == nil, ""); ok("keeps macOS", !Uninstaller.allowed("/System/Applications/Mail.app", "com.apple.mail") && !Uninstaller.allowed("/Applications/Safari.app", "com.apple.Safari") && Uninstaller.allowed("/Applications/X.app", "com.example.x"), "")
        let lib = dir.appendingPathComponent("Library"); for p in ["Caches/com.example.app", "Preferences", "Application Support/Example", "Application Support/Other"] { try? FileManager.default.createDirectory(at: lib.appendingPathComponent(p), withIntermediateDirectories: true) }; try? Data(count: 9000).write(to: lib.appendingPathComponent("Caches/com.example.app/a")); try? Data(count: 10).write(to: lib.appendingPathComponent("Preferences/com.example.app.plist"))
        let f = Leftovers.find(id: "com.example.app", name: "Example", library: lib); ok("finds leftovers", f.count == 3 && f.filter(\.sure).count == 2 && f[0].size >= 9000, f.map(\.url.lastPathComponent))
        var b = LockBrain(); ok("locked", b.needs("a", locked: ["a"], after: 60, 0), ""); b.unlock("a", 1); ok("open for a while", !b.needs("a", locked: ["a"], after: 60, 30), ""); b.left("a", 40); ok("still open", !b.needs("a", locked: ["a"], after: 60, 95), ""); b.left("a", 95); ok("locks again", b.needs("a", locked: ["a"], after: 60, 160), ""); b.unlock("a", 161); b.lockAll(); ok("locks with the Mac", b.needs("a", locked: ["a"], after: 60, 162) && !b.needs("b", locked: ["a"], after: 60, 162), "")
        ok("grants have a page", Set(Grant.allCases.map(\.pane)).count == Grant.allCases.count, ""); ok("no list, no rows", PrivacyCheck.rows(dir.appendingPathComponent("none.db").path) == nil, "")
    }
    private static func fun(_ ok: Check) {
        var j = JumpGame(seed: 3); var t = 0.0; while !j.over, t < 60 { j.step(1 / 60, held: false); t += 1 / 60 }; ok("standing still loses", j.over, "")
        for s in 1...6 { var g = JumpGame(seed: UInt64(s)); t = 0; var held = false; while !g.over, t < 40 { if g.y == 0, g.blocks.contains(where: { $0.x > 15 && $0.x < 15.6 + g.speed * 0.2 }) { g.jump(); held = true }; if g.vy < 0 { held = false }; g.step(1 / 60, held: held); t += 1 / 60 }; ok("jump \(s) can be played", g.score > 300, g.score) }
        var n = TennisGame(); for _ in 0..<60 * 400 where !n.over { n.step(1 / 60, []) }; ok("tennis ends", n.over && n.score.it == 7, n.score); n = TennisGame(); for i in 0..<60 * 900 where !n.over { n.step(1 / 60, [], aim: n.ball.y + sin(Double(i) / 90) * 5) }; ok("tennis can be won", n.score.me > 0, n.score); ok("tennis stays inside", n.ball.x.isFinite && abs(n.ball.y - 22) < 24, n.ball)
        var s = SnakeGame(w: 40, h: 25); ok("snake keeps to the edge", s.free(.init(x: 0, y: 12)) && !s.free(.init(x: 20, y: 12)) && s.free(s.food), ""); s.turn(.left); _ = s.tick(); ok("no turning back", !s.over && s.body[0] == .init(x: 11, y: 1), s.body[0]); for _ in 0..<60 { _ = s.tick() }; ok("snake hits the wall", s.over, "")
        var h = HockeyGame()
        for i in 0..<60 * 60 where !h.over {   // each side runs at the puck when it is theirs, the right one only every other second
            let k = Double(i) / 60, y = 1 - h.puck.y / 100, mine = h.puck.x < 80, theirs = !mine && Int(k) % 2 == 0
            h.step(1 / 60, [CGPoint(x: mine ? (h.puck.x - 4) / 160 : 0.2, y: mine ? y + sin(k * 7) * 0.05 : 0.5), CGPoint(x: theirs ? (h.puck.x + 4) / 160 : 0.85, y: theirs ? y : 0.1)])
        }
        ok("hockey scores", h.score.a + h.score.b > 0 && h.hits > 3, "\(h.score) \(h.hits)"); ok("puck stays on the table", h.puck.x > -10 && h.puck.x < 170 && h.puck.y > 0 && h.puck.y < 100, h.puck); ok("each keeps to a side", h.a.x < 80 && h.b.x > 80, "")
        func m(_ b: Double = 60, _ c: Bool = false, _ mu: Bool = false, _ he: Double = 50, _ ho: Int = 12, _ i: Double = 0, _ f: Double = 0.8, _ p: Double = 99) -> Mood { .of(battery: b, charging: c, music: mu, heat: he, hour: ho, idle: i, food: f, petted: p) }
        ok("moods", m() == .happy && m(10) == .hungry && m(60, true) == .eating && m(60, false, true) == .dancing && m(60, false, false, 97) == .hot && m(60, false, false, 50, 2) == .sleepy && m(60, false, false, 97, 12, 0, 0.8, 1) == .loved, "")
        var l = PetLife(); l.at = Date(timeIntervalSince1970: 0); l.pass(Date(timeIntervalSince1970: 3600 * 10)); ok("gets hungry slowly", abs(l.food - 0.45) < 0.01 && l.joy > 0.4, l)
        var k = TallyBook(); k.add(.slaps, 9, "2026-01-02"); ok("not earned yet", k.earn(Date()).isEmpty, ""); k.add(.slaps, 1, "2026-03-02"); ok("earned once", k.earn(Date()).map(\.id) == ["slap10"] && k.earn(Date()).isEmpty, ""); ok("adds up", k.total(.slaps) == 10 && k.total(.slaps, "2026-03") == 1, ""); ok("awards", Set(Award.all.map(\.id)).count == Award.all.count, "")
        for w in SkyKind.allCases {
            var y = SkySim(size: CGSize(width: 800, height: 500)); let win: [(id: UInt32, rect: CGRect)] = [(7, CGRect(x: 200, y: 250, width: 300, height: 200))]; y.stand(win, w); for _ in 0..<2400 { y.step(1 / 30, w, amount: 1, piles: true) }
            let top = y.ledges[0].pile.max() ?? 0; ok("weather \(w) piles", SkySim.most(w) == 0 ? top < 0.5 : top > 1 && top <= SkySim.most(w), top); ok("weather \(w) isn't too much", y.drops.count < 2600 && y.drops.count > 5, y.drops.count)
            if SkySim.most(w) > 0 { let was = y.drops.count; y.stand([(7, CGRect(x: 260, y: 300, width: 300, height: 200))], w); ok("weather \(w) falls off", y.drops.count > was && (y.ledges[0].pile.max() ?? 1) == 0, "") }
            ok("weather \(w) is drawn", SkyPainter.shared.still(y, w, scale: 1) != nil && SkyPainter.shared.problem == nil, SkyPainter.shared.problem as Any)
        }
        ok("weather codes", Sky.read(0) == nil && Sky.read(75)?.0 == .snow && Sky.read(95)?.0 == .storm && Sky.read(63)?.0 == .rain, "")
    }
    private static func sound(_ ok: Check) {
        let l = AmbientSound.allCases; var out = [[Float]](repeating: [], count: l.count); let lock = NSLock()
        DispatchQueue.concurrentPerform(iterations: l.count) { i in let s = l[i].make(seconds: 4); lock.lock(); out[i] = s; lock.unlock() }
        for (i, s) in out.enumerated() { let loud = (s.reduce(0) { $0 + $1 * $1 } / Float(s.count)).squareRoot(); ok("focus sound \(l[i])", s.count == 176_400 && s.allSatisfy(\.isFinite) && loud > 0.06 && loud < 0.2, loud); ok("focus sound \(l[i]) loops", abs(s[0] - s[s.count - 1]) < 0.35, "\(s[0]) \(s[s.count - 1])") }
    }
}
