import AppKit
import CMultitouch
import SwiftUI

/// Checks for the look, haptics, fans, stats and wallpapers that touch no hardware.
enum StyleTest {
    static func run(_ check: (String, Bool, Any) -> Void) { look(check); haptics(check); fans(check); stats(check); walls(check); ring(check); notch(check); agents(check); symbiote(check); AliveTest.run(check); UpdateTest.run(check); settings(check) }

    private static func look(_ check: (String, Bool, Any) -> Void) {
        check("hex there and back", Tone(hex: "#12AB9F")?.hex == "#12AB9F", ""); check("bad hex", Tone(hex: "#12AB9") == nil && Tone(hex: "zzzzzz") == nil, "")
        for h in stride(from: 0.0, to: 360, by: 24) { let t = Tone(h: h, s: 0.7, v: 0.8), b = t.hsv; check("hue \(h)", abs(b.h - h) < 0.01 && abs(b.s - 0.7) < 0.01, b) }
        for p in Theme.presets { let q = Palette(Tone(hex: p.hex)!); check("\(p.name) button reads", Tone(q.control).light <= 0.43, Tone(q.control).light); check("\(p.name) ink is dark", Tone(q.ink).light < 0.02, "") }
        let dawn = Palette(Tone(hex: "#FF5A1F")!); check("dawn as drawn", Tone(dawn.second).hex == "#FFB020" && Tone(dawn.third).hex == "#2999F0", Tone(dawn.third).hex)
        check("strong is black", Tone(Palette(Tone(hex: "#2B62F5")!, contrast: .strong).slab).hex == "#000000", "")
        let b = LookBook.shared, was = b.theme, tone = b.palette.tone, dark = b.dark
        var t = Theme(); t.corners = 0; b.apply(t, tone: Tone(hex: "#2B62F5")!, dark: true)
        check("corners", corner(24) == 0, corner(24)); check("live colour", Tone(Dawn.tangerine).hex == "#2B62F5", Tone(Dawn.tangerine).hex); check("dark words", Tone(Dawn.text).light > 0.8, "")
        check("square pill", Pill().path(in: CGRect(x: 0, y: 0, width: 40, height: 20)).contains(CGPoint(x: 0.4, y: 0.4)), "")
        b.apply(was, tone: tone, dark: dark); check("round pill", !Pill().path(in: CGRect(x: 0, y: 0, width: 40, height: 20)).contains(CGPoint(x: 0.4, y: 0.4)), "")
        func picture(_ c: CGColor) -> CGImage { let x = CGContext(data: nil, width: 32, height: 32, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!; x.setFillColor(CGColor(gray: 0.5, alpha: 1)); x.fill(CGRect(x: 0, y: 0, width: 32, height: 32)); x.setFillColor(c); x.fill(CGRect(x: 0, y: 0, width: 12, height: 32)); return x.makeImage()! }
        let found = LookController.strongest(picture(CGColor(srgbRed: 0.1, green: 0.5, blue: 0.9, alpha: 1)))?.hsv.h ?? 0; check("colour of a picture", abs(found - 210) < 12, found)
        check("grey picture", (LookController.strongest(picture(CGColor(gray: 0.3, alpha: 1)))?.hsv.s ?? 1) < 0.2, "")
        for _ in 0..<30 { let s = LookController.surprise(); check("surprise", Tone(hex: s.custom) != nil && (0...1.5).contains(s.corners), s) }
    }

    private static func haptics(_ check: (String, Bool, Any) -> Void) {
        for p in HapticPattern.allCases where p != .off && p.slot == nil {
            let l = p.pulses(); check("\(p.label) plays", !l.isEmpty && l.allSatisfy { (1...6).contains($0.id) && $0.gap >= 0 } && HapticPattern.length(l) < 2500, HapticPattern.length(l))
            check("\(p.label) has gaps the motor can follow", l.dropLast().allSatisfy { $0.gap >= 10 }, l)
        }
        check("none is silent", HapticPattern.off.pulses().isEmpty, ""); check("all in a group", HapticPattern.groups.flatMap(\.1).count == HapticPattern.allCases.count - 1, "")
        let mine = HapticPattern.custom1.pulses([[0, 1, 0, 0, 3]]); check("drawn pattern", mine == [Pulse(id: 2, gap: 135), Pulse(id: 6, gap: 45)], mine); check("missing drawing", HapticPattern.custom3.pulses([[1]]).isEmpty, "")
        check("events listed once", Set(HapticEvent.pad + HapticEvent.gestures + HapticEvent.mac + HapticEvent.tactile).count == HapticEvent.allCases.count, "")

        func walk(_ t: HapticTexture, _ step: Double, _ n: Int, spacing: Double = 1) -> Int { var w = TextureWalker(), c = 0; for i in 0...n { if w.move(to: CGPoint(x: Double(i) * step, y: 0.5), dt: 0.008, texture: t, spacing: spacing, strength: 0.5) != nil { c += 1 } }; return c }
        check("smooth is smooth", walk(.off, 0.01, 200) == 0, ""); check("ribs", (18...21).contains(walk(.ribs, 0.005, 200)), walk(.ribs, 0.005, 200)); check("wider ribs", walk(.ribs, 0.005, 200, spacing: 2) < walk(.ribs, 0.005, 200), "")
        check("grid lines", (7...9).contains(walk(.grid, 0.005, 200)), walk(.grid, 0.005, 200)); check("engine speeds up", walk(.engine, 0.02, 50) > walk(.engine, 0.004, 250), ""); check("resting is quiet", walk(.gravel, 0, 300) == 0, "")

        let p = HapticPlayer.shared, lock = NSLock(); var heard: [(Int32, Double)] = []
        p.probe = { id in lock.lock(); heard.append((id, CACurrentMediaTime())); lock.unlock() }
        p.play(HapticPattern.ratchet.pulses()); usleep(400_000)
        lock.lock(); let six = heard; heard = []; lock.unlock(); let gaps = zip(six, six.dropFirst()).map { $1.1 - $0.1 }
        check("ratchet timing", six.count == 6 && gaps.allSatisfy { abs($0 - 0.042) < 0.012 }, gaps)
        p.play(HapticPattern.longBuzz.pulses()); usleep(100_000); p.play([Pulse(id: 2, gap: 0)]); usleep(200_000)
        lock.lock(); let cut = heard; heard = []; lock.unlock(); check("a new pattern cuts the old one", cut.last?.0 == 2 && cut.count < 14, cut.count)
        p.keepBeat(20, 4); usleep(300_000); p.keepBeat(nil); usleep(60_000); lock.lock(); let hum = heard.count; lock.unlock(); usleep(100_000); lock.lock(); let after = heard.count; lock.unlock()
        check("hum goes on and stops", hum > 8 && after == hum, (hum, after)); p.probe = nil
    }

    private static func fans(_ check: (String, Bool, Any) -> Void) {
        let c = FanConfig.calm
        check("curve start", FanBrain.curve(c, 20) == 0, ""); check("curve middle", abs(FanBrain.curve(c, 62.5) - 0.125) < 0.001, FanBrain.curve(c, 62.5)); check("curve end", FanBrain.curve(c, 120) == 1, "")
        var f = FanConfig(), b = FanBrain(); check("macOS by default", b.decide(f, heat: 80, hottest: 90, charger: true) == .macOS, "")
        f.mode = .steady; f.steady = 0.3; check("steady", b.decide(f, heat: 50, hottest: 60, charger: true) == .speed(0.3), ""); check("no sensor, no meddling", b.decide(f, heat: 0, hottest: 0, charger: true) == .macOS, "")
        check("rescue", b.decide(f, heat: 90, hottest: 101, charger: true) == .speed(1), ""); check("rescue holds", b.decide(f, heat: 80, hottest: 92, charger: true) == .speed(1), ""); check("rescue ends", b.decide(f, heat: 70, hottest: 85, charger: true) == .speed(0.3), "")
        f.chargerOnly = true; check("charger only", b.decide(f, heat: 70, hottest: 80, charger: false) == .macOS, "")
        f = FanConfig(); f.mode = .curve; b = FanBrain(); check("cool Mac is left alone", b.decide(f, heat: 45, hottest: 50, charger: true) == .macOS, "")
        check("up at once", b.decide(f, heat: 92, hottest: 95, charger: true) == .speed(1), ""); check("down gently", b.decide(f, heat: 45, hottest: 50, charger: true) == .speed(0.97), b.last)
        for _ in 0..<60 { _ = b.decide(f, heat: 45, hottest: 50, charger: true) }; check("and back to macOS", b.last == .macOS, b.last)
        // the installer text must be good shell whatever the app is called
        let script = FanHelper.script(source: "/tmp/It's a \"test\" $HOME/x", hash: "abc", user: "alex"), p = Process(), i = Pipe(); p.executableURL = URL(fileURLWithPath: "/bin/sh"); p.arguments = ["-n"]; p.standardInput = i
        try? p.run(); i.fileHandleForWriting.write(Data(script.utf8)); try? i.fileHandleForWriting.close(); p.waitUntilExit(); check("installer is good shell", p.terminationStatus == 0, script)
        check("rule allows one command", script.contains("alex ALL=(root) NOPASSWD: /Library/PrivilegedHelperTools/local.tactile.fan hold'"), script)
    }

    private static func stats(_ check: (String, Bool, Any) -> Void) {
        check("helpers count as their app", AppLoad.home(path: "/Applications/Web.app/Contents/Frameworks/X.app/Contents/MacOS/Helper", name: "Helper", pid: 4).name == "Web", ""); check("tools stand alone", AppLoad.home(path: "/usr/bin/yes", name: "yes", pid: 4).id == "/usr/bin/yes", "")
        let n = NetByApp.parse(",bytes_in,bytes_out,\nGoogle Chrome H.812,100,20,\ncom.a.b.77,5,6,\nbad,1,2,\n"); check("network table", n.count == 2 && n[0].name == "Google Chrome H" && n[1].pid == 77 && n[1].up == 6, n)
        for s in StatStyle.allCases { for c in StatColour.allCases { var m = MenuBarConfig(); m.style = s; m.colour = c; let i = StatFace.image([StatFace(label: "CPU", value: "42%", symbol: "cpu", share: 0.4, history: [0.1, 0.5]), StatFace(label: "↑ 1K", value: "↓ 2K", symbol: "arrow.up", share: 0, history: nil, twoLines: true)], m); check("menu bar \(s) \(c)", i.size.height == 22 && i.size.width > 40 && i.isTemplate == (c == .mono), i.size) } }
        var b = BluetoothMonitor.News(); b.start("phones", false)
        check("a failed attempt is no news", b.settle("phones", connected: false, now: 0) == nil, ""); check("a real connection is", b.settle("phones", connected: true, now: 10) == true, ""); check("told once", b.settle("phones", connected: true, now: 11) == nil, "")
        check("leaving is news", b.settle("phones", connected: false, now: 60) == true, ""); check("flapping is quiet", b.settle("phones", connected: true, now: 90) == false && b.settle("phones", connected: false, now: 95) == false, ""); check("later it counts again", b.settle("phones", connected: true, now: 900) == true, "")
        check("phones and strangers are ignored", !BluetoothMonitor.News.isAccessory(major: 2, paired: true) && !BluetoothMonitor.News.isAccessory(major: 4, paired: false) && BluetoothMonitor.News.isAccessory(major: 5, paired: true), "")
        check("mission control", MissionControl.state(after: "AXExposeShowAllWindows", was: false) && !MissionControl.state(after: "AXExposeExit", was: true) && MissionControl.state(after: "other", was: true), "")
    }

    private static func walls(_ check: (String, Bool, Any) -> Void) {
        let w = WallPainter.shared; check("shaders", w.pipeline != nil, w.problem ?? "")
        let p = Palette(Tone(hex: "#FF5A1F")!)
        func bytes(_ i: CGImage?) -> [UInt8] { (i?.dataProvider?.data as Data?).map { [UInt8]($0) } ?? [] }
        func change(_ a: [UInt8], _ b: [UInt8]) -> Double { guard a.count == b.count, !a.isEmpty else { return 0 }; var n = 0; for i in stride(from: 0, to: a.count, by: 4) where abs(Int(a[i]) - Int(b[i])) + abs(Int(a[i + 1]) - Int(b[i + 1])) + abs(Int(a[i + 2]) - Int(b[i + 2])) > 12 { n += 1 }; return Double(n) / Double(a.count / 4) }
        for s in WallScene.drawn {
            let rest = bytes(w.still(s, 240, 150, palette: p)), later = bytes(w.still(s, 240, 150, palette: p, time: 23)), blue = bytes(w.still(s, 240, 150, palette: Palette(Tone(hex: "#2B62F5")!)))
            var t = WallTouch(); for i in 0..<90 { t.step(SIMD2(0.5 + Float(i) * 0.004, 0.5), dt: 1.0 / 60, now: CACurrentMediaTime() - 1.5 + Double(i) / 60) }
            let near = bytes(w.still(s, 240, 150, palette: p, touch: t)); var k = WallTouch(); k.click(SIMD2(0.75, 0.5), now: CACurrentMediaTime() - 0.4); let hit = bytes(w.still(s, 240, 150, palette: p, touch: k))
            check("\(s.label) draws", Set(rest).count > 12, Set(rest).count); check("\(s.label) moves", change(rest, later) > 0.002 || s == .hours, change(rest, later)); check("\(s.label) follows", change(rest, near) > 0.002, change(rest, near))
            check("\(s.label) feels a click", change(rest, hit) > 0.002, change(rest, hit)); check("\(s.label) wears the colours", change(rest, blue) > 0.05, change(rest, blue))
        }
        func win(_ r: CGRect, _ layer: Int, _ who: String, _ pid: Int32 = 9) -> [String: Any] { [kCGWindowBounds as String: r.dictionaryRepresentation, kCGWindowLayer as String: layer, kCGWindowOwnerName as String: who, kCGWindowOwnerPID as String: pid] }
        let q = CGPoint(x: 100, y: 100), big = CGRect(x: 0, y: 0, width: 1500, height: 900)
        check("empty desktop", WallpaperController.clear(q, [], own: 1), ""); check("a window is in the way", !WallpaperController.clear(q, [win(big, 0, "Notes")], own: 1), ""); check("clear sheets are not", WallpaperController.clear(q, [win(big, 20, "Dock"), win(big, -5, "Finder")], own: 1), "")
        check("the Dock itself is", !WallpaperController.clear(q, [win(CGRect(x: 0, y: 80, width: 1400, height: 90), 20, "Dock")], own: 1), "")
        var c = WallpaperConfig(); check("runs on battery", WallpaperController.reason(asleep: false, lowPower: false, battery: true, c) == nil, ""); c.pauseOnBattery = true; check("or not", WallpaperController.reason(asleep: false, lowPower: false, battery: true, c) != nil, "")
        c.screens["TV"] = .pond; check("per screen", c.scene(on: "TV") == .pond && c.scene(on: "Desk") == .dawn, "")
        check("under the icons", WallpaperController.level.rawValue < Int(CGWindowLevelForKey(.desktopIconWindow)) && WallpaperController.level.rawValue > Int(CGWindowLevelForKey(.desktopWindow)), "")
    }

    private static func ring(_ check: (String, Bool, Any) -> Void) {
        let p = RingPainter.shared; check("ring light shader", p.pipeline != nil, p.problem ?? "")
        func at(_ c: RingConfig, _ x: Int, _ y: Int, time: Float = 0) -> [UInt8] { guard let d = p.still(c, 320, 200, time: time)?.dataProvider?.data as Data? else { return [0, 0, 0, 0] }; let i = (y * 320 + x) * 4; return [UInt8](d[i..<i + 4]) }
        var c = RingConfig(); c.softness = 0
        let row = (0..<200).filter { at(c, 160, $0)[3] > 128 }, column = (0..<320).filter { at(c, $0, 100)[3] > 128 }
        check("a band along the edge", c.shape == .edge && at(c, 160, 100)[3] == 0 && (2...9).contains(row.first ?? 0) && row.first == column.first && abs((row.last ?? 0) + (row.first ?? 0) - 199) <= 1, (row.first as Any, column.first as Any))
        check("round outside", at(c, (row.first ?? 0) + 2, (row.first ?? 0) + 2)[3] == 0 && at(c, 0, 0)[3] == 0, "")
        func under(_ y: Int, top: Double, pointer: SIMD2<Float>? = nil) -> [UInt8] { let d = [UInt8](p.still(c, 320, 200, top: top, pointer: pointer)?.dataProvider?.data as Data? ?? Data(count: 256_000)); let i = (y * 320 + 160) * 4; return Array(d[i..<i + 4]) }
        check("under the menu bar", under(10, top: 0)[3] > 250 && under(10, top: 0.06)[3] == 0 && under(24, top: 0.06)[3] > 250, (under(10, top: 0.06), under(24, top: 0.06)))
        check("makes way for the pointer", under(12, top: 0, pointer: SIMD2(0, 0.88))[3] < 60 && under(188, top: 0, pointer: SIMD2(0, 0.88))[3] > 250, under(12, top: 0, pointer: SIMD2(0, 0.88)))
        c.softness = 0.6; let core = at(c, 160, 14), glow = at(c, 160, 34); check("white core, warm glow", core[2] > 215 && glow[3] > 20 && Double(glow[2]) < Double(glow[0]) * 0.8, (core, glow)); c.softness = 0
        check("unknown shapes don't cost the settings", (try? JSONDecoder().decode([RingShape].self, from: Data(#"["frame","ring","circle"]"#.utf8))) == [.edge, .edge, .circle], "")
        c = RingConfig(); c.shape = .circle; c.softness = 0; c.size = 0.9
        check("lit on the ring", at(c, 160, 22)[3] > 250, at(c, 160, 22)); check("clear in the middle", at(c, 160, 100)[3] == 0, at(c, 160, 100)); check("clear in the corner", at(c, 3, 3)[3] == 0, "")
        c.dim = 0.5; check("darkens the rest", at(c, 160, 100) == [0, 0, 0, 128] || at(c, 160, 100) == [0, 0, 0, 127], at(c, 160, 100)); c.dim = 0
        c.tone = .colour; c.colour = "#FF0000"; check("wears a colour", at(c, 160, 22)[0] > 250 && at(c, 160, 22)[1] < 80, at(c, 160, 22)); c.level = 0.5; check("dims", (120...135).contains(at(c, 160, 22)[3]), at(c, 160, 22)); c.level = 1
        c.tone = .two; c.motion = .turn; check("turns", at(c, 160, 22) != at(c, 160, 22, time: 2), ""); c.tone = .rainbow; check("rainbow has many", at(c, 160, 22) != at(c, 160, 178) && at(c, 80, 100) != at(c, 240, 100), "")
        for s in RingShape.allCases { var k = RingConfig(); k.shape = s; k.softness = 0; let d = [UInt8](p.still(k, 320, 200)?.dataProvider?.data as Data? ?? Data()); var lit = 0; for i in stride(from: 3, to: d.count, by: 4) where d[i] > 200 { lit += 1 }; let f = Double(lit) / 64000; check("\(s.label) is a shape, not a sheet", f > 0.08 && f < 0.65 && at(k, 160, 100)[3] < 10, f) }
        let warm = RingConfig.white(2700), day = RingConfig.white(6600), cool = RingConfig.white(9000); check("warm to cool", warm.b < 0.45 && warm.r == 1 && day.b > 0.98 && day.g > 0.97 && cool.r < 0.9 && cool.b == 1, (warm, day, cool))
        for i in RingConfig.presets.indices { var k = RingConfig(); k.wear(i); check("preset \(RingConfig.presets[i].name)", k.wears(i) && RingConfig.presets.indices.filter(k.wears).count == 1, "") }
        check("screens", RingLight.targets("", ["A", "B"]) == ["A"] && RingLight.targets("*", ["A", "B"]) == ["A", "B"] && RingLight.targets("B", ["A", "B"]) == ["B"] && RingLight.targets("gone", ["A", "B"]) == ["A"], "")
        var a = RingAuto(); check("camera starts it", a.step(true, on: false) == true, ""); check("nothing while it runs", a.step(true, on: true) == nil, ""); check("and stops it", a.step(false, on: true) == false, "")
        a = RingAuto(); _ = a.step(true, on: true); check("your own light stays", a.step(false, on: true) == nil, ""); a = RingAuto(); _ = a.step(true, on: false); a.byHand(); check("your hand wins", a.step(true, on: false) == nil && a.step(false, on: false) == nil && a.step(true, on: false) == true, "")
        c = RingConfig(); check("a still light rests", !c.moves, ""); c.motion = .turn; check("one colour can't turn", !c.moves, ""); c.motion = .breathe; check("breathing moves", c.moves, "")
    }

    private static func notch(_ check: (String, Bool, Any) -> Void) {
        var c = NotchConfig(); check("tabs as before", c.pages.map(\.id) == ["home", "shelf", "mirror", "tools"], c.pages); check("light with the mirror", c.page(with: .ring)?.id == "mirror", "")
        c.shelf = false; c.calendar = false; check("old switches count", c.pages.count == 3 && c.pages[0].blocks == [.music], c.pages); c.tabs = [NotchPageSpec(id: "x", blocks: [.stats])]; check("own tabs win", c.pages.map(\.id) == ["x"], "")
        do {
            // when a closing notch has gone 98% of the way
            func shut(_ c: NotchConfig) -> Double { let s = c.spring(open: false); return stride(from: 0.0, to: 3, by: 0.005).first { s.value(target: 1.0, time: $0) >= 0.98 } ?? 9 }
            var p = NotchConfig(); let one = shut(p); check("closes within 0.3 s of the pointer leaving", p.closeDelay + one < 0.3, p.closeDelay + one)
            p.speed = 2; check("twice the speed, half the time", abs(shut(p) - one / 2) <= 0.006, shut(p))
            p.speed = 0.5; check("half the speed", abs(shut(p) - one * 2) <= 0.011, shut(p))
            p.speed = 0; check("no speed has a limit", shut(p) < 1, shut(p))
        }
        do {
            let n = CGSize(width: 190, height: 38); check("starts as the black notch", c.form == .notch && c.finish == .black && c.place == .auto, "")
            for f in NotchForm.allCases {
                for real in [true, false] {
                    let shut = NotchFrame(form: f, real: real, open: false, notch: n), open = NotchFrame(form: f, real: real, open: true, notch: n)
                    check("\(f.rawValue) shut: \(real ? "around the notch" : "free if it floats")", shut.loose == (f.floats && !real) && (shut.loose || (shut.top == 0 && shut.seat == n)), shut)
                    check("\(f.rawValue) open: clear of a real notch", open.loose == f.floats && (!open.loose || !real || open.top >= n.height), open)
                    check("\(f.rawValue) fits its window", open.top + NotchConfig.openHeights.upperBound + open.below + 20 <= NotchConfig.openHeights.upperBound + 140, open.top + open.below)
                }
            }
            let r = CGRect(x: 0, y: 0, width: 120, height: 26)
            for f in NotchForm.allCases { for real in [true, false] { for o in [true, false] {
                let b = NotchFrame(form: f, real: real, open: o, notch: n).shape(tall: false).path(in: r).boundingRect
                for h in stride(from: 20.0, through: 210, by: 10) { // while it grows
                    let k = CGRect(x: 0, y: 0, width: 60 + h * 2, height: h), g = NotchFrame(form: f, real: real, open: o, notch: n).shape(tall: h > 40).path(in: k)
                    if !k.insetBy(dx: -0.5, dy: -0.5).contains(g.boundingRect) || g.contains(CGPoint(x: k.midX, y: h + 1)) { check("\(f.rawValue) stays in its room at \(h)", false, g.boundingRect) }
                }
                check("\(f.rawValue) stays in its room", r.insetBy(dx: -0.5, dy: -0.5).contains(b) && b.width > 80, b)
            } } }
            c.form = .boxes; c.finish = .glass; c.place = .pointer
            let back = (try? JSONEncoder().encode(c)).flatMap { try? JSONDecoder().decode(NotchConfig.self, from: $0) }; check("the look is kept", back == c, back as Any)
        }
        c = NotchConfig(); check("next and the ends", c.neighbour(of: "home", 1) == "shelf" && c.neighbour(of: "home", -1) == nil && c.neighbour(of: "tools", 1) == nil && c.neighbour(of: "gone", 1) == "shelf", "")
        let n = CGSize(width: 185, height: 32); check("size as before", c.openSize(notch: n) == CGSize(width: 600, height: 214) && c.wing == 0, c.openSize(notch: n)); c.openWidth = 5000; c.openHeight = 1; check("size has limits", c.openSize(notch: n) == CGSize(width: 1000, height: 180), c.openSize(notch: n))
        c.extraWidth = 100; check("wider when closed", c.wing == 50, c.wing); c.left = .time; check("room for the time", c.wing == 54, c.wing); c.extraWidth = 300; check("or more", c.wing == 150, c.wing)
        var s = NotchSwipe(); func swipe(_ dx: Double, _ dy: Double, _ n: Int) -> [Int] { var l: [Int] = []; _ = s.move(0, 0, .began, now: 0); for _ in 0..<n { if let v = s.move(dx, dy, .moved, now: 0) { l.append(v) } }; _ = s.move(0, 0, .ended, now: 0); for _ in 0..<20 { if let v = s.move(dx, dy, .coasting, now: 0) { l.append(v) } }; return l }
        check("left is next, once", swipe(-9, 1, 40) == [1], ""); check("right is back", swipe(9, 0, 10) == [-1], ""); check("up is neither", swipe(3, 12, 40).isEmpty, ""); check("a twitch is nothing", swipe(-4, 0, 4).isEmpty, "")
        check("a wheel steps, not spins", s.move(-3, 0, .wheel, now: 5) == 1 && s.move(-3, 0, .wheel, now: 5.1) == nil && s.move(3, 0, .wheel, now: 6) == -1, "")
    }

    static let gooScreen = CGSize(width: 1512, height: 982)
    private static let gooCards: [(String, SymbioteRoute, CGRect)] = [("launcher", .drop, CGRect(x: 426, y: 190, width: 660, height: 380)), ("pad", .edge, CGRect(x: 476, y: 540, width: 560, height: 340)), ("clipboard", .drop, CGRect(x: 90, y: 330, width: 440, height: 400)), ("ring", .ring, .zero)]
    private static func goo(_ i: Int, seed: Double = 4, covers: Bool = true, wild: Bool = CommandLine.arguments.contains("--wild")) -> SymbioteBody {
        let y = SymbioteBody(size: gooScreen, notch: CGSize(width: 190, height: 33), card: gooCards[i].2, radius: 28, route: gooCards[i].1, amount: wild ? AliveConfig.Strength.wild.amount : 1, seed: seed, covers: covers)
        y.pace = wild ? Float(AliveConfig.Speed.quick.factor) : 1; return y
    }

    /// Film strips: `goo-N.png`, or one picture a sixtieth of a second in `film/` with `--film`.
    static func goo(_ dir: URL) {
        MainActor.assumeIsolated {
            let r = ImageRenderer(content: HStack(spacing: 14) { ForEach(AgentKind.allCases, id: \.self) { k in VStack { AgentMark(run: AgentRun(id: "", pid: 0, kind: k), size: 64); Text(k.name).font(.system(size: 11)).foregroundStyle(.white) } } }.padding(20).background(.black)); r.scale = 2
            if let i = r.cgImage, let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]) { try? d.write(to: dir.appendingPathComponent("marks.png")) }
        }
        if let p = SymbiotePainter.shared.problem { print(p); return }
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let S = gooScreen, film = CommandLine.arguments.contains("--film"), space = CGColorSpace(name: CGColorSpace.sRGB)!
        var slow = 0.0, most = 0, think = 0.0
        /// A desktop with something on it, the panel if it shows, and the liquid over both.
        func scene(_ c: CGContext, _ r: CGRect, _ y: SymbioteBody, _ card: CGRect, scale: Double) {
            let k = r.width / S.width; c.saveGState(); c.clip(to: r)
            if let g = CGGradient(colorsSpace: space, colors: [CGColor(red: 0.98, green: 0.80, blue: 0.62, alpha: 1), CGColor(red: 0.55, green: 0.66, blue: 0.86, alpha: 1)] as CFArray, locations: nil) { c.drawLinearGradient(g, start: CGPoint(x: r.minX, y: r.maxY), end: CGPoint(x: r.maxX, y: r.minY), options: []) }
            func rect(_ q: CGRect, _ radius: CGFloat, _ colour: CGColor) { c.setFillColor(colour); c.addPath(CGPath(roundedRect: CGRect(x: r.minX + q.minX * k, y: r.maxY - q.maxY * k, width: q.width * k, height: q.height * k), cornerWidth: radius * k, cornerHeight: radius * k, transform: nil)); c.fillPath() }
            rect(CGRect(x: 180, y: 120, width: 1100, height: 760), 12, CGColor(gray: 0.97, alpha: 1)); for i in 0..<14 { rect(CGRect(x: 230, y: 190 + Double(i) * 46, width: 500 + Double((i * 137) % 420), height: 14), 7, CGColor(gray: 0.8, alpha: 1)) }
            if y.shown, card.width > 0 {
                rect(card, 28, CGColor(red: 0.1, green: 0.1, blue: 0.115, alpha: 1))
                for i in 0..<6 where 70 + Double(i) * 50 < card.height - 40 { let t = card.minY + 26 + Double(i) * 52; rect(CGRect(x: card.minX + 24, y: t, width: 34, height: 34), 9, [CGColor(red: 1, green: 0.42, blue: 0.2, alpha: 1), CGColor(red: 0.95, green: 0.7, blue: 0.25, alpha: 1), CGColor(red: 0.3, green: 0.6, blue: 0.95, alpha: 1)][i % 3]); rect(CGRect(x: card.minX + 76, y: t + 10, width: 180 + Double((i * 97) % 130), height: 13), 6, CGColor(gray: 0.92, alpha: 1)) }
            }
            if let s = SymbiotePainter.shared.still(y, scale: scale) { slow = max(slow, s.seconds); c.interpolationQuality = .high; c.draw(s.image, in: r) }
            c.setFillColor(CGColor(gray: 0, alpha: 1)); c.fill(CGRect(x: r.midX - 95 * k, y: r.maxY - 33 * k, width: 190 * k, height: 33 * k)); c.restoreGState()
        }
        for (n, at) in [(0, [8, 15, 22, 40, 46, 52, 150, 212]), (1, [14, 22, 34, 44])] { // from close by
            let y = goo(n), r = n == 0 ? CGRect(x: 380, y: 0, width: 752, height: 620) : CGRect(x: 0, y: 380, width: 730, height: 602), all = CGContext(data: nil, width: 752 * 4, height: 620 * (at.count / 4), bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!; var k = 0
            for f in 0...at.max()! { if at.contains(f) { if let c = CGContext(data: nil, width: 3024, height: 1964, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) { scene(c, CGRect(x: 0, y: 0, width: 3024, height: 1964), y, gooCards[n].2, scale: 2); if let i = c.makeImage()?.cropping(to: CGRect(x: r.minX * 2, y: r.minY * 2, width: r.width * 2, height: r.height * 2)) { all.interpolationQuality = .high; all.draw(i, in: CGRect(x: k % 4 * 752 + 2, y: (at.count / 4 - 1 - k / 4) * 620 + 2, width: 748, height: 616)); k += 1 } } }; if n == 0, f > 200 { y.opening = false }; y.advance(1 / 60) }
            if let i = all.makeImage(), let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]) { try? d.write(to: dir.appendingPathComponent("close-\(n).png")) }
        }
        for (n, g) in gooCards.enumerated() where !film || n < 2 {
            let y = goo(n), out: Float = g.1 == .drop ? 1.9 : 2.5, end: Float = out + 1.35, frames = Int(end * 60)
            if film {
                try? FileManager.default.createDirectory(at: dir.appendingPathComponent("film\(n)"), withIntermediateDirectories: true)
                for f in 0..<frames { y.advance(1 / 60); if Float(f) / 60 > out { y.opening = false }
                    autoreleasepool { if let c = CGContext(data: nil, width: 1512, height: 982, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) { scene(c, CGRect(origin: .zero, size: S), y, g.2, scale: 2); if let i = c.makeImage(), let d = NSBitmapImageRep(cgImage: i).representation(using: .jpeg, properties: [.compressionFactor: 0.85]) { try? d.write(to: dir.appendingPathComponent(String(format: "film\(n)/%03d.jpg", f))) } } } }
                continue
            }
            let cells = 20, W = 600, H = 390, step = max(frames / cells, 1)
            guard let c = CGContext(data: nil, width: W * 4, height: H * 5, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return }
            for f in 0..<cells * step {
                let t = CACurrentMediaTime(); if Float(f) / 60 > out { y.opening = false }; y.advance(1 / 60); most = max(most, y.splats().count); think = max(think, CACurrentMediaTime() - t)
                if f % step == step - 1 { let i = f / step; scene(c, CGRect(x: i % 4 * W, y: (4 - i / 4) * H, width: W, height: H).insetBy(dx: 2, dy: 2), y, g.2, scale: 2) }
            }
            if let i = c.makeImage(), let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]) { try? d.write(to: dir.appendingPathComponent("goo-\(n).png")) }
        }
        print(String(format: "a full screen takes at most %.1f ms to draw and %.1f ms to work out, %d pieces", slow * 1000, think * 1000, most))
    }
    private static func symbiote(_ check: (String, Bool, Any) -> Void) {
        check("agents' marks open", AgentArt.svg.keys.allSatisfy { AgentArt.image($0)?.isValid == true } && AgentArt.svg.count == 9, AgentArt.svg.count)
        for k in AgentArt.svg.keys {
            guard let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 48, pixelsHigh: 48, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0) else { continue }
            NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: r); AgentArt.image(k)?.draw(in: NSRect(x: 0, y: 0, width: 48, height: 48)); NSGraphicsContext.restoreGraphicsState()
            var n = 0; for x in 0..<48 { for y in 0..<48 where (r.colorAt(x: x, y: y)?.alphaComponent ?? 0) > 0.5 { n += 1 } }
            check("\(k.name)'s mark draws", (400...1900).contains(n), n)
        }
        let S = gooScreen
        check("ways", SymbioteRoute.to(gooCards[0].2, in: S) == .drop && SymbioteRoute.to(gooCards[1].2, in: S) == .edge && SymbioteRoute.to(CGRect(x: 0, y: 40, width: 900, height: 100), in: S) == .drop, "")
        for (n, g) in gooCards.enumerated() {
            let y = goo(n); var shows = 0, hides = 0, wrong = 0, before = 0, t: Float = 0, at: Float = 0; y.onShow = { shows += 1; at = t }; y.onHide = { hides += 1 }
            while t < 3 { t += 1 / 60; y.advance(1 / 60); if shows == 0, y.tear > 0 { before += 1 }; for s in y.splats() where !(s.a.x + s.a.y + s.b.x + s.b.y + s.ra + s.rb).isFinite || s.ra > 200 { wrong += 1 } }
            check("\(g.0) opens", shows == 1 && y.shown && y.settled && before == 0 && wrong == 0 && at < 1.3, (shows, at, y.settled, wrong)); check("\(g.0) breathes with little", y.splats().count < 700, y.splats().count)
            y.opening = false; t = 0; while !y.gone, t < 4 { t += 1 / 60; y.advance(1 / 60) }; check("\(g.0) goes home", y.gone && hides == 1 && !y.shown && t < 1.6, (hides, t))
        }
        do { // called back and sent off at any moment
            var stuck = 0, twice = 0, rng = SystemRandomNumberGenerator()
            for n in 0..<120 { let y = goo(n % 4, seed: Double(n), covers: n % 5 != 0, wild: n % 3 == 0); var up = false; y.onShow = { if up { twice += 1 }; up = true }; y.onHide = { if !up { twice += 1 }; up = false }
                for _ in 0..<4 { y.opening.toggle(); for _ in 0..<Int.random(in: 1...50, using: &rng) { y.advance(1 / 60) }; if y.gone { break } }
                y.opening = true; for _ in 0..<240 { y.advance(1 / 60) }; if !y.gone, !(up && y.shown) { stuck += 1 }; y.opening = false; for _ in 0..<240 { y.advance(1 / 60) }; if !y.gone || up { stuck += 1 } }
            check("never stuck", stuck == 0 && twice == 0, (stuck, twice))
        }
        guard SymbiotePainter.shared.pipeline != nil else { check("symbiote draws", false, SymbiotePainter.shared.problem as Any); return }
        func picture(_ y: SymbioteBody) -> (Int, Int) -> [UInt8] { let d = SymbiotePainter.shared.still(y)?.data ?? [UInt8](repeating: 7, count: 1512 * 982 * 4); return { x, r in let o = (r * 1512 + x) * 4; return Array(d[o..<o + 4]) } }
        for n in 0..<3 { for seed in [1.0, 23, 47] {
            let y = goo(n, seed: seed, wild: seed == 47), c = gooCards[n].2; var ready = false; y.onShow = { ready = true }; check("\(gooCards[n].0) starts with nothing", picture(y)(756, 60)[3] == 0, "")
            for _ in 0..<200 where !ready { y.advance(1 / 60) }
            func bare(_ p: (Int, Int) -> [UInt8]) -> Double { var a = 0, b = 0; for x in stride(from: Int(c.minX) + 4, to: Int(c.maxX) - 4, by: 6) { for r in stride(from: Int(c.minY) + 4, to: Int(c.maxY) - 4, by: 6) { b += 1; if p(x, r)[3] < 250 { a += 1 } } }; return Double(a) / Double(b) }
            let cover = bare(picture(y)); check("\(gooCards[n].0) is covered before it shows", cover < 0.004, cover)
            for _ in 0..<150 { y.advance(1 / 60) }; let p = picture(y), open = bare(p); check("\(gooCards[n].0) is free afterwards", open > 0.93 && (stride(from: Int(c.minX) + 20, to: Int(c.maxX) - 20, by: 5).allSatisfy { p($0, Int(c.midY))[3] < 3 }), (open, stride(from: Int(c.minX) + 20, to: Int(c.maxX) - 20, by: 5).filter { p($0, Int(c.midY))[3] > 0 }.map { ($0, p($0, Int(c.midY))[3]) }))
            if n != 1 { check("\(gooCards[n].0) stays tied", (300...1000).contains { p($0, Int(c.minY + 33) / 2)[3] > 200 }, "") } else { check("the screen's edge is clear", p(4, 500)[3] < 30 && p(1507, 500)[3] < 30 && p(756, 300)[3] == 0, p(4, 500)) }
        } }
        let w = goo(1); for _ in 0..<24 { w.advance(1 / 60) }; let p = picture(w); check("walks both edges", (0..<14).contains { p($0, 330)[3] > 200 } && (1498..<1512).contains { p($0, 330)[3] > 200 } && p(756, 500)[3] == 0, p(3, 330))
        let q = goo(0); for _ in 0..<180 { q.advance(1 / 60) }; let a = q.splats().map(\.ra).reduce(0, +); q.pointer = P2(1086, 380); let b = q.splats().map(\.ra).reduce(0, +); check("notices the pointer", b > a + 2, (a, b))
        check("flips the right way", Alive.flip(NSRect(x: 110, y: 50, width: 30, height: 20), in: NSRect(x: 100, y: 0, width: 500, height: 400)) == CGRect(x: 10, y: 330, width: 30, height: 20), ""); check("off until asked for", !AliveConfig().enabled, "")
    }

    private static func agents(_ check: (String, Bool, Any) -> Void) {
        check("which program", AgentKind.of(program: "claude", script: nil) == .claude && AgentKind.of(program: "/opt/homebrew/bin/codex", script: nil) == .codex && AgentKind.of(program: "node", script: "/usr/local/bin/gemini") == .gemini && AgentKind.of(program: "python3.12", script: "/x/bin/aider") == .aider, "")
        check("and which not", AgentKind.of(program: "node", script: "server.js") == nil && AgentKind.of(program: "Cursor", script: nil) == nil && AgentKind.of(program: "node", script: nil) == nil && AgentKind.of(program: "zsh", script: nil) == nil, "")
        let args = [2, 0, 0, 0] + Array("/usr/bin/node".utf8) + [0, 0, 0] + Array("node".utf8) + [0] + Array("/usr/local/bin/gemini".utf8) + [0] + Array("SECRET=1".utf8) + [0]; check("script of a runtime", AgentWatch.firstScript(args) == "/usr/local/bin/gemini", AgentWatch.firstScript(args) as Any)
        check("never the environment", AgentWatch.firstScript([1, 0, 0, 0] + Array("/usr/bin/node".utf8) + [0, 0] + Array("node".utf8) + [0] + Array("SECRET=1".utf8) + [0]) == nil, "")

        var l = AgentLog(); func c(_ s: String) { l.claude(Data(s.utf8)) }
        c(#"{"type":"ai-title","aiTitle":"Add radar"}"#); c(#"{"type":"user","timestamp":"2026-12-28T10:00:00.000Z","message":{"role":"user","content":"please"}}"#); check("a new prompt", l.step == .thinking && l.since != nil && l.title == "Add radar", l)
        c(#"{"type":"assistant","gitBranch":"map","message":{"model":"claude-opus-5-6","usage":{"input_tokens":2,"cache_read_input_tokens":1000,"cache_creation_input_tokens":40},"content":[{"type":"text","text":"**Now** the `map`\nnext"},{"type":"tool_use","id":"a","name":"Edit","input":{"file_path":"/x/Map.swift"}}]}}"#)
        check("editing", l.step == AgentStep(symbol: "pencil", verb: "Editing", target: "Map.swift") && l.files.count == 1 && l.steps == 1 && l.context == 1042 && l.said == "Now the map next" && l.branch == "map", l)
        c(#"{"type":"assistant","isSidechain":true,"message":{"content":[{"type":"tool_use","id":"z","name":"Bash","input":{"command":"ls"}}]}}"#); check("helpers' steps are theirs", l.steps == 1, l.steps)
        c(#"{"type":"user","message":{"content":[{"type":"tool_result","tool_use_id":"a"}]}}"#); check("then thinks", l.step == .thinking && l.files.count == 1, l)
        c(#"{"type":"assistant","message":{"content":[{"type":"tool_use","id":"b","name":"AskUserQuestion","input":{}}]}}"#); check("asks", l.asking && AgentWatch.state(claude: "busy", asking: l.asking) == .waiting, ""); c(#"{"type":"user","message":{"content":[{"type":"tool_result","tool_use_id":"b"}]}}"#); check("answered", !l.asking, "")
        c(#"{"type":"user","isMeta":true,"message":{"content":"note"}}"#); check("notes don't start over", l.steps == 2, ""); c("not json"); c(#"{"type":"custom-title","customTitle":"Mine"}"#); c(#"{"type":"ai-title","aiTitle":"Other"}"#); check("your title wins", l.title == "Mine", "")
        check("states", AgentWatch.state(claude: "busy", asking: false) == .working && AgentWatch.state(claude: "idle", asking: true) == .idle && AgentWatch.state(claude: "waiting", asking: false) == .waiting && AgentWatch.state(claude: nil, asking: false) == .idle, "")
        check("model names", AgentLog.nice("claude-opus-5-6") == "Opus 5.6" && AgentLog.nice("claude-sonnet-4-5-20250929") == "Sonnet 4.5" && AgentLog.nice("claude-opus-5-6[1m]") == "Opus 5.6" && AgentLog.nice("gpt-5-codex") == "gpt-5-codex", AgentLog.nice("claude-sonnet-4-5-20250929") as Any)

        l = AgentLog(); func x(_ s: String) { l.codex(Data(s.utf8)) }
        x(#"{"timestamp":"2026-12-28T10:00:00.000Z","type":"session_meta","payload":{"id":"1","cwd":"/w/shop","git":{"branch":"main"}}}"#); x(#"{"type":"turn_context","payload":{"cwd":"/w/shop","model":"gpt-5-codex"}}"#); check("codex place", l.folder == "/w/shop" && l.branch == "main" && l.model == "gpt-5-codex" && l.busy == nil, l)
        x(#"{"timestamp":"2026-12-28T10:00:01.000Z","type":"event_msg","payload":{"type":"task_started","turn_id":"t"}}"#); x(#"{"type":"event_msg","payload":{"type":"user_message","message":"Fix tests\nplease"}}"#); check("codex starts", l.busy == true && l.title == "Fix tests" && l.since != nil, l)
        x(#"{"type":"response_item","payload":{"type":"function_call","name":"exec_command","call_id":"1","arguments":"{\"cmd\":\"npm test\"}"}}"#); check("codex runs", l.step == AgentStep(symbol: "terminal.fill", verb: "Running", target: "npm test"), l.step as Any)
        x(#"{"type":"response_item","payload":{"type":"function_call_output","call_id":"1","output":"ok"}}"#); x(#"{"type":"response_item","payload":{"type":"custom_tool_call","name":"apply_patch","call_id":"2","input":"*** Begin Patch\n*** Update File: src/a.ts\n*** Add File: src/b.ts\n*** End Patch"}}"#); check("codex edits", l.files.count == 2 && l.step?.target == "a.ts, b.ts", l)
        x(#"{"type":"response_item","payload":{"type":"local_shell_call","call_id":"3","action":{"type":"exec","command":["ls","-la"]}}}"#); check("codex shell", l.step?.target == "ls -la", l.step as Any); x(#"{"type":"event_msg","payload":{"type":"token_count","info":{"last_token_usage":{"input_tokens":900}}}}"#); x(#"{"type":"event_msg","payload":{"type":"token_count","info":null}}"#); check("codex context", l.context == 900, l.context)
        x(#"{"type":"event_msg","payload":{"type":"task_complete","last_agent_message":"All green"}}"#); check("codex ends", l.busy == false && l.said == "All green" && l.step == nil, l)

        let f = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-\(UUID()).jsonl"); defer { try? FileManager.default.removeItem(at: f) }
        try? Data((String(repeating: "x", count: 2_500_000) + "\nlast\nhal").utf8).write(to: f); let t = LogTail(f); check("only the end is read", t.lines().map { String(decoding: $0, as: UTF8.self) } == ["last"], ""); check("nothing new", t.lines().isEmpty, "")
        if let h = try? FileHandle(forWritingTo: f) { _ = try? h.seekToEnd(); try? h.write(contentsOf: Data("f\nnext\n".utf8)); try? h.close() }; check("halves are joined", t.lines().map { String(decoding: $0, as: UTF8.self) } == ["half", "next"], ""); try? Data("new\n".utf8).write(to: f); check("a new file starts over", t.lines().count == 1, "")

        let d = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-\(UUID())"); defer { try? FileManager.default.removeItem(at: d) }
        try? FileManager.default.createDirectory(at: d.appendingPathComponent("shop/.git"), withIntermediateDirectories: true); try? FileManager.default.createDirectory(at: d.appendingPathComponent("shop/src/ui"), withIntermediateDirectories: true); try? "ref: refs/heads/fix/cart\n".write(to: d.appendingPathComponent("shop/.git/HEAD"), atomically: true, encoding: .utf8)
        let g = AgentWatch.git(d.path + "/shop/src/ui"); check("project and branch", g.root == d.path + "/shop" && g.branch == "fix/cart", g); check("no project", AgentWatch.git("/usr/bin").root == nil && AgentWatch.git("").root == nil, "")

        var a = AgentRun(id: "1", pid: 1, kind: .claude, state: .working, since: Date(timeIntervalSinceNow: -60)), b = a; b.state = .idle; check("done is news", AgentWatch.news(a, b) == .idle, ""); a.since = Date(timeIntervalSinceNow: -5); check("a quick answer isn't", AgentWatch.news(a, b) == nil, ""); b.state = .waiting; check("stuck always is", AgentWatch.news(a, b) == .waiting && AgentWatch.news(b, b) == nil, "")
        check("those who wait come first", [AgentRun(id: "i", pid: 1, kind: .codex), a, b].sorted(by: AgentRun.order).map(\.state) == [.waiting, .working, .idle], ""); check("clock", AgentRun.clock(65) == "1:05" && AgentRun.clock(3661) == "1:01:01" && AgentRun.clock(-3) == "0:00", "")
        let m = NotchModel(); func settle() { RunLoop.main.run(until: Date().addingTimeInterval(0.05)) }
        m.state = .open; m.go(to: "tools"); settle(); m.leave(); m.state = .open; check("opens on the tab you left", m.page.id == "tools", m.tab)
        m.leave(); m.borrow("shelf"); m.state = .open; let shown = m.page.id; m.leave(); check("a dragged file only borrows it", shown == "shelf" && m.page.id == "tools", (shown, m.tab))
        m.borrow("shelf"); m.go(to: "home"); settle(); m.leave(); check("your choice wins", m.page.id == "home", m.tab)
        m.state = .open; m.go(to: "mirror"); settle(); let on = CameraMirror.shared.wanted; m.leave(); m.state = .open; check("the camera tab stays, the camera waits", on && m.page.id == "mirror" && !CameraMirror.shared.wanted, m.tab); m.leave()
        NotchConfig.agentsTab = true; check("gets a tab", NotchConfig().pages.map(\.id) == ["home", "shelf", "mirror", "agents", "tools"], ""); NotchConfig.agentsTab = false
    }

    /// Files from 1.3 must open with everything kept.
    private static func settings(_ check: (String, Bool, Any) -> Void) {
        var old = (try? JSONSerialization.jsonObject(with: JSONEncoder().encode(Config()))) as? [String: Any] ?? [:]
        for k in ["look", "fans", "wallpaper"] { old[k] = nil }
        old["gestures"] = ["enabled": true, "swipeUp": "strong", "swipeSideways": "light", "scrollTicks": "off"]; old["menuBar"] = ["stats": ["cpu"], "showGraphs": false]
        let f = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-\(UUID()).json"); try? JSONSerialization.data(withJSONObject: old).write(to: f)
        let c = ConfigStore.load(f); try? FileManager.default.removeItem(at: f)
        check("old settings open", c != nil, ""); check("old gestures kept", c?.gestures[.swipeUp] == .strong && c?.gestures[.swipeLeft] == .light && c?.gestures.enabled == true, c?.gestures as Any)
        check("old menu bar kept", c?.menuBar.stats == [.cpu] && c?.menuBar.look == .text, c?.menuBar as Any); check("new ones start as before", c?.look == Theme() && c?.fans.mode == .auto && c?.wallpaper.enabled == false, "")
    }

    static func rings(_ dir: URL) {
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let W = 480, H = 300, x = CGContext(data: nil, width: W * 4, height: H * 4, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        x.setFillColor(CGColor(gray: 0.22, alpha: 1)); x.fill(CGRect(x: 0, y: 0, width: W * 4, height: H * 4))
        var all = RingConfig.presets.indices.map { i in var c = RingConfig(); c.wear(i); c.shape = i < 5 ? RingShape.allCases[i] : .edge; return c }
        for (s, t) in [(0.0, 0.0), (0.0, 1.0), (1.0, 1.0), (1.0, 0.3)] { var c = RingConfig(); c.softness = s; c.thickness = t; c.dim = 0.5; all.append(c) }
        for (i, c) in all.enumerated() { if let p = RingPainter.shared.still(c, W, H, top: 0.03, pointer: i == 7 ? SIMD2(1.2, 0.8) : nil) { x.draw(p, in: CGRect(x: (i % 4) * W, y: (3 - i / 4) * H, width: W, height: H)) } }
        if let i = x.makeImage() { try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent("rings.png")) }
    }

    /// `--walltest DIR`: every wallpaper, still, followed and clicked.
    static func sheet(_ dir: URL, _ hex: String) {
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let p = Palette(Tone(hex: hex) ?? Tone(1, 0.35, 0.12)), W = 480, H = 300, cols = 4, all = WallScene.drawn
        let rows = (all.count + cols - 1) / cols, c = CGContext(data: nil, width: W * cols, height: H * rows, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
        for (i, s) in all.enumerated() {
            var t = WallTouch(); for k in 0..<90 { t.step(SIMD2(0.6 + Float(k) * 0.005, 0.45), dt: 1.0 / 60, now: CACurrentMediaTime() - 1.5 + Double(k) / 60) }
            t.click(SIMD2(0.45, 0.6), now: CACurrentMediaTime() - 0.7)
            if let img = WallPainter.shared.still(s, W, H, palette: p, touch: t) { c.draw(img, in: CGRect(x: (i % cols) * W, y: (rows - 1 - i / cols) * H, width: W, height: H)) }
        }
        if let i = c.makeImage() { try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent("walls\(hex.dropFirst()).png")) }
        // how long the chip needs for one frame of a big screen
for s in all { var t = 9.9; for _ in 0..<4 { _ = WallPainter.shared.still(s, 1728, 1117, palette: p); t = min(t, WallPainter.shared.cost) }; print(s.label, String(format: "%.2f ms", t * 1000)) }
    }
}
