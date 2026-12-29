import SwiftUI

/// One tool of a part of the Mac. A place holds one page, or a few about the same thing, with tabs between them.
enum Place: String, CaseIterable, Identifiable {
    case mac, desk
    case notch, windows, launcher, switcher, clipboard, wallpaper
    case pad, fingers, haptics, mouse, keyboard
    case slap, lid, motion
    case mixer, voice, focus
    case capture, displays, calls, camera
    case stats, battery, fans, storage, connections, files, security
    case booth, games, wrapped
    case general, look, menuWidgets

    var id: String { rawValue }

    /// Every page is in exactly one place.
    var parts: [Page] {
        switch self {
        case .mac: return [.overview]
        case .desk: return [.desk]
        case .notch: return [.notch]
        case .windows: return [.windows, .tweaks]
        case .launcher: return [.launcher]
        case .switcher: return [.switcher]
        case .clipboard: return [.clipboard]
        case .wallpaper: return [.wallpaper, .weather]
        case .pad: return [.controlPad]
        case .fingers: return [.fingers]
        case .haptics: return [.haptics, .force]
        case .mouse: return [.mouse]
        case .keyboard: return [.keyboard]
        case .slap: return [.slap]
        case .lid: return MacKind.here.laptop ? [.hinge, .awake] : [.awake, .hinge]
        case .motion: return [.motion, .body]
        case .mixer: return [.mixer]
        case .voice: return [.voice, .sound]
        case .focus: return [.timer, .ambience]
        case .capture: return [.capture, .scanner]
        case .displays: return [.monitors, .light]
        case .calls: return [.ring, .prompter]
        case .camera: return [.camera, .face]
        case .stats: return [.stats]
        case .battery: return [.charge, .power]
        case .fans: return [.fans, .heat]
        case .storage: return [.storage, .disks]
        case .connections: return [.ports, .bluetooth, .network]
        case .files: return [.convert, .uninstall]
        case .security: return [.guardian, .lock, .privacy]
        case .booth: return [.booth]
        case .games: return [.games]
        case .wrapped: return [.wrapped]
        case .look: return [.look]
        case .menuWidgets: return [.menuBar, .widgets]
        case .general: return [.general, .permissions, .info]
        }
    }

    var title: String {
        switch self {
        case .windows: return "Windows & Dock"
        case .wallpaper: return "Wallpaper & Weather"
        case .haptics: return "Haptics & Force"
        case .lid: return MacKind.here.laptop ? "Lid" : "Awake"
        case .motion: return "Motion & Body"
        case .voice: return "Voice & Claps"
        case .focus: return "Focus"
        case .capture: return "Capture"
        case .calls: return "Calls"
        case .camera: return "Camera & Face"
        case .battery: return "Battery"
        case .fans: return "Fans & Heat"
        case .storage: return "Storage & Drives"
        case .connections: return "Connections"
        case .files: return "Files & Apps"
        case .security: return "Security"
        case .menuWidgets: return "Menu Bar & Widgets"
        case .general: return "Settings"
        default: return parts[0].title
        }
    }
    var symbol: String {
        switch self {
        case .lid: return MacKind.here.laptop ? "laptopcomputer" : "cup.and.saucer.fill"
        case .focus: return "timer"
        case .connections: return "cable.connector"
        case .files: return "shippingbox.fill"
        case .calls: return "video.fill"
        default: return parts[0].symbol
        }
    }
    var tint: Color { parts[0].tint }

    /// What it does, in a few words.
    var line: String {
        switch self {
        case .mac: return "How it is doing, and every switch"
        case .desk: return "Everything on it, to arrange and walk around"
        case .notch: return "Music, timers and files at the top of the screen"
        case .windows: return "Snap windows, Dock previews, faster animations"
        case .launcher: return "Apps, files, sums and units in one box"
        case .switcher: return "Every window, with a picture"
        case .clipboard: return "Everything you copied"
        case .wallpaper: return "A moving desktop, with rain or snow"
        case .pad: return "Hold a key and the trackpad has buttons"
        case .fingers: return "Secret squeeze, handwriting, app wheel"
        case .haptics: return "Feel your gestures, weigh small things"
        case .mouse: return "Scrolling, pointer speed and buttons"
        case .keyboard: return "Typing sounds, key lights, hold ⌘Q"
        case .slap: return "Slap or knock on your Mac to do things"
        case .lid: return "Do things with the lid, or work with it shut"
        case .motion: return "Tilt to scroll, heartbeat, drop log"
        case .mixer: return "A volume and equaliser for each app"
        case .voice: return "Dictation, voice changer, claps"
        case .focus: return "Timer, breaks, posture and calm sounds"
        case .capture: return "Screenshots, scans and QR codes"
        case .displays: return "Monitor brightness, dark mode by daylight"
        case .calls: return "A ring light and a teleprompter"
        case .camera: return "Hand gestures, head pointer, eye distance"
        case .stats: return "Processor, memory, network, apps"
        case .battery: return "Charge limit, history and health"
        case .fans: return "Set the fans, watch the temperature"
        case .storage: return "Clean up, and look after your drives"
        case .connections: return "Ports, Bluetooth and Wi‑Fi"
        case .files: return "Convert files, remove apps"
        case .security: return "Alarm, automatic locks, app lock"
        case .booth: return "Photo strips and a picture a day"
        case .games: return "A pet and games in the notch"
        case .wrapped: return "Your year, and achievements"
        case .look: return "Colours, corners and effects"
        case .menuWidgets: return "Stats in the menu bar, widgets on the desktop"
        case .general: return "Start at login, updates, permissions"
        }
    }

    // MARK: Groups

    /// The tools, by the part of the Mac they belong to.
    static let groups: [(String, [Place])] = MacSpot.around.map { ($0.title, $0.places) }
    /// First, and last.
    static let top: [Place] = [.mac, .desk, .wrapped], bottom: [Place] = [.general, .look, .menuWidgets]
    static let features = groups.flatMap(\.1)

    static func of(_ p: Page) -> Place { home[p] ?? .mac }
    private static let home = Dictionary(uniqueKeysWithValues: allCases.flatMap { x in x.parts.map { ($0, x) } })

    var switches: [Feature] { FeatureBoard.all.filter { parts.contains($0.page) } }
    /// Something in it is switched on.
    func on(_ c: Config) -> Bool { switches.contains { $0.get(c) } }
}

extension Page {
    var place: Place { Place.of(self) }

    /// Its tab, where a place has more than one page.
    var tab: String {
        switch self {
        case .windows: return "Windows"
        case .tweaks: return "Animations"
        case .wallpaper: return "Wallpaper"
        case .weather: return "Weather"
        case .haptics: return "Haptics"
        case .force: return "Force"
        case .awake: return "Awake"
        case .motion: return "Motion"
        case .body: return "Body"
        case .voice: return "Voice"
        case .sound: return "Claps & Noise"
        case .timer: return "Timer & Breaks"
        case .ambience: return "Sounds"
        case .light: return "Room Light"
        case .face: return "Head & Face"
        case .ports: return "Ports"
        case .network: return "Wi‑Fi"
        case .guardian: return "Alarm & Locks"
        case .lock: return "App Lock"
        case .disks: return "Drives"
        default: return title
        }
    }

    static let sections: [(String, [Page])] = [("", Place.top.flatMap(\.parts))] + Place.groups.map { ($0.0, $0.1.flatMap(\.parts)) } + [("Settings", Place.bottom.flatMap(\.parts))]
}
