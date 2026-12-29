import AppKit
import Foundation

// MARK: - Trigger key

enum TriggerKey: String, Codable, CaseIterable, Identifiable {
    case rightOption, rightCommand, fn, leftControl, leftOption, rightShift

    var id: String { rawValue }

    var label: String {
        switch self {
        case .rightOption: return "Right Option ⌥"
        case .rightCommand: return "Right Command ⌘"
        case .fn: return "Fn / Globe"
        case .leftControl: return "Control ⌃"
        case .leftOption: return "Left Option ⌥"
        case .rightShift: return "Right Shift ⇧"
        }
    }

    var glyph: String {
        switch self {
        case .rightOption, .leftOption: return "⌥"
        case .rightCommand: return "⌘"
        case .fn: return "fn"
        case .leftControl: return "⌃"
        case .rightShift: return "⇧"
        }
    }

    /// True when exactly this modifier (and no other) is held.
    func matches(_ flags: CGEventFlags) -> Bool {
        let raw = flags.rawValue
        let cmd = flags.contains(.maskCommand)
        let opt = flags.contains(.maskAlternate)
        let ctl = flags.contains(.maskControl)
        let sft = flags.contains(.maskShift)
        // Device-dependent bits (IOKit NX_DEVICE*KEYMASK) distinguish left from right.
        switch self {
        case .rightOption: return raw & 0x40 != 0 && raw & 0x20 == 0 && !cmd && !ctl && !sft
        case .leftOption: return raw & 0x20 != 0 && raw & 0x40 == 0 && !cmd && !ctl && !sft
        case .rightCommand: return raw & 0x10 != 0 && raw & 0x08 == 0 && !opt && !ctl && !sft
        case .rightShift: return raw & 0x04 != 0 && raw & 0x02 == 0 && !cmd && !opt && !ctl
        case .leftControl: return ctl && !cmd && !opt && !sft
        case .fn: return flags.contains(.maskSecondaryFn) && !cmd && !opt && !ctl && !sft
        }
    }
}

// MARK: - Edge functions

enum PadEdge: String, CaseIterable, Identifiable, Codable {
    case left, right, top, bottom
    var id: String { rawValue }
    var isVertical: Bool { self == .left || self == .right }
    var label: String { rawValue.capitalized }
}

enum EdgeFunction: String, Codable, CaseIterable, Identifiable {
    case none, volume, brightness, keyboardLight, seek, track, scroll, zoom, undoRedo, tabs, spaces

    var id: String { rawValue }

    var label: String {
        switch self {
        case .none: return "Nothing"
        case .volume: return "Volume"
        case .brightness: return "Display Brightness"
        case .keyboardLight: return "Keyboard Backlight"
        case .seek: return "Seek (← / → keys)"
        case .track: return "Previous / Next Track"
        case .scroll: return "Scroll"
        case .zoom: return "Zoom (⌘− / ⌘+)"
        case .undoRedo: return "Undo / Redo scrub"
        case .tabs: return "Switch Tabs"
        case .spaces: return "Switch Spaces"
        }
    }

    var symbol: String {
        switch self {
        case .none: return "circle.dashed"
        case .volume: return "speaker.wave.2.fill"
        case .brightness: return "sun.max.fill"
        case .keyboardLight: return "light.max"
        case .seek: return "arrow.left.and.right"
        case .track: return "forward.end.fill"
        case .scroll: return "scroll"
        case .zoom: return "plus.magnifyingglass"
        case .undoRedo: return "arrow.uturn.backward"
        case .tabs: return "square.on.square"
        case .spaces: return "rectangle.split.3x1"
        }
    }

    var isContinuous: Bool { self == .volume || self == .brightness || self == .keyboardLight }

    /// Fraction of the edge length per discrete step.
    var stepSize: Double {
        switch self {
        case .seek, .undoRedo: return 0.07
        case .zoom: return 0.1
        case .tabs: return 0.14
        case .track, .spaces: return 0.22
        default: return 0.1
        }
    }
}

// MARK: - Actions

