import IOKit.pwr_mgt
import AppKit
import SwiftUI
import CMultitouch

// `Tactile --probe [seconds]` prints raw trackpad touches, for diagnosing the private framework.
if CommandLine.arguments.contains("--probe") {
    let seconds = CommandLine.arguments.last.flatMap(Double.init) ?? 5
    let n = hp_mt_start { touches, count, _, device, builtIn in
        guard let touches, count > 0 else { return }
        let desc = (0..<Int(count)).map { i -> String in
            let t = touches[i]
            return String(format: "#%d s%d (%.3f, %.3f)", t.identifier, t.state, t.x, t.y)
        }.joined(separator: "  ")
        print("dev\(device)\(builtIn ? "*" : "") \(desc)")
    }
    var w: Int32 = 0, h: Int32 = 0
    let dims = hp_mt_surface_size(&w, &h)
    print("devices: \(n)  surface: \(dims ? "\(w)x\(h)" : "unknown")  haptic: \(hp_haptic(2))")
    print("volume: \(SystemVolume.get().map { String(format: "%.2f", $0) } ?? "n/a")  brightness: \(DisplayBrightness.get().map { String(format: "%.2f", $0) } ?? "n/a")  keyboard: \(KeyboardBacklight.get().map { String(format: "%.2f", $0) } ?? "n/a")")
    print("Touch the trackpad… (\(Int(seconds))s)")
    RunLoop.main.run(until: Date(timeIntervalSinceNow: seconds))
    exit(0)
}

// `Tactile --walltest DIR #FF5A1F`: every live wallpaper on one sheet, and how long each takes.
if let i = CommandLine.arguments.firstIndex(of: "--walltest"), i + 2 < CommandLine.arguments.count {
    StyleTest.sheet(URL(fileURLWithPath: CommandLine.arguments[i + 1]), CommandLine.arguments[i + 2]); exit(0)
}

// `Tactile --agents`: who is found on this Mac, without what they are doing.
if CommandLine.arguments.contains("--agents") {
    AgentWatch.shared.probe(6); exit(0)
}

// `Tactile --gootest DIR`: the symbiote's way to a panel, moment by moment, and what a full screen costs.
if let i = CommandLine.arguments.firstIndex(of: "--gootest"), i + 1 < CommandLine.arguments.count {
    StyleTest.goo(URL(fileURLWithPath: CommandLine.arguments[i + 1])); exit(0)
}

// `Tactile --updatetest DIR IDENTITY TEAM`: updating, with made-up apps in a scratch folder.
if let i = CommandLine.arguments.firstIndex(of: "--updatetest"), i + 3 < CommandLine.arguments.count {
    exit(UpdateTest.files(URL(fileURLWithPath: CommandLine.arguments[i + 1]), CommandLine.arguments[i + 2], CommandLine.arguments[i + 3]))
}

// `Tactile --alivetest DIR [--strip] [--wild] [--style mist]`: every other effect, moment by moment.
if let i = CommandLine.arguments.firstIndex(of: "--alivetest"), i + 1 < CommandLine.arguments.count {
    MainActor.assumeIsolated { AliveTest.sheets(URL(fileURLWithPath: CommandLine.arguments[i + 1]), strip: CommandLine.arguments.contains("--strip")) }; exit(0)
}

