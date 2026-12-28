import SwiftUI

/// Finds a page by its name or by a setting on it.
enum PageSearch {
    struct Hit: Equatable, Identifiable {
        let page: Page
        /// The setting that matched, when the name of the page didn't.
        let setting: String?
        var id: Page { page }
    }

    static func find(_ text: String) -> [Hit] {
        let q = Matcher.fold(text.trimmingCharacters(in: .whitespacesAndNewlines))
        guard !q.isEmpty else { return [] }
        var hits: [(Hit, Double, Int)] = []
        for (n, p) in Page.sections.flatMap(\.1).enumerated() {
            let name = Matcher.score(q, Matcher.fold(p.title)) ?? 0
            // letters picked out of a long name find too much there: a setting has to hold what was typed
            let best = p.settings.compactMap { s in Matcher.score(q, Matcher.fold(s)).flatMap { $0 >= 0.55 ? (s, $0 * 0.93) : nil } }.max { $0.1 < $1.1 }
            if name > 0, name >= (best?.1 ?? 0) || name >= 0.6 { hits.append((Hit(page: p, setting: nil), name, n)) } else if let b = best { hits.append((Hit(page: p, setting: b.0), b.1, n)) }
        }
        return hits.sorted { $0.1 == $1.1 ? $0.2 < $1.2 : $0.1 > $1.1 }.map(\.0)
    }
}

extension Page {
    /// What is on the page, in the words people look for.
    var settings: [String] {
        switch self {
        case .overview: return ["Home", "Overview", "Turn features on and off", "All sensors"]
        case .controlPad: return ["Hold key", "Trackpad buttons", "Draw shapes", "Edge sliders", "Slider sensitivity", "Overlay size", "Magic Trackpad", "Columns and rows"]
        case .notch: return ["Tabs", "Shelf", "Calendar", "Camera mirror", "Now playing", "Volume and brightness HUD", "Virtual notch", "Hover delay", "Width and height", "AI agents", "Live activities", "Charger plugged in", "Visualizer"]
        case .slap: return ["Detect slaps", "Sensitivity", "Slap sounds", "Combo announcer", "Flash the screen"]
        case .knock: return ["Knock patterns", "Add code"]
        case .hinge: return ["Lid angle", "Fade the screen as the lid closes", "Pause music when the lid closes", "Creaky hinge sound", "Break reminders", "Posture"]
        case .launcher: return ["Search apps and files", "Calculator", "Snippets", "Web searches", "Shortcut", "Units and time zones"]
        case .switcher: return ["Switch windows", "Window previews", "Minimised windows", "Shortcut"]
        case .storage: return ["Clean up", "Free space", "Big files", "Trash", "Caches"]
        case .windows: return ["Snap layouts", "Gap between windows", "Keyboard shortcuts", "Halves and thirds"]
        case .mixer: return ["Volume of each app", "Equaliser presets", "Output device"]
        case .wallpaper: return ["Video wallpaper", "Moving background", "Follow the pointer", "Pause on battery", "Desktop picture"]
        case .ring: return ["Video call light", "Brightness", "Warmth", "Turn on with the camera", "Darken the rest"]
        case .clipboard: return ["Clipboard history", "Copied images", "Paste", "Pinned", "Never record from"]
        case .mouse: return ["Reverse scrolling", "Natural scrolling", "Acceleration", "Pointer speed", "Back and forward buttons", "Middle button", "Double clicks", "Smooth scrolling"]
        case .menuBar: return ["Stats in the menu bar", "Hide menu bar icons", "Update every", "Style and colour"]
        case .widgets: return ["Desktop widgets", "Notification Centre"]
        case .awake: return ["Keep awake", "Closed lid mode", "Prevent sleep", "External display", "Sleep on low battery", "Turn the built-in screen off"]
        case .tweaks: return ["Dock speed", "Mission Control speed", "Faster animations", "Switch Spaces", "Reduce Motion"]
        case .motion: return ["Theft alarm", "Tilt to scroll", "Lid as a dial", "Lock when carried", "Accelerometer", "Gyroscope"]
        case .light: return ["Dark Mode with the room's light", "Light sensor", "Cover the sensor"]
        case .force: return ["Weigh things", "Scale", "Pressure drawing"]
        case .sound: return ["Claps", "Whistle", "Noise meter", "Microphone", "System audio"]
        case .camera: return ["Posture reminders", "Hand gestures", "Notice when I walk away", "Lock when I leave"]
        case .haptics: return ["Vibration", "Taps for gestures", "Textures", "Metronome", "Focus timer", "Keyboard light", "Morse code"]
        case .stats: return ["Processor", "CPU", "Memory", "RAM", "Network speed", "Temperature", "Quit an app", "GPU"]
        case .fans: return ["Fan speed", "Cooling", "Fan curve"]
        case .charge: return ["Battery", "Charge limit", "Low battery alert", "Breaking heart", "Remind me to charge", "Charge to 100% once", "Be full in the morning", "Pause charging when hot", "Battery health and cycles"]
        case .ports: return ["USB", "Charger", "Connected devices", "Cable speed"]
        case .power: return ["Battery power", "Watts", "Temperatures", "Warn when the Mac runs hot", "Battery history"]
        case .bluetooth: return ["AirPods", "Device battery levels", "Lock when a device leaves"]
        case .network: return ["Signal", "Wi-Fi", "Places", "Network speed", "Signal map"]
        case .disks: return ["Drives", "SSD health", "Disk activity light"]
        case .look: return ["Theme", "Dark and light", "Accent colour", "Corners", "Big letters", "Compact sidebar", "Alive", "Effects"] + AliveStyle.allCases.map(\.label)
        case .general: return ["Launch at login", "Updates", "Reset everything", "Config file", "Version"]
        case .permissions: return ["Accessibility", "Screen Recording", "Camera access", "Microphone access", "Location access"]
        }
    }
}

