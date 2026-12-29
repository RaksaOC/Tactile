import SwiftUI
import SceneKit
import SwiftUI
import AppKit
import CoreAudio
import CSound
import Foundation

/// Checks for the launcher, charging and the mixer that need no hardware.
enum FeatureTest {
    private static var failed = 0, passed = 0
    private static func check(_ name: String, _ ok: Bool, _ got: Any = "") { if ok { passed += 1 } else { failed += 1; print("FAIL", name, got) } }

    static func run() -> Int32 {
        _ = NSApplication.shared
        // `--desk-only`: the arranged desk by itself, to run beside the rest
        let a = CommandLine.arguments, only = a.contains("--desk-only"); if a.contains("--desk-live") { return DeskLive.run() }
        if only || !a.contains("--new") && !a.contains("--old") { ownDesk() }; if only { print("\(passed) passed, \(failed) failed"); return failed == 0 ? 0 : 1 }
        if a.contains("--moments-only") || a.contains("--moments-sheet") { moments(); print("\(passed) passed, \(failed) failed"); return failed == 0 ? 0 : 1 }
        if !CommandLine.arguments.contains("--new") { sums(); search(); keys(); switching(); charging(); lowBattery(); pages(); settings(); flowing(); garage(); places(); board(); chargeLoop(); sound(); StyleTest.run { check($0, $1, $2) } }
        if !CommandLine.arguments.contains("--old") { ExtrasTest.run { check($0, $1, $2) } }
        print("\(passed) passed, \(failed) failed")
        return failed == 0 ? 0 : 1
    }

    // MARK: Launcher

    private static func sums() {
        for (q, want) in [
            ("2+2", "4"), ("2 + 3 * 4", "14"), ("(2+3)*4", "20"), ("2^10", "1,024"), ("2^3^2", "512"), ("-2^2", "-4"), ("18% of 240", "43.2"), ("200 + 10%", "220"), ("200 - 10%", "180"), ("50 * 10%", "5"),
            ("0.1+0.2", "0.3"), ("sqrt(16)", "4"), ("sqrt 16", "4"), ("√81", "9"), ("1,000 * 3", "3,000"), ("10/4", "2.5"), ("3 x 4", "12"), ("7×8", "56"), ("(1+2", "3"), ("5=", nil), ("2 pi", nil), ("2*pi", "6.28318531"),
            ("1/0", nil), ("42", nil), ("hello", nil), ("2026-12-28", nil), ("", nil), ("1+", nil), ("1password", nil), ("photoshop 2024", nil),
            ("5 km in miles", "3.1069 mi"), ("5km", "3.1069 mi"), ("100 f to c", "37.7778 °C"), ("0 c", "32 °F"), ("1 gb in mb", "1,000 MB"), ("90 min in hours", "1.5 hr"), ("2 weeks in days", "14 days"), ("5 km in kg", nil), ("5 xyz", nil),
        ] as [(String, String?)] {
            let a = Calculator.answer(q)?.text
            check("sum: \(q)", a == want, "\(a ?? "nil"), wanted \(want ?? "nil")")
        }
        check("paste value", Calculator.answer("1000*3")?.plain == "3000")
        let noon = Date(timeIntervalSince1970: 1_798_459_200) // 2026-12-28 12:00 UTC
        check("time in tokyo", Calculator.answer("time in tokyo", now: noon)?.text.hasPrefix("9:00") == true || Calculator.answer("time in tokyo", now: noon)?.text == "21:00", Calculator.answer("time in tokyo", now: noon) as Any)
        check("time in nowhere", Calculator.answer("time in qqqq") == nil)
        for (q, want) in [("10", 10), ("10 min", 10), ("1h 30m", 90), ("90s", 1.5), ("2 hours", 120), ("0", nil), ("abc", nil), ("5 apples", nil), ("9999", nil)] as [(String, Double?)] { check("minutes: \(q)", Calculator.minutes(q) == want, Calculator.minutes(q) as Any) }
        check("deep brackets", Calculator.answer(String(repeating: "(", count: 150) + "1") == nil)
    }

    private static func search() {
        func best(_ q: String, _ names: [String]) -> String? { names.compactMap { n in Matcher.score(Matcher.fold(q), Matcher.fold(n)).map { (n, $0) } }.max { $0.1 < $1.1 }?.0 }
        let apps = ["Safari", "System Settings", "Visual Studio Code", "Notes", "Voice Memos", "Photos", "Photo Booth", "Google Chrome", "Calendar", "Calculator", "Café Finder", "Activity Monitor"]
        for (q, want) in [("saf", "Safari"), ("vsc", "Visual Studio Code"), ("code", "Visual Studio Code"), ("chrome", "Google Chrome"), ("cafe", "Café Finder"), ("photos", "Photos"), ("photo b", "Photo Booth"), ("am", "Activity Monitor"), ("calc", "Calculator"), ("sys set", "System Settings"), ("zzz", nil), ("clndr", "Calendar")] as [(String, String?)] {
            check("find \(q)", best(q, apps) == want, best(q, apps) as Any)
        }
        let file = FileManager.default.temporaryDirectory.appendingPathComponent("launcher-\(UUID()).json")
        let m = LaunchMemory(url: file)
        m.picked("a", for: "x"); m.picked("a", for: "x"); m.picked("b", for: "y")
        check("remembers", m.boost("a", query: "x") > m.boost("a", query: "q") && m.boost("a", query: "q") > m.boost("c", query: "q"))
        check("order", m.top(5) == ["a", "b"]); check("kept", LaunchMemory(url: file).top(1) == ["a"])
        m.clear(); check("forgets", LaunchMemory(url: file).top(5).isEmpty)

        let l = LauncherConfig().links
        check("link", LaunchSearch.link("yt lo-fi & chill", l)?.0.resolved("lo-fi & chill")?.absoluteString == "https://www.youtube.com/results?search_query=lo-fi%20%26%20chill")
        check("link alone", LaunchSearch.link("yt", l) == nil); check("no link", LaunchSearch.link("ytx a", l) == nil)
        for (q, want) in [("github.com", "https://github.com"), ("https://a.b/c?d=1", "https://a.b/c?d=1"), ("localhost:3000", "http://localhost:3000"), ("notes.txt", nil), ("hello", nil), ("3.5", nil), ("a b.com", nil)] as [(String, String?)] { check("address \(q)", LaunchSearch.address(q)?.absoluteString == want, LaunchSearch.address(q) as Any) }
        check("files only", LaunchSearch.filesOnly(" cv") == "cv" && LaunchSearch.filesOnly("find cv") == "cv" && LaunchSearch.filesOnly("cv") == nil)
        check("snippet", Snippet(keyword: "a", text: "Hi {clipboard}").filled(clipboard: "you") == "Hi you")
        check("apps on this Mac", LaunchCatalog.findApps().contains { $0.title == "Calculator" })
    }

    private static func keys() {
        let l = LauncherController.shared
        func press(_ code: UInt16, _ mods: NSEvent.ModifierFlags = [], _ c: String = "") { _ = l.key(NSEvent.keyEvent(with: .keyDown, location: .zero, modifierFlags: mods, timestamp: 0, windowNumber: 0, context: nil, characters: c, charactersIgnoringModifiers: c, isARepeat: false, keyCode: code)!) }
        LaunchCatalog.shared.refresh(force: true)
        RunLoop.main.run(until: Date(timeIntervalSinceNow: 1.5))
        l.query = "calculator"
        check("finds the app", l.results.first?.kind == "App", l.results.first?.title as Any); check("web at the end", l.results.last?.kind == "Web")
        press(125); check("down", l.selection == 1); press(126); press(126); check("wraps", l.selection == l.results.count - 1); l.selection = 0
        press(48); check("tab opens actions", l.inside != nil && l.results.contains { $0.title == "Show in Finder" }); press(53); check("esc goes back", l.inside == nil && l.query == "calculator")
        press(53); check("esc clears", l.query.isEmpty)
        var ran = 0
        let once = LaunchItem(id: "do:test", title: "", icon: .symbol("trash", .red), after: .confirm("Sure?")) { ran += 1 }
        l.run(once); check("asks first", ran == 0 && l.confirming == "Sure?"); press(53); check("esc takes it back", l.confirming == nil)
        l.run(once); l.run(once); check("then does it", ran == 1)
        for (q, id) in [("timer 10", "timer"), ("yt cats", "web:"), ("github.com", "url"), ("5 km", "answer"), ("empty trash", "cmd:trash"), ("left half", "cmd:win.leftHalf"), ("wifi", "settings:"), ("bluetooth settings", "settings:"), ("dark", "cmd:toggleDarkMode"), ("lock", "cmd:lockScreen")] {
            l.query = q; check("“\(q)”", l.results.first?.id.hasPrefix(id) == true, l.results.first?.id as Any)
        }
        if case .confirm = LaunchCatalog.commands().first(where: { $0.id == "cmd:trash" })!.after {} else { check("trash asks", false) }
        l.query = ""
    }

    // MARK: Window switcher