// `Tactile --goolive [style] [picture.png]`: real panels, almost see-through, there and back.
if let i = CommandLine.arguments.firstIndex(of: "--goolive"), let s = NSScreen.main {
    _ = NSApplication.shared; NSApp.setActivationPolicy(.accessory)
    let y = Alive.shared, style = CommandLine.arguments.dropFirst(i + 1).first.flatMap(AliveStyle.init(rawValue:)) ?? .symbiote
    ConfigStore.shared.config.alive = AliveConfig(enabled: true, style: style); y.full = 0.02
    func wait(_ t: Double) { RunLoop.main.run(until: Date().addingTimeInterval(t)) }
    var good = true; let breathes = style == .symbiote || style == .thread
    for (name, at) in [("middle", s.frame.midY), ("bottom", s.visibleFrame.minY + 20)] {
        let p = makeOverlayPanel(frame: NSRect(x: s.frame.midX - 200, y: at, width: 400, height: 160), level: .popUpMenu)
        p.contentView = NSHostingView(rootView: Text("Hello").font(.giant(30)).frame(width: 300, height: 100).panelGlass(24).frame(width: 400, height: 160)); p.alphaValue = 0.02
        p.orderFrontRegardless(); let t0 = CACurrentMediaTime(), ok = y.open(p), cost = CACurrentMediaTime() - t0; wait(2.4)
        if name == "middle", let f = CommandLine.arguments.dropFirst(i + 2).first, let c = Alive.picture(p, card: CGRect(x: 50, y: 30, width: 300, height: 100), frame: CGRect(x: 0, y: 0, width: 400, height: 160), radius: 24, hold: false) { try? NSBitmapImageRep(cgImage: c).representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: f)) }
        let n = y.frames(p), shown = p.alphaValue > 0.01, clear = breathes || !y.covers(p); wait(1); let idle = y.frames(p) - n
        var after = false; y.close(p) { after = true }; let off = !p.isUp; wait(0.5); let away = !p.isVisible && after
        p.orderFrontRegardless(); y.open(p); wait(0.3); y.close(p); wait(0.1); p.orderFrontRegardless(); y.open(p); wait(1.9); let back = p.isUp && p.alphaValue > 0.01 // sent off and called back halfway
        y.close(p); wait(1.5)
        print(style.rawValue, name, "opened", ok, String(format: "in %.0f ms", cost * 1000), "· frames", n, "· panel shown", shown, "· nothing over it", clear, "· frames a second at rest", idle, "· off at once", off, "· then away", away, "· called back", back, "· nothing left", y.count == 0 && !p.isVisible)
        good = good && ok && n > 15 && shown && clear && (breathes ? idle < 70 : idle == 0) && off && away && back && y.count == 0 && !p.isVisible
    }
    exit(good ? 0 : 1)
}

// `Tactile --ringtest DIR`: the ring light's shapes and colours on one sheet.
if let i = CommandLine.arguments.firstIndex(of: "--ringtest"), i + 1 < CommandLine.arguments.count {
    StyleTest.rings(URL(fileURLWithPath: CommandLine.arguments[i + 1])); exit(0)
}

// `Tactile --ringlive`: the light in its real window, almost see-through, for a second and a half.
if CommandLine.arguments.contains("--ringlive"), let screen = NSScreen.main {
    _ = NSApplication.shared; NSApp.setActivationPolicy(.accessory)
    let w = RingLight.window(screen), v = RingView(frame: NSRect(origin: .zero, size: screen.frame.size)); w.contentView = v; w.alphaValue = 0.02; w.orderFrontRegardless()
    RunLoop.main.run(until: Date().addingTimeInterval(0.7)); let still = v.frames
    var c = RingConfig(); c.motion = .breathe; v.config = c; RunLoop.main.run(until: Date().addingTimeInterval(0.8))
    print("still light drew \(still) times · moving light \(v.frames - still) · clicks pass \(w.ignoresMouseEvents) · visible \(w.occlusionState.contains(.visible)) · camera in use \(RingLight.cameraBusy()) · extra brightness ×\(screen.maximumPotentialExtendedDynamicRangeColorComponentValue)")
    exit((1...4).contains(still) && v.frames - still > 10 ? 0 : 1)
}

// `Tactile --walllive`: a real wallpaper window for two seconds; it must draw, sit under the icons and let clicks through.
if CommandLine.arguments.contains("--walllive"), let screen = NSScreen.main {
    _ = NSApplication.shared; NSApp.setActivationPolicy(.accessory)
    let w = WallpaperController.window(screen), v = WallView(frame: w.contentLayoutRect); v.scene = .silk; w.contentView = v; w.orderFront(nil)
    RunLoop.main.run(until: Date().addingTimeInterval(2.2))
    let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
    let mine = list.first { ($0[kCGWindowNumber as String] as? Int) == w.windowNumber }
    print("frames \(v.frames) in 2 s · on screen \(mine != nil) · level \(mine?[kCGWindowLayer as String] ?? "-") · clicks pass \(w.ignoresMouseEvents) · visible \(w.occlusionState.contains(.visible)) · drawn at \(Int(v.drawableSize.width))×\(Int(v.drawableSize.height))")
    exit(v.frames > 20 && mine != nil ? 0 : 1)
}

// `Tactile --storagetest DIR`: check the scanner and the rules for moving files on made-up files in DIR.
if let i = CommandLine.arguments.firstIndex(of: "--storagetest"), i + 1 < CommandLine.arguments.count {
    exit(StorageTest.run(CommandLine.arguments[i + 1]))
}

