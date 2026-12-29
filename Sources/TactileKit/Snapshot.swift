import Foundation

/// What the widgets show. The app writes it to a file; the widget extension only reads that file.
public struct WidgetSnapshot: Codable {
    public struct Group: Codable, Equatable { public var name: String, bytes: Double; public init(name: String, bytes: Double) { self.name = name; self.bytes = bytes } }
    public struct Pile: Codable, Equatable { public var id, name, symbol: String, count: Int, bytes: Double; public init(id: String, name: String, symbol: String, count: Int, bytes: Double) { self.id = id; self.name = name; self.symbol = symbol; self.count = count; self.bytes = bytes } }
    public struct Charge: Codable, Equatable { public var label: String, percent: Int; public init(label: String, percent: Int) { self.label = label; self.percent = percent } }
    public struct Device: Codable, Equatable { public var name, symbol: String, charges: [Charge]; public init(name: String, symbol: String, charges: [Charge]) { self.name = name; self.symbol = symbol; self.charges = charges } }
    public struct Port: Codable, Equatable { public var name, symbol, detail: String, on: Bool; public init(name: String, symbol: String, detail: String, on: Bool) { self.name = name; self.symbol = symbol; self.detail = detail; self.on = on } }
    public struct Clip: Codable, Equatable { public var id, symbol, text: String, pinned: Bool; public init(id: String, symbol: String, text: String, pinned: Bool) { self.id = id; self.symbol = symbol; self.text = text; self.pinned = pinned } }
    public struct Switch: Codable, Equatable { public var id, name, symbol: String, on: Bool; public init(id: String, name: String, symbol: String, on: Bool) { self.id = id; self.name = name; self.symbol = symbol; self.on = on } }
    public struct Button: Codable, Equatable { public var name, symbol: String; public init(name: String, symbol: String) { self.name = name; self.symbol = symbol } }

    public struct Pet: Codable, Equatable { public var on: Bool, name: String, mood: Mood, food, joy: Double; public init(on: Bool, name: String, mood: Mood, food: Double, joy: Double) { self.on = on; self.name = name; self.mood = mood; self.food = food; self.joy = joy } }
    public struct Goal: Codable, Equatable { public var title, need, symbol: String, done: Double; public init(title: String, need: String, symbol: String, done: Double) { self.title = title; self.need = need; self.symbol = symbol; self.done = done } }
    public struct Goals: Codable, Equatable { public var won, all: Int, last: [String], next: [Goal]; public init(won: Int, all: Int, last: [String], next: [Goal]) { self.won = won; self.all = all; self.last = last; self.next = next } }
    public struct Sky: Codable, Equatable { public var on: Bool, kind: String, amount: Double, outside: String?; public init(on: Bool, kind: String, amount: Double, outside: String?) { self.on = on; self.kind = kind; self.amount = amount; self.outside = outside } }
    public struct Beat: Codable, Equatable { public var at: Date, bpm: Int; public init(at: Date, bpm: Int) { self.at = at; self.bpm = bpm } }

    public var date = Date()
    /// Links that do something carry this key, so that no web page can use them.
    public var key = ""
    public var look = WidgetLook.ink
    /// The main colour of the look; missing in files from before there was a choice.
    public var tint: String?
    public var total = 0.0, free = 0.0
    public var groups: [Group] = [], piles: [Pile] = [], biggest: [Group] = []
    public var cpu = 0.0, gpu = 0.0, memUsed = 0.0, memTotal = 1.0, cpuHistory: [Double] = [], gpuHistory: [Double] = []
    public var heat = 0.0, heatMax = 0.0, ssdHeat = 0.0, fans: [Double] = [], watts = 0.0
    public var percent = 0, charging = false, plugged = false, health = 0.0, cycles = 0, batteryHistory: [Double] = []
    public var network = "", signal = 0, down = 0.0, up = 0.0
    public var devices: [Device] = [], ports: [Port] = [], clips: [Clip] = []
    public var title = "", artist = "", playing = false
    public var lid = 0.0, closedLid = false, awake = false, awakeUntil: Date?
    public var slaps = 0, hardest = 0.0, lux: Double?
    public var padOn = false, padKey = "", pad: [Button] = [], padColumns = 3
    public var switches: [Switch] = []
    public var timerEnd: Date?, timerTotal = 0.0
    // missing in files from before these widgets
    public var pet: Pet?, goals: Goals?, sky: Sky?, beats: [Beat]?

    public init() {}
    public var used: Double { max(total - free, 0) }

