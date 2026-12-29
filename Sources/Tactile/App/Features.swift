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
    private static let source: [(name: String, features: [Feature])] = [
        ("Desktop", [
            Feature("launcher", "Launcher", "text.magnifyingglass", .launcher, \.launcher.enabled),
            Feature("switcher", "Switcher", "macwindow.on.rectangle", .switcher, \.switcher.enabled),
            Feature("clipboard", "Clipboard history", "doc.on.clipboard.fill", .clipboard, \.clipboard.enabled),
            Feature("layouts", "Snap layouts", "rectangle.split.2x2.fill", .windows, \.windows.snapLayouts),
            Feature("edges", "Snap to edges", "rectangle.lefthalf.filled", .windows, \.windows.edgeSnap),
            Feature("shortcuts", "Window shortcuts", "command", .windows, \.windows.shortcuts),
            Feature("dock", "Dock previews", "dock.rectangle", .windows, \.tools.dockPreviews),
            Feature("green", "Smarter green button", "arrow.up.left.and.arrow.down.right", .windows, \.tools.greenButton),
            Feature("wallpaper", "Live Wallpaper", "sparkles.tv.fill", .wallpaper, \.wallpaper.enabled),
            Feature("saver", "Screen Saver", "moon.stars.fill", .wallpaper, \.wallpaper.saver),
            Feature("weather", "Desktop weather", "cloud.rain.fill", .weather, \.fun.weather),
        ]),
        ("Notch", [
            Feature("notch", "Notch", "rectangle.topthird.inset.filled", .notch, \.notch.enabled),
            Feature("hud", "Volume & brightness", "speaker.wave.2.fill", .notch, \.notch.hud),
            Feature("music", "Now playing", "music.note", .notch, \.notch.musicActivity),
            Feature("agents", "AI agents", "sparkles", .notch, \.agents.enabled),
            Feature("charger", "Charger", "powerplug.fill", .notch, \.notch.batteryActivity),
            Feature("devices", "Bluetooth devices", "dot.radiowaves.left.and.right", .notch, \.bluetooth.connectActivity),
            Feature("ports", "Things plugged in", "cable.connector", .notch, \.notch.portActivity),
            Feature("speed", "Network speed", "arrow.up.arrow.down", .notch, \.network.speedInNotch),
            Feature("disk", "Disk light", "internaldrive.fill", .notch, \.disks.notchLED),
            Feature("pet", "Notch pet", "pawprint.fill", .games, \.fun.pet),
        ]),
        ("Trackpad & keys", [
            Feature("pad", "Control Pad", "rectangle.and.hand.point.up.left.fill", .controlPad, \.enabled),
            Feature("haptics", "Feel gestures", "waveform.path", .haptics, \.gestures.enabled),
            Feature("squeeze", "Secret squeeze", "hand.pinch.fill", .fingers, \.fingers.squeeze),
            Feature("wheel", "App wheel", "circle.grid.cross.fill", .fingers, \.fingers.wheel),
            Feature("compass", "Haptic compass", "ruler.fill", .fingers, \.fingers.compass),
            Feature("mouse", "Mouse & scroll", "computermouse.fill", .mouse, \.mouse.enabled),
            Feature("typing", "Typing sounds", "keyboard.fill", .keyboard, \.keyboard.sounds),
            Feature("keylights", "Key light show", "light.max", .keyboard, \.keyboard.lights),
            Feature("holdquit", "Hold ⌘Q to quit", "hand.tap.fill", .keyboard, \.keyboard.holdQuit),
            Feature("showkeys", "Show my keys", "command.square.fill", .keyboard, \.keyboard.showKeys),
            Feature("keyforce", "Typing force", "scalemass.fill", .keyboard, \.keyboard.force),
        ]),
        ("Lid & motion", [
            Feature("slap", "Slap", "hand.raised.fill", .slap, \.slap.enabled),
            Feature("knock", "Knock codes", "hand.tap.fill", .slap, \.knock.enabled),
            Feature("angle", "Lid angle", "angle", .hinge, \.hinge.angleOverlay),
            Feature("fade", "Fade with the lid", "laptopcomputer", .hinge, \.hinge.fade),
            Feature("creak", "Creaky hinge", "door.left.hand.open", .hinge, \.hinge.creak),
            Feature("lid", "Closed-lid mode", "cup.and.saucer.fill", .awake, \.awake.closedLid),
            Feature("motion", "Motion controls", "gyroscope", .motion, \.motion.enabled),
            Feature("drops", "Drop log", "arrow.down.to.line", .body, \.body.drops),
            Feature("bumpy", "Bumpy ride", "bus.fill", .body, \.body.bumpy),
        ]),
        ("Sound & focus", [
            Feature("eq", "Equaliser", "slider.vertical.3", .mixer, \.mixer.eqOn),
            Feature("dictation", "Dictation", "mic.fill", .voice, \.voice.dictation),
            Feature("voice", "Voice changer", "waveform.and.mic", .voice, \.voice.changer),
            Feature("claps", "Claps & whistles", "waveform", .sound, \.audio.micEnabled),
            Feature("ambience", "Focus sounds", "headphones", .ambience, \.ambience.on),
            Feature("breaks", "Break reminders", "timer", .timer, \.hinge.breakReminder),
            Feature("posture", "Posture reminders", "figure.seated.side", .timer, \.camera.posture),
        ]),
        ("Screen & camera", [
            Feature("shots", "Screenshot shortcuts", "camera.viewfinder", .capture, \.capture.shortcuts),
            Feature("monitorkeys", "Keys for monitors", "display.2", .monitors, \.monitors.keys),
            Feature("dark", "Auto Dark Mode", "sun.max.fill", .light, \.light.autoDark),
            Feature("hands", "Hand gestures", "hand.wave.fill", .camera, \.camera.gestures),
            Feature("behind", "Someone behind me", "person.2.fill", .face, \.face.behind),
            Feature("eyes", "Eye distance", "eye.fill", .face, \.face.distance),
            Feature("nod", "Nod and shake", "airpods.pro", .face, \.face.headphones),
        ]),
        ("Mac care", [
            Feature("limit", "Charge limit", "battery.75percent", .charge, \.charge.enabled),
            Feature("low", "Low battery alert", "heart.slash.fill", .charge, \.charge.low.enabled),
            Feature("fans", "Fan control", "fan.fill", .fans, get: { $0.fans.mode != .auto }, set: { c, on in
                if on { if c.fans.mode == .auto { c.fans.mode = c.rest.fans == .auto ? .curve : c.rest.fans } }
                else if c.fans.mode != .auto { c.rest.fans = c.fans.mode; c.fans.mode = .auto }
            }),
            Feature("heat", "Heat warning", "thermometer.high", .heat, \.power.thermalAlerts),
            Feature("wifi", "New on my Wi‑Fi", "wifi.exclamationmark", .network, \.tools.watchWifi),
            Feature("ejectlid", "Eject with the lid", "eject.fill", .disks, \.tools.ejectOnLid),
        ]),
        ("Security", [
            Feature("alarm", "Theft alarm", "lock.shield.fill", .guardian, \.motion.alarmEnabled),
            Feature("away", "When I walk away", "figure.walk", .guardian, \.camera.presence),
            Feature("applock", "App lock", "lock.fill", .lock, \.tools.lock),
        ]),
        ("Extras", [
            Feature("alive", "Alive", "wand.and.stars", .look, \.alive.enabled),
            Feature("hider", "Hide menu icons", "menubar.rectangle", .menuBar, \.menuBar.hiderEnabled),
            Feature("daily", "Daily picture", "face.smiling.inverse", .booth, \.booth.daily),
            Feature("tally", "Achievements", "trophy.fill", .wrapped, \.fun.tally),
        ]),
    ]
    static let all = source.flatMap(\.features)
    /// By the part of the Mac they belong to.
    static let groups: [(name: String, features: [Feature])] = (DockGroup.all.map { g in (g.title, all.filter { g.places.contains($0.page.place) }) }).filter { !$0.1.isEmpty }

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