// `Tactile --widgets DIR`: draw every Mac widget to a PNG.
if let i = CommandLine.arguments.firstIndex(of: "--widgets"), i + 1 < CommandLine.arguments.count {
    MainActor.assumeIsolated { Screenshotter.widgets(URL(fileURLWithPath: CommandLine.arguments[i + 1])) }
    exit(0)
}

// `Tactile --storagescan DIR`: time a scan of DIR and print sums only. It moves nothing.
if let i = CommandLine.arguments.firstIndex(of: "--storagescan"), i + 1 < CommandLine.arguments.count {
    var o = StorageScanner.Options(); o.home = URL(fileURLWithPath: CommandLine.arguments[i + 1]); o.apps = []; o.fullAccess = false
    let s = StorageScanner(o), t = Date()
    let r = s.run()
    print(String(format: "%d files in %.1f s, %.1f GB", s.files, Date().timeIntervalSince(t), (r?.groups.reduce(0) { $0 + $1.bytes } ?? 0) / 1e9))
    for k in PileKind.allCases { let p = r?.piles.filter { $0.kind == k } ?? []; print("\(k.label): \(p.count), \(Bytes.text(p.reduce(0) { $0 + $1.bytes }))") }
    exit(0)
}

// `Tactile --mac-shots DIR`: the 3D MacBook, drawn to PNGs.
if let i = CommandLine.arguments.firstIndex(of: "--mac-shots"), i + 1 < CommandLine.arguments.count {
    MacShots.run(URL(fileURLWithPath: CommandLine.arguments[i + 1]), Array(CommandLine.arguments[(i + 2)...]))
}
// `Tactile --linktest`: links from the Mac widgets act only with the right key.
if CommandLine.arguments.contains("--linktest") {
    let f = WidgetFeed.shared, k = f.build().key, t = FocusTimer.shared
    func go(_ s: String) -> Bool { f.open(URL(string: s)!); defer { t.cancel() }; return t.running }
    let r = [("no key", !go("tactile://do/timer/1")), ("wrong key", !go("tactile://do/timer/1?k=wrong")), ("empty key", !go("tactile://do/timer/1?k=")), ("right key", go("tactile://do/timer/1?k=\(k)")), ("too long", !go("tactile://do/timer/999?k=\(k)"))]
    r.forEach { print(($0.1 ? "ok    " : "FAIL  ") + $0.0) }
    exit(r.allSatisfy(\.1) ? 0 : 1)
}

// `Tactile --cursortest`: hide the cursor from the background for 1.5 s and report visibility.
if CommandLine.arguments.contains("--cursortest") {
    print("before: \(CursorHider.isVisible.map(String.init) ?? "?")")
    CursorHider.hide()
    RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.3))
    print("hidden: \(CursorHider.isVisible.map(String.init) ?? "?")")
    RunLoop.main.run(until: Date(timeIntervalSinceNow: 1.2))
    CursorHider.show()
    RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.3))
    print("after:  \(CursorHider.isVisible.map(String.init) ?? "?")")
    exit(0)
}

// `Tactile --extraslive OUT.txt`: the newer features on this Mac's real hardware. Counts and numbers only; no picture is kept.
if let i = CommandLine.arguments.firstIndex(of: "--extraslive"), i + 1 < CommandLine.arguments.count { ExtrasLive.run(URL(fileURLWithPath: CommandLine.arguments[i + 1])) }
if CommandLine.arguments.contains("--plainwindow") { ExtrasLive.plainWindow() }

// `Tactile --hudtest`: show the overlay with a simulated finger for a few seconds.
if CommandLine.arguments.contains("--hudtest") {
    let app = NSApplication.shared
    app.setActivationPolicy(.accessory)
    let model = HUDModel()
    let hud = HUDController(model: model)
    model.prepare(config: ConfigStore.shared.config, aspect: 1.625, values: [.left: 0.77, .right: 0.4])
    hud.show()
    model.touches = [CGPoint(x: 0.5, y: 0.62)]
    model.flash(symbol: "playpause.fill", text: "Play / Pause")
    DispatchQueue.main.asyncAfter(deadline: .now() + 3) { exit(0) }
    app.run()
}