    /// `sandboxed` homes point into the container, so ask the user database for the real one.
    public static var file: URL {
        let home = getpwuid(getuid()).flatMap { String(validatingUTF8: $0.pointee.pw_dir) } ?? NSHomeDirectory()
        return URL(fileURLWithPath: home).appendingPathComponent("Library/Application Support/Tactile/Widgets/snapshot.json")
    }
    public static func load() -> WidgetSnapshot? {
        let s = (try? Data(contentsOf: file)).flatMap { try? JSONDecoder().decode(Self.self, from: $0) }
        LookBook.shared.apply(hex: s?.tint ?? "#FF5A1F")
        return s
    }
    public func save() throws {
        let dir = Self.file.deletingLastPathComponent()
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true, attributes: [.posixPermissions: 0o700])
        try JSONEncoder().encode(self).write(to: Self.file, options: .atomic)
        try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: Self.file.path)
    }

    /// Made-up numbers for the widget picker, the README and the website.
    public static var sample: WidgetSnapshot {
        var s = WidgetSnapshot()
        s.total = 994e9; s.free = 376e9
        s.groups = [("Apps", 142e9), ("Movies", 118e9), ("Developer", 96e9), ("Documents", 74e9), ("Pictures", 61e9), ("Downloads", 48e9), ("App data", 39e9), ("macOS", 40e9)].map(Group.init)
        s.piles = [Pile(id: "large", name: "Big files", symbol: "shippingbox.fill", count: 23, bytes: 61e9), Pile(id: "duplicates", name: "Duplicates", symbol: "square.on.square", count: 41, bytes: 8.4e9), Pile(id: "downloads", name: "Old downloads", symbol: "arrow.down.circle.fill", count: 17, bytes: 12.6e9), Pile(id: "leftovers", name: "Leftovers", symbol: "sparkles", count: 9, bytes: 19.2e9)]
        s.biggest = [("Holiday 4K.mov", 14.2e9), ("Old backup.zip", 9.1e9), ("Windows.iso", 6.3e9)].map(Group.init)
        s.cpu = 0.27; s.gpu = 0.18; s.memUsed = 11.2e9; s.memTotal = 17.2e9
        s.cpuHistory = [0.1, 0.14, 0.12, 0.3, 0.52, 0.47, 0.33, 0.28, 0.2, 0.24, 0.6, 0.72, 0.5, 0.36, 0.3, 0.22, 0.26, 0.41, 0.38, 0.27]
        s.gpuHistory = [0.05, 0.08, 0.1, 0.2, 0.35, 0.3, 0.22, 0.15, 0.12, 0.2, 0.44, 0.5, 0.31, 0.2, 0.18, 0.14, 0.16, 0.22, 0.2, 0.18]
        s.heat = 48; s.heatMax = 57; s.ssdHeat = 36; s.fans = [1450, 1510]; s.watts = 14.6
        s.percent = 82; s.charging = true; s.plugged = true; s.health = 94; s.cycles = 128
        s.batteryHistory = [96, 91, 84, 78, 70, 61, 52, 44, 37, 30, 41, 55, 66, 74, 82]
        s.network = "Studio"; s.signal = -52; s.down = 4.2e6; s.up = 0.6e6
        s.devices = [Device(name: "AirPods Pro", symbol: "airpodspro", charges: [Charge(label: "L", percent: 56), Charge(label: "R", percent: 63), Charge(label: "Case", percent: 45)]), Device(name: "Mouse", symbol: "magicmouse", charges: [Charge(label: "", percent: 88)]), Device(name: "Keyboard", symbol: "keyboard", charges: [Charge(label: "", percent: 71)])]
        s.ports = [Port(name: "MagSafe 3", symbol: "bolt.fill", detail: "140 W charger", on: true), Port(name: "USB‑C 1", symbol: "externaldrive.fill", detail: "Portable SSD", on: true), Port(name: "USB‑C 2", symbol: "circle.dashed", detail: "Empty", on: false), Port(name: "USB‑C 3", symbol: "circle.dashed", detail: "Empty", on: false), Port(name: "HDMI", symbol: "display", detail: "4K display", on: true), Port(name: "SD Card", symbol: "circle.dashed", detail: "Empty", on: false)]
        s.clips = [("link", "https://github.com/RaksaOC/Tactile"), ("text.alignleft", "Call Mum at 4, bring the good camera"), ("photo", "Image 1920 × 1080"), ("doc", "Invoice March.pdf"), ("text.alignleft", "#FF5A1F"), ("text.alignleft", "let mac = awake"), ("folder", "3 files: a.png, b.png, c.png")].enumerated().map { Clip(id: "\($0.offset)", symbol: $0.element.0, text: $0.element.1, pinned: $0.offset == 1) }
        s.title = "Dawn"; s.artist = "Tactile"; s.playing = true
        s.lid = 112; s.closedLid = true; s.awake = true; s.awakeUntil = Date().addingTimeInterval(5040)
        s.slaps = 7; s.hardest = 3.6; s.lux = 240
        s.padOn = true; s.padKey = "Right Option ⌥"
        s.pad = [("Play / Pause", "playpause.fill"), ("Mission Control", "rectangle.3.group"), ("Screenshot", "camera.viewfinder"), ("Mute", "speaker.slash.fill"), ("Show Desktop", "menubar.dock.rectangle"), ("Apps", "square.grid.3x3.fill")].map(Button.init)
        s.switches = [("pad", "Control Pad", "hand.tap.fill", true), ("notch", "Notch", "rectangle.topthird.inset.filled", true), ("slap", "Slap", "hand.raised.fill", true), ("knock", "Knock Codes", "hand.tap", false), ("snap", "Snapping", "rectangle.split.2x2.fill", true), ("clipboard", "Clipboard", "doc.on.clipboard.fill", true), ("closedLid", "Closed Lid", "laptopcomputer", true), ("motion", "Motion", "gyroscope", false)].map(Switch.init)
        s.timerEnd = Date().addingTimeInterval(1122); s.timerTotal = 1500
        s.pet = Pet(on: true, name: "Tac", mood: .happy, food: 0.72, joy: 0.88)
        s.goals = Goals(won: 9, all: 16, last: ["trophy.fill", "hand.raised.fill", "photo.stack.fill", "camera.fill", "moon.stars.fill"], next: [Goal(title: "Thirty faces", need: "30 daily pictures", symbol: "face.smiling.inverse", done: 0.73), Goal(title: "Best friends", need: "Pat your pet 100 times", symbol: "heart.fill", done: 0.64), Goal(title: "Marathon thumb", need: "Scroll 42 kilometres", symbol: "scroll.fill", done: 0.43)])
        s.sky = Sky(on: true, kind: "snow", amount: 0.5, outside: nil)
        s.beats = [71, 68, 74, 66, 79, 70, 64, 68].enumerated().map { Beat(at: Date().addingTimeInterval(Double($0.offset - 7) * 86400 - 1500), bpm: $0.element) }
        return s
    }
}

