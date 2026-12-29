import AppKit
import Combine
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private let store = ConfigStore.shared
    private let hudModel = HUDModel()
    private lazy var hud = HUDController(model: hudModel)
    private lazy var engine = PadEngine(hud: hudModel)
    private let tap = InputTap()
    private var statusItem: NSStatusItem!
    private var permissionTimer: Timer?
    private var cancellables = Set<AnyCancellable>()

    private var triggerHeld = false
    private var pending: DispatchWorkItem?
    private var savedCursor: CGPoint?

    func applicationDidFinishLaunching(_ notification: Notification) {
        _ = hud
        setupStatusItem()

        let mt = MultitouchMonitor.shared
        let devices = mt.start()
        NSLog("Tactile: multitouch devices = \(devices), aspect = \(mt.aspect)")
        mt.builtInOnly = !store.config.externalTrackpads
        mt.onFrame = { [weak self] touches in self?.engine.process(touches) }

        tap.onFlags = { [weak self] flags in
            self?.handleFlags(flags)
            SensorKey.shared.flags(flags)
        }
        tap.onKeyDown = { [weak self] code in
            if ForceLab.shared.capturing, code == 53 { DispatchQueue.main.async { ForceLab.shared.stopCapture() }; return true }
            self?.handleKeyDown()
            SensorKey.shared.keyDown()
            return false
        }
        tap.suppressPointer = { [weak self] in (self?.engine.active ?? false) || ForceLab.shared.capturing }
        tap.suppressMoves = { [weak self] in ((self?.engine.active ?? false) && ConfigStore.shared.config.freezeCursor) || ForceLab.shared.capturing }

        store.$config.sink { [weak self] c in
            MultitouchMonitor.shared.builtInOnly = !c.externalTrackpads
            if !c.enabled { self?.cancelAndDeactivate() }
            DispatchQueue.main.async { self?.updateStatusIcon() }
        }.store(in: &cancellables)

        startTapOrWaitForPermission()
        startHardwareFeatures()
        Screenshotter.runIfRequested()

        let ws = NSWorkspace.shared.notificationCenter
        ws.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                MultitouchMonitor.shared.resetFrames()
                MultitouchMonitor.shared.start()
                Accelerometer.shared.restart()
                SPUStream.gyroscope.restart()
            }
        }
        ws.addObserver(forName: NSWorkspace.sessionDidResignActiveNotification, object: nil, queue: .main) { [weak self] _ in
            self?.cancelAndDeactivate()
        }

        if CommandLine.arguments.contains("--screenshots") {
            // screenshot runs open their own windows
        } else if Onboarding.needed || CommandLine.arguments.contains("--tour") {
            Onboarding.shared.show()
        } else if !AXIsProcessTrusted() {
            openSettings()
        }
    }

    /// Clicks on the Mac widgets.
    func application(_ application: NSApplication, open urls: [URL]) { urls.forEach(WidgetFeed.shared.open) }

    func applicationWillTerminate(_ notification: Notification) {
        cancelAndDeactivate()
        MultitouchMonitor.shared.stop()
        ForceLab.shared.stopCapture()
        SoundEngine.shared.siren(false)
        Accelerometer.shared.shutdown()
        SPUStream.gyroscope.shutdown()
        PowerLab.shared.save()
        AwakeController.shared.shutdown()
        MouseController.shared.shutdown()
        ClipboardHistory.shared.saveNow()
        MixerController.shared.shutdown()
        ChargeController.shared.shutdown()
        FanController.shared.shutdown()
        WallpaperController.shared.shutdown()
        RingLight.shared.shutdown()
        HapticPlayer.shared.stop()
        Extras.shutdown()
    }

    // MARK: Hardware features

    private func startHardwareFeatures() {
        LookController.shared.start()
        PortMonitor.shared.start()
        NowPlaying.shared.start()
        HUDFeed.shared.start()
        HingeController.shared.start()
        NotchController.shared.start()
        if store.config.slap.enabled { SlapController.shared.start() }
        store.$config.map(\.slap).removeDuplicates().dropFirst().receive(on: RunLoop.main).sink { c in
            SlapController.shared.apply(c)
        }.store(in: &cancellables)
        // Sensor lab: each of these only runs its sensors while a feature or a live view needs them.
        MotionHub.shared.start()
        KnockController.shared.start()
        SensorKey.shared.start()
        TheftAlarm.shared.start()
        LightController.shared.start()
        KeyboardFX.shared.start()
        MicMonitor.shared.start()
        AudioSpectrum.shared.start()
        VisionLab.shared.start()
        PowerLab.shared.start()
        BluetoothMonitor.shared.start()
        NetworkLab.shared.start()
        DiskMonitor.shared.start()
        AwakeController.shared.start()
        MouseController.shared.start()
        ClipboardHistory.shared.start()
        MenuBarController.shared.start()
        GestureHaptics.shared.start()
        WindowManager.shared.start()
        StorageLab.shared.start()
        ChargeController.shared.start()
        LowBattery.shared.start()
        MixerController.shared.start()
        LauncherController.shared.start()
        SwitcherController.shared.start()
        FanController.shared.start()
        DeskBook.shared.start()
        WallpaperController.shared.start()
        ScreenSaver.shared.start()
        ShotCopy.shared.start()
        RingLight.shared.start()
        AgentWatch.shared.start()
        Alive.shared.prepare() // ready before the first panel
        Updates.shared.start()
        WidgetsController.shared.start()
        WidgetFeed.shared.start()
        Extras.start()
        AwakeController.shared.$engaged.combineLatest(AwakeController.shared.$session.map { $0 != nil })
            .removeDuplicates { $0 == $1 }.receive(on: RunLoop.main)
            .sink { [weak self] _ in self?.updateStatusIcon() }.store(in: &cancellables)
    }

    // MARK: Permissions

    private func startTapOrWaitForPermission() {
        if AXIsProcessTrusted(), tap.start() {
            permissionTimer?.invalidate()
            permissionTimer = nil
            updateStatusIcon()
            return
        }
        Permissions.promptAccessibility()
        permissionTimer?.invalidate()
        permissionTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] t in
            guard let self else { t.invalidate(); return }
            if AXIsProcessTrusted(), self.tap.start() {
                t.invalidate()
                self.permissionTimer = nil
                self.updateStatusIcon()
            }
        }
    }

    // MARK: Trigger handling

    private func handleFlags(_ flags: CGEventFlags) {
        let c = store.config
        guard c.enabled else { return }
        let down = c.trigger.matches(flags)
        if down, !triggerHeld {
            triggerHeld = true
            pending?.cancel()
            let w = DispatchWorkItem { [weak self] in
                guard let self, self.triggerHeld else { return }
                self.pending = nil
                self.activate()
            }
            pending = w
            DispatchQueue.main.asyncAfter(deadline: .now() + max(c.holdDelay, 0), execute: w)
        } else if !down, triggerHeld {
            triggerHeld = false
            cancelAndDeactivate()
        }
    }

    private func handleKeyDown() {
        // Typing while holding means the key is being used as a modifier: don't take over.
        pending?.cancel()
        pending = nil
    }

    private func activate() {
        guard !engine.active else { return }
        if store.config.freezeCursor {
            savedCursor = CGEvent(source: nil)?.location
            CGAssociateMouseAndMouseCursorPosition(0)
        }
        if store.config.hideCursor { CursorHider.hide() }
        MultitouchMonitor.shared.resetFrames()
        MultitouchMonitor.shared.listening = true
        SlapController.shared.suppressed = true
        NotchController.shared.model.suppressHUD = true
        engine.activate()
        updateStatusIcon()
    }

    private func cancelAndDeactivate() {
        pending?.cancel()
        pending = nil
        guard engine.active else { return }
        MultitouchMonitor.shared.listening = false
        engine.deactivate()
        CursorHider.show()
        SlapController.shared.suppressed = false
        NotchController.shared.model.suppressHUD = false
        CGAssociateMouseAndMouseCursorPosition(1)
        if let p = savedCursor {
            CGWarpMouseCursorPosition(p)
            CGAssociateMouseAndMouseCursorPosition(1)
            savedCursor = nil
        }
        updateStatusIcon()
    }

    // MARK: Status item

    private func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        let menu = NSMenu()
        menu.delegate = self
        statusItem.menu = menu
        updateStatusIcon()
    }

    private func updateStatusIcon() {
        guard let button = statusItem?.button else { return }
        let name: String
        if !AXIsProcessTrusted() { name = "exclamationmark.triangle" }
        else if !store.config.enabled { name = "rectangle.slash" }
        else if AwakeController.shared.engaged { name = "laptopcomputer.and.arrow.down" }
        else if AwakeController.shared.session != nil { name = "cup.and.saucer.fill" }
        else { button.image = Self.mark(wave: engine.active); return }
        let img = NSImage(systemSymbolName: name, accessibilityDescription: "Tactile")
        img?.isTemplate = true
        button.image = img
    }

    /// Tactile's mark in one colour; the wave shows while the control pad is in use.
    private static func mark(wave: Bool) -> NSImage {
        let img = NSImage(size: NSSize(width: 18, height: 18), flipped: true) { _ in
            guard let c = NSGraphicsContext.current?.cgContext else { return false }
            // the mark spans 80...472 by 116...420 of a 512 square
            c.scaleBy(x: 18 / 400, y: 18 / 400)
            c.translateBy(x: -76, y: -68)
            let dot = CGPoint(x: 362, y: 172)
            c.beginTransparencyLayer(auxiliaryInfo: nil)
            c.setFillColor(.black)
            c.addPath(CGPath(roundedRect: CGRect(x: 80, y: 116, width: 316, height: 116), cornerWidth: 36, cornerHeight: 36, transform: nil))
            c.addPath(CGPath(roundedRect: CGRect(x: 194, y: 180, width: 124, height: 240), cornerWidth: 36, cornerHeight: 36, transform: nil))
            c.fillPath(using: .winding)
            c.setBlendMode(.clear)
            c.fillEllipse(in: CGRect(x: dot.x - 80, y: dot.y - 80, width: 160, height: 160))
            c.endTransparencyLayer()
            c.setFillColor(.black)
            c.fillEllipse(in: CGRect(x: dot.x - 50, y: dot.y - 50, width: 100, height: 100))
            if wave {
                c.setStrokeColor(.black); c.setLineWidth(28); c.setLineCap(.round)
                c.addArc(center: dot, radius: 98, startAngle: -0.96, endAngle: 0.96, clockwise: false)
                c.strokePath()
            }
            return true
        }
        img.isTemplate = true
        img.accessibilityDescription = "Tactile"
        return img
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        let c = store.config
        let header = NSMenuItem(title: "Tactile — hold \(c.trigger.label) for the control pad", action: nil, keyEquivalent: "")
        header.isEnabled = false
        menu.addItem(header)
        menu.addItem(.separator())

        let enabled = NSMenuItem(title: "Trackpad Control Pad", action: #selector(toggleEnabled), keyEquivalent: "")
        enabled.state = c.enabled ? .on : .off
        enabled.target = self
        menu.addItem(enabled)

        if !AXIsProcessTrusted() {
            let perm = NSMenuItem(title: "Grant Accessibility Access…", action: #selector(grantAccess), keyEquivalent: "")
            perm.target = self
            menu.addItem(perm)
        }

        let preview = NSMenuItem(title: "Show Control Pad Preview", action: #selector(showPreview), keyEquivalent: "")
        preview.target = self
        menu.addItem(preview)

        menu.addItem(.separator())
        let notch = NSMenuItem(title: "Notch", action: #selector(toggleNotch), keyEquivalent: "")
        notch.state = c.notch.enabled ? .on : .off
        notch.target = self
        menu.addItem(notch)
        let slap = NSMenuItem(title: "Slap Detection", action: #selector(toggleSlap), keyEquivalent: "")
        slap.state = c.slap.enabled ? .on : .off
        slap.target = self
        menu.addItem(slap)
        let testSlap = NSMenuItem(title: "Test Slap", action: #selector(testSlap), keyEquivalent: "")
        testSlap.target = self
        menu.addItem(testSlap)
        menu.addItem(.separator())
        let aw = AwakeController.shared
        let lid = NSMenuItem(title: "Closed-Lid Mode", action: #selector(toggleClosedLid), keyEquivalent: "")
        lid.state = c.awake.closedLid ? .on : .off
        lid.target = self
        menu.addItem(lid)
        let keep = NSMenuItem(title: "Keep Awake", action: nil, keyEquivalent: "")
        let sub = NSMenu()
        for (title, minutes) in [("Off", -1), ("30 Minutes", 30), ("1 Hour", 60), ("2 Hours", 120), ("4 Hours", 240), ("Until I Stop It", 0)] {
            let item = NSMenuItem(title: title, action: #selector(keepAwake(_:)), keyEquivalent: "")
            item.tag = minutes
            item.target = self
            if minutes == -1 { item.state = aw.session == nil ? .on : .off }
            else if minutes == 0 { item.state = aw.session != nil && aw.session?.until == nil ? .on : .off }
            sub.addItem(item)
        }
        keep.submenu = sub
        if let r = aw.remaining { keep.title = "Keep Awake (\(AwakePage.format(r)) left)" }
        else if aw.session != nil { keep.title = "Keep Awake (on)" }
        menu.addItem(keep)
        if aw.engaged || aw.keepingAwake {
            let sleep = NSMenuItem(title: "Sleep Now", action: #selector(sleepNow), keyEquivalent: "")
            sleep.target = self
            menu.addItem(sleep)
        }
        if ChargeController.shared.supported, c.charge.enabled {
            let full = NSMenuItem(title: "Charge to 100% Once", action: #selector(toggleChargeFull), keyEquivalent: "")
            full.state = ChargeController.shared.brain.run == nil ? .off : .on
            if case .down(let to) = ChargeController.shared.brain.run { full.title = "Stop Running Down to \(to)%" }
            full.target = self
            menu.addItem(full)
        }
        if c.launcher.enabled {
            let launch = NSMenuItem(title: "Launcher" + ([.auto, .none].contains(c.launcher.hotKey) ? "" : " (\(c.launcher.hotKey.label))"), action: #selector(openLauncher), keyEquivalent: "")
            launch.target = self
            menu.addItem(launch)
        }
        if c.clipboard.enabled {
            let clip = NSMenuItem(title: "Clipboard", action: nil, keyEquivalent: "")
            let clipMenu = NSMenu()
            let open = NSMenuItem(title: "Open Clipboard History (\(c.clipboard.hotKey.label))", action: #selector(openClipboard), keyEquivalent: "")
            open.target = self
            clipMenu.addItem(open)
            clipMenu.addItem(.separator())
            for item in ClipboardHistory.shared.sorted().prefix(10) {
                let t = item.title
                let mi = NSMenuItem(title: t.count > 50 ? String(t.prefix(50)) + "…" : t, action: #selector(copyClip(_:)), keyEquivalent: "")
                mi.representedObject = item.id.uuidString
                mi.image = NSImage(systemSymbolName: item.pinned ? "pin.fill" : item.symbol, accessibilityDescription: nil)
                mi.target = self
                clipMenu.addItem(mi)
            }
            clip.submenu = clipMenu
            menu.addItem(clip)
        }
        menu.addItem(.separator())
        let tour = NSMenuItem(title: "Welcome Tour…", action: #selector(showTour), keyEquivalent: "")
        tour.target = self
        menu.addItem(tour)
        let ports = NSMenuItem(title: "Ports Visualizer…", action: #selector(showPorts), keyEquivalent: "p")
        ports.target = self
        menu.addItem(ports)
        let alarm = TheftAlarm.shared
        let alarmItem = NSMenuItem(title: alarm.state == .disarmed ? "Arm Theft Alarm" : "Disarm Theft Alarm…", action: #selector(toggleAlarm), keyEquivalent: "")
        alarmItem.target = self
        menu.addItem(alarmItem)
        let metro = NSMenuItem(title: Metronome.shared.running ? "Stop Metronome" : "Start Metronome", action: #selector(toggleMetronome), keyEquivalent: "")
        metro.target = self
        menu.addItem(metro)
        let time = NSMenuItem(title: "Feel the Time (haptic)", action: #selector(feelTime), keyEquivalent: "")
        time.target = self
        menu.addItem(time)
        if let a = LidAngleSensor.shared.angle {
            let lid = NSMenuItem(title: "Lid angle: \(Int(a))°", action: nil, keyEquivalent: "")
            lid.isEnabled = false
            menu.addItem(lid)
        }
        menu.addItem(.separator())

        let settings = NSMenuItem(title: "Open Tactile…", action: #selector(openSettings), keyEquivalent: ",")
        settings.target = self
        menu.addItem(settings)

        let reload = NSMenuItem(title: "Reload Config File", action: #selector(reloadConfig), keyEquivalent: "")
        reload.target = self
        menu.addItem(reload)

        menu.addItem(.separator())
        let quit = NSMenuItem(title: "Quit Tactile", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        menu.addItem(quit)
    }

    @objc private func toggleEnabled() { store.config.enabled.toggle() }
    @objc private func toggleNotch() { store.config.notch.enabled.toggle() }
    @objc private func toggleSlap() { store.config.slap.enabled.toggle() }
    @objc private func testSlap() { SlapController.shared.test() }
    @objc private func showPorts() { PortsWindow.shared.show() }
    @objc private func toggleAlarm() { TheftAlarm.shared.state == .disarmed ? TheftAlarm.shared.arm() : TheftAlarm.shared.disarmWithAuth() }
    @objc private func toggleMetronome() { Metronome.shared.toggle() }
    @objc private func toggleClosedLid() { store.config.awake.closedLid.toggle() }
    @objc private func keepAwake(_ item: NSMenuItem) {
        if item.tag < 0 { AwakeController.shared.stopSession() } else { AwakeController.shared.startSession(minutes: item.tag == 0 ? nil : item.tag) }
    }
    @objc private func sleepNow() { AwakeController.shared.sleepNow() }
    @objc private func toggleChargeFull() { let c = ChargeController.shared; c.brain.run == nil ? c.chargeFull() : c.cancelRun() }
    @objc private func openLauncher() { DispatchQueue.main.async { LauncherController.shared.show() } }
    @objc private func openClipboard() { DispatchQueue.main.async { ClipboardPanel.shared.show() } }
    @objc private func copyClip(_ item: NSMenuItem) {
        guard let id = item.representedObject as? String, let clip = ClipboardHistory.shared.items.first(where: { $0.id.uuidString == id }) else { return }
        ClipboardHistory.shared.copy(clip)
    }
    @objc private func feelTime() { HapticMorse.shared.tellTime() }
    @objc private func grantAccess() { Permissions.openAccessibilitySettings(); startTapOrWaitForPermission() }
    @objc private func reloadConfig() { store.reload() }

    @objc private func showPreview() {
        guard !engine.active else { return }
        hudModel.prepare(config: store.config, aspect: MultitouchMonitor.shared.aspect,
                         values: [.left: DisplayBrightness.get() ?? 0.5, .right: SystemVolume.get() ?? 0.5])
        hud.show()
        hud.hide(after: 2.5)
    }

    @objc private func showTour() { Onboarding.shared.show() }

    @objc func openSettings() {
        MainWindow.shared.show()
    }

}