enum ActionKind: String, Codable, CaseIterable, Identifiable {
    case none, playPause, nextTrack, previousTrack, mute
    case missionControl, appWindows, showDesktop, appLauncher, spotlight
    case lockScreen, sleepDisplay, screenshot, screenshotTool
    case openApp, openURL, runShortcut, keyboardShortcut, shellCommand
    case screenSaver, toggleNotch, showPorts
    case hapticTime, armAlarm, toggleDarkMode, focusTimer
    case toggleAwake, toggleClosedLid
    case navigateBack, navigateForward
    case launcher, chargeFull, switcher, ringLight
    case capture, captureText, captureScroll, pickColour, measure, scanCode, prompter, onScreenKeyboard, dictate, handwriting, appWheel
    case airDraw, headPointer, photoBooth, ejectAll, focusSounds, weather, games, secretNote

    var id: String { rawValue }

    var label: String {
        switch self {
        case .none: return "Nothing"
        case .playPause: return "Play / Pause"
        case .nextTrack: return "Next Track"
        case .previousTrack: return "Previous Track"
        case .mute: return "Mute"
        case .missionControl: return "Mission Control"
        case .appWindows: return "App Windows"
        case .showDesktop: return "Show Desktop"
        case .appLauncher: return "Apps"
        case .spotlight: return "Spotlight"
        case .lockScreen: return "Lock Screen"
        case .sleepDisplay: return "Sleep Display"
        case .screenshot: return "Screenshot Area"
        case .screenshotTool: return "Screenshot Toolbar"
        case .openApp: return "Open App…"
        case .openURL: return "Open URL…"
        case .runShortcut: return "Run Shortcut…"
        case .keyboardShortcut: return "Keyboard Shortcut…"
        case .shellCommand: return "Shell Command…"
        case .screenSaver: return "Start Screen Saver"
        case .toggleNotch: return "Open / Close Notch"
        case .showPorts: return "Show Ports Visualizer"
        case .hapticTime: return "Tap Out the Time (haptic Morse)"
        case .armAlarm: return "Arm Theft Alarm"
        case .toggleDarkMode: return "Toggle Dark Mode"
        case .focusTimer: return "Start 25-min Focus Timer"
        case .toggleAwake: return "Keep Awake On / Off"
        case .toggleClosedLid: return "Closed-Lid Mode On / Off"
        case .navigateBack: return "Back (⌘[)"
        case .navigateForward: return "Forward (⌘])"
        case .launcher: return "Open Launcher"
        case .chargeFull: return "Charge to 100% Once"
        case .ringLight: return "Ring Light On / Off"
        case .switcher: return "Switcher"
        default: return extra.label
        }
    }

    var symbol: String {
        switch self {
        case .none: return "circle.dashed"
        case .playPause: return "playpause.fill"
        case .nextTrack: return "forward.fill"
        case .previousTrack: return "backward.fill"
        case .mute: return "speaker.slash.fill"
        case .missionControl: return "rectangle.3.group"
        case .appWindows: return "rectangle.stack"
        case .showDesktop: return "menubar.dock.rectangle"
        case .appLauncher: return "square.grid.3x3.fill"
        case .spotlight: return "magnifyingglass"
        case .lockScreen: return "lock.fill"
        case .sleepDisplay: return "moon.fill"
        case .screenshot: return "camera.viewfinder"
        case .screenshotTool: return "camera.fill"
        case .openApp: return "app.fill"
        case .openURL: return "link"
        case .runShortcut: return "square.2.layers.3d"
        case .keyboardShortcut: return "command"
        case .shellCommand: return "terminal"
        case .screenSaver: return "sparkles.tv"
        case .toggleNotch: return "rectangle.topthird.inset.filled"
        case .showPorts: return "cable.connector"
        case .hapticTime: return "clock.badge"
        case .armAlarm: return "lock.shield.fill"
        case .toggleDarkMode: return "circle.lefthalf.filled"
        case .focusTimer: return "timer"
        case .toggleAwake: return "cup.and.saucer.fill"
        case .toggleClosedLid: return "laptopcomputer.and.arrow.down"
        case .navigateBack: return "chevron.backward"
        case .navigateForward: return "chevron.forward"
        case .launcher: return "text.magnifyingglass"
        case .chargeFull: return "bolt.fill"
        case .ringLight: return "rectangle.inset.filled"
        case .switcher: return "macwindow.on.rectangle"
        default: return extra.symbol
        }
    }

    var needsParam: Bool {
        switch self {
        case .openApp, .openURL, .runShortcut, .keyboardShortcut, .shellCommand: return true
        default: return false
        }
    }