#if DEBUG
// `Tactile --glasstest DIR`: the real panels over a colourful window, captured as the system draws them (our own windows only).
if let i = CommandLine.arguments.firstIndex(of: "--glasstest"), i + 1 < CommandLine.arguments.count {
    MainActor.assumeIsolated { GlassTest.run(URL(fileURLWithPath: CommandLine.arguments[i + 1])) }
}
#endif

// `Tactile --render out.png`: render the pad view offscreen (for checking the design).
if let i = CommandLine.arguments.firstIndex(of: "--render"), i + 1 < CommandLine.arguments.count {
    let model = HUDModel()
    model.prepare(config: ConfigStore.shared.config, aspect: 1.625, values: [.left: 0.77, .right: 0.4])
    model.touches = [CGPoint(x: 0.5, y: 0.62), CGPoint(x: 0.96, y: 0.45)]
    model.activeEdge = .right
    let view = PadView(model: model).frame(width: 528, height: 325).padding(16)
        .background(Color(white: 0.12)).environment(\.colorScheme, .dark)
    MainActor.assumeIsolated {
        let r = ImageRenderer(content: view)
        r.scale = 2
        if let img = r.nsImage, let tiff = img.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff) {
            try? rep.representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: CommandLine.arguments[i + 1]))
        }
    }
    exit(0)
}

// `Tactile --sensortest`: check every sensor Tactile reads.
if CommandLine.arguments.contains("--sensortest") {
    let acc = Accelerometer.shared
    let detector = SlapDetector(thresholds: SlapSensitivity.medium.thresholds)
    var events = 0
    var gyroMax = 0.0
    acc.subscribe("test") { x, y, z, _ in if detector.process(x, y, z) != nil { events += 1 } }
    SPUStream.gyroscope.subscribe("test") { x, y, z, _ in gyroMax = max(gyroMax, (x * x + y * y + z * z).squareRoot()) }
    LidAngleSensor.shared.start()
    RunLoop.main.run(until: Date(timeIntervalSinceNow: 2))
    let s = acc.lastSample
    print(String(format: "accelerometer: %d samples in 2s  last (%.3f, %.3f, %.3f) g  false slaps while idle: %d", acc.sampleCount, s.x, s.y, s.z, events))
    let g = SPUStream.gyroscope.lastSample
    print(String(format: "gyroscope: %d samples  last (%.2f, %.2f, %.2f) °/s  max %.2f", SPUStream.gyroscope.sampleCount, g.x, g.y, g.z, gyroMax))
    let (pitch, roll) = MotionHub.tilt(Vec3(x: s.x, y: s.y, z: s.z))
    print(String(format: "tilt: pitch %.1f° roll %.1f°", pitch, roll))
    print("lid angle: \(LidAngleSensor.shared.angle.map { "\(Int($0))°" } ?? "n/a")")
    print("ambient light: \(AmbientLightSensor.shared.read().map { String(format: "%.1f lux", $0) } ?? "n/a")")
    let th = ThermalSensors.shared.summary()
    print(String(format: "thermals: SoC %.1f°C (max %.1f) battery %.1f°C SSD %.1f°C board %.1f°C system %.1f W fans %@",
                 th.soc, th.socMax, th.battery, th.ssd, th.board, th.systemWatts, th.fans.map { "\(Int($0.actual))/\(Int($0.max))" }.joined(separator: ", ")))
    let pm = PortMonitor.shared
    pm.refresh()
    for p in pm.ports { print("port \(p.id): \(p.connected ? "CONNECTED " + p.title : "empty") \(p.transports)") }
    for c in CableInspector.read() { print("cable \(c.id): \(c.verdict)") }
    let b = pm.battery
    print(String(format: "battery %d%% %@ %.2fV %.2fA health %.0f%% cycles %d adapter %dW", b.percent, b.external ? "external" : "battery", b.voltage, b.amperage, b.health, b.cycles, b.adapterWatts))
    let n1 = NetworkLab.interfaceBytes()
    RunLoop.main.run(until: Date(timeIntervalSinceNow: 1))
    let n2 = NetworkLab.interfaceBytes()
    print("network: ↓ \(NetworkLab.rate(Double(n2.down &- n1.down)))  ↑ \(NetworkLab.rate(Double(n2.up &- n1.up)))  total ↓\(n2.down / 1_000_000) MB")
    let screens = NSScreen.screens.map { "\($0.localizedName) notch=\($0.safeAreaInsets.top > 0) top=\($0.safeAreaInsets.top)" }
    print("screens: \(screens)")
    acc.shutdown()
    SPUStream.gyroscope.shutdown()
    exit(0)
}