    private static func switching() {
        func w(_ id: Int, _ pid: Int, mini: Bool = false, hidden: Bool = false, far: Bool = false, x: CGFloat = 0) -> SwitchWindow { SwitchWindow(id: CGWindowID(id), pid: pid_t(pid), title: "\(id)", app: "\(pid)", frame: CGRect(x: x, y: 0, width: 100, height: 100), minimized: mini, hidden: hidden, elsewhere: far) }
        screens { w($0, $1, mini: $2, hidden: $3, far: $4, x: $5) }
        let l = [w(1, 10), w(2, 20), w(3, 10), w(4, 30), w(5, 20)]
        var b = SwitchBrain()
        func at(_ n: Int, _ why: String) { check("switcher: \(why)", b.current.map { Int($0.id) } == n, b.current?.id as Any) }
        b.open(l, sameApp: false, front: true, steps: 1); at(2, "a tap goes to the last window")
        b.open(l, sameApp: false, front: false, steps: 1); at(1, "nothing in front: the first")
        b.open(l, sameApp: false, front: true, steps: 3); at(4, "three quick taps")
        b.open(l, sameApp: false, front: true, steps: -1); at(5, "shift goes to the end"); b.move(1); at(1, "wraps"); b.move(-1); at(5, "wraps back")
        b.open(l, sameApp: true, front: true, steps: 1); at(3, "same app"); check("switcher: only that app", b.shown.map(\.id) == [1, 3]); b.toggleSameApp(); at(3, "all again, same window"); check("switcher: all", b.shown.count == 5)
        b.open(l, sameApp: false, front: true, steps: 1); b.toggleSameApp(); at(2, "narrowed"); check("switcher: narrowed to it", b.shown.map(\.id) == [2, 5]); b.remove([2]); at(5, "closed: the next one"); b.remove([5]); check("switcher: app gone, all again", !b.sameApp && b.shown.map(\.id) == [1, 3, 4])
        b.select(2); b.remove([1]); at(4, "stays on its window"); b.select(9); at(4, "no such tile"); b.remove([3, 4]); check("switcher: empty", b.current == nil && b.shown.isEmpty); b.move(1)
        b.open([w(1, 10)], sameApp: false, front: true, steps: 1); at(1, "one window")
        check("switcher: order", SwitchBrain.order([w(1, 1), w(2, 2, mini: true), w(3, 3), w(4, 4, far: true), w(5, 5)], z: [5, 3, 1], recent: [3, 4]).map(\.id) == [3, 4, 5, 1, 2])
        for (k, s, want) in [(48, false, .next), (48, true, .back), (50, false, .sameApp), (53, false, .cancel), (36, false, .pick), (13, false, .close), (46, false, .minimize), (4, false, .hide), (12, false, .quit), (126, false, .up), (3, false, .fullScreen), (2, false, .nextScreen), (0, false, .ignore)] as [(Int64, Bool, SwitchBrain.Step)] { check("switcher key \(k)", SwitchBrain.step(key: k, shift: s) == want) }
        var c = SwitcherConfig(); let mixed = [w(1, 1), w(2, 1, mini: true), w(3, 1, hidden: true), w(4, 1, far: true), w(5, 1, x: 5000)], here = [CGRect(x: 0, y: 0, width: 1000, height: 1000), CGRect(x: 4500, y: 0, width: 1000, height: 1000)]
        check("switcher: everything", SwitcherController.filter(mixed, c, screens: here, at: 0).count == 5); c.minimized = false; c.hidden = false; c.otherSpaces = false; c.thisScreen = true; check("switcher: only here", SwitcherController.filter(mixed, c, screens: here, at: 0).map(\.id) == [1])

        for n in [1, 4, 12, 40, 120] { for previews in [true, false] {
            let room = CGSize(width: 1200, height: 700), g = SwitchGrid.make((0..<n).map { [1.6, 0.7, 3, 0.2, 9][$0 % 5] }, previews: previews, within: room)
            check("switcher grid \(n)", g.rows.flatMap { $0 } == Array(0..<n) && g.size.width <= room.width && (n > 40 || g.size.height <= room.height), g.size)
        } }
        let g = SwitchGrid.make(Array(repeating: 1.6, count: 12), previews: true, within: CGSize(width: 1000, height: 700))
        b.open((1...12).map { w($0, $0) }, sameApp: false, front: true, steps: 0); b.jump(1, centres: g.centres); check("switcher: a row down", b.selection == g.rows[0].count, b.selection); b.jump(-1, centres: g.centres); check("switcher: and up", b.selection == 0); b.jump(-1, centres: g.centres); check("switcher: over the top", g.rows.last!.contains(b.selection))

        // The keys as macOS sends them, through the same door.
        let s = SwitcherController.shared, tap = KeyTap.shared, store = ConfigStore.shared
        func press(_ key: Int, _ flags: CGEventFlags, _ type: CGEventType = .keyDown) -> Bool { let e = CGEvent(keyboardEventSource: nil, virtualKey: CGKeyCode(key), keyDown: type != .keyUp)!; e.flags = flags; return type == .flagsChanged ? s.key(type, e) : tap.handle(type, e) }
        store.config.switcher = SwitcherConfig() // not what is chosen on this Mac
        tap.set("switcher") { s.key($0, $1) }
        check("switcher: Tab alone is left", !press(48, [])); check("switcher: ⌃⌥Tab is left", !press(48, [.maskAlternate, .maskControl])); check("switcher: ⌘Tab is left", !press(48, .maskCommand)); check("switcher: accents still type", !press(50, .maskAlternate))
        store.config.switcher.enabled = false; check("switcher: off", !press(48, .maskAlternate)); store.config.switcher.enabled = true
        check("switcher: takes ⌥Tab", press(48, .maskAlternate)); check("switcher: and its way up", press(48, .maskAlternate, .keyUp)); check("switcher: other keys stay in", press(0, .maskAlternate)); s.cancel(); check("switcher: closed", !press(0, []))
        store.config.switcher.key = .cmdTab; check("switcher: takes ⌘Tab", press(48, .maskCommand)); s.cancel(); check("switcher: takes ⌘`", press(50, .maskCommand)); s.cancel(); store.config.switcher.key = .none; check("switcher: no shortcut", !press(48, .maskCommand)); store.config.switcher = SwitcherConfig()
        tap.set("switcher", nil)
        s.showDemo(); RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.3)); check("switcher: shows", s.showing && s.panel?.isVisible == true && s.brain.selection == 1); s.act(.cancel); check("switcher: esc", !s.showing && s.panel?.isVisible == false)

        var opened = 0; tap.set("launcher") { LauncherController.takes($0, $1) { opened += 1 } }
        check("launcher: takes ⌘Space", press(49, .maskCommand)); check("launcher: not ⌥⌘Space", !press(49, [.maskCommand, .maskAlternate])); check("launcher: not Space", !press(49, []))
        RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.05)); check("launcher: opens once", opened == 1, opened); tap.set("launcher", nil)
        for v in LaunchHotKey.choices { check("launcher key \(v.label) kept", (try? JSONDecoder().decode([LaunchHotKey].self, from: JSONEncoder().encode([v]))) == [v]) }
    }

    private static func screens(_ w: (Int, Int, Bool, Bool, Bool, CGFloat) -> SwitchWindow) {
        let laptop = CGRect(x: 0, y: 0, width: 1512, height: 982), wide = CGRect(x: 1512, y: -400, width: 3440, height: 1440), tall = CGRect(x: -1080, y: -600, width: 1080, height: 1920), all = [tall, laptop, wide]
        for (n, f, want) in [("inside", CGRect(x: 100, y: 100, width: 800, height: 600), 1), ("mostly right", CGRect(x: 1400, y: 0, width: 900, height: 600), 2), ("left", CGRect(x: -900, y: 1000, width: 500, height: 300), 0), ("unplugged", CGRect(x: 9000, y: 0, width: 800, height: 600), 2)] { check("screen: \(n)", SwitchScreens.index(f, all) == want, SwitchScreens.index(f, all) as Any) }
        check("screen: none", SwitchScreens.index(laptop, []) == nil)
        for a in all { for b in all { for f in [CGRect(x: a.minX, y: a.minY, width: 600, height: 400), CGRect(x: a.maxX - 600, y: a.maxY - 400, width: 600, height: 400), a, a.insetBy(dx: 90, dy: 70), a.offsetBy(dx: 300, dy: 200)] { let m = SwitchScreens.moved(f, from: a, to: b); check("screen: moved inside", b.insetBy(dx: -1, dy: -1).contains(m), m) } } }
        check("screen: corner stays a corner", SwitchScreens.moved(CGRect(x: 912, y: 582, width: 600, height: 400), from: laptop, to: wide) == CGRect(x: 4352, y: 640, width: 600, height: 400)); check("screen: too big shrinks", SwitchScreens.moved(wide, from: wide, to: laptop) == laptop)
        var c = SwitcherConfig(); let full = w(1, 1, false, false, true, 0).with { $0.fullScreen = true }, far = w(2, 1, false, false, true, 0)
        c.otherSpaces = false; check("full screen: listed without other Spaces", SwitcherController.filter([full, far], c).map(\.id) == [1]); c.otherSpaces = true; c.fullScreen = false; check("full screen: left out", SwitcherController.filter([full, far], c).map(\.id) == [2])
        for p in SwitchPlace.allCases { check("screen place kept", (try? JSONDecoder().decode([SwitchPlace].self, from: JSONEncoder().encode([p]))) == [p]) }
    }

    /// On real windows: those of a test app with three or more.
    static func switchLive(_ pid: pid_t) -> Int32 {
        _ = NSApplication.shared
        func wait(_ t: Double) { RunLoop.main.run(until: Date(timeIntervalSinceNow: t)) }
        func find() -> WindowFinder.Found { var f: WindowFinder.Found?; WindowFinder.shared.find { f = $0 }; while f == nil { wait(0.005) }; return f! }
        let before = NSWorkspace.shared.frontmostApplication
        func top(_ f: WindowFinder.Found) -> CGWindowID? { f.z.first { id in f.windows.contains { $0.id == id } } }
        _ = find(); let t = Date(); var f = find(); print(String(format: "found %d windows of %d apps in %.0f ms", f.windows.count, Set(f.windows.map(\.pid)).count, Date().timeIntervalSince(t) * 1000))
        WindowFinder.shared.lookFurther(); wait(4); f = find(); print("with other Spaces:", f.windows.count, "elsewhere:", f.windows.filter(\.elsewhere).count, "minimised:", f.windows.filter(\.minimized).count, "hidden:", f.windows.filter(\.hidden).count)
        func mine() -> [SwitchWindow] { f.windows.filter { $0.pid == pid }.sorted { $0.title < $1.title } }
        let l = mine(); check("live: finds them", l.count == 3, l.map(\.title)); guard l.count == 3 else { return 1 }
        for w in [l[0], l[2], l[1]] { WindowFinder.focus(w); wait(0.7); f = find(); check("live: brings \(w.title) forward", top(f) == w.id && NSWorkspace.shared.frontmostApplication?.processIdentifier == pid, top(f) as Any) }
        WindowFinder.minimize(l[0], true); wait(1.2); f = find(); check("live: minimises", mine().first?.minimized == true); WindowFinder.focus(l[0].with { $0.minimized = true }); wait(1.2); f = find(); check("live: brings it back", mine().first?.minimized == false && top(f) == l[0].id)
        NSRunningApplication(processIdentifier: pid)?.hide(); wait(0.8); f = find(); check("live: hidden", mine().count == 3 && mine().allSatisfy(\.hidden), mine().map(\.hidden)); WindowFinder.focus(mine()[1]); wait(1); f = find(); check("live: shows it again", top(f) == l[1].id)
        func t2() -> SwitchWindow? { mine().first { $0.id == l[1].id } }
        WindowFinder.fullScreen(t2()!, true); wait(2.6); f = find(); check("live: full screen", t2()?.fullScreen == true && t2()?.elsewhere == false, t2() as Any)
        WindowFinder.focus(mine()[0]); wait(2); f = find(); check("live: out to a plain window", top(f) == l[0].id, top(f) as Any); check("live: still lists the full screen one", t2()?.fullScreen == true && t2()?.elsewhere == true, mine().map { ($0.title, $0.fullScreen, $0.elsewhere) })
        if let w = t2() { WindowFinder.focus(w); wait(2); f = find(); check("live: back into full screen", t2()?.elsewhere == false && f.z.contains(l[1].id)); WindowFinder.fullScreen(t2()!, false); wait(3); f = find(); check("live: leaves full screen", t2()?.fullScreen == false) }
        WindowFinder.close(l[2]); wait(0.8); f = find(); check("live: closed", mine().map(\.title) == [l[0].title, l[1].title], mine().map(\.title))
        before?.activate(); print("\(passed) passed, \(failed) failed"); return failed == 0 ? 0 : 1
    }

    // MARK: Charging

    /// The real controller against a made-up Mac.
    private static func chargeLoop() {
        let mac = DemoChargeLimit(), c = ChargeController.shared, s = ConfigStore.shared
        func wait(_ t: Double) { RunLoop.main.run(until: Date(timeIntervalSinceNow: t)) }
        PortMonitor.shared.loadDemo()
        s.config.charge = ChargeConfig()
        c.every = 0
        c.start(backend: mac); wait(0.3); check("off: nothing written", mac.log.isEmpty, mac.log)
        s.config.charge.enabled = true; wait(1.2); check("on: 80", mac.log == [80], mac.log)
        c.update(); wait(0.6); check("said once", mac.log == [80], mac.log)
        s.config.charge.limit = 60; wait(1.2); check("60", mac.now.limit == 60)
        c.chargeFull(); wait(0.8); check("full", mac.now.effective == 100); c.cancelRun(); wait(0.8); check("back", mac.now.effective == 60, mac.log)
        mac.now = ChargeReading(limit: 90, state: 1); c.update(); wait(0.4); check("System Settings wins", s.config.charge.limit == 90 && s.config.charge.enabled, s.config.charge); wait(0.8)
        mac.now = ChargeReading(limit: 100, state: 0); c.update(); wait(0.4); check("switched off there", !s.config.charge.enabled); wait(0.8)
        s.config.charge.limit = 70; s.config.charge.enabled = true; wait(1.2); c.chargeFull(); wait(0.8); c.shutdown(); check("quitting puts it back", mac.now.limit == 70, mac.log)
        c.cancelRun(); wait(0.8); s.config.charge.enabled = false; wait(1.2); check("off: 100", mac.now.effective == 100, mac.log)
        let n = mac.log.count; c.update(); wait(0.6); check("then leaves it alone", mac.log.count == n)
    }

    private static func board() {
        let all = FeatureBoard.all; var c = Config()
        check("board: ids once, pictures exist", Set(all.map(\.id)).count == all.count && all.allSatisfy { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) != nil }, all.filter { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) == nil }.map(\.symbol))
        for f in all {
            var x = Config(); f.set(&x, true); let on = f.get(x), n = FeatureBoard.on(x); f.set(&x, false)
            check("board: \(f.id) switches alone", on && !f.get(x) && FeatureBoard.on(x) == n - 1, n)
        }
        c.fans.mode = .steady; c.hinge.creak = true
        let before = c, was = all.filter { $0.get(c) }.map(\.id)
        FeatureBoard.allOff(&c); check("board: all off", FeatureBoard.on(c) == 0 && c.fans.mode == .auto && FeatureBoard.resting(c).map(\.id) == was, c.rest)
        var hand = c; let slap = all.first { $0.id == "slap" }!, knock = all.first { $0.id == "knock" }!
        FeatureBoard.set(slap, true, &hand); FeatureBoard.set(slap, false, &hand); FeatureBoard.set(knock, true, &hand); FeatureBoard.allOff(&hand)
        check("board: off by hand stays off, twice off forgets nothing", Set(FeatureBoard.resting(hand).map(\.id)) == Set(was).subtracting(["slap"]).union(["knock"]), hand.rest)
        FeatureBoard.allOff(&hand); check("board: nothing on, nothing changes", FeatureBoard.resting(hand).count == was.count, hand.rest)
        FeatureBoard.backOn(&c); c.rest = before.rest; check("board: back as it was", c == before, all.filter { $0.get(c) }.map(\.id))
        for n in 1...4 { let l = FeatureBoard.columns(n); check("board: \(n) columns hold every group", l.flatMap { $0 }.sorted() == Array(FeatureBoard.groups.indices) && l.allSatisfy { !$0.isEmpty }, l) }
        let f = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-rest-\(UUID().uuidString).json"); defer { try? FileManager.default.removeItem(at: f) }
        var k = Config(); FeatureBoard.allOff(&k); try? JSONEncoder().encode(k).write(to: f); check("board: remembered in the file", ConfigStore.load(f)?.rest == k.rest && !k.rest.ids.isEmpty, k.rest)
        check("board: found by searching", PageSearch.find("dashboard").first?.page == .overview && PageSearch.find("overview").first?.page == .overview, "")
    }

    private static func pages() {
        func top(_ q: String) -> Page? { PageSearch.find(q).first?.page }
        for (q, want) in [("low battery", .charge), ("charging", .charge), ("battery", .charge), ("breaking heart", .charge), ("heartb", .body), ("notch", .notch), ("ram", .stats), ("cpu", .stats), ("airpods", .bluetooth), ("wifi", .network), ("wi-fi", .network), ("EQUAL", .mixer), ("fan", .fans), ("dark", .look), ("login", .general), ("alarm", .guardian), ("posture", .timer), ("overheat", .heat), ("customize the dashboard", .overview), ("3d", .overview), ("clip", .clipboard), ("snap", .windows), ("keep awake", .awake), ("theme", .look), ("reverse scroll", .mouse), ("usb", .ports)] as [(String, Page)] { check("page: \(q)", top(q) == want, PageSearch.find(q)) }
        check("page: nothing", PageSearch.find("  ").isEmpty && PageSearch.find("qqzz").isEmpty); check("page: the setting is named", PageSearch.find("airpods").first?.setting == "AirPods"); check("page: once each", PageSearch.find("light").count == Set(PageSearch.find("light").map(\.page)).count)
        check("page: every page can be found", Page.allCases.allSatisfy { p in !p.settings.isEmpty && PageSearch.find(p.title).contains { $0.page == p } })
    }

    /// Every switch, slider and section by its name, and what people really type.
    private static func settings() {
        let all = SettingIndex.all
        check("setting: plenty of them", all.filter { $0.kind == .control }.count > 400 && all.filter { $0.kind == .section }.count > 90, all.count)
        let lines = SettingIndex.written.split(separator: "\n"); check("setting: every line is read", lines.allSatisfy { let c = $0.split(separator: "\t", omittingEmptySubsequences: false); return c.count == 4 && Page(rawValue: String(c[0])) != nil && Setting.Kind(rawValue: String(c[1])) != nil })
        let lost = all.filter { s in s.kind != .note && !PageSearch.find(s.name).contains { h in h.page == s.page && h.items.contains { SettingIndex.tidy($0.name) == SettingIndex.tidy(s.name) } } }
        check("setting: each is found by its own name", lost.isEmpty, lost.map { "\($0.page.rawValue): \($0.name)" }.prefix(12))
        for f in FeatureBoard.all { check("setting: switch \(f.id) is there", all.contains { $0.feature?.id == f.id }) }
        for (q, page, name) in [("hover delay", .notch, "Hover delay"), ("notch hover", .notch, "hover"), ("notch speed", .notch, "Animation speed"), ("eject lid", .disks, "close the lid"), ("hot battery", .charge, "hot"), ("battery sound", .charge, "Sound"), ("key lights", .keyboard, "light"), ("walk away", .guardian, "walk away"), ("corners", .look, "Corners"),
                                ("one colour", .look, "One colour for every tool"), ("charge limit", .charge, "Charge limit"), ("heartbeat trackpad", .charge, "heartbeat"), ("animtion speed", .notch, "Animation speed"), ("colour", .look, "Colour"), ("color", .look, "Colour"), ("tilt sensitivity", .motion, "Tilt sensitivity"), ("metronome tempo", .timer, "Tempo")] as [(String, Page, String)] {
            let h = PageSearch.find(q), at = h.prefix(3).first { $0.page == page }
            check("setting: \(q)", at?.items.prefix(4).contains { $0.name.localizedCaseInsensitiveContains(name) } == true, h.prefix(3).map { "\($0.page.rawValue): \($0.items.prefix(3).map(\.name))" })
        }
        check("setting: nonsense finds nothing", ["qqzz", "xkcdvv", "zzz battery"].allSatisfy { PageSearch.find($0).allSatisfy(\.items.isEmpty) })
        check("setting: one letter off", SettingIndex.near("batery", "battery") && SettingIndex.near("chrage", "charge") && SettingIndex.near("animtion", "animation") && !SettingIndex.near("mouse", "house") && !SettingIndex.near("stats", "scale"))
        let t = CACurrentMediaTime(); for q in ["b", "ba", "battery", "key lights", "notch animation speed"] { _ = PageSearch.find(q) }; let ms = (CACurrentMediaTime() - t) * 200
        check("setting: fast enough to type", ms < 60, "\(Int(ms)) ms a search")
    }

    /// A half that is asked for again goes on to the next screen.
    private static func flowing() {
        check("flow: on from the start", WindowsConfig().flow)
        let two = [CGRect(x: 0, y: 0, width: 1920, height: 1080), CGRect(x: 1920, y: -100, width: 1440, height: 2560)], up = [CGRect(x: 0, y: 0, width: 1728, height: 1117), CGRect(x: -100, y: -1080, width: 1920, height: 1080)]
        func at(_ a: WinAction, _ i: Int, _ s: [CGRect]) -> String { WindowManager.onward(a, from: i, s).map { "\($0.screen) \($0.half.rawValue)" } ?? "-" }
        check("flow: right goes to the left half next door", at(.rightHalf, 0, two) == "1 leftHalf", at(.rightHalf, 0, two)); check("flow: left goes back", at(.leftHalf, 1, two) == "0 rightHalf", at(.leftHalf, 1, two))
        check("flow: around the end", at(.rightHalf, 1, two) == "0 leftHalf" && at(.leftHalf, 0, two) == "1 rightHalf"); check("flow: one screen stays", at(.rightHalf, 0, [two[0]]) == "-")
        check("flow: up to the screen above", at(.topHalf, 0, up) == "1 bottomHalf" && at(.bottomHalf, 1, up) == "0 topHalf"); check("flow: nothing above", at(.topHalf, 1, up) == "-" && at(.topHalf, 0, two) == "-", at(.topHalf, 0, two))
        check("flow: stacked screens still go sideways", at(.rightHalf, 0, up) == "1 leftHalf"); check("flow: quarters stay", at(.topLeft, 0, two) == "-")
    }

    /// Every setting there is has something to show, and it looks different when the setting is.
    private static func moments() {
        MainActor.assumeIsolated {
            var c = Config(); for p in Place.allCases { p.main?.set(&c, true) }
            c.launcher.snippets = [Snippet(keyword: "hi", text: "Hello")]; c.fun.weather = true; c.camera.gestures = true; c.face.distance = true; c.slap.enabled = true; c.keyboard.showKeys = true; c.voice.dictation = true; c.voice.changer = true; c.audio.micEnabled = true; c.tools.dockPreviews = true; c.monitors.keys = true; c.light.autoDark = true; c.motion.lidDial = true; c.camera.presence = true; c.ambience.on = true; c.wallpaper.colours = .own; c.fingers.squeeze = true; c.menuBar.stats = [.cpu, .memory]; c.monitors.bright = true; c.fans.mode = .steady; c.ring.shape = .circle
            @MainActor func shot(_ p: String, _ act: MacMoment.Act, _ c: Config, _ old: Config, _ at: Double = 1.7) -> Data? {
                var d: MacDemo; if case .own(let q) = act { d = MacDemo(place: q, c: c, t: 1.7, live: MacLive()) } else { d = MacDemo(place: .mac, c: c, t: 1.7, live: MacLive()); d.moment = MacMoment(path: p, old: old, began: 0, until: 9, off: MacMoment.off(p, c)); d.since = at }
                let r = ImageRenderer(content: d); r.scale = 0.3; return r.cgImage?.dataProvider?.data as Data?
            }
            let pool: [String] = NotchForm.allCases.map(\.rawValue) + NotchFinish.allCases.map(\.rawValue) + NotchPlace.allCases.map(\.rawValue) + NotchGlance.allCases.map(\.rawValue) + WheelMode.allCases.map(\.rawValue) + ScrollModifierAction.allCases.map(\.rawValue) + PointerMode.allCases.map(\.rawValue) + HapticPattern.allCases.map(\.rawValue) + HapticTexture.allCases.map(\.rawValue) + EdgeFunction.allCases.map(\.rawValue) + TriggerKey.allCases.map(\.rawValue) + KeySoundPack.allCases.map(\.rawValue) + KeyLightStyle.allCases.map(\.rawValue) + KeycapLook.allCases.map(\.rawValue) + VoiceEffect.allCases.map(\.rawValue) + SkyKind.allCases.map(\.rawValue) + WallScene.allCases.map(\.rawValue) + WallColours.allCases.map(\.rawValue) + WallDetail.allCases.map(\.rawValue) + RingShape.allCases.map(\.rawValue) + RingTone.allCases.map(\.rawValue) + RingMotion.allCases.map(\.rawValue) + SwitchKey.allCases.map(\.rawValue) + SwitchPlace.allCases.map(\.rawValue) + LaunchHotKey.allCases.map(\.rawValue) + ClipHotKey.allCases.map(\.rawValue) + LowBatteryLook.allCases.map(\.rawValue) + FanMode.allCases.map(\.rawValue) + BoothFilter.allCases.map(\.rawValue) + PointerClick.allCases.map(\.rawValue) + ColourFormat.allCases.map(\.rawValue) + AwayAction.allCases.map(\.rawValue) + SlapSensitivity.allCases.map(\.rawValue) + SoundPack.allCases.map(\.rawValue) + ClosedLidMode.allCases.map(\.rawValue) + NoDisplayAction.allCases.map(\.rawValue) + StatStyle.allCases.map(\.rawValue) + StatColour.allCases.map(\.rawValue) + HUDPosition.allCases.map(\.rawValue) + AliveStyle.allCases.map(\.rawValue) + AliveConfig.Strength.allCases.map(\.rawValue) + AliveConfig.Speed.allCases.map(\.rawValue) + ["#22AA88", "Hello there"]
            let l = MacMoment.leaves(); var none: [String] = [], same: [String] = [], empty: [String] = []; check("moments: many settings", l.count > 250, l.count)
            // `--moments-sheet DIR`: pictures to look at
            if let i = CommandLine.arguments.firstIndex(of: "--moments-sheet") {
                let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1]); try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); var old = c; old.keyboard.volume = 0.1; old.slap.volume = 0.1
                for p in ["charge.low.look", "charge.limit", "charge.heatLimit", "charge.fullByMinute", "hinge.creak", "hinge.closeOpenAction", "keyboard.volume", "keyboard.pack", "keyboard.lightStyle", "keyboard.boardLook", "keyboard.holdQuit", "keyboard.forceLimit", "notch.hoverDelay", "notch.swipe", "notch.musicActivity", "gestures.swipeUp", "slap.double", "slap.sensitivity", "knock.codes", "launcher.hotKey", "launcher.links", "launcher.snippets", "windows.edgeSnap", "windows.snapLayouts", "windows.snapAssist", "windows.flow", "windows.shortcuts", "tools.greenButton", "light.darkLux", "wallpaper.saverClock", "prompter.speed", "fun.sky", "alive.style", "menuBar.hiderEnabled", "mouse.trackpadReverseVertical", "mouse.pointerSpeed", "hideCursor", "wallpaper.clicks", "camera.awayAction", "face.inkWidth", "power.history", "voice.language", "widgetLook", "audio.clapAction", "ring.motion", "body.drops", "fans.points", "look.corners"] {
                    guard let act = MacMoment.act(p, c) else { continue }
                    for (n, at) in [0.7, 1.9].enumerated() { var d = MacDemo(place: .mac, c: c, t: at, live: MacLive()); if case .own(let q) = act { d = MacDemo(place: q, c: c, t: at, live: MacLive()) } else { d.moment = MacMoment(path: p, old: old, began: 0, until: 9); d.since = at }
                        let r = ImageRenderer(content: d); r.scale = 0.4; if let i = r.cgImage { try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent("\(p)-\(n).png")) } }
                }
                return
            }
            let args = CommandLine.arguments, part = args.firstIndex(of: "--moments-only").flatMap { args.indices.contains($0 + 1) ? Int(args[$0 + 1]) : nil }
            for (i, p) in l.enumerated() where !MacMoment.quiet(p) && (part == nil || i % 4 == part) {
                var c = c; if p == "ring.second" { c.ring.tone = .two }; if p == "ring.colour" { c.ring.tone = .colour }; if p == "ring.corners" { c.ring.shape = .edge }
                guard let act = MacMoment.act(p, c) else { none.append(p); continue }
                let v = MacMoment.value(p, c); guard let a = shot(p, act, c, c) else { empty.append(p); continue }
                var other: Config?
                if let n = v as? NSNumber { other = CFGetTypeID(n) == CFBooleanGetTypeID() ? MacMoment.set(p, !n.boolValue, c) : MacMoment.set(p, n.doubleValue == 0 ? 3 : n.doubleValue > 1 && n.doubleValue.rounded() == n.doubleValue ? n.doubleValue + max(1, (n.doubleValue * 0.2).rounded()) : n.doubleValue * 0.6, c) }
                else if v is String { other = pool.lazy.compactMap { MacMoment.set(p, $0, c) }.first { $0 != c } }
                guard let other, let act2 = MacMoment.act(p, other) else { continue }
                if other == c { continue }
                if shot(p, act2, other, other) == a, ![2.72, 3.5].contains(where: { shot(p, act2, other, other, $0) != shot(p, act, c, c, $0) }), !p.hasPrefix("look.") { same.append(p) }
            }
            check("moments: every setting has something to show", none.isEmpty, none); check("moments: a picture of each", empty.isEmpty, empty); check("moments: it looks different when the setting is", same.isEmpty, "\(same.count) \(same)")
            check("moments: the speed-ups of macOS too", Tweak.all.allSatisfy { t in var d = MacDemo(place: .mac, c: c, t: 1.7, live: MacLive()); d.moment = MacMoment(path: "tweak." + t.id, old: c, began: 0, until: 9, shows: MacMoment.tweak(t.id)); d.since = 1.7; let r = ImageRenderer(content: d); r.scale = 0.2; return r.cgImage != nil }, "")
            var x = c; x.charge.low.look = .sleepy; check("moments: finds what changed", MacMoment.path(c, x) == "charge.low.look", MacMoment.path(c, x) ?? "nothing"); x = c; x.slap.enabled = false; x.slap.volume = 0.1; check("moments: the main switch only counts alone", MacMoment.path(c, x, besides: Place.slap.main) == "slap.volume", MacMoment.path(c, x, besides: Place.slap.main) ?? "nothing")
        }
    }

    /// Fitting the Mac: every place has a view, a switch that exists and a screen that draws, on and off.
    private static func garage() {
        let all = MacSpot.around.flatMap(\.places)
        check("garage: every place once", Set(all).count == all.count && MacSpot.around.count == MacSpot.allCases.count - 2, all.count); check("garage: each has a place to stand", all.allSatisfy { $0.view != nil }, all.filter { $0.view == nil })
        check("garage: nothing is forgotten", Set(Place.features).subtracting(all).isEmpty, Set(Place.features).subtracting(all))
        MainActor.assumeIsolated {
            for on in [true, false] {
                var c = Config(); for f in FeatureBoard.all { f.set(&c, on) }
                for p in all { let r = ImageRenderer(content: MacDemo(place: p, c: c, t: 1.7, live: MacLive())); r.scale = 0.25; check("garage: \(p.rawValue) \(on ? "on" : "off")", r.cgImage != nil) }
            }
        }
    }

    /// With a window of its own, and only when there is a second screen.
    static func flowTest() {
        let s = NSScreen.screens; guard AXIsProcessTrusted(), s.count > 1 else { print("needs access and two screens", AXIsProcessTrusted(), s.count); exit(0) }
        NSApplication.shared.setActivationPolicy(.accessory)
        let w = NSWindow(contentRect: NSRect(x: s[0].frame.midX - 200, y: s[0].frame.midY - 150, width: 400, height: 300), styleMask: [.titled, .resizable], backing: .buffered, defer: false); w.title = "Tactile test"; w.orderFrontRegardless()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            let list: [AXUIElement] = AXWindow.copy(AXUIElementCreateApplication(getpid()), kAXWindowsAttribute) ?? []
            guard let ax = list.first else { print("no window"); exit(1) }
            let steps: [WinAction] = Array(repeating: .rightHalf, count: s.count * 2 + 1) + Array(repeating: .leftHalf, count: 3)
            for a in steps { WindowManager.shared.perform(a, on: ax); let f = w.frame, i = s.firstIndex { $0.frame.contains(NSPoint(x: f.midX, y: f.midY)) } ?? -1; print(a.rawValue, "-> screen", i, i < 0 ? "" : f.midX < s[i].frame.midX ? "left half" : "right half", Int(f.width), "of", i < 0 ? 0 : Int(s[i].frame.width)) }
            exit(0)
        }
        NSApplication.shared.run()
    }

    /// The arranged desk: what is remembered, every look, everything that can stand on it.
    static func ownDesk() {
        // what is written down can be read again, also by a version that knows less
        var c = DeskConfig(); c.looks["keyboard:K"] = { var l = ThingLook(); l.board = .round; l.main = "#FF0000"; return l }(); c.places["mouse"] = DeskSpot(x: 40, z: 5, turn: 12); c.top = .oak; c.extras = [DeskExtra(.cat, x: 50), DeskExtra(.lava, x: -50)]; c.stickers = [MacSticker(.words, "hi")]
        let j = try! JSONEncoder().encode(c); check("desk: remembered", (try? JSONDecoder().decode(DeskConfig.self, from: j)) == c)
        var o = try! JSONSerialization.jsonObject(with: j) as! [String: Any]; o["extras"] = (o["extras"] as! [[String: Any]]) + [["kind": "spaceship", "x": 3]]; o["top"] = "marble"; o["looks"] = ["keyboard:K": ["board": "round", "shine": 4]]
        let n = try? JSONDecoder().decode(DeskConfig.self, from: JSONSerialization.data(withJSONObject: o)); check("desk: from another version", n?.extras.count == 2 && n?.top == DeskTop.none && n?.looks["keyboard:K"]?.board == .round && n?.stickers.count == 1, n as Any)
        // every device is noted once; hidden ones go, kept ones stay while they are away
        var two = MacDesk.sample; two.displays.append({ var s = two.displays[1]; s.id = 77; return s }()); let notes = DeskBook.notes(two, at: Date()); check("desk: every device has its own name", Set(notes.map(\.id)).count == notes.count && notes.count == two.displays.count + two.gadgets.count + 4, notes.map(\.id))
        let ids = Set(notes.map(\.id)), mouse = notes.first { $0.kind == .mouse }!, side = notes.first { $0.kind == .monitor && $0.display?.main == false }!, phone = notes.first { $0.gadget?.shape == .iphone }!
        var h = DeskConfig(); h.hidden = [mouse.id, side.id, phone.id]; let a = DeskBook.dressed(two, h, notes, ids); check("desk: hidden things are not there", a.mouse == .none && a.displays.count == two.displays.count - 1 && !a.gadgets.contains { $0.shape == .iphone })
        var k = DeskConfig(); k.kept = [mouse.id, side.id, phone.id]; let b = DeskBook.dressed(MacDesk(), k, notes, []); check("desk: kept things stay", b.mouse != .none && b.displays.count == 1 && b.gadgets.count == 1 && b.ids["mouse"] == mouse.id, b); check("desk: others do not", DeskBook.dressed(MacDesk(), DeskConfig(), notes, []).displays.isEmpty)
        do { var d = MacDesk.sample; let full = DeskBook.notes(d, at: Date()); d.displays[2].name = "iPad"; let k = DeskBook.known(d, full); check("desk: one iPad, not two", k.displays[2].name == MacDesk.sample.displays[2].name && DeskBook.tidy(full + DeskBook.notes(d, at: Date()).filter { $0.name == "iPad" }).count == full.count) }
        // every look can be built
        var kind = MacKind(id: ""); kind.body = .pro14
        func model(_ set: (inout MacDesk) -> Void) -> MacModel? { var d = MacDesk.sample; d.ids = ["keyboard": "k", "mouse": "m"]; for s in d.displays { d.ids["screen:\(s.id)"] = "s" }; set(&d); return MacModel(kind, desk: d) }
        func size(_ m: MacModel?, _ k: String) -> SIMD3<Double> { m?.extent[k].map { $0.1 - $0.0 } ?? .zero }
        for t in ThingLook.Board.allCases { let l = ThingLook.Layout.allCases[(ThingLook.Board.allCases.firstIndex(of: t) ?? 0) % ThingLook.Layout.allCases.count]
            let m = model { $0.style.looks["k"] = { var q = ThingLook(); q.board = t; q.layout = l; q.glow = true; return q }() }, z = size(m, "keyboard"); check("desk: a \(t.rawValue) keyboard, \(l.rawValue)", z.x > 24 && z.x < 50 && z.z > 8 && z.z < 20 && z.y > 0.4 && z.y < 9, z) }
        let wide = ThingLook.Layout.allCases.filter { $0 != .auto }.map { BoardPlan.of($0).size.width }; check("desk: small keyboards are smaller", wide == wide.sorted(by: >) && wide[0] > wide[4] * 1.4, wide)
        for t in ThingLook.Mouse.allCases { let z = size(model { $0.style.looks["m"] = { var q = ThingLook(); q.mouse = t; return q }() }, "mouse"); check("desk: a \(t.rawValue) mouse", z.x > 4 && z.x < 13 && z.z > 7 && z.z < 16 && z.y > 1, z) }
        for t in ThingLook.Stand.allCases { let m = model { $0.style.looks["s"] = { var q = ThingLook(); q.stand = t; q.curve = t == .foot ? 1 : 0; q.bar = true; return q }() }, z = size(m, "screen:\(MacDesk.sample.displays[0].id)"); check("desk: a monitor on its \(t.rawValue)", z.x > 55 && z.x < 80 && z.y > 34, z) }
        // the nice things stand on the desk, not in it
        for e in DeskExtra.Kind.allCases { let q = DeskExtra(e, x: 60, z: -10), m = model { $0.style.extras = [q] }, z = m?.extent[q.node]; check("desk: \(e.rawValue)", z.map { $0.0.y > (e == .cat ? -1.5 : -0.6) && $0.0.y < 0.6 && $0.1.y > 3 && $0.1.y < 60 && $0.1.x - $0.0.x > 4 } ?? false && m?.shows(q.node, nil, .desk) == true && NSImage(systemSymbolName: e.symbol, accessibilityDescription: nil) != nil, z as Any) }
        for t in DeskTop.allCases where t != .none { let m = model { $0.style.top = t; $0.style.mat = DeskMat.allCases[(DeskTop.allCases.firstIndex(of: t) ?? 0) % 8 + 1] }; check("desk: top \(t.rawValue)", (m?.ground.childNodes.count ?? 0) >= 4 && m?.ground.childNodes.allSatisfy { $0.renderingOrder < -5 } == true) }
        // six more find a place of their own
        do { var all: [DeskExtra] = [], clash = false; for e in [DeskExtra.Kind.tower, .cat, .plant, .mug, .lamp, .duck] { let m = model { $0.style.extras = all }, s = m?.free(e.room) ?? DeskSpot(); clash = clash || all.contains { hypot($0.x - s.x, $0.z - s.z) < ($0.kind.room + e.room) * 0.8 }; all.append(DeskExtra(e, x: s.x, z: s.z)) }; check("desk: new things are not hidden behind the Mac", !all.contains { abs($0.x) < 15 && $0.z < 0 }, all.map { ($0.kind, $0.x, $0.z) }); check("desk: new things find a free place", !clash, all.map { ($0.kind, $0.x, $0.z) }) }
        // where its owner puts it, it stays
        do { let m = model { $0.style.places["mouse"] = DeskSpot(x: -44, z: 9, turn: 30) }; check("desk: put somewhere else", abs(Double(m?.movable["mouse"]?.position.x ?? 0) + 44) < 0.01 && m?.line.all.contains { $0.name == "mouse" } == false, m?.movable["mouse"]?.position as Any); check("desk: monitors move, the charger stays", m?.movable.keys.contains { $0.hasPrefix("screen") } == true && m?.movable.keys.contains { $0.contains("charger") } == false, m?.movable.keys as Any) }
        for t in MacKind.Body.allCases { var k = MacKind(id: ""); k.body = t; var d = MacDesk(); d.style.stickers = [MacSticker(.art, "star.fill")]; let m = MacModel(k, desk: d); check("desk: stickers on \(t.rawValue)", m?.backNode?.geometry != nil && (m?.back.width ?? 0) > 9); m?.paste([]); check("desk: and off", m?.backNode?.geometry == nil) }
        // the camera goes to what is being changed, and the wallpaper never rests
        var d = MacDesk.sample; let cat = DeskExtra(.cat, x: 52, z: 6); d.style.extras = [cat]; d.style.top = .walnut
        guard let s = MacStage(calm: false, desk: d) else { check("desk: a stage", false); return }
        s.start(); s.show(.desk); for _ in 0..<300 { s.advance(1 / 60) }; let far = s.eye.position
        s.focus(on: cat.node); for _ in 0..<300 { s.advance(1 / 60) }; let p = s.eye.position; check("desk: the camera goes to it", hypot(Double(p.x) - 52, Double(p.z) - 6) < 75 && p.y > 4 && abs(p.x - far.x) > 5, p)
        s.focus(on: "lid"); for _ in 0..<300 { s.advance(1 / 60) }; check("desk: and behind the lid", s.eye.position.z < 0 && s.eye.position.y > 2, s.eye.position)
        s.focus(on: nil); s.endless = true; for _ in 0..<1200 { s.advance(1 / 60) }; let was = s.eye.position; for _ in 0..<600 { s.advance(1 / 60) }; check("desk: the wallpaper goes on moving", abs(was.x - s.eye.position.x) + abs(was.z - s.eye.position.z) > 1, (was, s.eye.position))
        // which names there are: only of what can be seen
        do {
            guard let o = MacStage(calm: false, desk: MacDesk()) else { return }; o.start(); func run() { for _ in 0..<400 { o.advance(1 / 60) } }
            func seen() -> Set<MacSpot> { let e = SIMD3<Double>(o.eye.simdPosition); return Set(MacSpot.around.filter { let q = o.mac.pin($0); return !o.mac.hides(q.onLid ? o.onLid(q.at, 108) : q.at, e, 108, $0) }) }
            run(); let front = seen(); o.drag(CGSize(width: 540, height: 0)); run(); let back = seen()
            check("names: all from the front", front.isSuperset(of: [.keyboard, .screen, .trackpad, .notch, .whole]), front); check("names: from behind none of what is hidden", back.isDisjoint(with: [.keyboard, .screen, .trackpad, .notch]) && !back.isEmpty, back)
        }
        check("desk: the last of the scenes, and not a shader", WallScene.allCases.last == .desk && !WallScene.drawn.contains(.desk) && !WallScene.desk.isDrawn)
        // a thing is taken and put down with the mouse, and a click picks it
        do {
            var picked: [String] = []; let v = MacSceneView.Board(frame: NSRect(x: 0, y: 0, width: 1000, height: 700)), w = NSWindow(contentRect: v.frame, styleMask: .borderless, backing: .buffered, defer: false); w.isReleasedWhenClosed = false; w.contentView = v
            func run(_ n: Int) { for _ in 0..<n { s.advance(1 / 60) }; SCNTransaction.flush(); if n > 60 { RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.03)) } }
            v.stage = s; v.scene = s.scene; v.pointOfView = s.eye; v.thing = { picked.append($0) }; s.endless = false; s.resized(v.frame.size); s.arranging = true; run(400)
            let eye = s.eye.simdWorldFront; check("desk: arranged straight from the front", abs(eye.x) < 0.02 && eye.z < -0.5 && eye.y < -0.4, eye)
            let still = s.eye.simdPosition; s.drag(CGSize(width: 90, height: 0)); run(120); check("desk: and the camera stands still", simd_distance(still, s.eye.simdPosition) < 0.3, simd_distance(still, s.eye.simdPosition))
            let n = s.mac.movable[cat.node]!, b = n.presentation.boundingBox; func middle() -> CGPoint { let q = v.projectPoint(n.convertPosition(SCNVector3((b.min.x + b.max.x) / 2, b.max.y * 0.35, (b.min.z + b.max.z) / 2), to: nil)); return CGPoint(x: CGFloat(q.x), y: CGFloat(q.y)) }
            var p = middle()
            func e(_ t: NSEvent.EventType) -> NSEvent { NSEvent.mouseEvent(with: t, location: p, modifierFlags: [], timestamp: 0, windowNumber: w.windowNumber, context: nil, eventNumber: 0, clickCount: 1, pressure: 1)! }
            v.mouseDown(with: e(.leftMouseDown)); v.mouseUp(with: e(.leftMouseUp)); check("desk: a click picks it", picked == [cat.node], (picked, p))
            let old = ConfigStore.shared.config.desk; ConfigStore.shared.config.desk.extras = [cat]; v.mouseDown(with: e(.leftMouseDown)); p.x += 6; v.mouseDragged(with: e(.leftMouseDragged)); v.mouseUp(with: e(.leftMouseUp)); run(90); p = middle(); let x = Double(n.position.x); v.mouseDown(with: e(.leftMouseDown)); let at = p
            for _ in 0..<8 { p.x += 2; p.y += 3; v.mouseDragged(with: e(.leftMouseDragged)); run(2) }; run(40); let now = middle()
            check("desk: it stays under the pointer", abs((now.x - at.x) - (p.x - at.x)) < 6 && abs(now.y - p.y) < 14, (at, p, now))
