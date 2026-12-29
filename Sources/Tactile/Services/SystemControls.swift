import AppKit
import QuartzCore
import AudioToolbox
import CMultitouch
import CoreAudio
import Foundation

// MARK: - Volume (CoreAudio)

enum SystemVolume {
    private static func defaultDevice() -> AudioDeviceID? {
        var id = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain)
        let st = AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &id)
        return st == noErr && id != 0 ? id : nil
    }

    private static func volumeAddress() -> AudioObjectPropertyAddress {
        AudioObjectPropertyAddress(
            mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
            mScope: kAudioDevicePropertyScopeOutput,
            mElement: kAudioObjectPropertyElementMain)
    }

    static func get() -> Double? {
        guard let dev = defaultDevice() else { return nil }
        var addr = volumeAddress()
        guard AudioObjectHasProperty(dev, &addr) else { return nil }
        var vol = Float32(0)
        var size = UInt32(MemoryLayout<Float32>.size)
        guard AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, &vol) == noErr else { return nil }
        return Double(vol)
    }

    static func set(_ value: Double) {
        guard let dev = defaultDevice() else { return }
        var addr = volumeAddress()
        guard AudioObjectHasProperty(dev, &addr) else { return }
        var vol = Float32(min(max(value, 0), 1))
        AudioObjectSetPropertyData(dev, &addr, 0, nil, UInt32(MemoryLayout<Float32>.size), &vol)
        setMuted(vol < 0.001, device: dev)
    }

    private static func setMuted(_ muted: Bool, device: AudioDeviceID) {
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyMute,
            mScope: kAudioDevicePropertyScopeOutput,
            mElement: kAudioObjectPropertyElementMain)
        guard AudioObjectHasProperty(device, &addr) else { return }
        var m: UInt32 = muted ? 1 : 0
        AudioObjectSetPropertyData(device, &addr, 0, nil, UInt32(MemoryLayout<UInt32>.size), &m)
    }
}

// MARK: - Display brightness (private DisplayServices)

enum DisplayBrightness {
    private typealias GetFn = @convention(c) (UInt32, UnsafeMutablePointer<Float>) -> Int32
    private typealias SetFn = @convention(c) (UInt32, Float) -> Int32

    private static let handle = dlopen("/System/Library/PrivateFrameworks/DisplayServices.framework/DisplayServices", RTLD_NOW)
    private static let getFn: GetFn? = {
        guard let h = handle, let s = dlsym(h, "DisplayServicesGetBrightness") else { return nil }
        return unsafeBitCast(s, to: GetFn.self)
    }()
    private static let setFn: SetFn? = {
        guard let h = handle, let s = dlsym(h, "DisplayServicesSetBrightness") else { return nil }
        return unsafeBitCast(s, to: SetFn.self)
    }()

    static var displayID: CGDirectDisplayID {
        var ids = [CGDirectDisplayID](repeating: 0, count: 16)
        var count: UInt32 = 0
        if CGGetOnlineDisplayList(16, &ids, &count) == .success {
            for id in ids.prefix(Int(count)) where CGDisplayIsBuiltin(id) != 0 { return id }
        }
        return CGMainDisplayID()
    }

    static func get() -> Double? {
        guard let f = getFn else { return nil }
        var v: Float = 0
        return f(displayID, &v) == 0 ? Double(v) : nil
    }

    static func set(_ value: Double) {
        if let f = setFn {
            _ = f(displayID, Float(min(max(value, 0), 1)))
        }
    }
}

// MARK: - Keyboard backlight (private CoreBrightness)

enum KeyboardBacklight {
    private static let client: NSObject? = {
        _ = Bundle(path: "/System/Library/PrivateFrameworks/CoreBrightness.framework")?.load()
        guard let cls = NSClassFromString("KeyboardBrightnessClient") as? NSObject.Type else { return nil }
        return cls.init()
    }()

    private static let keyboardID: UInt64 = {
        guard let c = client else { return 1 }
        let sel = NSSelectorFromString("copyKeyboardBacklightIDs")
        if c.responds(to: sel), let arr = c.perform(sel)?.takeUnretainedValue() as? [NSNumber], let first = arr.first {
            return first.uint64Value
        }
        return 1
    }()

