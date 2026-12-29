import SwiftUI

extension Page {
    /// What is on the page, in the words people look for.
    var settings: [String] {
        switch self {
        case .desk: return ["Walk around", "My devices", "Accessories", "Keycaps", "Keyboard layout", "Membrane keyboard", "Mechanical keyboard", "Mouse pad", "Desk mat", "Table", "Curved monitor", "Monitor stand", "Stickers", "Plants", "Lamp", "Device history", "Customize the 3D desk"]
        case .timer: return ["Focus timer", "Break reminders", "Posture reminders", "Slouching", "Metronome", "Tempo", "Pomodoro"]
        case .guardian: return ["Theft alarm", "Siren", "Lock when carried", "Notice when I walk away", "Lock when I leave", "Lock when a device leaves", "Proximity lock"]
        case .heat: return ["Temperature", "Temperatures", "Warn when the Mac runs hot", "Overheating", "Thermal pressure"]
        case .overview: return ["Dashboard", "Customize the dashboard", "Widgets on the dashboard", "All features", "Home", "Overview", "MacBook", "3D", "Parts of the Mac", "Turn features on and off", "All sensors"]
        case .controlPad: return ["Hold key", "Trackpad buttons", "Draw shapes", "Edge sliders", "Slider sensitivity", "Overlay size", "Magic Trackpad", "Columns and rows"]
        case .notch: return ["Tabs", "Shelf", "Calendar", "Camera mirror", "Now playing", "Volume and brightness HUD", "Virtual notch", "Look", "Shape", "Finish", "Island", "Boxes", "Bubbles", "Glass", "Hover delay", "Close delay", "Animation speed", "Width and height", "AI agents", "Live activities", "Disk activity light", "Network speed", "Charger plugged in", "Visualizer"]
        case .slap: return ["Detect slaps", "Sensitivity", "Slap sounds", "Combo announcer", "Flash the screen", "Knock codes", "Knock patterns", "Add code"]
        case .hinge: return ["Lid angle", "Fade the screen as the lid closes", "Pause music when the lid closes", "Creaky hinge sound"]
        case .launcher: return ["Search apps and files", "Calculator", "Snippets", "Web searches", "Shortcut", "Units and time zones"]
        case .switcher: return ["Switch windows", "Window previews", "Minimised windows", "Shortcut"]
        case .storage: return ["Clean up", "Free space", "Big files", "Trash", "Caches"]
        case .windows: return ["Snap layouts", "Gap between windows", "Keyboard shortcuts", "Halves and thirds", "Dock previews", "Green button"]
        case .mixer: return ["Volume of each app", "Equaliser presets", "Output device"]
        case .wallpaper: return ["Video wallpaper", "Moving background", "Follow the pointer", "Pause on battery", "Desktop picture", "Screensaver", "Screen saver", "3D desk"]
        case .ring: return ["Video call light", "Brightness", "Warmth", "Turn on with the camera", "Darken the rest"]
        case .clipboard: return ["Clipboard history", "Copied images", "Paste", "Pinned", "Never record from"]
        case .mouse: return ["Reverse scrolling", "Natural scrolling", "Acceleration", "Pointer speed", "Back and forward buttons", "Middle button", "Double clicks", "Smooth scrolling"]
        case .menuBar: return ["Stats in the menu bar", "Hide menu bar icons", "Update every", "Style and colour"]
        case .widgets: return ["Desktop widgets", "Notification Centre"]
        case .awake: return ["Keep awake", "Closed lid mode", "Prevent sleep", "External display", "Sleep on low battery", "Turn the built-in screen off"]
        case .tweaks: return ["Dock speed", "Mission Control speed", "Faster animations", "Switch Spaces", "Reduce Motion"]
        case .motion: return ["Tilt to scroll", "Lid as a dial", "Accelerometer", "Gyroscope"]
        case .light: return ["Dark Mode with the room's light", "Light sensor", "Cover the sensor"]
        case .force: return ["Weigh things", "Scale", "Pressure drawing"]
        case .sound: return ["Claps", "Whistle", "Noise meter", "Microphone", "System audio"]
        case .camera: return ["Hand gestures", "Set my posture"]
        case .haptics: return ["Vibration", "Taps for gestures", "Textures", "Morse code", "Feel the time"]
        case .stats: return ["Processor", "CPU", "Memory", "RAM", "Network speed", "Temperature", "Quit an app", "GPU"]
        case .fans: return ["Fan speed", "Cooling", "Fan curve", "Fan music"]
        case .charge: return ["Battery", "Charge limit", "Low battery alert", "Breaking heart", "Remind me to charge", "Charge to 100% once", "Be full in the morning", "Pause charging when hot", "Battery health and cycles"]
        case .ports: return ["USB", "Charger", "Connected devices", "Cable speed"]
        case .power: return ["Battery power", "Watts", "Battery history", "Charger check"]
        case .bluetooth: return ["AirPods", "Device battery levels", "Find lost AirPods"]
        case .network: return ["Signal", "Wi-Fi", "Places", "Network speed", "Signal map", "Who's on my Wi-Fi", "What is this app sending"]
        case .disks: return ["Drives", "SSD health", "Eject everything", "Drive doctor", "Speed test"]
        case .look: return ["Colour", "Theme", "Dark and light", "Accent colour", "Corners", "Big letters", "Alive", "Effects"] + AliveStyle.allCases.map(\.label)
        case .general: return ["Launch at login", "Updates", "Reset everything", "Config file", "Version"]
        case .capture: return ["Screenshot", "Long screenshot", "Scrolling capture", "Copy text from the screen", "OCR", "Blur and arrows", "Pin to screen", "Colour picker", "Measure pixels", "Ruler"]
        case .monitors: return ["External monitor brightness", "Monitor volume", "Extra bright", "HDR", "DDC"]
        case .prompter: return ["Script", "Scroll speed", "Read a speech"]
        case .keyboard: return ["Typing sounds", "Key light show", "Keyboard light", "Keyboard backlight", "Hold ⌘Q to quit", "Show my keys", "On-screen keyboard", "Typing force", "Keycaps"]
        case .voice: return ["Dictation", "Speech to text", "Voice changer", "Virtual microphone"]
        case .ambience: return ["Rain", "Café", "Fire", "White noise", "Waves"]
        case .scanner: return ["Scan documents", "PDF", "QR code reader", "Barcode"]
        case .convert: return ["Change file type", "Shrink images", "Compress video", "PDF to pictures", "Word to PDF", "GIF", "HEIC to JPEG"]
        case .uninstall: return ["Remove apps", "Leftover files"]
        case .lock: return ["Touch ID", "Lock an app"]
        case .privacy: return ["Which apps can see my screen", "Permission check-up", "Microphone and camera access"]
        case .body: return ["Heartbeat", "Pulse", "Drop log", "Bumps and falls", "Bumpy ride"]
        case .fingers: return ["Secret squeeze", "Secret note", "Handwriting to text", "App wheel", "Five fingers", "Haptic compass", "Line up windows"]
        case .face: return ["Someone behind you", "Eye distance", "Head pointer", "Air drawing", "Nod and shake", "AirPods head control"]
        case .booth: return ["Photo strip", "Daily photo", "Face time-lapse"]
        case .games: return ["Notch pet", "Jumping game", "Tennis", "Snake", "Rock paper scissors", "Air hockey"]
        case .weather: return ["Rain on the screen", "Snow", "Leaves"]
        case .wrapped: return ["Year in review", "Achievements", "Badges", "Statistics about me"]
        case .permissions: return ["Accessibility", "Screen Recording", "Camera access", "Microphone access", "Location access"]
        case .info: return ["About", "Licence", "License", "Legal", "Disclaimer", "Warranty", "Privacy", "Data", "Trademarks"]
        }
    }
}

