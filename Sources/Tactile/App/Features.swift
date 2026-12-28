import Foundation

/// What "All off" switched off, to bring back later.
struct RestConfig: Codable, Equatable {
    var ids: [String] = []
    /// How the fans were set.
    var fans = FanMode.curve
}

/// One switch on the dashboard.
struct Feature: Identifiable {
    let id: String, name: String, symbol: String, page: Page
    let get: (Config) -> Bool
    let set: (inout Config, Bool) -> Void

    init(_ id: String, _ name: String, _ symbol: String, _ page: Page, _ path: WritableKeyPath<Config, Bool>) {
        self.init(id, name, symbol, page, get: { $0[keyPath: path] }, set: { $0[keyPath: path] = $1 })
    }
    init(_ id: String, _ name: String, _ symbol: String, _ page: Page, get: @escaping (Config) -> Bool, set: @escaping (inout Config, Bool) -> Void) {
        self.id = id; self.name = name; self.symbol = symbol; self.page = page; self.get = get; self.set = set
    }
}

/// Every feature that can be on or off, in one place.
enum FeatureBoard {
    static let groups: [(name: String, features: [Feature])] = [
        ("Desk", [
            Feature("launcher", "Launcher", "text.magnifyingglass", .launcher, \.launcher.enabled),
            Feature("switcher", "Switcher", "macwindow.on.rectangle", .switcher, \.switcher.enabled),
            Feature("clipboard", "Clipboard history", "doc.on.clipboard.fill", .clipboard, \.clipboard.enabled),
            Feature("layouts", "Snap layouts", "rectangle.split.2x2.fill", .windows, \.windows.snapLayouts),
            Feature("edges", "Snap to edges", "rectangle.lefthalf.filled", .windows, \.windows.edgeSnap),
            Feature("shortcuts", "Window shortcuts", "command", .windows, \.windows.shortcuts),
            Feature("mouse", "Mouse & scroll", "computermouse.fill", .mouse, \.mouse.enabled),
            Feature("eq", "Equaliser", "slider.vertical.3", .mixer, \.mixer.eqOn),
            Feature("hider", "Hide menu icons", "menubar.rectangle", .menuBar, \.menuBar.hiderEnabled),
        ]),
        ("Notch", [
            Feature("notch", "Notch", "rectangle.topthird.inset.filled", .notch, \.notch.enabled),
            Feature("hud", "Volume & brightness", "speaker.wave.2.fill", .notch, \.notch.hud),
            Feature("music", "Now playing", "music.note", .notch, \.notch.musicActivity),
            Feature("agents", "AI agents", "sparkles", .notch, \.agents.enabled),
            Feature("charger", "Charger", "powerplug.fill", .notch, \.notch.batteryActivity),
            Feature("devices", "Bluetooth devices", "dot.radiowaves.left.and.right", .bluetooth, \.bluetooth.connectActivity),
            Feature("ports", "Things plugged in", "cable.connector", .ports, \.notch.portActivity),
            Feature("speed", "Network speed", "arrow.up.arrow.down", .network, \.network.speedInNotch),
            Feature("disk", "Disk light", "internaldrive.fill", .disks, \.disks.notchLED),
        ]),
        ("Trackpad & lid", [
            Feature("pad", "Control Pad", "rectangle.and.hand.point.up.left.fill", .controlPad, \.enabled),
            Feature("haptics", "Feel gestures", "waveform.path", .haptics, \.gestures.enabled),
            Feature("slap", "Slap", "hand.raised.fill", .slap, \.slap.enabled),
            Feature("knock", "Knock codes", "hand.tap.fill", .knock, \.knock.enabled),
            Feature("motion", "Motion controls", "gyroscope", .motion, \.motion.enabled),
            Feature("angle", "Lid angle", "angle", .hinge, \.hinge.angleOverlay),
            Feature("fade", "Fade with the lid", "laptopcomputer", .hinge, \.hinge.fade),
            Feature("creak", "Creaky hinge", "door.left.hand.open", .hinge, \.hinge.creak),
            Feature("breaks", "Break reminders", "timer", .hinge, \.hinge.breakReminder),
        ]),
        ("Power & safety", [
            Feature("limit", "Charge limit", "battery.75percent", .charge, \.charge.enabled),
            Feature("low", "Low battery alert", "heart.slash.fill", .charge, \.charge.low.enabled),
            Feature("fans", "Fan control", "fan.fill", .fans, get: { $0.fans.mode != .auto }, set: { c, on in
                if on { if c.fans.mode == .auto { c.fans.mode = c.rest.fans == .auto ? .curve : c.rest.fans } }
                else if c.fans.mode != .auto { c.rest.fans = c.fans.mode; c.fans.mode = .auto }
            }),
            Feature("heat", "Heat warning", "thermometer.high", .power, \.power.thermalAlerts),
            Feature("lid", "Closed-lid mode", "cup.and.saucer.fill", .awake, \.awake.closedLid),
            Feature("alarm", "Theft alarm", "lock.shield.fill", .motion, \.motion.alarmEnabled),
        ]),
        ("Camera & sound", [
            Feature("away", "When I walk away", "figure.walk", .camera, \.camera.presence),
            Feature("hands", "Hand gestures", "hand.wave.fill", .camera, \.camera.gestures),
            Feature("posture", "Posture reminders", "figure.seated.side", .camera, \.camera.posture),
            Feature("claps", "Claps & whistles", "waveform", .sound, \.audio.micEnabled),
        ]),
        ("Look", [
            Feature("wallpaper", "Live Wallpaper", "sparkles.tv.fill", .wallpaper, \.wallpaper.enabled),
            Feature("alive", "Alive", "wand.and.stars", .look, \.alive.enabled),
            Feature("dark", "Auto Dark Mode", "sun.max.fill", .light, \.light.autoDark),
        ]),
    ]
    static let all = groups.flatMap(\.features)

    static func on(_ c: Config) -> Int { all.filter { $0.get(c) }.count }
    /// Switched off by "All off" and still off.
    static func resting(_ c: Config) -> [Feature] { all.filter { c.rest.ids.contains($0.id) && !$0.get(c) } }

    static func set(_ f: Feature, _ v: Bool, _ c: inout Config) {
        f.set(&c, v)
        c.rest.ids.removeAll { $0 == f.id } // a choice made by hand stands
    }
    static func allOff(_ c: inout Config) {
        let on = all.filter { $0.get(c) }, before = resting(c)
        guard !on.isEmpty else { return }
        on.forEach { $0.set(&c, false) }
        c.rest.ids = all.map(\.id).filter { id in (on + before).contains { $0.id == id } }
    }
    static func backOn(_ c: inout Config) {
        resting(c).forEach { $0.set(&c, true) }
        c.rest.ids = []
    }

    /// Groups over columns, as even as they go, in reading order.
    static func columns(_ n: Int) -> [[Int]] {
        var out = Array(repeating: [Int](), count: max(n, 1)), tall = Array(repeating: 0, count: max(n, 1))
        for (i, g) in groups.enumerated() {
            let k = tall.indices.min { tall[$0] < tall[$1] }!
            out[k].append(i); tall[k] += g.features.count + 2
        }
        return out
    }
}
