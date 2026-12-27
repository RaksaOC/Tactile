import AppKit

/// `--screenshots DIR`: runs the app normally, then opens the main window on
/// each page and saves what it draws. Used for the README images.
enum Screenshotter {
    static let pages: [Page] = [.overview, .windows, .mouse, .clipboard, .menuBar, .tweaks, .awake, .ports, .power, .motion, .hinge, .slap, .haptics, .network]

    static func runIfRequested() {
        guard let i = CommandLine.arguments.firstIndex(of: "--screenshots"), i + 1 < CommandLine.arguments.count else { return }
        let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1])
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        NowPlaying.shared.loadDemo()
        ClipboardHistory.shared.loadDemo()
        let onlyOnboarding = CommandLine.arguments.contains("--onboarding-only")
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { if onlyOnboarding { onboarding(0, dir) } else { step(0, dir) } }
    }

    private static func step(_ n: Int, _ dir: URL) {
        guard n < pages.count else { MainWindow.shared.window?.close(); notch(0, dir); return }
        let page = pages[n]
        MainWindow.shared.show(page)
        MainWindow.shared.window?.setContentSize(NSSize(width: 1320, height: 860))
        // Give live pages time to fill their charts.
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
            if let w = MainWindow.shared.window { save(w, dir.appendingPathComponent("\(page.rawValue).png")) }
            step(n + 1, dir)
        }
    }

    /// Notch states, captured from the real panel (demo track, sample AirPods).
    private static func notch(_ n: Int, _ dir: URL) {
        let m = NotchController.shared.model
        let shots: [(String, () -> Void)] = [
            ("notch-music", { m.state = .closed; m.activity = nil }),
            ("notch-airpods", { m.state = .closed; m.activity = .device("airpodspro", "AirPods Pro", [DeviceBattery(label: "Left", percent: 56), DeviceBattery(label: "Right", percent: 63), DeviceBattery(label: "Case", percent: 45)], true) }),
            ("notch-charger", { m.state = .closed; m.activity = .port("bolt.fill", "140 W charger", "28.0 V · 5.00 A", true) }),
            ("notch-open", { m.activity = nil; m.tab = .home; m.state = .open }),
            ("notch-tools", { m.tab = .tools; m.state = .open }),
        ]
        guard n < shots.count, let panel = NotchController.shared.panel else {
            onboarding(0, dir)
            return
        }
        NowPlaying.shared.loadDemo()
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

    static func save(_ window: NSWindow, _ url: URL, trim: Bool = false) {
        guard let view = window.contentView?.superview ?? window.contentView,
              let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return }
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