public enum WidgetLook: String, Codable, CaseIterable, Identifiable {
    case ink, dawn, paper
    public var id: String { rawValue }
    public var label: String { self == .ink ? "Ink" : self == .dawn ? "Dawn" : "Paper" }
}

public enum WidgetSize: String, CaseIterable {
    case small, medium, large, extraLarge
    /// About what macOS uses on the desktop.
    public var points: CGSize {
        switch self {
        case .small: return CGSize(width: 164, height: 164)
        case .medium: return CGSize(width: 344, height: 164)
        case .large: return CGSize(width: 344, height: 344)
        case .extraLarge: return CGSize(width: 704, height: 344)
        }
    }
}

/// Every widget there is. The raw value is what macOS stores on the desktop: never rename one.
public enum WidgetFaceKind: String, CaseIterable, Identifiable {
    case storage, storageRing, storageBig, cleanup
    case system, processor, memory, heat
    case battery, wifi, devices, ports
    case clipboard, playing, timer
    case awake, lid, slaps, light
    case pad, layouts, switches, everything
    case pet, achievements, weather, heartbeat
    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .storage: return "Storage"
        case .storageRing: return "Storage Ring"
        case .storageBig: return "Free Space"
        case .cleanup: return "Clean Up"
        case .system: return "System"
        case .processor: return "Processor"
        case .memory: return "Memory"
        case .heat: return "Heat"
        case .battery: return "Battery"
        case .wifi: return "Wi‑Fi"
        case .devices: return "Devices"
        case .ports: return "Ports"
        case .clipboard: return "Clipboard"
        case .playing: return "Now Playing"
        case .timer: return "Focus Timer"
        case .awake: return "Awake"
        case .lid: return "Lid"
        case .slaps: return "Slaps"
        case .light: return "Light"
        case .pad: return "Control Pad"
        case .layouts: return "Window Layouts"
        case .switches: return "Switches"
        case .everything: return "Everything"
        case .pet: return "Pet"
        case .achievements: return "Achievements"
        case .weather: return "Desktop Weather"
        case .heartbeat: return "Heartbeat"
        }
    }
    public var blurb: String {
        switch self {
        case .storage: return "What fills your disk, by group."
        case .storageRing: return "How full your disk is, as a ring."
        case .storageBig: return "Your free space in giant type."
        case .cleanup: return "Piles ready to swipe through."
        case .system: return "Processor, graphics, memory and heat."
        case .processor: return "Processor load and its last minutes."
        case .memory: return "Memory in use."
        case .heat: return "Chip temperature and fans."
        case .battery: return "Charge, health and history."
        case .wifi: return "Signal and speed."
        case .devices: return "Batteries of your Bluetooth devices."
        case .ports: return "What is plugged in where."
        case .clipboard: return "Your last copies. Click one to copy it again."
        case .playing: return "The song that is on."
        case .timer: return "A focus timer that counts down on your desktop."
        case .awake: return "Keep the Mac awake, lid open or shut."
        case .lid: return "The angle of the lid."
        case .slaps: return "Today's slaps."
        case .light: return "How bright the room is."
        case .pad: return "Your control pad's buttons, to click."
        case .layouts: return "Click a zone to put the front window there."
        case .switches: return "Turn features on and off."
        case .everything: return "The whole Mac at a glance."
        case .pet: return "Your pet, to pat and to feed."
        case .achievements: return "What you have won and what is close."
        case .weather: return "Rain, snow or leaves over your windows."
        case .heartbeat: return "Your last pulse, read through the wrist rest."
        }
    }
    public var symbol: String {
        switch self {
        case .storage, .storageRing, .storageBig: return "internaldrive.fill"
        case .cleanup: return "rectangle.stack.fill"
        case .system: return "gauge.with.dots.needle.67percent"
        case .processor: return "cpu"
        case .memory: return "memorychip"
        case .heat: return "thermometer.medium"
        case .battery: return "bolt.fill"
        case .wifi: return "wifi"
        case .devices: return "airpodspro"
        case .ports: return "cable.connector"
        case .clipboard: return "doc.on.clipboard.fill"
        case .playing: return "music.note"
        case .timer: return "timer"
        case .awake: return "cup.and.saucer.fill"
        case .lid: return "laptopcomputer"
        case .slaps: return "hand.raised.fill"
        case .light: return "sun.max.fill"
        case .pad: return "hand.tap.fill"
        case .layouts: return "rectangle.split.2x2.fill"
        case .switches: return "switch.2"
        case .everything: return "square.grid.2x2.fill"
        case .pet: return "pawprint.fill"
        case .achievements: return "trophy.fill"
        case .weather: return "cloud.sun.rain.fill"
        case .heartbeat: return "heart.fill"
        }
    }
    public var sizes: [WidgetSize] {
        switch self {
        case .storage, .system, .battery, .clipboard: return [.small, .medium, .large]
        case .storageRing, .storageBig, .processor, .memory, .heat, .lid, .light: return [.small]
        case .cleanup, .wifi, .devices, .playing, .timer, .awake, .slaps, .pad, .pet, .achievements, .weather, .heartbeat: return [.small, .medium]
        case .ports, .layouts, .switches: return [.medium, .large]
        case .everything: return [.large, .extraLarge]
        }
    }
    /// The page it opens.
    public var page: String {
        switch self {
        case .storage, .storageRing, .storageBig, .cleanup: return "storage"
        case .system, .processor, .memory: return "menuBar"
        case .heat, .battery: return "power"
        case .wifi: return "network"
        case .devices: return "bluetooth"
        case .ports: return "ports"
        case .clipboard: return "clipboard"
        case .playing: return "notch"
        case .timer: return "haptics"
        case .awake: return "awake"
        case .lid: return "hinge"
        case .slaps: return "slap"
        case .light: return "light"
        case .pad: return "controlPad"
        case .layouts: return "windows"
        case .switches: return "widgets"
        case .everything: return "overview"
        case .pet: return "games"
        case .achievements: return "wrapped"
        case .weather: return "weather"
        case .heartbeat: return "body"
        }
    }
    /// What a click on the widget itself does.
    public func link(_ s: WidgetSnapshot, size: WidgetSize) -> URL? {
        if self == .timer, size == .small, (s.timerEnd ?? .distantPast) < Date() { return URL(string: "tactile://do/timer/25?k=\(s.key)") }
        if self == .pet, size == .small || s.pet?.on != true { return URL(string: "tactile://do/pet/\(s.pet?.on == true ? "pat" : "on")?k=\(s.key)") }
        return URL(string: "tactile://page/\(page)")
    }
    /// These change because something happened, so they are refreshed at once; the others wait their turn.
    public var eventful: Bool { [.clipboard, .playing, .timer, .awake, .slaps, .pad, .switches, .ports, .achievements, .weather, .heartbeat].contains(self) }
}