// `Tactile --render-all DIR`: render the notch, hinge and ports views offscreen with demo data.
if let i = CommandLine.arguments.firstIndex(of: "--render-all"), i + 1 < CommandLine.arguments.count {
    let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1])
    NowPlaying.shared.loadDemo()
    PortMonitor.shared.loadDemo()
    MainActor.assumeIsolated {
        @MainActor func save<V: View>(_ v: V, _ name: String, _ size: CGSize) {
            let r = ImageRenderer(content: v.frame(width: size.width, height: size.height).background(Color(white: 0.55)))
            r.scale = 2
            if let img = r.nsImage, let tiff = img.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff) {
                try? rep.representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent(name))
            }
        }
        let c = NotchController.shared
        let m = c.model
        m.notchSize = CGSize(width: 190, height: 38)
        save(NotchRootView(model: m, controller: c), "notch-music.png", CGSize(width: 820, height: 120))
        m.activity = .hud(.volume, 0.62, false)
        save(NotchRootView(model: m, controller: c), "notch-hud.png", CGSize(width: 820, height: 120))
        m.activity = .port("bolt.fill", "140 W charger", "28.0 V · 5.00 A", true)
        save(NotchRootView(model: m, controller: c), "notch-port.png", CGSize(width: 820, height: 120))
        m.activity = .slap(2, 0.7)
        save(NotchRootView(model: m, controller: c), "notch-slap.png", CGSize(width: 820, height: 120))
        m.activity = nil
        m.state = .open
        save(NotchRootView(model: m, controller: c), "notch-open.png", CGSize(width: 820, height: 260))
        m.tab = "tools"
        save(NotchRootView(model: m, controller: c), "notch-tools.png", CGSize(width: 820, height: 260))
        save(PortsView(monitor: PortMonitor.shared), "ports.png", CGSize(width: 1200, height: 720))
        HingeController.shared.model.angle = 104
        save(HingeDiagram(angle: 104).padding(20).background(Color.black), "hinge.png", CGSize(width: 300, height: 160))
        m.state = .closed
        m.activity = .device("airpodspro", "AirPods Pro", [DeviceBattery(label: "Left", percent: 56), DeviceBattery(label: "Right", percent: 63), DeviceBattery(label: "Case", percent: 45)], true)
        save(NotchRootView(model: m, controller: c), "notch-airpods.png", CGSize(width: 820, height: 120))
        m.activity = nil
        save(SpiritLevel(pitch: 3, roll: -2).frame(width: 160, height: 160).padding(10).background(Color.black), "level.png", CGSize(width: 180, height: 180))
        save(ForcePage(store: ConfigStore.shared).frame(width: 900, height: 700), "force.png", CGSize(width: 900, height: 700))
        print("rendering overview")
        save(DashboardGrid(store: .shared, width: 1032, go: { _ in }).padding(24).frame(width: 1080, height: 1560).background(Color(white: 0.93)), "overview.png", CGSize(width: 1080, height: 1560))
    }
    exit(0)
}

if CommandLine.arguments.contains("--awaketest") {
    print("helper installed:", AwakeHelper.isInstalled())
    print("SleepDisabled:", AwakeHelper.sleepDisabled())
    print("lid closed (AppleClamshellState):", ClamshellSwitch.lidClosed)
    print("external displays:", AwakeController.externalDisplayCount(), "built-in online:", AwakeController.builtInOnline)
    print("clamshell switch on:", ClamshellSwitch.set(true), "off:", ClamshellSwitch.set(false))
    var id: IOPMAssertionID = 0
    let r = IOPMAssertionCreateWithName(kIOPMAssertionTypePreventUserIdleSystemSleep as CFString, IOPMAssertionLevel(kIOPMAssertionLevelOn), "Tactile: awaketest" as CFString, &id)
    var dict: Unmanaged<CFDictionary>?
    IOPMCopyAssertionsByProcess(&dict)
    let mine = (dict?.takeRetainedValue() as? [NSNumber: [[String: Any]]])?[NSNumber(value: getpid())] ?? []
    print("assertion created:", r == kIOReturnSuccess, "visible to powerd:", mine.contains { ($0["AssertName"] as? String) == "Tactile: awaketest" })
    IOPMAssertionRelease(id)
    exit(0)
}