    var placeholder: String {
        switch self {
        case .openApp: return "App name, path or bundle id (e.g. Safari)"
        case .openURL: return "https://…"
        case .runShortcut: return "Shortcut name"
        case .keyboardShortcut: return "e.g. cmd+shift+t"
        case .shellCommand: return "e.g. say hello"
        default: return ""
        }
    }
}

struct PadAction: Codable, Hashable {
    var kind: ActionKind = .none
    var param: String = ""

    init(_ kind: ActionKind = .none, _ param: String = "") {
        self.kind = kind
        self.param = param
    }

    var displayName: String {
        let p = param.trimmingCharacters(in: .whitespaces)
        switch kind {
        case .openApp:
            guard !p.isEmpty else { return "Open App" }
            return ((p as NSString).lastPathComponent as NSString).deletingPathExtension
        case .runShortcut, .keyboardShortcut:
            return p.isEmpty ? kind.label : p
        case .openURL:
            return URL(string: p)?.host ?? "Open URL"
        case .shellCommand:
            return p.isEmpty ? "Shell" : String(p.prefix(18))
        default:
            return kind.label
        }
    }
}

// MARK: - Shapes

enum ShapeKind: String, Codable, CaseIterable, Identifiable {
    case circle, check, triangle, square, zigzag, caret, swipeUp, swipeDown, swipeLeft, swipeRight

    var id: String { rawValue }

    var label: String {
        switch self {
        case .circle: return "Circle"
        case .check: return "Check mark"
        case .triangle: return "Triangle"
        case .square: return "Square"
        case .zigzag: return "Z / Zigzag"
        case .caret: return "Caret ^"
        case .swipeUp: return "Line up"
        case .swipeDown: return "Line down"
        case .swipeLeft: return "Line left"
        case .swipeRight: return "Line right"
        }
    }

    var glyph: String {
        switch self {
        case .circle: return "◯"
        case .check: return "✓"
        case .triangle: return "△"
        case .square: return "□"
        case .zigzag: return "Z"
        case .caret: return "^"
        case .swipeUp: return "↑"
        case .swipeDown: return "↓"
        case .swipeLeft: return "←"
        case .swipeRight: return "→"
        }
    }
}

// MARK: - Tolerant decoding helper

extension KeyedDecodingContainer {
    /// Decode a value if present and valid, otherwise use the default (keeps old config files working).
    func v<T: Decodable>(_ key: Key, _ fallback: T) -> T {
        (try? decodeIfPresent(T.self, forKey: key)) ?? fallback
    }
}

// MARK: - Notch

struct NotchConfig: Codable, Equatable {
    var enabled = true
    var openOnHover = true
    var hoverDelay = 0.12
    /// How long the pointer may be away before the notch closes. Not zero: it may only have slipped off the edge.
    var closeDelay = 0.08
    /// How fast it opens and closes; 2 is twice as fast.
    var speed = 1.0
    var form = NotchForm.notch
    var finish = NotchFinish.black
    var place = NotchPlace.auto
    var musicActivity = true
    var hud = true
    var batteryActivity = true
    var slapActivity = true
    var portActivity = true
    var calendar = true
    var shelf = true
    var mirror = true
    var haptics = true
    var virtualNotchOnOtherScreens = true
    /// Two fingers sideways change the tab.
    var swipe = true
    var openWidth = 600.0
    var openHeight = 214.0
    /// Added to the closed notch, both sides together.
    var extraWidth = 0.0
    var left = NotchGlance.none
    var right = NotchGlance.none
    /// Empty until the tabs are edited; `pages` is what counts.
    var tabs: [NotchPageSpec] = []
    var buttons: [PadAction] = [PadAction(.screenshot), PadAction(.toggleDarkMode), PadAction(.ringLight), PadAction(.lockScreen)]
}


// MARK: - Slap

