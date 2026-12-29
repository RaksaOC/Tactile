import Foundation

// Settings of the screen, voice, body, camera and fun features. Anything that listens, looks or covers the screen starts off.

struct CaptureConfig: Codable, Equatable {
    var shortcuts = false
    var toClipboard = true
    var toFolder = false
    var colourFormat = ColourFormat.hex
    var colours: [String] = []
}
struct MonitorConfig: Codable, Equatable {
    /// Brightness and volume keys work on the monitor the pointer is on.
    var keys = false
    var volumeKeys = true
    /// One change moves every monitor.
    var together = false
    var bright = false
    var brightness = 0.6
    var brightOnBattery = false
}
struct PrompterConfig: Codable, Equatable {
    var text = "Paste your script here.\n\nIt rolls under the camera, so your eyes stay on the people you talk to."
    var speed = 34.0
    var size = 26.0
    var width = 560.0
    var height = 190.0
    var voice = false
    var hidden = true
    var mirrored = false
}
struct KeyboardConfig: Codable, Equatable {
    var sounds = false
    var pack = KeySoundPack.creamy
    var volume = 0.6
    var releases = true
    var quietOnCalls = true
    var lights = false
    var lightStyle = KeyLightStyle.ripple
    var holdQuit = false
    var holdSeconds = 1.0
    var holdSkips = ""
    var showKeys = false
    var showOnlyShortcuts = true
    var board = false
    var boardLook = KeycapLook.cream
    var boardTilt = 0.55
    var boardScale = 1.0
    var force = false
    var forceLimit = 60.0
}
struct VoiceConfig: Codable, Equatable {
    var dictation = false
    var key = TriggerKey.rightCommand
    var language = ""
    var tidy = true
    var changer = false
    var effect = VoiceEffect.deep
    var amount = 0.5
}
struct AmbienceConfig: Codable, Equatable {
    var on = false
    var levels: [String: Double] = ["rain": 0.6, "fire": 0.35]
    var volume = 0.6
    var withTimer = false
}
struct BodyConfig: Codable, Equatable {
    var drops = false
    var dropLimit = 1.2
    var bumpy = false
    var bumpyText = true
    var bumpyPointer = true
}
struct FingerConfig: Codable, Equatable {
    var squeeze = false
    var pattern: [Bool] = [false, true, true, false]
    var squeezeAction = PadAction(.secretNote)
    var writing = false
    var writingPause = 0.9
    var wheel = false
    var wheelApps: [String] = []
    var compass = false
    var compassLines = true
}
struct FaceConfig: Codable, Equatable {
    var behind = false
    var behindBlur = false
    var distance = false
    var nearest = 45.0
    var headphones = false
    var nod = PadAction(.keyboardShortcut, "return")
    var shake = PadAction(.keyboardShortcut, "escape")
    var headScroll = false
    var pointerSpeed = 1.0
    var pointerClick = PointerClick.mouth
    var inkColour = "#FF7A3D"
    var inkWidth = 8.0
}
struct BoothConfig: Codable, Equatable {
    var light = true
    var filter = BoothFilter.none
    var caption = true
    var daily = false
    var dailyHour = 9.0
}
struct ToolsConfig: Codable, Equatable {
    var dockPreviews = false
    var dockDelay = 0.35
    var greenButton = false
    var ejectOnLid = false
    var ejectOnSleep = false
    var watchWifi = false
    var knownDevices: [String: String] = [:]
    var lock = false
    var lockedApps: [String] = []
    var lockAgain = 5.0
    var squeezeUnlocks = false
    var convertQuality = 0.7
    var convertMaxSide = 0.0
}
struct FunConfig: Codable, Equatable {
    var pet = false
    var petName = "Tac"
    var weather = false
    var sky = SkyKind.rain
    var skyAmount = 0.5
    var skyPiles = true
    var skyReal = false
    var tally = true
    var tallyKeys = false
    var achievementNews = true
}

enum ColourFormat: String, Codable, CaseIterable, Identifiable {
    case hex, rgb, hsl, swift
    var id: String { rawValue }
    var label: String { switch self { case .hex: return "HEX"; case .rgb: return "RGB"; case .hsl: return "HSL"; case .swift: return "SwiftUI" } }
}
enum KeySoundPack: String, Codable, CaseIterable, Identifiable {
    case creamy, clicky, thocky, typewriter, raindrops, bubbles, wood, arcade
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    var symbol: String {
        switch self {
        case .creamy: return "circle.bottomhalf.filled"; case .clicky: return "computermouse.fill"; case .thocky: return "square.stack.3d.down.right.fill"; case .typewriter: return "scroll.fill"
        case .raindrops: return "drop.fill"; case .bubbles: return "bubbles.and.sparkles.fill"; case .wood: return "tree.fill"; case .arcade: return "gamecontroller.fill"
        }
    }
}
enum KeyLightStyle: String, Codable, CaseIterable, Identifiable {
    case ripple, glow, beat, spark
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}
enum KeycapLook: String, Codable, CaseIterable, Identifiable {
    case cream, night, tangerine, sky, slate
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}
enum VoiceEffect: String, Codable, CaseIterable, Identifiable {
    case deep, high, robot, radio, cave, monster, alien
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    var symbol: String {
        switch self {
        case .deep: return "arrow.down.circle.fill"; case .high: return "arrow.up.circle.fill"; case .robot: return "cpu.fill"; case .radio: return "radio.fill"
        case .cave: return "mountain.2.fill"; case .monster: return "pawprint.fill"; case .alien: return "sparkles"
        }
    }
}
enum PointerClick: String, Codable, CaseIterable, Identifiable {
    case mouth, dwell, none
    var id: String { rawValue }
    var label: String { switch self { case .mouth: return "Open your mouth"; case .dwell: return "Hold still"; case .none: return "Never" } }
}
enum BoothFilter: String, Codable, CaseIterable, Identifiable {
    case none, mono, warm, instant, noir
    var id: String { rawValue }
    var label: String { self == .none ? "Plain" : rawValue.capitalized }
    var ci: String? { switch self { case .none: return nil; case .mono: return "CIPhotoEffectMono"; case .warm: return "CIPhotoEffectTransfer"; case .instant: return "CIPhotoEffectInstant"; case .noir: return "CIPhotoEffectNoir" } }
}
enum SkyKind: String, Codable, CaseIterable, Identifiable {
    case rain, storm, snow, leaves, petals
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    var symbol: String { switch self { case .rain: return "cloud.rain.fill"; case .storm: return "cloud.bolt.rain.fill"; case .snow: return "snowflake"; case .leaves: return "leaf.fill"; case .petals: return "camera.macro" } }
}