if CommandLine.arguments.contains("--mousetest") {
    for d in PointerTuner.shared.devices() { print("device:", d.name, d.transport, d.builtIn ? "built-in" : "", d.acceleration.map { String(format: "accel %.4f", $0) } ?? "") }
    func wheel(_ lines: Int32, continuous: Bool = false, flags: CGEventFlags = []) -> CGEvent {
        let e = CGEvent(scrollWheelEvent2Source: nil, units: continuous ? .pixel : .line, wheelCount: 2, wheel1: lines, wheel2: 0, wheel3: 0)!
        e.setIntegerValueField(.scrollWheelEventIsContinuous, value: continuous ? 1 : 0)
        e.flags = flags
        return e
    }
    func show(_ label: String, _ e: CGEvent?) {
        guard let e else { print(label, "→ swallowed"); return }
        print(label, "→ line", e.getIntegerValueField(.scrollWheelEventDeltaAxis1), e.getIntegerValueField(.scrollWheelEventDeltaAxis2),
              "fixed", e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis1), e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis2),
              "point", e.getIntegerValueField(.scrollWheelEventPointDeltaAxis1), e.getIntegerValueField(.scrollWheelEventPointDeltaAxis2),
              "shift:", e.flags.contains(.maskShift))
    }
    let m = MouseController.shared
    var keep: [CGEvent] = []
    func run(_ e: CGEvent, _ c: MouseConfig) -> CGEvent? { keep.append(e); return m.scroll(e, c) == nil ? nil : e }
    var c = MouseConfig()
    show("system, wheel up 1        ", run(wheel(1), c))
    c.wheelReverseVertical = true
    show("reverse wheel, up 1       ", run(wheel(1), c))
    show("reverse wheel, trackpad 30", run(wheel(30, continuous: true), c))
    c.wheelReverseVertical = false; c.wheelMode = .lines; c.wheelLines = 3
    show("3 lines, wheel down 1     ", run(wheel(-1), c))
    c.wheelMode = .pixels; c.wheelPixels = 48
    show("48 px, wheel up 1         ", run(wheel(1), c))
    c.wheelMode = .system; c.modShift = .sideways
    show("shift sideways, up 1      ", run(wheel(1, flags: .maskShift), c))
    c.modOption = .block
    show("option blocks             ", run(wheel(1, flags: .maskAlternate), c))
    c.trackpadReverseVertical = true
    show("reverse trackpad 30       ", run(wheel(30, continuous: true), c))
    exit(0)
}