enum SlapSensitivity: String, Codable, CaseIterable, Identifiable {
    case veryHigh, high, medium, low, veryLow
    var id: String { rawValue }
    var label: String {
        switch self {
        case .veryHigh: return "Very high (a tap)"
        case .high: return "High"
        case .medium: return "Medium"
        case .low: return "Low"
        case .veryLow: return "Very low (a real smack)"
        }
    }
    /// (minimum amplitude g, minimum jerk g/s, always-trigger amplitude g)
    var thresholds: (amp: Double, jerk: Double, big: Double) {
        switch self {
        case .veryHigh: return (0.15, 14, 0.45)
        case .high: return (0.25, 20, 0.6)
        case .medium: return (0.4, 30, 0.9)
        case .low: return (0.7, 50, 1.5)
        case .veryLow: return (1.1, 90, 2.2)
        }
    }
}

enum SoundPack: String, Codable, CaseIterable, Identifiable {
    case none, voice, smack, cartoon, system, custom
    var id: String { rawValue }
    var label: String {
        switch self {
        case .none: return "Silent"
        case .voice: return "It yells back (voice)"
        case .smack: return "Smack (synthesized)"
        case .cartoon: return "Cartoon boing & bonk"
        case .system: return "macOS sounds"
        case .custom: return "My sounds folder"
        }
    }
}

struct SlapConfig: Codable, Equatable {
    var enabled = true
    var sensitivity: SlapSensitivity = .medium
    var sound: SoundPack = .voice
    var volume = 0.8
    var dynamicVolume = true
    var single = PadAction(.none)
    var double = PadAction(.playPause)
    var triple = PadAction(.screenSaver)
    var comboWindow = 0.45
    var announcer = true
    var flash = false
    var haptics = true
    var ignoreWhileTyping = true
}


// MARK: - Hinge

struct HingeConfig: Codable, Equatable {
    var angleOverlay = true
    var fade = true
    /// The screen starts fading out below this angle…
    var fadeStart = 40.0
    /// …and is fully faded at this angle.
    var fadeEnd = 12.0
    var pauseMediaOnClose = false
    var creak = false
    var creakVolume = 0.6
    var closeOpenAction = PadAction(.none)
    var breakReminder = false
    var breakMinutes = 50.0
    var angleReminder = false
}


// MARK: - Ports

struct PortsConfig: Codable, Equatable {
    var announce = true
    var openVisualizerOnPlug = false
}


// MARK: - Sensor lab sections

struct KnockCode: Codable, Equatable, Identifiable {
    var id = UUID()
    /// Groups of knocks separated by pauses, e.g. "2 1" = knock-knock … knock.
    var pattern: String
    var action: PadAction
}

struct KnockConfig: Codable, Equatable {
    var enabled = false
    var codes: [KnockCode] = [
        KnockCode(pattern: "2 2", action: PadAction(.missionControl)),
        KnockCode(pattern: "3 1", action: PadAction(.hapticTime)),
        KnockCode(pattern: "1 3", action: PadAction(.armAlarm)),
    ]
}

struct MotionConfig: Codable, Equatable {
    var enabled = true
    /// Hold this key to use tilt-scroll and the lid dial.
    var sensorKey: TriggerKey = .rightCommand
    var tiltScroll = true
    var tiltSensitivity = 1.0
    var lidDial = true
    var lidDialFunction: EdgeFunction = .volume
    var lapToast = false
    var carryLock = false
    var alarmEnabled = false
    var alarmAutoArmOnLock = true
    var alarmPhoto = true
    var alarmOnUnplug = true
}

struct LightConfig: Codable, Equatable {
    var enabled = true
    var autoDark = false
    var darkLux = 8.0
    var lightLux = 60.0
    var coverGesture = false
    var coverAction = PadAction(.playPause)
}

struct EffectsConfig: Codable, Equatable {
    var hapticTimer = true
    var metronomeBPM = 100.0
    var metronomeBeats = 4
    var keyboardBreathing = true
    var keyboardFlash = true
    var keyboardMusicPulse = false
}

struct AudioConfig: Codable, Equatable {
    var realVisualizer = false
    var micEnabled = false
    var clapEnabled = true
    var clapAction = PadAction(.playPause)
    var whistleEnabled = false
    var whistleAction = PadAction(.nextTrack)
}

enum AwayAction: String, Codable, CaseIterable, Identifiable {
    case dim, lock, pauseMedia
    var id: String { rawValue }
    var label: String {
        switch self {
        case .dim: return "Dim the screen"
        case .lock: return "Lock the Mac"
        case .pauseMedia: return "Pause media"
        }
    }
}