/// The field of the search.
struct SidebarSearchField: View {
    @Binding var text: String
    @FocusState.Binding var focused: Bool
    let move: (Int) -> Void
    let open: () -> Void
    var leave: () -> Void = {}

    var body: some View {
        HStack(spacing: 7) {
            TextField("Search", text: $text, prompt: Text(""))
                .textFieldStyle(.plain).font(.system(size: 14, weight: .medium)).foregroundStyle(.white).tint(Dawn.tangerine).focused($focused)
                // its own hint: macOS writes one for a light window
                .background(alignment: .leading) { if text.isEmpty { Text("Search").font(.system(size: 14, weight: .medium)).foregroundStyle(.white.faint(0.55)).allowsHitTesting(false).accessibilityHidden(true) } }
                .onSubmit { open(); focused = true }
                .onKeyPress(.downArrow) { move(1); return .handled }
                .onKeyPress(.upArrow) { move(-1); return .handled }
                .onKeyPress(.escape) { if text.isEmpty { leave() } else { text = "" }; return .handled }
            if !text.isEmpty {
                Button { text = ""; focused = true } label: { Image(systemName: "xmark.circle.fill").font(.system(size: 13)).foregroundStyle(.white.faint(0.6)).contentShape(Circle()) }
                    .buttonStyle(.plain).accessibilityLabel("Clear the search")
            }
        }
        .padding(.leading, 18).padding(.trailing, 14).frame(height: 44).modifier(BarGlass(shape: Capsule(style: .continuous), deep: true))
        .overlay(Capsule(style: .continuous).strokeBorder(Dawn.tangerine.opacity(focused ? 0.9 : 0), lineWidth: 1.5).allowsHitTesting(false))
        .contentShape(Capsule()).onTapGesture { focused = true }
    }
}