    static func get() -> Double? {
        guard let c = client else { return nil }
        let sel = NSSelectorFromString("brightnessForKeyboard:")
        guard c.responds(to: sel) else { return nil }
        typealias F = @convention(c) (NSObject, Selector, UInt64) -> Float
        let f = unsafeBitCast(c.method(for: sel), to: F.self)
        return Double(f(c, sel, keyboardID))
    }

    private static var autoDisabled = false

    static func set(_ value: Double) {
        guard let c = client else { return }
        if !autoDisabled {
            autoDisabled = true
            let autoSel = NSSelectorFromString("enableAutoBrightness:forKeyboard:")
            if c.responds(to: autoSel) {
                typealias A = @convention(c) (NSObject, Selector, Bool, UInt64) -> Void
                unsafeBitCast(c.method(for: autoSel), to: A.self)(c, autoSel, false, keyboardID)
            }
        }
        let sel = NSSelectorFromString("setBrightness:forKeyboard:")
        guard c.responds(to: sel) else { return }
        typealias F = @convention(c) (NSObject, Selector, Float, UInt64) -> Bool
        _ = unsafeBitCast(c.method(for: sel), to: F.self)(c, sel, Float(min(max(value, 0), 1)), keyboardID)
    }
}

enum SystemValue {
    static func get(_ fn: EdgeFunction) -> Double? {
        switch fn {
        case .volume: return SystemVolume.get()
        case .brightness: return DisplayBrightness.get()
        case .keyboardLight: return KeyboardBacklight.get()
        default: return nil
        }
    }

    static func set(_ fn: EdgeFunction, _ v: Double) {
        switch fn {
        case .volume: SystemVolume.set(v)
        case .brightness: DisplayBrightness.set(v)
        case .keyboardLight: KeyboardBacklight.set(v)
        default: break
        }
    }
}

// MARK: - Media keys

enum MediaKey: Int32 {
    case soundUp = 0, soundDown = 1, brightnessUp = 2, brightnessDown = 3, mute = 7
    case play = 16, next = 17, previous = 18, fast = 19, rewind = 20

    func post() {
        for down in [true, false] {
            let flags = NSEvent.ModifierFlags(rawValue: down ? 0xA00 : 0xB00)
            let data1 = Int((rawValue << 16) | ((down ? 0xA : 0xB) << 8))
            let ev = NSEvent.otherEvent(
                with: .systemDefined, location: .zero, modifierFlags: flags,
                timestamp: 0, windowNumber: 0, context: nil, subtype: 8, data1: data1, data2: -1)
            ev?.cgEvent?.post(tap: .cghidEventTap)
        }
    }
}

// MARK: - Synthetic keyboard / scroll events

enum KeySender {
    /// Tag placed on every event we synthesize so our own event tap lets it through.
    static let magic: Int64 = 0x4850_4144 // "HPAD"
    private static let source = CGEventSource(stateID: .privateState)

    static let keyCodes: [String: CGKeyCode] = {
        var m: [String: CGKeyCode] = [
            "a": 0, "s": 1, "d": 2, "f": 3, "h": 4, "g": 5, "z": 6, "x": 7, "c": 8, "v": 9,
            "b": 11, "q": 12, "w": 13, "e": 14, "r": 15, "y": 16, "t": 17, "1": 18, "2": 19,
            "3": 20, "4": 21, "6": 22, "5": 23, "=": 24, "9": 25, "7": 26, "-": 27, "8": 28,
            "0": 29, "]": 30, "o": 31, "u": 32, "[": 33, "i": 34, "p": 35, "return": 36,
            "l": 37, "j": 38, "'": 39, "k": 40, ";": 41, "\\": 42, ",": 43, "/": 44, "n": 45,
            "m": 46, ".": 47, "tab": 48, "space": 49, "`": 50, "delete": 51, "escape": 53,
            "f17": 64, "f18": 79, "f19": 80, "f20": 90, "f5": 96, "f6": 97, "f7": 98, "f3": 99,
            "f8": 100, "f9": 101, "f11": 103, "f13": 105, "f16": 106, "f14": 107, "f10": 109,
            "f12": 111, "f15": 113, "home": 115, "pageup": 116, "forwarddelete": 117, "f4": 118,
            "end": 119, "f2": 120, "pagedown": 121, "f1": 122, "left": 123, "right": 124,
            "down": 125, "up": 126,
        ]
        m["enter"] = 36; m["esc"] = 53; m["backspace"] = 51; m["plus"] = 24; m["minus"] = 27
        m["←"] = 123; m["→"] = 124; m["↓"] = 125; m["↑"] = 126
        return m
    }()