struct CameraConfig: Codable, Equatable {
    var presence = false
    var awayAction: AwayAction = .dim
    var awayDelay = 20.0
    var gestures = false
    var palmAction = PadAction(.playPause)
    var peaceAction = PadAction(.nextTrack)
    var posture = false
}

struct PowerConfig: Codable, Equatable {
    var history = true
    var thermalAlerts = true
}

struct BluetoothConfig: Codable, Equatable {
    var connectActivity = true
    var proximityLock = false
    var proximityDevice = ""
    var proximityRSSI = -80.0
}

struct PlaceRule: Codable, Equatable, Identifiable {
    var id = UUID()
    var ssid = ""
    var action = PadAction(.none)
}

struct NetworkConfig: Codable, Equatable {
    var speedInNotch = true
    var places: [PlaceRule] = []
}

struct DiskConfig: Codable, Equatable {
    var notchLED = false
}

// MARK: - Overlay position

enum HUDPosition: String, Codable, CaseIterable, Identifiable {
    case bottom, center
    var id: String { rawValue }
    var label: String { self == .bottom ? "Pinned to bottom" : "Center of screen" }
}

// MARK: - Config

struct Config: Codable, Equatable {
    var enabled = true
    var trigger: TriggerKey = .rightOption
    var holdDelay: Double = 0.12
    var leftEdge: EdgeFunction = .brightness
    var rightEdge: EdgeFunction = .volume
    var topEdge: EdgeFunction = .track
    var bottomEdge: EdgeFunction = .seek
    /// Edge strip thickness as a fraction of the trackpad's height.
    var edgeThickness: Double = 0.17
    var sensitivity: Double = 1.3
    var columns = 3
    var rows = 2
    var buttons: [PadAction] = Config.defaultButtons
    var shapes: [String: PadAction] = Config.defaultShapes
    var haptics = true
    var freezeCursor = true
    var hudScale: Double = 1.0
    var externalTrackpads = true
    var hideCursor = true
    var hudPosition: HUDPosition = .bottom
    var notch = NotchConfig()
    var slap = SlapConfig()
    var hinge = HingeConfig()
    var ports = PortsConfig()
    var knock = KnockConfig()
    var motion = MotionConfig()
    var light = LightConfig()
    var effects = EffectsConfig()
    var audio = AudioConfig()
    var camera = CameraConfig()
    var power = PowerConfig()
    var bluetooth = BluetoothConfig()
    var network = NetworkConfig()
    var disks = DiskConfig()
    var awake = AwakeConfig()
    var mouse = MouseConfig()
    var clipboard = ClipboardConfig()
    var menuBar = MenuBarConfig()
    var gestures = GestureHapticsConfig()
    var windows = WindowsConfig()
    var widgetLook = WidgetLook.ink
    var charge = ChargeConfig()
    var mixer = MixerConfig()
    var launcher = LauncherConfig()
    var switcher = SwitcherConfig()
    var look = Theme()
    var fans = FanConfig()
    var wallpaper = WallpaperConfig()
    var ring = RingConfig()
    var agents = AgentConfig()
    var alive = AliveConfig()
    var updates = UpdateConfig()
    var rest = RestConfig()
    var dashboard = DashConfig()
    var capture = CaptureConfig()
    var monitors = MonitorConfig()
    var prompter = PrompterConfig()
    var keyboard = KeyboardConfig()
    var voice = VoiceConfig()
    var ambience = AmbienceConfig()
    var body = BodyConfig()
    var fingers = FingerConfig()
    var face = FaceConfig()
    var booth = BoothConfig()
    var tools = ToolsConfig()
    var fun = FunConfig()
    var desk = DeskConfig()

    static let defaultButtons: [PadAction] = [
        PadAction(.playPause), PadAction(.missionControl), PadAction(.screenshot),
        PadAction(.mute), PadAction(.showDesktop), PadAction(.appLauncher),
    ]

    static let defaultShapes: [String: PadAction] = [
        ShapeKind.circle.rawValue: PadAction(.screenshotTool),
        ShapeKind.check.rawValue: PadAction(.playPause),
        ShapeKind.triangle.rawValue: PadAction(.openApp, "Terminal"),
        ShapeKind.square.rawValue: PadAction(.spotlight),
        ShapeKind.zigzag.rawValue: PadAction(.mute),
        ShapeKind.caret.rawValue: PadAction(.appLauncher),
        ShapeKind.swipeUp.rawValue: PadAction(.missionControl),
        ShapeKind.swipeDown.rawValue: PadAction(.showDesktop),
        ShapeKind.swipeLeft.rawValue: PadAction(.previousTrack),
        ShapeKind.swipeRight.rawValue: PadAction(.nextTrack),
    ]