if let i = CommandLine.arguments.firstIndex(of: "--windowtest"), i + 1 < CommandLine.arguments.count {
    let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1])
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    let app = NSApplication.shared
    app.setActivationPolicy(.accessory)
    print("accessibility trusted:", AXIsProcessTrusted())
    let win = NSWindow(contentRect: NSRect(x: 200, y: 200, width: 500, height: 350), styleMask: [.titled, .resizable, .closable], backing: .buffered, defer: false)
    win.title = "Tactile window test"
    func save(_ w: NSWindow, _ name: String) {
        guard let v = w.contentView, let rep = v.bitmapImageRepForCachingDisplay(in: v.bounds) else { return }
        v.cacheDisplay(in: v.bounds, to: rep)
        try? rep.representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent(name))
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
        app.activate(ignoringOtherApps: true)
        win.makeKeyAndOrderFront(nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            let wm = WindowManager.shared
            guard let ax = AXWindow.focused(), let start = AXWindow.frame(ax), let screen = AXWindow.screen(for: start) else { print("no focused window"); exit(1) }
            let vf = AXWindow.toAX(screen.visibleFrame)
            print("screen visible (AX):", vf, "window:", start)
            var pass = 0, total = 0
            func check(_ a: WinAction, _ expect: CGRect) {
                wm.perform(a)
                let got = AXWindow.frame(ax) ?? .zero
                let want = wm.rect(expect, in: vf)
                let ok = abs(got.minX - want.minX) < 3 && abs(got.minY - want.minY) < 3 && abs(got.width - want.width) < 3 && abs(got.height - want.height) < 3
                total += 1; if ok { pass += 1 }
                print(ok ? "ok  " : "FAIL", a.label, "→", got, ok ? "" : "want \(want)")
            }
            let flowed = ConfigStore.shared.config.windows.flow; ConfigStore.shared.config.windows.flow = false; defer { ConfigStore.shared.config.windows.flow = flowed }
            check(.leftHalf, CGRect(x: 0, y: 0, width: 0.5, height: 1))
            check(.leftHalf, CGRect(x: 0, y: 0, width: 2.0 / 3, height: 1))      // cycles
            check(.leftHalf, CGRect(x: 0, y: 0, width: 1.0 / 3, height: 1))
            check(.rightHalf, CGRect(x: 0.5, y: 0, width: 0.5, height: 1))
            check(.topHalf, CGRect(x: 0, y: 0, width: 1, height: 0.5))
            check(.bottomRight, CGRect(x: 0.5, y: 0.5, width: 0.5, height: 0.5))
            check(.centerThird, CGRect(x: 1.0 / 3, y: 0, width: 1.0 / 3, height: 1))
            check(.lastTwoThirds, CGRect(x: 1.0 / 3, y: 0, width: 2.0 / 3, height: 1))
            check(.maximize, CGRect(x: 0, y: 0, width: 1, height: 1))
            wm.perform(.restore)
            let back = AXWindow.frame(ax) ?? .zero
            total += 1; if back.isEmpty == false && abs(back.width - start.width) < 3 && abs(back.minX - start.minX) < 3 { pass += 1; print("ok   Restore →", back) } else { print("FAIL Restore →", back, "want", start) }
            var cfg = ConfigStore.shared.config; cfg.windows.gap = 10
            ConfigStore.shared.config = cfg
            check(.leftHalf, CGRect(x: 0, y: 0, width: 0.5, height: 1))
            let g = AXWindow.frame(ax) ?? .zero
            print("gap 10 → left inset", g.minX - vf.minX, "top inset", g.minY - vf.minY, "right edge to middle", vf.midX - g.maxX)
            cfg.windows.gap = 0; ConfigStore.shared.config = cfg
            wm.perform(.restore)
            // Layout bar hit-testing
            let bar = SnapLayoutsBar.shared
            bar.showForDrag(on: screen)
            let f = bar.frame
            var hits = 0, tries = 0
            for (li, layout) in SnapLayout.all.enumerated() {
                let tileX = f.minX + SnapLayoutsBar.padding + CGFloat(li) * (SnapLayoutsBar.tile.width + SnapLayoutsBar.spacing)
                for (zi, z) in layout.zones(portrait: false).enumerated() {
                    let p = NSPoint(x: tileX + z.midX * SnapLayoutsBar.tile.width, y: f.maxY - SnapLayoutsBar.padding - z.midY * SnapLayoutsBar.tile.height)
                    tries += 1
                    if let h = bar.hit(p), h.layout.id == layout.id, h.zone == zi { hits += 1 }
                }
            }
            print("layout bar hit-test: \(hits)/\(tries) zones")
            _ = bar.hit(NSPoint(x: f.minX + SnapLayoutsBar.padding + 4 * (SnapLayoutsBar.tile.width + SnapLayoutsBar.spacing) + 70, y: f.maxY - SnapLayoutsBar.padding - 15))
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                if let p = bar.window { save(p, "snapbar.png") }
                bar.hide()
                print("windows passed \(pass)/\(total)")
                let cands = AXWindow.candidates(excluding: nil)
                print("snap assist candidates:", cands.count, cands.prefix(4).map { $0.app })
                exit(pass == total ? 0 : 1)
            }
        }
    }
    app.run()
}