/// The field on top of the sidebar.
struct SidebarSearchField: View {
    @Binding var text: String
    @FocusState.Binding var focused: Bool
    let move: (Int) -> Void
    let open: () -> Void

    var body: some View {
        HStack(spacing: 7) {
            Image(systemName: "magnifyingglass").font(.system(size: 12, weight: .bold)).foregroundStyle(.white.faint(focused ? 0.9 : 0.55))
            TextField("Search", text: $text, prompt: Text(""))
                .textFieldStyle(.plain).font(.system(size: 13, weight: .medium)).foregroundStyle(.white).tint(Dawn.tangerine).focused($focused)
                // its own hint: macOS writes one for a light window
                .background(alignment: .leading) { if text.isEmpty { Text("Search").font(.system(size: 13, weight: .medium)).foregroundStyle(.white.faint(0.55)).allowsHitTesting(false).accessibilityHidden(true) } }
                .onSubmit { open(); focused = true }
                .onKeyPress(.downArrow) { move(1); return .handled }
                .onKeyPress(.upArrow) { move(-1); return .handled }
                .onKeyPress(.escape) { if text.isEmpty { focused = false } else { text = "" }; return .handled }
            if !text.isEmpty {
                Button { text = ""; focused = true } label: { Image(systemName: "xmark.circle.fill").font(.system(size: 13)).foregroundStyle(.white.faint(0.6)).contentShape(Circle()) }
                    .buttonStyle(.plain).accessibilityLabel("Clear the search")
            }
        }
        .padding(.horizontal, 10).frame(height: 32)
        .background(RoundedRectangle(cornerRadius: corner(11), style: .continuous).fill(.white.opacity(focused ? 0.16 : 0.1)))
        .overlay(RoundedRectangle(cornerRadius: corner(11), style: .continuous).strokeBorder(Dawn.tangerine.opacity(focused ? 0.9 : 0), lineWidth: 1.5))
        .contentShape(Rectangle()).onTapGesture { focused = true }
        .background { Button("Search") { focused = true }.keyboardShortcut("f", modifiers: .command).opacity(0).accessibilityHidden(true) }
        .padding(.horizontal, 10).padding(.bottom, 8)
    }
}