    init() {}

    mutating func normalize() {
        columns = min(max(columns, 1), 4)
        rows = min(max(rows, 1), 3)
        let n = columns * rows
        if buttons.count < n { buttons += Array(repeating: PadAction(), count: n - buttons.count) }
        if buttons.count > n { buttons = Array(buttons.prefix(n)) }
        edgeThickness = min(max(edgeThickness, 0.08), 0.3)
    }

    func function(for edge: PadEdge) -> EdgeFunction {
        switch edge {
        case .left: return leftEdge
        case .right: return rightEdge
        case .top: return topEdge
        case .bottom: return bottomEdge
        }
    }

    mutating func setFunction(_ f: EdgeFunction, for edge: PadEdge) {
        switch edge {
        case .left: leftEdge = f
        case .right: rightEdge = f
        case .top: topEdge = f
        case .bottom: bottomEdge = f
        }
    }

    func shapeAction(_ s: ShapeKind) -> PadAction { shapes[s.rawValue] ?? PadAction() }
}

final class ConfigStore: ObservableObject {
    static let shared = ConfigStore()
    /// Pictures and tests use made-up settings, which stay out of the files.
    static let pretend = CommandLine.arguments.contains("--screenshots") || CommandLine.arguments.contains("--featuretest")
    /// Tests on the real hardware: settings of their own, never saved.
    static let scratch = CommandLine.arguments.contains("--extraslive")

    @Published var config: Config {
        didSet {
            var normalized = config
            normalized.normalize()
            if normalized != config { config = normalized; return }
            if config != oldValue { save() }
        }
    }

    let fileURL: URL
    var soundsFolder: URL { fileURL.deletingLastPathComponent().appendingPathComponent("Sounds") }

    private init() {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Tactile", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        try? FileManager.default.createDirectory(at: dir.appendingPathComponent("Sounds"), withIntermediateDirectories: true)
        fileURL = dir.appendingPathComponent("config.json")
        let legacy = dir.deletingLastPathComponent().appendingPathComponent("HoldPad/config.json")
        if !FileManager.default.fileExists(atPath: fileURL.path), FileManager.default.fileExists(atPath: legacy.path) {
            try? FileManager.default.copyItem(at: legacy, to: fileURL)
        }
        if Self.scratch { config = Config() } else if let c = Self.load(fileURL) {
            config = c
        } else {
            config = Config()
            save()
        }
    }

    func reload() {
        if let c = Self.load(fileURL) { config = c }
    }

    /// Loads the file on top of the defaults, so settings added in later versions get their default values.
    static func load(_ url: URL) -> Config? {
        guard let data = try? Data(contentsOf: url),
              var file = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let defaultsData = try? JSONEncoder().encode(Config()),
              let defaults = try? JSONSerialization.jsonObject(with: defaultsData) as? [String: Any] else { return nil }
        func merge(_ base: [String: Any], _ over: [String: Any]) -> [String: Any] {
            var out = base
            for (k, v) in over {
                if let b = base[k] as? [String: Any], let o = v as? [String: Any], !(b.isEmpty && !o.isEmpty && k == "shapes") {
                    out[k] = merge(b, o)
                } else {
                    out[k] = v
                }
            }
            return out
        }
        if file["alive"] == nil, let old = file["symbiote"] { file["alive"] = old } // the first effect had a place of its own
        let merged = merge(defaults, file)
        guard let mergedData = try? JSONSerialization.data(withJSONObject: merged),
              var c = try? JSONDecoder().decode(Config.self, from: mergedData) else { return nil }
        c.normalize()
        return c
    }

    func save() {
        guard !Self.pretend, !Self.scratch else { return }
        let enc = JSONEncoder()
        enc.outputFormatting = [.prettyPrinted, .sortedKeys]
        if let data = try? enc.encode(config) {
            try? data.write(to: fileURL, options: .atomic)
        }
    }
}