let goal = v.projectPoint(SCNVector3(-58, 2, 22)), start = p; for i in 1...20 { let k = CGFloat(i) / 20; p = CGPoint(x: start.x + (CGFloat(goal.x) - start.x) * k, y: start.y + (CGFloat(goal.y) - start.y) * k); v.mouseDragged(with: e(.leftMouseDragged)); run(2) }
            let said = s.holding; v.mouseUp(with: e(.leftMouseUp)); run(90); let to = ConfigStore.shared.config.desk.extras.first; check("desk: dragged across the desk", abs((to?.x ?? 99) + 58) < 14 && abs(Double(n.position.x) - (to?.x ?? 99)) < 0.1 && x > 0, (x, to as Any, n.position.x)); check("desk: it lands where the ring says", said.map { abs($0.x - (to?.x ?? 99)) < 0.1 } == true, (said as Any, to as Any))
            // the same seen from near
            s.focus(on: cat.node); run(300); p = middle(); let near = p; v.mouseDown(with: e(.leftMouseDown)); for _ in 0..<10 { p.x -= 6; v.mouseDragged(with: e(.leftMouseDragged)); run(2) }; run(30); let held = middle()
            check("desk: and also from near", abs((held.x - near.x) - (p.x - near.x)) < 8, (near, p, held)); v.mouseUp(with: e(.leftMouseUp)); run(200); s.focus(on: nil); run(300)
            // far off the edge it stops at the edge
            p = middle(); v.mouseDown(with: e(.leftMouseDown)); for _ in 0..<20 { p.x += 40; v.mouseDragged(with: e(.leftMouseDragged)) }; v.mouseUp(with: e(.leftMouseUp)); run(120)
            check("desk: nothing falls off", Double(n.position.x) < s.mac.bench.0, (n.position.x, s.mac.bench)); ConfigStore.shared.config.desk = old
            // nothing is put into something else
            var into = 0; for i in 0..<200 { let c = s.mac.clear("mouse", DeskSpot(x: Double(i % 20) * 7 - 70, z: Double(i / 20) * 7 - 34, turn: Double(i * 13 % 360))); if abs(c.x) < 15 && abs(c.z) < 10 { into += 1 }; let q = s.mac.clear(cat.node, DeskSpot(x: Double(i % 20) * 7 - 70, z: Double(i / 20) * 7 - 34, turn: Double(i * 13 % 360))); if abs(q.x) < 14 && abs(q.z) < 9 { into += 1 } }; check("desk: never into the Mac", into == 0, into)
            // the ring and its knob
            s.pick(cat.node); run(10); let k = v.projectPoint(s.knob ?? SCNVector3Zero); p = CGPoint(x: CGFloat(k.x), y: CGFloat(k.y)); let was = Double(n.eulerAngles.y); v.mouseDown(with: e(.leftMouseDown)); for _ in 0..<20 { p.x += 6; p.y += 2; v.mouseDragged(with: e(.leftMouseDragged)); run(2) }; v.mouseUp(with: e(.leftMouseUp)); run(90)
            check("desk: turned with the knob", abs(Double(n.eulerAngles.y) - was) > 0.2, (was, n.eulerAngles.y)); s.pick(nil); s.arranging = false; run(200)

            // MARK: changes in place
            let model = ObjectIdentifier(s.mac), camera = s.eye.simdPosition; var d2 = s.desk; d2.style.extras[0].x = 30; d2.style.top = d2.style.top == .walnut ? .oak : .walnut; d2.style.places["mouse"] = DeskSpot(x: 40, z: 20, turn: 10); s.refit(d2); run(1)
            check("desk: a new top and place change nothing else", ObjectIdentifier(s.mac) == model && s.desk == d2 && simd_distance(camera, s.eye.simdPosition) < 1 && abs(Double(s.mac.movable["mouse"]?.position.x ?? 0) - 40) < 0.01, "")
            d2.style.extras.append(DeskExtra(.duck, x: -50, z: 10)); s.pick(d2.style.extras[1].node); s.refit(d2); run(60); check("desk: something new has its ring and knob", s.knob != nil, ""); s.pick(nil); check("desk: something new comes in by itself", ObjectIdentifier(s.mac) == model && s.mac.movable.keys.filter { $0.hasPrefix("extra") }.count == 2 && (s.mac.movable[d2.style.extras[1].node]?.opacity ?? 0) > 0.9, s.mac.movable.keys)
            d2.style.extras.removeLast(); s.refit(d2); check("desk: and goes", s.mac.movable.keys.filter { $0.hasPrefix("extra") }.count == 1, "")
            let before = s.eye.simdPosition, gone = s.mac.root; d2.keyboard = d2.keyboard == .magic ? .plain : .magic; s.refit(d2); let whole = s.scene.rootNode.childNodes.filter { $0 === s.mac.root || $0 === gone }.count
            let dim = s.mac.gear.childNodes.filter { !$0.isHidden && $0.opacity < 0.01 }.count; run(1); check("desk: another keyboard, in one step", ObjectIdentifier(s.mac) != model && whole == 1 && gone.parent == nil && simd_distance(before, s.eye.simdPosition) < 1 && dim <= 1, (whole, dim, simd_distance(before, s.eye.simdPosition)))

            // MARK: walking
            func key(_ c: UInt16, _ t: NSEvent.EventType) -> NSEvent { NSEvent.keyEvent(with: t, location: .zero, modifierFlags: [], timestamp: 0, windowNumber: w.windowNumber, context: nil, characters: "w", charactersIgnoringModifiers: "w", isARepeat: false, keyCode: c)! }
            run(200); let home = s.eye.simdPosition, front = s.eye.simdWorldFront; let took = v.key(key(13, .keyDown)); run(60); let there = s.eye.simdPosition, way = there - home
            check("walk: W goes ahead", took && s.walking && simd_dot(simd_normalize(SIMD3(way.x, 0, way.z)), simd_normalize(SIMD3(front.x, 0, front.z))) > 0.95 && simd_length(way) > 40, (home, there))
            _ = v.key(key(13, .keyUp)); run(60); let stop = s.eye.simdPosition; run(60); check("walk: and stops", simd_distance(stop, s.eye.simdPosition) < 0.5, simd_distance(stop, s.eye.simdPosition))
            var low: Float = 999; for c in [13, 12, 0, 2, 1, 14] as [UInt16] { _ = v.key(key(c, .keyDown)); for _ in 0..<200 { s.advance(1 / 60); let q = s.eye.simdPosition; if abs(Double(q.x)) < s.mac.bench.0, Double(q.z) < s.mac.bench.1, Double(q.z) > s.mac.bench.2 { low = min(low, q.y) } }; _ = v.key(key(c, .keyUp)) }
            let q = s.eye.simdPosition; check("walk: never through the desk or away", low > 4 && abs(q.x) < 331 && abs(q.z) < 331 && q.y < 171, (low, q))
            s.stand(); run(300); check("walk: and back again", !s.walking && simd_distance(home, s.eye.simdPosition) < 14, (home, s.eye.simdPosition)); w.contentView = nil
        }
        // the screen saver
        check("saver: waits its time", !ScreenSaver.due(idle: 299, after: 5, busy: false) && ScreenSaver.due(idle: 301, after: 5, busy: false) && !ScreenSaver.due(idle: 999, after: 5, busy: true) && !ScreenSaver.due(idle: 10, after: 0, busy: false))
        check("saver: not during a film", ScreenSaver.holds([12: ["PreventUserIdleDisplaySleep"]], own: 9) && !ScreenSaver.holds([9: ["PreventUserIdleDisplaySleep"]], own: 9) && !ScreenSaver.holds([12: ["PreventUserIdleSystemSleep"]], own: 9))
        check("saver: a move, a click or a key ends it", ScreenSaver.ends(moved: 20, after: 2) && ScreenSaver.ends(moved: nil, after: 2) && !ScreenSaver.ends(moved: 3, after: 2) && !ScreenSaver.ends(moved: nil, after: 0.3))
    }

    /// The dashboard: nothing overlaps, whatever stands on it, and what is written down comes back.
    private static func dash() {
        func bad(_ l: [DashItem], _ w: CGFloat) -> Bool { let r = DashPack.rects(l, w); return r.indices.contains { i in r[i].maxX > w + 0.5 || r[i].minX < -0.5 || r.indices.contains { $0 > i && r[i].insetBy(dx: 0.5, dy: 0.5).intersects(r[$0]) } } }
        check("dash: the usual one fits", !bad(DashConfig.usual, 632) && DashConfig().all.map(\.kind) == DashConfig.usual.map(\.kind), DashConfig().items)
        check("dash: Wrapped joins an untouched one, and stays off once it was taken off", { var c = DashConfig(); c.items = DashConfig.usual.filter { $0.kind != .wrapped }.map(\.text); let joined = c.all.contains { $0.kind == .wrapped }; c.all.removeAll { $0.kind == .wrapped }; return joined && !c.all.contains { $0.kind == .wrapped } && c.all.count == DashConfig.usual.count - 1 }(), "")
        check("groups: lid and ports are of the body, storage has its own", MacSpot.of(.lid) == .whole && MacSpot.of(.connections) == .whole && MacSpot.of(.storage) == .storage && MacSpot.of(.files) == .storage && MacSpot.look(.connections) == .ports && DockGroup.of(.wrapped) == .overview && !DockGroup.overview.tools.contains(.wrapped), "")
        check("dash: sensors come near the top", DashConfig.usual.firstIndex { $0.kind == .sensors }! == 2, "")
        var g = SystemRandomNumberGenerator(), wrong = 0, lost = 0, moved = 0
        for _ in 0..<300 {
            let l = DashKind.allCases.shuffled(using: &g).prefix(Int.random(in: 1...18, using: &g)).map { DashItem($0, $0.sizes.randomElement(using: &g)!) }, w = CGFloat.random(in: 520...1100, using: &g)
            if bad(l, w) { wrong += 1 }
            var c = DashConfig(); c.all = l; if let d = try? JSONEncoder().encode(c), let q = try? JSONDecoder().decode(DashConfig.self, from: d), q.all != l.filter({ DashKind.here.contains($0.kind) }) { lost += 1 }
            // held over its own place it stays there
            let r = DashPack.rects(l, w); for (i, x) in l.enumerated() { var o = l; o.remove(at: i); let n = DashPack.place(x, in: o, near: CGPoint(x: r[i].midX, y: r[i].midY), w); o.insert(x, at: n); if hypot(DashPack.rects(o, w)[n].midX - r[i].midX, DashPack.rects(o, w)[n].midY - r[i].midY) > 1 { moved += 1 } }
        }
        check("dash: nothing overlaps", wrong == 0, wrong); check("dash: remembered", lost == 0, lost); check("dash: stays where it is held", moved == 0, moved)
        check("dash: nonsense is left out", { var c = DashConfig(); c.items = ["battery 5x3", "nothing 2x2", "battery 6x3", "load 99x1", ""]; return c.all == [DashItem(.battery), DashItem(.load)] || !MacKind.here.laptop }(), "")
        check("dash: empty on purpose", { var c = DashConfig(); c.all = []; return c.all.isEmpty && DashConfig().all.count > 5 }(), "")
        check("dash: pictures exist", DashKind.allCases.allSatisfy { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) != nil }, DashKind.allCases.filter { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) == nil })
        // the names around the Mac
        var over = 0, out = 0
        for _ in 0..<300 {
            let z = CGSize(width: .random(in: 500...1100, using: &g), height: .random(in: 640...1000, using: &g)), p = Dictionary(uniqueKeysWithValues: MacSpot.around.shuffled(using: &g).prefix(Int.random(in: 1...8, using: &g)).map { ($0, CGPoint(x: .random(in: 0.25...0.75, using: &g) * z.width, y: .random(in: 0.25...0.7, using: &g) * z.height)) }), n = MacPinPlan.names(p, z)
            let r = n.values.map { CGRect(x: $0.at.x - $0.wide / 2, y: $0.at.y - 16, width: $0.wide, height: 32) }
            if r.indices.contains(where: { i in r.indices.contains { $0 > i && r[i].intersects(r[$0]) } }) { over += 1 }; if n.count != p.count || r.contains(where: { $0.minX < 0 || $0.maxX > z.width }) { out += 1 }
        }
        check("names: none over another", over == 0, over); check("names: all in the window", out == 0, out)
    }

    private static func places() {
        let parts = Place.allCases.flatMap(\.parts), listed = Place.top + Place.features + Place.bottom
        check("places: every page once", Set(parts) == Set(Page.allCases) && parts.count == Page.allCases.count, parts.count)
        check("places: every place once", Set(listed) == Set(Place.allCases) && listed.count == Place.allCases.count, listed.count)
        check("places: tabs have their own names", Place.allCases.allSatisfy { Set($0.parts.map(\.tab)).count == $0.parts.count } && Set(Place.allCases.map(\.title)).count == Place.allCases.count, "")
        check("places: pictures exist", Place.allCases.allSatisfy { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) != nil } && Page.allCases.allSatisfy { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) != nil }, Page.allCases.filter { NSImage(systemSymbolName: $0.symbol, accessibilityDescription: nil) == nil })
        check("dock: every place in one group", Set(DockGroup.all.flatMap(\.places)) == Set(Place.allCases) && DockGroup.all.flatMap(\.places).count == Place.allCases.count && Place.allCases.allSatisfy { DockGroup.of($0).places.contains($0) }, "")
        check("dock: every switch on the board once", FeatureBoard.groups.flatMap(\.features).map(\.id).sorted() == FeatureBoard.all.map(\.id).sorted(), FeatureBoard.groups.map(\.name))
        dash()
        let m = MainModel(); m.open(.battery); m.page = .power; m.open(.launcher); m.open(.battery); check("places: back to the tab I left", m.page == .power, m.page as Any)

        // every Mac: its body loads, stands on something, has its fans, and each place has a view of its own there
        for b in MacKind.Body.allCases {
            var k = MacKind(id: ""); k.body = b; let m = MacModel(k, desk: .sample)
            check("mac: \(b.rawValue) is there", m != nil); guard let m else { continue }
            check("mac: \(b.rawValue) has its keys and fans", m.keys.count > 60 && (k.fans == 0) == m.fans.isEmpty && !m.shadows.isEmpty, "\(m.keys.count) keys, \(m.fans.count) of \(k.fans) fans")
            check("mac: \(b.rawValue) can be seen from everywhere", MacSpot.allCases.allSatisfy { m.view($0).far.isFinite && m.view($0).far > 5 } && Place.features.allSatisfy { (m.view($0)?.far ?? 50) > 5 }, "")
        }
        for (code, colour, body, finish) in [("Mac14,10", 2, MacKind.Body.pro16, MacFinish.spaceGray), ("Mac17,13", 9, .oled14, .spaceBlack), ("Mac17,11", 1, .oled14, .silver), ("Mac17,12", 1, .oled16, .silver), ("Mac17,10", 9, .oled16, .spaceBlack)] {
            let k = MacKind.find(model: code, colours: [colour], product: ""); check("mac: \(code) in colour \(colour)", k.body == body && k.finish == finish, "\(k.body) \(k.finish)")
        }
        // the family on the desk
        do {
            var k = MacKind(id: ""); k.body = .pro14; var all = MacDesk(); all.shut = true; all.displays = MacDesk.sample.displays
            all.gadgets = MacGadget.Shape.allCases.map { s in s == .iphone ? .iphone("iPhone14,2") : s == .charger ? .charger(watts: 96, name: "Apple", maker: "") : MacGadget(shape: s, title: s.rawValue) }
            let m = MacModel(k, desk: all)
            for s in MacGadget.Shape.allCases { let n = m?.gadget(MacGadget(shape: s, title: "", cm: [7, 14, 1])), b = n?.boundingBox; check("desk: \(s.rawValue) is there", b.map { $0.max.x - $0.min.x > 2 && $0.max.y - $0.min.y > 0.5 && $0.max.x < 30 } ?? false && m?.things["gadget:" + s.rawValue] != nil, b as Any) }
            check("desk: a closed Mac works on its monitor", m?.dock?.cm == MacDesk.sample.displays[0].cm && m?.opens(nil, .desk) == false && m?.opens(.screen, .displays) == false && m?.opens(.screen, .wallpaper) == true && m?.opens(nil, nil) == true && m?.opens(.inside, .fans) == true)
            check("desk: the iPad has a picture", m?.faces[3] != nil && m?.screens.childNodes.contains { $0.name?.hasPrefix("tablet:") == true } == true)
            let s = m?.seats(.speakers, .mixer) ?? [:], x = m?.line.all.compactMap { s[$0.name] } ?? []; check("desk: nothing stands on something else", x == x.sorted() && Set(x).count == x.count && x.count > 8, x)
            var o = all; o.shut = false; let q = MacModel(k, desk: o); check("desk: open, only what matters", q?.dock == nil && q?.seats(.notch, .camera).count == 1 && q?.seats(.speakers, .mixer).count == 10 && q?.seats(.trackpad, .pad).isEmpty == true, q?.seats(.speakers, .mixer).keys as Any)
        }
        for (cm, home, w, name) in [(26.48, false, 28.16, "13 Pro"), (26.29, false, 28.06, "12.9 Pro"), (26.29, true, 30.57, "first 12.9"), (19.7, true, 24.0, "9.7"), (17.65, false, 19.54, "mini"), (22.71, false, 24.76, "Air"), (21.4, true, 25.06, "10.5"), (20.78, true, 25.06, "10.2"), (15.96, true, 20.32, "mini 5")] { let p = MacPad.find(cm: cm, home: home); check("iPad \(name)", p.w == w && p.home == home, p) }
        check("iPad without a word about its button", MacPad.find(cm: 19.7, home: nil).home && !MacPad.find(cm: 22.97, home: nil).home)
        func ear(_ p: Int, _ apple: Bool, _ major: Int, _ minor: Int, _ n: String) -> MacGadget.Shape? { MacGadget.bluetooth(product: p, apple: apple, major: major, minor: minor, name: n)?.shape }
        for (g, w) in [(ear(0x2014, true, 4, 6, "X"), MacGadget.Shape.airpodsPro), (ear(0x2024, true, 4, 6, "X"), .airpodsPro), (ear(0x200F, true, 4, 6, "X"), .airpods), (ear(0x2013, true, 4, 6, "X"), .airpods3), (ear(0x200A, true, 4, 6, "X"), .airpodsMax), (ear(1, false, 4, 5, "Kitchen"), .speaker), (ear(1, false, 4, 6, "Over Ear 7"), .headphones), (ear(1, false, 4, 6, "Tiny Buds"), .earbuds), (ear(1, false, 5, 2, "Wireless Controller"), .controller), (ear(1, true, 7, 1, "Watch"), .watch), (ear(1, false, 5, 1, "Keyboard"), nil), (ear(1, false, 2, 3, "Phone"), nil)] as [(MacGadget.Shape?, MacGadget.Shape?)] { check("bluetooth: \(w?.rawValue ?? "nothing")", g == w, g as Any) }
        for (m, w) in [("iPhone14,2", 7.15), ("iPhone14,3", 7.76), ("iPhone14,4", 6.42), ("iPhone99,9", 7.15)] { let g = MacGadget.iphone(m); check("phone \(m)", g.cm.x == w && !g.title.isEmpty, g) }
        check("chargers grow with their watts", [20, 30, 35, 70, 96, 140].map { MacGadget.charger(watts: $0, name: "", maker: "").cm.x }.reduce(into: (true, 0.0)) { $0 = ($0.0 && $1 > $0.1, $1) }.0)
        // the needle of the sound meter sinks in silence, whatever came before
        do { var l = MicMonitor.silence; for _ in 0..<50 { l = MicMonitor.needle(l, -100) }; let quiet = l; l = MicMonitor.needle(l, -12); let loud = l; for _ in 0..<40 { l = MicMonitor.needle(l, -55) }; let room = l; for _ in 0..<200 { l = MicMonitor.needle(l, -100) }; check("meter: silence is 0 dB, not 100", quiet == -100 && loud == -12 && room == -52 || room == -55 && l == -100, (quiet, loud, room, l)) }
        let desk = MacDesk.places(MacDesk.sample.displays); check("mac: the second monitor stands to the right", (desk[2]?.x ?? 0) > 40 && desk[1]?.x == 0, desk)
        guard let s = MacStage(calm: false) else { check("mac: the model is there", false); return }
        check("mac: keys, fans and lid", s.mac.keys.count == 78 && s.mac.fans.count == 2 && s.mac.lid.childNodes.count > 6, s.mac.keys.count)
        check("mac: every part is in the walk, and leads somewhere", Set(MacSpot.around + [.lid, .ports]) == Set(MacSpot.allCases) && MacSpot.allCases.allSatisfy { !$0.places.isEmpty }, "")
        func run(_ t: Double) -> Bool { var fine = true; for _ in 0..<Int(t * 60) { s.advance(1 / 60); let p = s.eye.position; fine = fine && p.x.isFinite && p.y > 0.3 && (p.x * p.x + p.y * p.y + p.z * p.z).squareRoot() > 17 }; return fine }
        s.start(); check("mac: the lid starts shut", abs(Double(s.mac.lid.eulerAngles.x) - 88 * .pi / 180) < 0.02, s.mac.lid.eulerAngles); check("mac: it opens", run(3.5) && abs(Double(s.mac.lid.eulerAngles.x) + 18 * .pi / 180) < 0.03, s.mac.lid.eulerAngles)
        for p in MacSpot.around + [.notch, .whole, .keyboard] {
            s.go(p); let way = run(3); let a = s.eye.position; _ = run(0.5); let b = s.eye.position, d = (pow(a.x - b.x, 2) + pow(a.y - b.y, 2) + pow(a.z - b.z, 2)).squareRoot()
            check("mac: to \(p), above the desk, and it stops", way && d < 1.2, d)
        }
        s.go(.inside); _ = run(0.3); s.go(.lid); check("mac: another way halfway", run(3), ""); s.go(nil); _ = run(3)
        check("mac: whole again", s.mac.base.opacity > 0.99 && abs(s.mac.deck.position.y) < 0.05 && s.mac.inside.isHidden && s.mac.plug.isHidden, s.mac.base.opacity)
        if let q = MacStage(calm: true) { q.go(.trackpad); q.advance(1 / 60); let a = q.eye.position; q.advance(1); check("mac: with less motion it is there at once", SCNVector3EqualToVector3(a, q.eye.position), a) }
    }

    private static func lowBattery() {
        var c = LowBatteryConfig(), b = LowBatteryBrain()
        func at(_ p: Int, _ plug: Bool = false) -> LowBatteryBrain.News { b.step(c, percent: p, external: plug) }
        check("low: 10% by default", c.level == 10 && c.enabled, c); check("low: not read yet", at(0) == .none); check("low: enough", at(11) == .none); check("low: tells", at(10) == .low); check("low: once", at(10) == .none && at(9) == .none)
        check("low: a small jump up is nothing", at(11) == .none && at(10) == .none); check("low: again 5% later", at(6) == .none && at(5) == .low && at(4) == .none)
        check("low: the charger saves it", at(4, true) == .saved && at(4, true) == .none); check("low: unplugged too early", at(7) == .low)
        b = LowBatteryBrain(); c.again = 0; check("low: never again", at(9) == .low && at(3) == .none); b = LowBatteryBrain(); c.again = 1; check("low: every 1%", at(9) == .low && at(8) == .low && at(8) == .none && at(7) == .low)
        b = LowBatteryBrain(); c.level = 30; check("low: your own level", at(31) == .none && at(30) == .low); c.level = 5; check("low: level moved down", at(29) == .none && b.told == nil); c.enabled = false; check("low: off", at(2) == .none)
        c.message = "  "; check("low: words", c.title == "Battery is low", c.title); c.message = " Feed me "; check("low: your words", c.title == "Feed me", c.title); check("low: time", LowBatteryCard.time(24) == "24 min" && LowBatteryCard.time(60) == "1 h" && LowBatteryCard.time(95) == "1 h 35 min")
        let old = try? JSONDecoder().decode(ChargeConfig.self, from: JSONEncoder().encode(ChargeConfig())); check("low: kept in the settings", old?.low == LowBatteryConfig(), "")
    }

    private static func charging() {
        var c = ChargeConfig(), b = BatteryInfo(), brain = ChargeBrain()
        var cal = Calendar(identifier: .gregorian); cal.timeZone = TimeZone(identifier: "UTC")!
        let monday = Date(timeIntervalSince1970: 1_798_416_000) // Monday 2026-12-28 00:00 UTC
        func at(_ h: Double) -> Date { monday.addingTimeInterval(h * 3600) }
        func t(_ h: Double = 12) -> Int? { brain.target(c, b, now: at(h), calendar: cal) }
        b.percent = 50; b.external = true; b.charging = true; b.temperature = 25

        check("off touches nothing", t() == nil)
        c.enabled = true; check("limit", t() == 80)
        c.limit = 60; check("lower limit", t() == 60); c.limit = 80

        brain.run = .full(since: at(12), plugged: true, fullAt: nil); check("full once", t() == 100)
        b.percent = 100; check("stays full", t(13) == 100 && t(18) == 100); check("not forever", t(19.5) == 80 && brain.run == nil)
        brain.run = .full(since: at(12), plugged: true, fullAt: nil); b.percent = 90; _ = t(12); b.external = false; check("unplugged ends it", t(12.5) == 80 && brain.run == nil)
        brain.run = .full(since: at(12), plugged: false, fullAt: nil); check("waits for the charger", t(13) == 100); b.external = true; _ = t(13.1); b.external = false; check("then ends", t(14) == 80)
        b.external = true

        b.percent = 70; brain.run = .down(to: 40); check("run down", t() == 40); b.percent = 40; check("arrives", t() == 80 && brain.run == nil)

        c.heat = true; b.percent = 55; b.temperature = 36; check("hot holds", t() == 55 && brain.heldAt == 55)
        b.percent = 56; b.temperature = 34; check("still warm", t() == 55); b.temperature = 32; check("cool again", t() == 80 && brain.heldAt == nil)
        b.temperature = 40; b.percent = 80; check("hot at the limit", t() == 80); b.temperature = 25; c.heat = false

        c.fullBy = true; c.fullByMinute = 8 * 60; b.percent = 80
        check("too early", t(2) == 80); check("in time", t(7.5) == 100 && brain.run != nil)
        brain.run = nil; check("cancel sticks", t(7.6) == 80)
        brain = ChargeBrain(); c.fullByDays = [1]; check("other days", t(7.5) == 80)
        c.fullByDays = [2]; check("next week", ChargeBrain.nextDeadline(c, after: at(9), cal) == at(8 + 24 * 7)); c.fullByDays = []; check("no days", ChargeBrain.nextDeadline(c, after: at(9), cal) == nil)

        let rule = ChargeHelper.rule(user: "me")
        check("rule", rule == "me ALL=(root) NOPASSWD: /usr/bin/defaults write com.apple.smartcharging.topoffprotection mclLimitValue -int [1-9][0-9], /usr/bin/defaults write com.apple.smartcharging.topoffprotection MCLFeatureState -int 1" && !rule.contains("'"))
        check("odd limits refused", ChargeHelper.set(5) != nil && ChargeHelper.set(100) != nil)
    }

    // MARK: Sound

    private static let rate = 48_000.0

    /// How loud a tone comes out, in dB against how it went in.
    private static func gain(_ hz: Double, _ s: OpaquePointer, level: Float = 0.1) -> Double {
        let n = 48_000
        var l = (0..<n).map { level * Float(sin(2 * .pi * hz * Double($0) / rate)) }, r = l
        for at in stride(from: 0, to: n, by: 480) { l.withUnsafeMutableBufferPointer { a in r.withUnsafeMutableBufferPointer { b in ts_process(s, a.baseAddress! + at, b.baseAddress! + at, 1, 480) } } }
        let rms = (l[(n / 2)...].reduce(0) { $0 + Double($1 * $1) } / Double(n / 2)).squareRoot()
        return 20 * log10(max(rms, 1e-9) / (Double(level) / 2.0.squareRoot()))
    }

    private static func sound() {
        func strip(_ gains: [Double], _ volume: Float = 1) -> OpaquePointer { let s = ts_make(); let f = Equalizer.filters(gains, rate: rate); ts_set(s, volume, f, Int32(f.count)); return s }
        func near(_ a: Double, _ b: Double, _ by: Double = 0.4) -> Bool { abs(a - b) < by }

        var s = strip(EQPreset.flat.gains); check("flat is untouched", near(gain(1000, s), 0, 0.01), gain(1000, s)); ts_free(s)
        s = strip(EQPreset.flat.gains, 0.5); check("half", near(gain(1000, s), -6.02, 0.05)); ts_set(s, 0, nil, 0); _ = gain(1000, s); check("mute", gain(1000, s) < -90, gain(1000, s)); ts_free(s)
        for (i, hz) in Equalizer.bands.enumerated() {
            for db in [6.0, -12] {
                var g = EQPreset.flat.gains; g[i] = db
                s = strip(g)
                let want = Equalizer.response(Equalizer.filters(g, rate: rate), at: hz, rate: rate), got = gain(hz, s)
                check("band \(Int(hz)) \(db)", near(got, want) && want * db > 0 && abs(want) > abs(db) * 0.45 && abs(want) <= abs(db) + 0.5, "got \(got), curve \(want)")
                ts_free(s)
            }
        }
        for p in EQPreset.allCases {
            s = strip(p.gains)
            for hz in [40.0, 300, 3000, 12_000] { let want = Equalizer.response(Equalizer.filters(p.gains, rate: rate), at: hz, rate: rate); check("\(p.rawValue) at \(Int(hz))", near(gain(hz, s), want), gain(hz, s)) }
            ts_free(s)
            let f = Equalizer.filters(p.gains, rate: rate), top = stride(from: 30.0, to: 18_000, by: 50).map { Equalizer.response(f, at: $0, rate: rate) }.max()!
            check("\(p.rawValue) headroom", top + 20 * log10(Equalizer.headroom(f, rate: rate)) < 3.2)
        }
        // Loud and boosted: turned down, never past full scale.
        s = strip(EQPreset.bass.gains, 3); var l = (0..<48_000).map { Float(sin(2 * .pi * 60 * Double($0) / rate)) }, r = l
        l.withUnsafeMutableBufferPointer { a in r.withUnsafeMutableBufferPointer { b in ts_process(s, a.baseAddress!, b.baseAddress!, 1, 48_000) } }
        check("never clips", l.allSatisfy { abs($0) <= 0.981 } && l.contains { abs($0) > 0.9 }, l.map { abs($0) }.max()!); check("meter", ts_peak(s) > 0.9 && ts_peak(s) == 0)
        var bad: [Float] = [.nan, .infinity, 0.5, 0.5], bad2 = bad; ts_process(s, &bad, &bad2, 1, 4); check("bad samples", bad.allSatisfy(\.isFinite) && gain(1000, s).isFinite); ts_free(s)

        // The way CoreAudio calls: the tap's stereo after a microphone, out to a device of more channels.
        s = strip(EQPreset.flat.gains, 0.5)
        let n = 700
        let input = AudioBufferList.allocate(maximumBuffers: 2), output = AudioBufferList.allocate(maximumBuffers: 1)
        let mic = UnsafeMutablePointer<Float>.allocate(capacity: n), tap = UnsafeMutablePointer<Float>.allocate(capacity: n * 2), out = UnsafeMutablePointer<Float>.allocate(capacity: n * 4)
        for i in 0..<n { mic[i] = 0.9; tap[i * 2] = 0.4; tap[i * 2 + 1] = -0.2 }; for i in 0..<n * 4 { out[i] = 7 }
        input[0] = AudioBuffer(mNumberChannels: 1, mDataByteSize: UInt32(n * 4), mData: mic); input[1] = AudioBuffer(mNumberChannels: 2, mDataByteSize: UInt32(n * 8), mData: tap)
        output[0] = AudioBuffer(mNumberChannels: 4, mDataByteSize: UInt32(n * 16), mData: out)
        var t = AudioTimeStamp()
        _ = ts_io(0, &t, input.unsafePointer, &t, output.unsafeMutablePointer, &t, UnsafeMutableRawPointer(s))
        check("io", (0..<n).allSatisfy { abs(out[$0 * 4] - 0.2) < 1e-4 && abs(out[$0 * 4 + 1] + 0.1) < 1e-4 && out[$0 * 4 + 2] == 0 && out[$0 * 4 + 3] == 0 }, (out[0], out[1], out[2]))
        ts_free(s)

        // Which apps need a strip of their own
        var c = MixerConfig(); c.gains = EQPreset.bass.gains
        check("untouched app", !c.needsStrip(AppSound())); check("quieter app", c.needsStrip(AppSound(volume: 0.5)))
        check("no equaliser, equaliser off", !c.needsStrip(AppSound(eq: "flat"))); c.eqOn = true; check("no equaliser, equaliser on", c.needsStrip(AppSound(eq: "flat")))
        check("app keeps the Mac's curve", c.gains(for: AppSound(volume: 0.5)) == EQPreset.bass.gains)
    }
}