if let i = CommandLine.arguments.firstIndex(of: "--utilitytest"), i + 1 < CommandLine.arguments.count {
    let dir = URL(fileURLWithPath: CommandLine.arguments[i + 1])
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    // Clipboard capture on a private pasteboard (the real clipboard is untouched).
    let h = ClipboardHistory.shared
    let pb = NSPasteboard(name: NSPasteboard.Name("TactileSelfTest"))
    h.pasteboard = pb
    h.poll()
    let before = h.items.count
    func step(_ label: String, _ write: () -> Void) {
        pb.clearContents(); write(); h.poll()
        let top = h.items.first
        print("clipboard \(label): kind=\(top?.kind.rawValue ?? "nil") title=\(top?.title ?? "")")
    }
    step("text") { pb.setString("Tactile self-test text", forType: .string) }
    step("image") {
        let img = NSImage(size: NSSize(width: 40, height: 30), flipped: false) { r in NSColor.systemPink.setFill(); r.fill(); return true }
        pb.writeObjects([img])
    }
    step("files") { pb.writeObjects([URL(fileURLWithPath: "/Applications/Safari.app") as NSURL, URL(fileURLWithPath: "/etc/hosts") as NSURL]) }
    step("same text again") { pb.setString("Tactile self-test text", forType: .string) }
    step("password (concealed)") {
        pb.declareTypes([.string, NSPasteboard.PasteboardType("org.nspasteboard.ConcealedType")], owner: nil)
        pb.setString("hunter2", forType: .string)
    }
    print("clipboard added:", h.items.count - before, "(expected 3: text deduped, password skipped)")
    for item in h.items.prefix(h.items.count - before) { h.delete(item) }
    // Menu bar stats
    let s = StatsSampler.shared
    s.retain(); usleep(1_100_000); s.sampleNow(); s.release()
    print(String(format: "stats: cpu %.0f%% cores %d gpu %.0f%% mem %@ / %@ swap %@ soc %.0f°C", s.cpu * 100, s.cores.count, s.gpu * 100,
                 StatsSampler.bytes(s.memUsed), StatsSampler.bytes(s.memTotal), StatsSampler.bytes(s.swapUsed), s.thermal.soc))
    s.retainProcesses(); usleep(600_000); s.retainProcesses(); s.releaseProcesses(); s.releaseProcesses()
    print("top cpu:", s.topCPU.prefix(3).map { "\($0.name) \(String(format: "%.1f%%", $0.cpu * 100))" }.joined(separator: ", "))
    print("top mem:", s.topMemory.prefix(3).map { "\($0.name) \(StatsSampler.bytes($0.memory))" }.joined(separator: ", "))
    for (name, img) in [("cpu", StatFace.image([StatFace(label: "CPU", value: "12%", symbol: "cpu", share: 0.5, history: s.cpuHistory, twoLines: false)], MenuBarConfig())),
                        ("net", StatFace.image([StatFace(label: "↑ 12K", value: "↓ 1.2M", symbol: "cpu", share: 0.5, history: nil, twoLines: true)], MenuBarConfig()))] {
        let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(img.size.width * 4), pixelsHigh: 88, bitsPerSample: 8, samplesPerPixel: 4,
                                   hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
        NSColor.white.setFill(); NSRect(x: 0, y: 0, width: rep.pixelsWide, height: 88).fill()
        img.draw(in: NSRect(x: 0, y: 0, width: rep.pixelsWide, height: 88))
        NSGraphicsContext.restoreGraphicsState()
        try? rep.representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent("menubar-\(name).png"))
    }
    print("tweaks on:", TweakStore.shared.enabled.sorted())
    exit(0)
}

// `Tactile --featuretest`: sums, search, the charge rules and the equaliser. It changes no setting and plays nothing.
if CommandLine.arguments.contains("--flowtest") { FeatureTest.flowTest() }
if CommandLine.arguments.contains("--featuretest") { exit(FeatureTest.run()) }
if CommandLine.arguments.contains("--shot-test") { exit(ShotCopy.test()) }

// `Tactile --switchertest PID`: finds, minimises and brings forward the windows of a test app. Names of other windows are not printed.
if let i = CommandLine.arguments.firstIndex(of: "--switchertest"), CommandLine.arguments.count > i + 1, let pid = pid_t(CommandLine.arguments[i + 1]) {
    exit(FeatureTest.switchLive(pid))
}

// `Tactile --chargetest`: sets macOS's charge limit to 80% for a moment, then puts back what was there.
if CommandLine.arguments.contains("--chargetest") {
    let mac = MacChargeLimit()
    guard let before = mac.read(), mac.steps.contains(80) else { print("no charge limit on this Mac"); exit(1) }
    print("steps", mac.steps, "before", before)
    let e = mac.set(80); usleep(700_000)
    let during = mac.read()
    print("set 80:", e ?? "accepted", "now", during as Any)
    let r = mac.set(before.effective); usleep(700_000)
    let after = mac.read()
    print("put back:", r ?? "accepted", "now", after as Any)
    exit(during?.effective == 80 && after?.effective == before.effective ? 0 : 1)
}

if CommandLine.arguments.contains("--selftest") { exit(SelfTest.run()) }

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