    static func press(_ code: CGKeyCode, flags: CGEventFlags = []) {
        for down in [true, false] {
            guard let e = CGEvent(keyboardEventSource: source, virtualKey: code, keyDown: down) else { continue }
            e.flags = flags
            e.setIntegerValueField(.eventSourceUserData, value: magic)
            e.post(tap: .cghidEventTap)
        }
    }

    /// Parses strings like "cmd+shift+4", "ctrl+left", "f11".
    @discardableResult
    static func shortcut(_ text: String) -> Bool {
        let parts = text.lowercased()
            .replacingOccurrences(of: " ", with: "")
            .split(separator: "+", omittingEmptySubsequences: false)
            .map(String.init)
        guard !parts.isEmpty else { return false }
        var flags: CGEventFlags = []
        var key: String?
        for (i, p) in parts.enumerated() {
            let token = p.isEmpty && i == parts.count - 1 ? "=" : p
            switch token {
            case "cmd", "command", "⌘": flags.insert(.maskCommand)
            case "shift", "⇧": flags.insert(.maskShift)
            case "opt", "option", "alt", "⌥": flags.insert(.maskAlternate)
            case "ctrl", "control", "⌃": flags.insert(.maskControl)
            case "fn": flags.insert(.maskSecondaryFn)
            default: key = token
            }
        }
        guard let k = key, let code = keyCodes[k] else { return false }
        press(code, flags: flags)
        return true
    }

    static func scroll(dx: Int32, dy: Int32) {
        guard let e = CGEvent(scrollWheelEvent2Source: source, units: .pixel, wheelCount: 2, wheel1: dy, wheel2: dx, wheel3: 0) else { return }
        e.setIntegerValueField(.eventSourceUserData, value: magic)
        e.post(tap: .cghidEventTap)
    }
}

// MARK: - Haptics

enum Haptics {
    /// Something happened that the person may have given a pattern.
    static func play(_ e: HapticEvent) {
        let c = ConfigStore.shared.config
        if e.needsSwitch, !c.gestures.enabled { return }
        if [.padButton, .padEdge, .padShape, .detent].contains(e), !c.haptics { return }
        play(c.gestures[e])
    }
    static func play(_ p: HapticPattern) { HapticPlayer.shared.play(p.pulses(ConfigStore.shared.config.gestures.mine)) }

    static func tick() { play(.detent) }
    /// Single pulses for the haptic tools; these ignore the settings.
    static func weak() { HapticPlayer.shared.play([Pulse(id: HapticPattern.tick, gap: 0)]) }
    static func medium() { HapticPlayer.shared.play([Pulse(id: HapticPattern.mid, gap: 0)]) }
    static func strong() { HapticPlayer.shared.play([Pulse(id: HapticPattern.firm, gap: 0)]) }
}

// MARK: - Action runner

enum ActionRunner {
    static func run(_ action: PadAction) {
        let p = action.param.trimmingCharacters(in: .whitespacesAndNewlines)
        switch action.kind {
        case .none: break
        case .playPause: MediaKey.play.post()
        case .nextTrack: MediaKey.next.post()
        case .previousTrack: MediaKey.previous.post()
        case .mute: MediaKey.mute.post()
        case .missionControl: launch("/usr/bin/open", ["-a", "Mission Control"])
        case .appWindows: launch(missionControlBinary, ["2"])
        case .showDesktop: launch(missionControlBinary, ["1"])
        case .appLauncher:
            if FileManager.default.fileExists(atPath: "/System/Applications/Apps.app") {
                launch("/usr/bin/open", ["-a", "Apps"])
            } else {
                launch("/usr/bin/open", ["-a", "Launchpad"])
            }
        case .spotlight: KeySender.shortcut("cmd+space")
        case .lockScreen: KeySender.shortcut("ctrl+cmd+q")
        case .sleepDisplay: launch("/usr/bin/pmset", ["displaysleepnow"])
        case .screenshot: KeySender.shortcut("cmd+shift+4")
        case .screenshotTool: KeySender.shortcut("cmd+shift+5")
        case .openApp: openApp(p)
        case .openURL:
            if let url = URL(string: p.contains("://") ? p : "https://\(p)") { NSWorkspace.shared.open(url) }
        case .runShortcut: if !p.isEmpty { launch("/usr/bin/shortcuts", ["run", p]) }
        case .keyboardShortcut: KeySender.shortcut(p)
        case .shellCommand: if !p.isEmpty { launch("/bin/zsh", ["-lc", p]) }
        case .screenSaver: launch("/usr/bin/open", ["-a", "ScreenSaverEngine"])
        case .toggleNotch: NotchController.shared.toggle()
        case .showPorts: MainWindow.shared.show(.ports)
        case .hapticTime: HapticMorse.shared.tellTime()
        case .armAlarm: TheftAlarm.shared.arm()
        case .toggleDarkMode: Appearance.setDark(!Appearance.isDark)
        case .focusTimer: FocusTimer.shared.start(minutes: 25)
        case .toggleAwake: AwakeController.shared.toggleSession()
        case .toggleClosedLid: ConfigStore.shared.config.awake.closedLid.toggle()
        case .navigateBack: KeySender.press(33, flags: .maskCommand)
        case .navigateForward: KeySender.press(30, flags: .maskCommand)
        case .launcher: LauncherController.shared.toggle()
        case .ringLight: RingLight.shared.toggle()
        case .chargeFull: ChargeController.shared.chargeFull()
        case .switcher: SwitcherController.shared.toggle()
        default: Extras.run(action.kind)
        }
    }

