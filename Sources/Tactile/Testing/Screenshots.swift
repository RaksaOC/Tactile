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
        ConfigStore.shared.config.charge.enabled = true
        ConfigStore.shared.config.charge.fullBy = true
        ConfigStore.shared.config.charge.heat = true
        ConfigStore.shared.config.launcher.hotKey = .optSpace
        ConfigStore.shared.config.launcher.snippets = [Snippet(keyword: "addr", text: "12 Maple Street, Springfield"), Snippet(keyword: "sig", text: "Thanks,\nAlex\n{date}")]
        MixerController.demoConfig(&ConfigStore.shared.config.mixer)
        // `--look FILE`: wear this look (the JSON of a Theme)
        if let k = CommandLine.arguments.firstIndex(of: "--look"), k + 1 < CommandLine.arguments.count, let d = try? Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[k + 1])), let some = try? JSONSerialization.jsonObject(with: d) as? [String: Any],
           let base = try? JSONSerialization.jsonObject(with: JSONEncoder().encode(Theme())) as? [String: Any], let all = try? JSONSerialization.data(withJSONObject: base.merging(some) { $1 }), let t = try? JSONDecoder().decode(Theme.self, from: all) { ConfigStore.shared.config.look = t }
        ConfigStore.shared.config.fans.mode = .curve
        ConfigStore.shared.config.gestures.enabled = true
        ConfigStore.shared.config.gestures.texture = .ribs
        ConfigStore.shared.config.menuBar.stats = [.cpu, .memory, .temperature]
        if CommandLine.arguments.contains("--demo-update") { Updates.shared.loadDemo() }
        if CommandLine.arguments.contains("--demo-effects") { ConfigStore.shared.config.alive = AliveConfig(enabled: true, style: .droplet) }
        let onlyOnboarding = CommandLine.arguments.contains("--onboarding-only")
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { if CommandLine.arguments.contains("--low-only") { lowSheet(dir) } else if CommandLine.arguments.contains("--board-only") { board(dir) } else if CommandLine.arguments.contains("--search-only") { sidebarSearch(dir) } else if CommandLine.arguments.contains("--notch-only") { notch(0, dir) } else if onlyOnboarding { onboarding(0, dir) } else { step(0, dir) } }
    }

    private static func step(_ n: Int, _ dir: URL) {
        guard n < pages.count else { MainWindow.shared.window?.close(); if CommandLine.arguments.contains("--pages-only") { exit(0) }; launcher(0, dir); return }
        let page = pages[n]
        MainWindow.shared.show(page)
        MainWindow.shared.window?.setContentSize(NSSize(width: CommandLine.arguments.contains("--narrow") ? 1000 : 1320, height: CommandLine.arguments.contains("--tall") ? 1700 : 860))
        // Give live pages time to fill their charts.
        DispatchQueue.main.asyncAfter(deadline: .now() + (quick ? 1.3 : 3.5)) {
            if let w = MainWindow.shared.window { if CommandLine.arguments.contains("--sharp") { print(page.rawValue, "| typing in:", (w.firstResponder as? NSTextView).map { $0.convert($0.bounds, to: nil) } ?? "nothing") }; save(w, dir.appendingPathComponent("\(page.rawValue).png"), sharp: CommandLine.arguments.contains("--sharp")) }
            step(n + 1, dir)
        }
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
        guard n < MenuWidget.allCases.count else { if quick { exit(0) }; notch(0, dir); return }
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
            ("start", {}), ("slap switch", { click(1002, 688) }), ("knock name", { click(860, 721) }), ("all off", { click(1237, 551) }), ("one by hand", { click(494, 622) }),
            ("back on", { click(1100, 551) }), ("fans need an ok", { click(1110, 688) }), ("home", { m.page = .overview }), ("wallpaper pill", { click(1019, 1282) }), ("mixer card", { click(1180, 1380) }), ("home again", { m.page = .overview }), ("battery card", { click(400, 170) }),
        ]
        func run(_ i: Int) {
            guard i < steps.count else { exit(0) }
            steps[i].1()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                let c = store.config
                print(steps[i].0, "| on:", FeatureBoard.on(c), "| waiting:", FeatureBoard.resting(c).count, "| slap:", c.slap.enabled, "| knock:", c.knock.enabled, "| launcher:", c.launcher.enabled, "| wallpaper:", c.wallpaper.enabled, "| page:", m.page?.rawValue ?? "-")
                if i == 3 || i == 4 { save(w, dir.appendingPathComponent("board-\(i).png")) }; run(i + 1)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { run(0) }
    }

    /// `--search-only`: types into the sidebar's search with real key events, and walks through what it finds.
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
