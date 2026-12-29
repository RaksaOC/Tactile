import AppKit
import SwiftUI

/// `--screenshots DIR`: runs the app normally, then opens the main window on
/// each page and saves what it draws. Used for the README images.
enum Screenshotter {
    /// `--all-pages`: every page, quickly, to check a change of style.
    static let quick = CommandLine.arguments.contains("--all-pages")
    /// `--only launcher,charge`: just these pages, then the launcher itself.
    static let only: [Page]? = CommandLine.arguments.firstIndex(of: "--only").map { i in CommandLine.arguments[min(i + 1, CommandLine.arguments.count - 1)].split(separator: ",").compactMap { Page(rawValue: String($0)) } }
    static let pages: [Page] = only ?? (quick ? Page.allCases : [.overview, .look, .wallpaper, .ring, .stats, .fans, .launcher, .switcher, .charge, .mixer, .storage, .widgets, .windows, .mouse, .clipboard, .menuBar, .tweaks, .awake, .ports, .power, .motion, .hinge, .slap, .haptics, .network])

    static func runIfRequested() {
        guard let i = CommandLine.arguments.firstIndex(of: "--screenshots"), i + 1 < CommandLine.arguments.count else { return }
        let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1])
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        NowPlaying.shared.loadDemo()
        ClipboardHistory.shared.loadDemo()
        StorageLab.shared.loadDemo()
        PortMonitor.shared.loadDemo()
        BluetoothMonitor.shared.loadDemo()
        Tally.shared.demo(); ConfigStore.shared.config.fun.tally = true
        ConfigStore.shared.config.charge.enabled = true
        ConfigStore.shared.config.charge.fullBy = true
        ConfigStore.shared.config.charge.heat = true
        ConfigStore.shared.config.launcher.hotKey = .optSpace
        ConfigStore.shared.config.launcher.snippets = [Snippet(keyword: "addr", text: "12 Maple Street, Springfield"), Snippet(keyword: "sig", text: "Thanks,\nAlex\n{date}")]
        MixerController.demoConfig(&ConfigStore.shared.config.mixer)
        // `--look FILE`: wear this look (the JSON of a Theme)
        // `--desk-tab stickers:extra-or-device`: which part of Your Desk, and what is picked in it
        if let k = CommandLine.arguments.firstIndex(of: "--desk-tab"), k + 1 < CommandLine.arguments.count { let p = CommandLine.arguments[k + 1].split(separator: ":", maxSplits: 1).map(String.init), e = DeskEditor.shared; e.tab = DeskEditor.Tab(rawValue: p[0]) ?? .devices; if p.count > 1 { e.thing = p[1]; e.extra = UUID(uuidString: p[1]); e.sticker = UUID(uuidString: p[1]) } }
        if let k = CommandLine.arguments.firstIndex(of: "--look"), k + 1 < CommandLine.arguments.count, let d = try? Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[k + 1])), let some = try? JSONSerialization.jsonObject(with: d) as? [String: Any],
           let base = try? JSONSerialization.jsonObject(with: JSONEncoder().encode(Theme())) as? [String: Any], let all = try? JSONSerialization.data(withJSONObject: base.merging(some) { $1 }), let t = try? JSONDecoder().decode(Theme.self, from: all) { ConfigStore.shared.config.look = t; if let q = some["desk"], let j = try? JSONSerialization.data(withJSONObject: q), let c = try? JSONDecoder().decode(DeskConfig.self, from: j) { ConfigStore.shared.config.desk = c } }
        ConfigStore.shared.config.fans.mode = .curve
        ConfigStore.shared.config.gestures.enabled = true
        ConfigStore.shared.config.gestures.texture = .ribs
        ConfigStore.shared.config.menuBar.stats = [.cpu, .memory, .temperature]
        if CommandLine.arguments.contains("--demo-update") { Updates.shared.loadDemo() }
        if CommandLine.arguments.contains("--demo-effects") { ConfigStore.shared.config.alive = AliveConfig(enabled: true, style: .droplet) }
        if ExtrasShots.on { ExtrasShots.prepare() }
        let onlyOnboarding = CommandLine.arguments.contains("--onboarding-only")
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { if Film.on { Task { @MainActor in await Film.run(dir) } } else if NotchShots.on { NotchShots.run(dir) } else if CommandLine.arguments.contains("--bars") { bars(dir) } else if CommandLine.arguments.contains("--moment-live") { Task { @MainActor in await playing(dir) } } else if CommandLine.arguments.contains("--sight-only") { Task { @MainActor in await sight() } } else if CommandLine.arguments.contains("--hover-only") { Task { @MainActor in await hovering(dir) } } else if CommandLine.arguments.contains("--extras-only") { ExtrasShots.run(dir) } else if CommandLine.arguments.contains("--low-only") { lowSheet(dir) } else if CommandLine.arguments.contains("--board-only") { board(dir) } else if CommandLine.arguments.contains("--dash-drag") { Task { @MainActor in await dashDrag(dir) } } else if CommandLine.arguments.contains("--search-only") { sidebarSearch(dir) } else if CommandLine.arguments.contains("--jump-only") { jumps(dir) } else if CommandLine.arguments.contains("--jump-audit") { jumpAudit() } else if CommandLine.arguments.contains("--fit") { fit() } else if CommandLine.arguments.contains("--menus-only") { menus(0, dir) } else if CommandLine.arguments.contains("--notch-only") { notch(0, dir) } else if onlyOnboarding { onboarding(0, dir) } else { step(0, dir) } }
    }

    private static func step(_ n: Int, _ dir: URL) {
        guard n < pages.count else { MainWindow.shared.window?.close(); if CommandLine.arguments.contains("--pages-only") { exit(0) }; launcher(0, dir); return }
        let page = pages[n]
        MainWindow.shared.show(page); if page == .desk { DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { DeskEditor.shared.arranging = !CommandLine.arguments.contains("--whole") } }; if page == .overview { DashEditor.shared.on = CommandLine.arguments.contains("--dash") }; if page == .overview, CommandLine.arguments.contains("--behind") { DispatchQueue.main.asyncAfter(deadline: .now() + 1) { MacPageModel.open?.stage?.drag(CGSize(width: 540, height: 0)) } }
        MainWindow.shared.window?.setContentSize(NSSize(width: CommandLine.arguments.contains("--narrow") ? 1000 : 1320, height: CommandLine.arguments.contains("--tall") ? 1700 : 860))
        if CommandLine.arguments.contains("--true"), let w = MainWindow.shared.window, let b = NSScreen.screens.first(where: { $0.backingScaleFactor > 1 }) { // the sharp screen
            w.setFrame(NSRect(x: b.visibleFrame.midX - 660, y: b.visibleFrame.minY + 4, width: 1320, height: b.visibleFrame.height - 8), display: true)
        }
        // Give live pages time to fill their charts.
        DispatchQueue.main.asyncAfter(deadline: .now() + (quick ? 1.3 : 3.5)) {
            if let w = MainWindow.shared.window { if CommandLine.arguments.contains("--sharp") { print(page.rawValue, "| typing in:", (w.firstResponder as? NSTextView).map { $0.convert($0.bounds, to: nil) } ?? "nothing") }; save(w, dir.appendingPathComponent("\(page.rawValue).png"), sharp: CommandLine.arguments.contains("--sharp")) }
            if CommandLine.arguments.contains("--readme") { step(n + 1, dir); return }
            if page == .overview, let m = MacPageModel.open, let w = MainWindow.shared.window { 
                MacPageModel.always = true
                _ = m; tour(MacSpot.around, w, dir) { step(n + 1, dir) }; return }
            // `--true`: a long page also from its end
            if CommandLine.arguments.contains("--true"), let w = MainWindow.shared.window, let v = longest(w.contentView), let d = v.documentView, d.frame.height > v.contentSize.height + 80 {
                let y = d.frame.height - v.contentSize.height + v.contentInsets.bottom
                v.contentView.scroll(to: NSPoint(x: 0, y: d.isFlipped ? y : 0)); v.reflectScrolledClipView(v.contentView)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { save(w, dir.appendingPathComponent("\(page.rawValue)-end.png")); step(n + 1, dir) }
                return
            }
            step(n + 1, dir)
        }
    }
    /// `--fit a|b`: opens every page in the panel and says which ones are wider than it.
    private static func fit() {
        MainWindow.shared.show(.overview); let all = Page.allCases.enumerated().filter { $0.offset % 2 == (CommandLine.arguments.last == "b" ? 1 : 0) }.map(\.element)
        let small = CommandLine.arguments.contains("--narrow"); MainWindow.shared.window?.setContentSize(NSSize(width: small ? 1000 : 1320, height: 860)); var bad = 0
        func wide(_ v: NSView, _ edge: CGFloat) -> CGFloat {
            var x: CGFloat = 0
            if let s = v as? NSScrollView, s.contentSize.width > 300 { let f = s.convert(s.bounds, to: nil); x = max(f.maxX - edge, (s.documentView?.frame.width ?? 0) - s.contentSize.width) }
            return v.subviews.reduce(x) { max($0, wide($1, edge)) }
        }
        func run(_ i: Int) {
            guard i < all.count, let w = MainWindow.shared.window, let v = w.contentView else { print("fit: \(all.count) pages, \(bad) too wide"); exit(0) }
            MainWindow.shared.model.page = all[i]; if all[i] == .desk { DispatchQueue.main.async { DeskEditor.shared.arranging = true } }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { let x = wide(v, v.bounds.width - 14); if x > 1 { bad += 1; print("too wide:", all[i].rawValue, Int(x)); func say(_ v: NSView) { if let s = v as? NSScrollView, s.contentSize.width > 300 { print("  ", s.convert(s.bounds, to: nil), s.contentSize, s.documentView?.frame ?? .zero) }; v.subviews.forEach(say) }; say(v) }; run(i + 1) }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { run(0) }
    }
    /// The Mac, part by part.
    private static func tour(_ left: [MacSpot], _ w: NSWindow, _ dir: URL, then: @escaping () -> Void) {
        guard let s = left.first else { then(); return }
        MainWindow.shared.model.open(s.places[0])
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { save(w, dir.appendingPathComponent("mac-\(s.rawValue).png")); tour(Array(left.dropFirst()), w, dir, then: then) }
    }
    /// The page itself, not the sidebar.
    private static func longest(_ v: NSView?) -> NSScrollView? {
        guard let v else { return nil }
        return ((v as? NSScrollView).map { [$0] } ?? [] + v.subviews.compactMap(longest)).filter { $0.contentSize.width > 400 }.max { ($0.documentView?.frame.height ?? 0) < ($1.documentView?.frame.height ?? 0) }
    }

    private static func launcher(_ n: Int, _ dir: URL) {
        let shots = [("launcher-search", "ca"), ("launcher-sum", "18% of 240"), ("launcher-units", "5 km in miles"), ("launcher-define", "define hinge"), ("launcher-actions", "calculator"), ("launcher-web", "best noodles nearby")]
        guard n < shots.count else {
            LauncherController.shared.close()
            switcher(["switcher-previews", "switcher-icons"], dir) {
            if only != nil { hang(AnyView(WidgetMenuView(widget: .charge, store: .shared, dismiss: {})), "menu-charge", dir) { hang(AnyView(WidgetMenuView(widget: .mixer, store: .shared, dismiss: {})), "menu-mixer", dir) { exit(0) } } } else { swipe(0, dir) }
            }
            return
        }
        let l = LauncherController.shared
        l.show(); l.query = shots[n].1
        if n == 4, let i = l.results.first { l.enter(i) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            if let p = l.panel { save(p, dir.appendingPathComponent(shots[n].0 + ".png"), trim: true, sharp: true) }
            launcher(n + 1, dir)
        }
    }

    private static func switcher(_ names: [String], _ dir: URL, then: @escaping () -> Void) {
        guard let name = names.first else { then(); return }
        ConfigStore.shared.config.switcher.previews = name == "switcher-previews"
        WindowPreviews.shared.demo(name == "switcher-previews" ? SwitcherController.demoPictures() : [:])
        SwitcherController.shared.showDemo()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            if let p = SwitcherController.shared.panel { save(p, dir.appendingPathComponent(name + ".png"), trim: true, sharp: true) }
            SwitcherController.shared.cancel()
            switcher(Array(names.dropFirst()), dir, then: then)
        }
    }

    /// `--widgets DIR`: every Mac widget in every look, with made-up numbers.
    @MainActor static func widgets(_ dir: URL) {
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        for look in WidgetLook.allCases { for k in WidgetFaceKind.allCases { for z in k.sizes {
            let r = ImageRenderer(content: WidgetFace(kind: k, size: z, snapshot: .sample, look: look).padding(16).frame(width: z.points.width, height: z.points.height)
                .background(WidgetBack(kind: k, look: look)).clipShape(RoundedRectangle(cornerRadius: corner(24), style: .continuous)).environment(\.colorScheme, look == .ink ? .dark : .light))
            r.scale = 2
            if let i = r.cgImage { try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent("\(look.rawValue)-\(k.rawValue)-\(z.rawValue).png")) }
        } } }
    }

    /// The swipe deck, the bin and the storage menu.
    private static func swipe(_ n: Int, _ dir: URL) {
        guard n < 2 else {
            StorageNav.shared.pile = nil; StorageNav.shared.review = false
            MainWindow.shared.window?.close()
            menus(0, dir); return
        }
        StorageNav.shared.pile = .large; StorageNav.shared.review = n == 1
        MainWindow.shared.show(.storage)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            if let w = MainWindow.shared.window { save(w, dir.appendingPathComponent(n == 0 ? "storage-swipe.png" : "storage-bin.png")) }
            swipe(n + 1, dir)
        }
    }

    /// What hangs from the menu bar widgets.
    private static func menus(_ n: Int, _ dir: URL) {
        if n == MenuWidget.allCases.count { hang(AnyView(StatDetail(kind: .temperature)), "menu-heat", dir) { menus(n + 1, dir) }; return }
        guard n < MenuWidget.allCases.count else { if quick || CommandLine.arguments.contains("--menus-only") { exit(0) }; notch(0, dir); return }
        let m = MenuWidget.allCases[n]
        guard m != .clipboard else { menus(n + 1, dir); return }
        hang(AnyView(WidgetMenuView(widget: m, store: .shared, dismiss: {})), "menu-\(m.rawValue)", dir) { menus(n + 1, dir) }
    }
    private static func hang(_ view: AnyView, _ name: String, _ dir: URL, then: @escaping () -> Void) {
        let v = NSHostingView(rootView: view.frame(width: 280).padding(12).background(Color(white: 0.96)).environment(\.colorScheme, .light).tint(Dawn.tangerine))
        v.frame.size = v.fittingSize
        let w = NSWindow(contentRect: v.frame, styleMask: .borderless, backing: .buffered, defer: false)
        w.contentView = v; w.isReleasedWhenClosed = false; w.appearance = NSAppearance(named: .aqua); w.orderFront(nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { save(w, dir.appendingPathComponent("\(name).png"), sharp: true); w.close(); then() }
    }

    /// `--board-only`: clicks through the dashboard with real mouse events. The settings are made up.
    private static func board(_ dir: URL) {
        MainWindow.shared.show(.overview)
        guard let w = MainWindow.shared.window else { exit(1) }
        w.setContentSize(NSSize(width: 1320, height: 1700))
        func click(_ x: CGFloat, _ y: CGFloat) {
            let at = NSPoint(x: x, y: (w.contentView?.bounds.height ?? 0) - y)
            for t in [NSEvent.EventType.leftMouseDown, .leftMouseUp] { if let e = NSEvent.mouseEvent(with: t, location: at, modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, eventNumber: 0, clickCount: 1, pressure: 1) { w.sendEvent(e) } }
        }
        let store = ConfigStore.shared, m = MainWindow.shared.model
        let steps: [(String, () -> Void)] = [
            ("start", {}), ("slap switch", { click(1238, 1389) }), ("notch name", { click(740, 887) }), ("home", { m.page = .overview }), ("all off", { click(1222, 816) }), ("one by hand", { click(841, 887) }),
            ("back on", { click(1090, 816) }), ("arrange", { click(1267, 48) }), ("done", { click(1267, 48) }), ("storage card", { click(1120, 560) }), ("home again", { m.page = .overview }), ("battery card", { click(760, 170) }), ("keyboard", { click(38, 642) }), ("search", { click(38, 456) }),
        ]
        func run(_ i: Int) {
            guard i < steps.count else { exit(0) }
            steps[i].1()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                let c = store.config
                print(steps[i].0, "| on:", FeatureBoard.on(c), "| waiting:", FeatureBoard.resting(c).count, "| slap:", c.slap.enabled, "| knock:", c.knock.enabled, "| launcher:", c.launcher.enabled, "| wallpaper:", c.wallpaper.enabled, "| page:", m.page?.rawValue ?? "-", "| arranging:", DashEditor.shared.on, "| searching:", m.searching)
                if [0, 4, 5, 7, 13].contains(i) { save(w, dir.appendingPathComponent("board-\(i).png")) }; run(i + 1)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { run(0) }
    }

    /// `--dash-drag`: arranges the dashboard with real mouse events: another place, another size, off, and on again from the tray.
    /// What a page costs while it can be seen, and while it is hidden: next to nothing.
    @MainActor private static func sight() async {
        func used(_ s: Double) async -> Double {
            func now() -> Double { var u = rusage(); getrusage(RUSAGE_SELF, &u); return Double(u.ru_utime.tv_sec + u.ru_stime.tv_sec) + Double(u.ru_utime.tv_usec + u.ru_stime.tv_usec) / 1e6 }
            let a = now(); try? await Task.sleep(for: .seconds(s)); return (now() - a) / s * 100
        }
        ConfigStore.shared.config.notch.enabled = false; ConfigStore.shared.config.audio.realVisualizer = false
        MacPageModel.always = false; MainWindow.shared.show(.overview); guard let w = MainWindow.shared.window else { exit(1) }
        try? await Task.sleep(for: .seconds(5)); let moving = await used(6); try? await Task.sleep(for: .seconds(8)); let still = await used(8), open = WindowSight.shared.open
        w.orderOut(nil); try? await Task.sleep(for: .seconds(4)); let hidden = WindowSight.shared.open, dark = await used(10)
        w.makeKeyAndOrderFront(nil); try? await Task.sleep(for: .seconds(2)); let back = WindowSight.shared.open
        print(String(format: "moving %.0f %%, still %.0f %%, hidden %.0f %% of a core", moving, still, dark))
        print(open && !hidden && back ? "ok   pauses while hidden, goes on when it is back" : "FAIL open \(open) hidden \(hidden) back \(back)"); print(dark < 12 ? "ok   hidden costs little" : "FAIL hidden costs too much"); exit(0)
    }
    @MainActor private static func dashDrag(_ dir: URL) async {
        ConfigStore.shared.config.dashboard = DashConfig(); MainWindow.shared.show(.overview)
        guard let w = MainWindow.shared.window else { exit(1) }; w.setContentSize(NSSize(width: 1320, height: 1300)); var ok = 0, bad = 0
        func send(_ t: NSEvent.EventType, _ x: CGFloat, _ y: CGFloat) { let at = NSPoint(x: x, y: (w.contentView?.bounds.height ?? 0) - y); if let e = NSEvent.mouseEvent(with: t, location: at, modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, eventNumber: 0, clickCount: 1, pressure: 1) { w.sendEvent(e) } }
        func wait(_ t: Double) async { try? await Task.sleep(for: .seconds(t)) }
        func click(_ x: CGFloat, _ y: CGFloat) async { send(.leftMouseDown, x, y); send(.leftMouseUp, x, y); await wait(0.6) }
        func drag(_ a: CGPoint, _ b: CGPoint, stop: (() -> Void)? = nil) async { send(.leftMouseDown, a.x, a.y); for i in 1...24 { let k = CGFloat(i) / 24; send(.leftMouseDragged, a.x + (b.x - a.x) * k, a.y + (b.y - a.y) * k); await wait(0.016) }; await wait(0.4); stop?(); send(.leftMouseUp, b.x, b.y); await wait(0.6) }
        func check(_ n: String, _ v: Bool) { v ? (ok += 1) : (bad += 1); print(v ? "ok  " : "FAIL", n, NSApp.isActive ? "" : "(not in front)", w.isKeyWindow ? "" : "(not key)", "|", ConfigStore.shared.config.dashboard.all.map(\.text).joined(separator: ", ")) }
        func at(_ k: DashKind) -> CGRect { let all = ConfigStore.shared.config.dashboard.all, r = DashPack.rects(all, DashEditor.width); guard let i = all.firstIndex(where: { $0.kind == k }) else { return .zero }; return r[i].offsetBy(dx: DashEditor.origin.x, dy: DashEditor.origin.y) }
        func mid(_ r: CGRect) -> CGPoint { CGPoint(x: r.midX, y: r.midY) }
        var kinds: [DashKind] { ConfigStore.shared.config.dashboard.all.map(\.kind) }
        await wait(1.5); await click(1267, 48); check("arranging", DashEditor.shared.on); print("cards at", DashEditor.origin, DashEditor.width); let first = kinds
        await drag(mid(at(.battery)), mid(at(.storage))) { check("held", DashEditor.shared.hand?.item.kind == .battery); save(w, dir.appendingPathComponent("dash-held.png")) }
        check("battery further down", (kinds.firstIndex(of: .battery) ?? 0) > (first.firstIndex(of: .battery) ?? 9) && Set(kinds) == Set(first) && DashEditor.shared.hand == nil)
        await drag(mid(at(.battery)), CGPoint(x: DashEditor.origin.x + 60, y: DashEditor.origin.y + 40)); check("and to the top again", kinds.first == .battery && kinds.count == first.count)
        let old = ConfigStore.shared.config.dashboard.all.first { $0.kind == .battery }?.size, b = at(.battery); await click(b.maxX - 5, b.maxY - 5); check("another size", ConfigStore.shared.config.dashboard.all.first { $0.kind == .battery }?.size != old && kinds.count == first.count)
        let n = at(.network); await click(n.minX + 5, n.minY + 5); check("taken off", !kinds.contains(.network) && kinds.count == first.count - 1); save(w, dir.appendingPathComponent("dash-off.png"))
        if let c = DashEditor.chips[.clock] { await drag(mid(c), CGPoint(x: DashEditor.origin.x + 80, y: DashEditor.origin.y + 60)) { save(w, dir.appendingPathComponent("dash-new.png")) }; check("the clock from the tray to the top", (kinds.firstIndex(of: .clock) ?? 99) < 3) } else { check("the clock is in the tray", false) }
        if let c = DashEditor.chips[.network] { await click(c.midX, c.midY); check("a click adds at the end", kinds.last == .network) } else { check("network is in the tray", false) }
        let was = kinds; if let c = DashEditor.chips[.tilt] { await drag(mid(c), CGPoint(x: 300, y: 400)); check("let go outside: nothing", kinds == was && DashEditor.shared.hand == nil) } else { check("tilt is in the tray", false) }
        save(w, dir.appendingPathComponent("dash-end.png")); await click(1267, 48); check("done", !DashEditor.shared.on); print(ok, "ok,", bad, "failed"); exit(bad == 0 ? 0 : 1)
    }

    /// `--search-only`: types into the search with real key events, and walks through what it finds.
    /// Types what people would type, takes the best answer and pictures the list and the place it leads to.
    private static func jumps(_ dir: URL) {
        MainWindow.shared.show(.overview); let m = MainWindow.shared.model
        let asks = ["hover delay", "key lights", "eject lid", "notch speed", "lock walk away", "corners", "battery sound", "mic"]
        func run(_ i: Int) {
            guard i < asks.count, let w = MainWindow.shared.window else { exit(0) }
            m.search = asks[i]; let name = asks[i].replacingOccurrences(of: " ", with: "-")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                save(w, dir.appendingPathComponent("jump-\(name)-list.png"))
                guard let h = m.hits.first else { print(asks[i], "| nothing"); run(i + 1); return }
                print(asks[i], "|", h.page.rawValue, "| deep:", h.deep, "|", h.items.prefix(3).map(\.name))
                m.page = h.page; if let s = h.items.first { SettingSpotlight.show(s) }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { save(w, dir.appendingPathComponent("jump-\(name)-there.png")); run(i + 1) }
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { run(0) }
    }

    /// Opens every page and counts which settings can be pointed at there.
    private static func jumpAudit() {
        ConfigStore.shared.config.desk.extras = [DeskExtra(.mug, x: 40)]; ConfigStore.shared.config.desk.stickers = [MacSticker(.art, "star.fill")]; ConfigStore.shared.config.desk.mat = .peaks; ConfigStore.shared.config.desk.top = .own
        MainWindow.shared.show(.overview); let half = CommandLine.arguments.last == "b" ? 1 : 0, pages = Page.allCases.filter { $0 != .overview }.enumerated().filter { $0.offset % 2 == half }.map(\.element)
        var there = 0, near = 0, slow = 0.0
        func run(_ i: Int) {
            guard i < pages.count, let w = MainWindow.shared.window else { print("there \(there), section only \(near), slowest look \(Int(slow * 1000)) ms"); exit(0) }
            MainWindow.shared.model.page = pages[i]
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                var lost: [String] = []
                for s in SettingIndex.all where s.page == pages[i] && s.kind != .note {
                    let g = s.kind == .feature ? SettingIndex.closest(s.name, on: s.page) ?? s : s, t = { if g.page == .desk { DeskEditor.shared.reveal(g.section, g.name); RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.12)) }; return CACurrentMediaTime() }(), hit = SettingSpotlight.place([g.name], w) != nil; slow = max(slow, CACurrentMediaTime() - t)
                    if hit { there += 1 } else if SettingSpotlight.place([g.section], w) != nil { near += 1 } else { lost.append(s.kind.rawValue + ":" + s.name) }
                }
                if !lost.isEmpty { print(pages[i].rawValue, "lost \(lost.count):", lost.prefix(9).joined(separator: " / ")) }
                run(i + 1)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { run(0) }
    }

    /// `--bars`: the search with nothing typed, with little, much and nothing found, and the names over the lower bar.
    /// `--moment-live`: settings are changed in the open window, and the Mac's screen plays them and goes back.
    @MainActor private static func playing(_ dir: URL) async {
        func wait(_ t: Double) async { try? await Task.sleep(for: .seconds(t)) }
        MacPageModel.always = true; MainWindow.shared.show(.overview); guard let w = MainWindow.shared.window else { exit(1) }
        w.setContentSize(NSSize(width: 1320, height: 860)); await wait(4); guard let m = MacPageModel.open else { exit(1) }; var bad = 0
        func check(_ n: String, _ ok: Bool, _ d: Any = "") { if !ok { bad += 1 }; print(ok ? "ok  " : "FAIL", n, d) }
        let s = ConfigStore.shared
        let steps: [(String, Page, (inout Config) -> Void)] = [("low", .charge, { $0.charge.low.look = .battery }), ("lid", .hinge, { $0.hinge.closeOpenAction = PadAction(.playPause) }), ("snap", .windows, { $0.windows.edgeSnap.toggle(); $0.windows.edgeSnap = false }), ("dash", .overview, { $0.keyboard.lights.toggle() }), ("hover", .notch, { $0.notch.hoverDelay = 0.3 })]
        for (n, p, f) in steps {
            m.still(); MainWindow.shared.model.page = p; await wait(3)
            var c = s.config; f(&c); s.config = c; await wait(0.25); check("\(n): plays", m.moment != nil, m.moment?.path ?? "nothing")
            for (i, t) in [0.7, 1.0, 1.0].enumerated() { await wait(t); save(w, dir.appendingPathComponent("live-\(n)-\(i).png")) }
            await wait(3.2); check("\(n): and goes back", m.moment == nil); check("\(n): the lid is up", m.stage?.bow == 0 && m.stage?.playing == false)
        }
        // a choice under the pointer is played for as long as the pointer is there, and pulling a slider does not start it again
        MainWindow.shared.model.page = .charge; await wait(1.5); let id = UUID(); m.tryOn(id) { $0.charge.low.look = .sleepy }; await wait(6.5); check("pointing: still plays", m.moment?.path == "charge.low.look", m.moment?.path ?? "nothing"); m.takeOff(id); await wait(0.3); check("pointing away: stops", m.moment == nil)
        s.config.charge.heatLimit = 33; await wait(0.4); let began = m.moment?.began; for i in 0..<20 { s.config.charge.heatLimit = 33 + Double(i) * 0.3; await wait(0.05) }; check("a slider goes on", began != nil && m.moment?.began == began)
        print(bad == 0 ? "live: all ok" : "live: \(bad) failed"); exit(0)
    }

    /// `--hover-only`: the pointer over the Mac lights a part; over a bar, a name or the panel it does not reach the Mac behind.
    @MainActor private static func hovering(_ dir: URL) async {
        func wait(_ t: Double) async { try? await Task.sleep(for: .seconds(t)) }
        MainWindow.shared.show(.overview); guard let w = MainWindow.shared.window else { exit(1) }
        NSApp.activate(ignoringOtherApps: true); w.setContentSize(NSSize(width: 1320, height: 860)); w.makeKeyAndOrderFront(nil); await wait(4)
        func f(_ v: NSView) -> MacSceneView.Board? { v as? MacSceneView.Board ?? v.subviews.lazy.compactMap(f).first }
        guard let b = w.contentView.flatMap(f), let m = MacPageModel.open else { print("no 3D"); exit(1) }; let high = w.contentView!.bounds.height; var bad = 0
        func at(_ x: CGFloat, _ y: CGFloat) -> MacSpot? { if let e = NSEvent.mouseEvent(with: .mouseMoved, location: NSPoint(x: x, y: high - y), modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, eventNumber: 0, clickCount: 0, pressure: 0) { b.mouseMoved(with: e) }; return m.onMac }
        func check(_ n: String, _ ok: Bool, _ d: Any) { if !ok { bad += 1 }; print(ok ? "ok  " : "FAIL", n, d) }
        for (p, name) in [(Page.overview, "overview"), (.stats, "inside"), (.ports, "connections"), (.hinge, "lid"), (.storage, "storage"), (.windows, "screen")] {
            m.still(); MainWindow.shared.model.page = p; await wait(3.2)
            let side = 1320 - p.place.width(1320), mid = (Dock.room + side) / 2
            let mac = stride(from: CGFloat(110), to: side - 10, by: 24).flatMap { x in stride(from: CGFloat(200), to: high - 90, by: 24).map { y in at(x, y) } }.compactMap { $0 }
            check("\(name): the Mac itself", !mac.isEmpty, Dictionary(grouping: mac, by: \.rawValue).mapValues(\.count))
            let bar = stride(from: mid - 60, through: mid + 60, by: 4).flatMap { x in [high - 50, high - 38, high - 26].map { at(x, $0) } }.compactMap { $0 }; check("\(name): not through the bottom bar", bar.isEmpty, bar.map(\.rawValue))
            let left = stride(from: Dock.top(high) + 4, through: high - Dock.top(high) - 4, by: 5).flatMap { y in [CGFloat(18), 38, 58].map { at($0, y) } }.compactMap { $0 }; check("\(name): not through the left bar", left.isEmpty, left.map(\.rawValue))
            let panel = stride(from: side + 20, through: 1290, by: 15).flatMap { x in stride(from: CGFloat(40), through: high - 40, by: 15).map { at(x, $0) } }.compactMap { $0 }; if CommandLine.arguments.contains("--where") { var l: [String] = []; for x in [CGFloat(18), 38, 58] + Array(stride(from: side + 20, through: 1290, by: 15)) { for y in stride(from: CGFloat(40), through: high - 40, by: 15) where at(x, y) != nil && (x > 60 || y > 100) { l.append("\(Int(x)),\(Int(y))") } }; print("ok at", name, l.prefix(60).joined(separator: " "), "of", l.count, "side", side, "high", high) }
            check("\(name): not through the panel", panel.isEmpty, Dictionary(grouping: panel, by: \.rawValue).mapValues(\.count))
            if p == .overview { m.onMac = .trackpad; await wait(0.5); save(w, dir.appendingPathComponent("hover-mac.png")); m.still() }
        }
        print(bad == 0 ? "hover: all ok" : "hover: \(bad) failed"); exit(0)
    }

    static func bars(_ dir: URL) {
        MainWindow.shared.show(.overview); let m = MainWindow.shared.model
        let steps: [(String, () -> Void)] = [("tip", { MacPageModel.open?.onName = .speakers }), ("search-empty", { MacPageModel.open?.still(); m.searching = true }), ("search-few", { m.search = "hover delay" }), ("search-many", { m.search = "light" }), ("search-lost", { m.search = "qqzz" }), ("search-page", { m.search = ""; m.searching = false; m.page = .mixer; DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { m.searching = true } })]
        func run(_ i: Int) { guard i < steps.count, let w = MainWindow.shared.window else { exit(0) }; steps[i].1(); DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) { save(w, dir.appendingPathComponent("bar-\(steps[i].0).png")); run(i + 1) } }
        if let w = MainWindow.shared.window, let b = NSScreen.screens.first(where: { $0.backingScaleFactor > 1 }) ?? NSScreen.main { w.setFrame(NSRect(x: b.visibleFrame.minX + 8, y: b.visibleFrame.minY + 4, width: min(1320, b.visibleFrame.width - 16), height: min(860, b.visibleFrame.height - 8)), display: true) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) { run(0) }
    }

    private static func sidebarSearch(_ dir: URL) {
        MainWindow.shared.show(.overview)
        guard let w = MainWindow.shared.window else { exit(1) }
        func key(_ s: String, _ code: UInt16, _ mods: NSEvent.ModifierFlags = []) {
            for t in [NSEvent.EventType.keyDown, .keyUp] { if let e = NSEvent.keyEvent(with: t, location: .zero, modifierFlags: mods, timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: w.windowNumber, context: nil, characters: s, charactersIgnoringModifiers: s, isARepeat: false, keyCode: code) { if t == .keyUp || !mods.contains(.command) || !w.performKeyEquivalent(with: e) { w.sendEvent(e) } } }
        }
        let m = MainWindow.shared.model
        let steps: [(String, () -> Void)] = [
            ("cmd-f", { key("f", 3, .command) }), ("typed", { for c in "battery" { key(String(c), 0) } }), ("down", { key("\u{F701}", 125, [.function, .numericPad]) }),
            ("return", { key("\r", 36) }), ("escape", { key("\u{1B}", 53) }), ("nothing", { for c in "qqzz" { key(String(c), 0) } }), ("done", { key("\u{1B}", 53) }),
        ]
        func run(_ i: Int) {
            guard i < steps.count else { exit(0) }
            steps[i].1()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                print(steps[i].0, "| search:", m.search, "| page:", m.page?.rawValue ?? "-", "| found:", PageSearch.find(m.search).map { $0.page.rawValue }.joined(separator: " "), "| typing:", w.firstResponder is NSTextView)
                save(w, dir.appendingPathComponent("search-\(steps[i].0).png")); run(i + 1)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { run(0) }
    }

    /// `--low-only`: the pictures of the low battery alert, one row each, moment by moment, and the rescue under it.
    private static func lowSheet(_ dir: URL) {
        let sheet = Canvas { g, _ in
            for (row, look) in LowBatteryLook.allCases.enumerated() {
                for i in 0..<12 {
                    for saved in [false, true] {
                        var c = g; c.translateBy(x: CGFloat(i) * 100 + 10, y: CGFloat(row * 2 + (saved ? 1 : 0)) * 90 + 5)
                        LowBatteryPicture.draw(look, &c, CGSize(width: 80, height: 80), Double(i) * (saved ? 0.13 : 0.32) + 0.05, saved)
                    }
                }
            }
        }.frame(width: 1210, height: 730).background(.black)
        let image = MainActor.assumeIsolated { ImageRenderer(content: sheet).nsImage }
        if let t = image?.tiffRepresentation, let png = NSBitmapImageRep(data: t)?.representation(using: .png, properties: [:]) { try? png.write(to: dir.appendingPathComponent("low-sheet.png")) }
        exit(0)
    }

    /// Notch states, captured from the real panel (demo track, sample AirPods).
    private static func notch(_ n: Int, _ dir: URL) {
        let m = NotchController.shared.model
        let shots: [(String, () -> Void)] = [
            ("notch-music", { m.state = .closed; m.activity = nil }),
            ("notch-airpods", { m.state = .closed; m.activity = .device("airpodspro", "AirPods Pro", [DeviceBattery(label: "Left", percent: 56), DeviceBattery(label: "Right", percent: 63), DeviceBattery(label: "Case", percent: 45)], true) }),
            ("notch-charger", { m.state = .closed; m.activity = .port("bolt.fill", "140 W charger", "28.0 V · 5.00 A", true) }),
            ("notch-low", { m.activity = .low(10, 24, false) }),
            ("notch-low-saved", { m.activity = .low(8, 0, true) }),
            ("notch-low-stays", { m.activity = nil; LowBattery.shared.loadDemo() }),
            ("notch-open", { m.activity = nil; m.tab = "home"; m.state = .open }),
            ("notch-tools", { m.tab = "tools"; m.state = .open }),
            ("notch-camera", { m.tab = "mirror"; m.state = .open }),
            ("agents-one", { AgentWatch.shared.loadDemo(1); m.tab = "agents"; m.state = .open }),
            ("agents-many", { AgentWatch.shared.loadDemo(); m.tab = "agents"; m.state = .open }),
            ("agents-closed", { m.state = .closed; NowPlaying.shared.quiet() }),
            ("agents-closed-one", { AgentWatch.shared.loadDemo(1) }),
            ("agents-music", { AgentWatch.shared.loadDemo(); NowPlaying.shared.loadDemo() }),
            ("agents-done", { m.activity = .agent(AgentWatch.shared.runs.last { $0.state == .working }!, .idle) }),
            ("notch-own", { m.activity = nil; var c = ConfigStore.shared.config.notch; c.tabs = [NotchPageSpec(id: "a", symbol: "bolt.fill", blocks: [.music, .buttons, .clipboard]), NotchPageSpec(id: "b", symbol: "star.fill", blocks: [.layouts, .timer])]; c.openWidth = 860; c.openHeight = 240; ConfigStore.shared.config.notch = c; m.tab = "a"; m.state = .open }),
            ("notch-own2", { m.tab = "b"; ConfigStore.shared.config.notch.openWidth = 460 }),
            ("notch-idle", { NowPlaying.shared.quiet(); var c = ConfigStore.shared.config.notch; c.left = .time; c.right = .processor; c.extraWidth = 180; ConfigStore.shared.config.notch = c; m.state = .closed; m.activity = nil }),
        ]
        guard n < shots.count, let panel = NotchController.shared.panel else {
            if CommandLine.arguments.contains("--notch-only") { exit(0) }
            onboarding(0, dir)
            return
        }
        if n == 0 { NowPlaying.shared.loadDemo() }
        shots[n].1()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            save(panel, dir.appendingPathComponent("\(shots[n].0).png"), trim: true)
            notch(n + 1, dir)
        }
    }

    /// The five onboarding steps (the control pad demo frozen mid-tap).
    private static func onboarding(_ n: Int, _ dir: URL) {
        guard n < 5 else {
            Onboarding.shared.window?.close()
            ControlPadDemo.fixedTime = nil
            finish(dir)
            return
        }
        ControlPadDemo.fixedTime = 3.8
        Onboarding.shared.show(step: n)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            if let w = Onboarding.shared.window { save(w, dir.appendingPathComponent("onboarding-\(n + 1).png")) }
            onboarding(n + 1, dir)
        }
    }

    private static func finish(_ dir: URL) {
        if CommandLine.arguments.contains("--onboarding-only") { exit(0) }
        do {
            ClipboardPanel.shared.show()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if let p = NSApp.windows.first(where: { $0 is NSPanel && $0.isVisible && $0.frame.width == 440 }) { save(p, dir.appendingPathComponent("clipboard-popup.png")) }
                ClipboardHistory.shared.removeDemoFiles()
                exit(0)
            }
        }
    }

    static func save(_ window: NSWindow, _ url: URL, trim: Bool = false, sharp: Bool = false) {
        // `--true`: the window as the screen shows it, 3D and glass too. Only ever Tactile's own window.
        if CommandLine.arguments.contains("--true"), let f = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "CGWindowListCreateImageFromArray") {
            typealias Make = @convention(c) (CGRect, CFArray, UInt32) -> Unmanaged<CGImage>?
            var refs = [UnsafeRawPointer(bitPattern: window.windowNumber)]
            if let l = CFArrayCreate(nil, &refs, 1, nil), let i = unsafeBitCast(f, to: Make.self)(.null, l, 1 << 0 | 1 << 3)?.takeRetainedValue() { try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: url); print("saved \(url.lastPathComponent)"); return }
        }
        guard let view = window.contentView?.superview ?? window.contentView,
              let rep = sharp ? NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(view.bounds.width * 2), pixelsHigh: Int(view.bounds.height * 2), bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)
                : view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return }
        rep.size = view.bounds.size
        view.cacheDisplay(in: view.bounds, to: rep)
        var out = rep
        if trim, let cropped = trimmed(rep) { out = cropped }
        try? out.representation(using: .png, properties: [:])?.write(to: url)
        print("saved \(url.lastPathComponent)")
    }

    /// Crops away fully transparent margins.
    static func trimmed(_ rep: NSBitmapImageRep) -> NSBitmapImageRep? {
        guard let cg = rep.cgImage else { return nil }
        let w = cg.width, h = cg.height
        var px = [UInt8](repeating: 0, count: w * h * 4)
        guard let ctx = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                                  space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
        var minX = w, minY = h, maxX = -1, maxY = -1
        for y in 0..<h { for x in 0..<w where px[(y * w + x) * 4 + 3] > 8 {
            minX = min(minX, x); maxX = max(maxX, x); minY = min(minY, y); maxY = max(maxY, y)
        } }
        guard maxX >= minX else { return nil }
        let pad = 24
        let r = CGRect(x: max(minX - pad, 0), y: max(minY - pad, 0), width: min(maxX + pad, w - 1) - max(minX - pad, 0) + 1,
                       height: min(maxY + pad, h - 1) - max(minY - pad, 0) + 1)
        guard let c = ctx.makeImage()?.cropping(to: r) else { return nil }
        return NSBitmapImageRep(cgImage: c)
    }
}