    private static let missionControlBinary = "/System/Applications/Mission Control.app/Contents/MacOS/Mission Control"

    static func appURL(_ name: String) -> URL? {
        guard !name.isEmpty else { return nil }
        let expanded = (name as NSString).expandingTildeInPath
        if expanded.hasPrefix("/") { return URL(fileURLWithPath: expanded) }
        if name.contains("."), !name.hasSuffix(".app"),
           let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: name) {
            return url
        }
        let file = name.hasSuffix(".app") ? name : "\(name).app"
        let dirs = ["/Applications", "/System/Applications", "/System/Applications/Utilities",
                    "/Applications/Utilities", NSHomeDirectory() + "/Applications", "/System/Library/CoreServices"]
        for d in dirs {
            let path = (d as NSString).appendingPathComponent(file)
            if FileManager.default.fileExists(atPath: path) { return URL(fileURLWithPath: path) }
        }
        return nil
    }

    private static func openApp(_ name: String) {
        if let url = appURL(name) {
            NSWorkspace.shared.openApplication(at: url, configuration: NSWorkspace.OpenConfiguration())
        } else if !name.isEmpty {
            launch("/usr/bin/open", ["-a", name])
        }
    }

    private static func launch(_ path: String, _ args: [String]) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: path)
        p.arguments = args
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        try? p.run()
    }
}

// MARK: - Cursor hiding

/// Hides the system cursor while the pad is active. Background (accessory) apps normally can't hide
/// the cursor; the private "SetsCursorInBackground" connection property lifts that restriction.
enum CursorHider {
    private static var hidden = false
    private static var backgroundEnabled = false

    private static func enableBackgroundCursorControl() {
        guard !backgroundEnabled else { return }
        backgroundEnabled = true
        typealias ConnFn = @convention(c) () -> Int32
        typealias SetPropFn = @convention(c) (Int32, Int32, CFString, CFTypeRef) -> Int32
        let h = dlopen(nil, RTLD_NOW)
        let connSym = dlsym(h, "_CGSDefaultConnection") ?? dlsym(h, "CGSMainConnectionID")
        guard let connSym, let setSym = dlsym(h, "CGSSetConnectionProperty") else { return }
        let cid = unsafeBitCast(connSym, to: ConnFn.self)()
        _ = unsafeBitCast(setSym, to: SetPropFn.self)(cid, cid, "SetsCursorInBackground" as CFString, kCFBooleanTrue)
    }

    static func hide() {
        guard !hidden else { return }
        enableBackgroundCursorControl()
        CGDisplayHideCursor(CGMainDisplayID())
        hidden = true
    }

    static func show() {
        guard hidden else { return }
        CGDisplayShowCursor(CGMainDisplayID())
        hidden = false
    }

    /// For diagnostics: whether the cursor is currently visible.
    static var isVisible: Bool? {
        typealias VisFn = @convention(c) () -> Int32
        guard let s = dlsym(dlopen(nil, RTLD_NOW), "CGCursorIsVisible") else { return nil }
        return unsafeBitCast(s, to: VisFn.self)() != 0
    }
}
