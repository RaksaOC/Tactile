import SwiftUI

/// One setting that was just changed: the Mac's screen plays what it does, and goes back to its page.
struct MacMoment {
    let path: String
    var old: Config
    var began: Double, until: Double
    /// It was switched off.
    var off = false
    /// For what is not one of Tactile's own settings.
    var shows: Act?
    func act(_ c: Config) -> Act? { shows ?? Self.act(path, c) }

    /// What there is to see.
    indirect enum Act {
        /// The usual picture of a place already shows it.
        case own(Place)
        /// Drops out of the notch.
        case notch(String, String, String)
        case low
        /// A value moves from what it was to what it is.
        case dial(String, Double, String)
        /// Keys go down, and something comes of it.
        case keys([String], String, String)
        /// A movement, and what it does.
        case hand(String, String, String)
        case sound(String, String)
        case buzz(String, HapticPattern?, String)
        /// The lid goes down and up again.
        case lid(String, String)
        /// The hands turn until it is time.
        case clock(Double, String, String)
        /// Rows, and the one it is about.
        case rows(String, [(String, String)], String)
        case scroll(CGFloat, CGFloat, Double, String)
        case pointer(Pointer, Double)
        case lock(String, String, Bool)
        case snap(Snap)
        case hover
        case glow(KeyLightStyle)
        case board
        case taps([Int], String, String)
        case ink(Double)
        case curve(String)
        case day
        case saver
        case script
        case sky
        case panel
        case widget
        case dock(String)
        case tidy
        case shake(String, Double, String)
        case typing(String, String)
    }
    enum Pointer { case speed, still, gone, click, ring }
    enum Snap { case edge, sizes, bar, assist, flow, back, keys, full }

    /// Not to be seen: notes the app keeps for itself, and the desk, which is in 3D already.
    static func quiet(_ p: String) -> Bool { ["dashboard", "desk.", "rest.", "updates.later", "tools.knownDevices", "capture.colours"].contains { p.hasPrefix($0) } }

    /// The setting that is different, and the main switch of its page only when nothing else is.
    static func path(_ a: Config, _ b: Config, besides main: Feature? = nil) -> String? {
        guard a != b, let x = tree(a), let y = tree(b) else { return nil }
        var l: [String] = []; walk(x, y, "", &l); l.removeAll(where: quiet)
        if l.count > 1, let main, main.get(a) != main.get(b) { var m = a; main.set(&m, main.get(b)); if let z = tree(m) { var own: [String] = []; walk(x, z, "", &own); l.removeAll { own.contains($0) } } }
        // many at once are a preset: the first says it
        return l.sorted().first
    }
    private static func tree(_ c: Config) -> [String: Any]? { (try? JSONEncoder().encode(c)).flatMap { try? JSONSerialization.jsonObject(with: $0) as? [String: Any] } }
    private static func walk(_ a: [String: Any], _ b: [String: Any], _ at: String, _ l: inout [String]) {
        for k in Set(a.keys).union(b.keys) {
            let p = at.isEmpty ? k : at + "." + k
            if let x = a[k] as? [String: Any], let y = b[k] as? [String: Any], x["kind"] == nil { walk(x, y, p, &l) } else if (a[k] as? NSObject) != (b[k] as? NSObject) { l.append(p) }
        }
    }
    /// Every setting there is, for the test.
    static func leaves(_ c: Config = Config()) -> [String] { var l: [String] = []; func go(_ d: [String: Any], _ at: String) { for (k, v) in d { let p = at.isEmpty ? k : at + "." + k; if let x = v as? [String: Any], x["kind"] == nil, !x.isEmpty { go(x, p) } else { l.append(p) } } }; if let t = tree(c) { go(t, "") }; return l.sorted() }
    static func value(_ p: String, _ c: Config) -> Any? { var v: Any? = tree(c); for k in p.split(separator: ".") { v = (v as? [String: Any])?[String(k)] }; return v }
    static func set(_ p: String, _ v: Any, _ c: Config) -> Config? {
        func put(_ d: [String: Any], _ k: ArraySlice<String>) -> [String: Any] { var d = d; let f = k.first!; d[f] = k.count == 1 ? v : put(d[f] as? [String: Any] ?? [:], k.dropFirst()); return d }
        guard let t = tree(c), let d = try? JSONSerialization.data(withJSONObject: put(t, p.split(separator: ".").map(String.init)[...])) else { return nil }; return try? JSONDecoder().decode(Config.self, from: d)
    }

    // MARK: Which setting shows what

    static func act(_ p: String, _ c: Config) -> Act? {
        guard !quiet(p) else { return nil }
        let k = p.split(separator: ".").map(String.init), g = k[0], s = k.count > 1 ? k[1] : ""
        func does(_ hand: String, _ a: PadAction) -> Act { .hand(hand, a.kind.symbol, a.displayName) }
        func per(_ v: Double) -> String { "\(Int((v * 100).rounded()))%" }
        func app(_ s: String) -> String { s.split(separator: ",").last.map { $0.trimmingCharacters(in: .whitespaces) } ?? "No app" }
        func ms(_ v: Double) -> String { v < 1 ? "\(Int((v * 1000).rounded())) ms" : String(format: "%.1f s", v) }
        switch g {
        case "agents": return s == "haptic" ? .buzz("terminal.fill", .double, "Done") : .notch("terminal.fill", s == "notices" ? "Your agent is done" : "Your agent is working", s == "details" ? c.agents.details ? "3 files" : "" : "2 min")
        case "alive": return .panel
        case "ambience": return s == "volume" ? .dial("speaker.wave.2.fill", c.ambience.volume, per(c.ambience.volume)) : s == "withTimer" ? .notch("timer", "25:00", "Rain") : .own(.focus)
        case "audio":
            switch s {
            case "micEnabled": return .own(.voice)
            case "realVisualizer": return .sound("music.note", "Moves with the music")
            case "whistleEnabled", "whistleAction": return does("music.mic", c.audio.whistleAction)
            default: return does("hands.clap.fill", c.audio.clapAction)
            }
        case "awake":
            switch s {
            case "batteryFloor": return .dial("battery.25percent", c.awake.batteryFloor / 100, per(c.awake.batteryFloor / 100))
            case "heatFailsafe": return .notch("thermometer.high", "Too warm", "Goes to sleep")
            case "keepDisplayOn": return .clock(1, "display", "Stays on")
            case "autoWithDisplay": return .notch("display", "Monitor connected", "Stays awake")
            case "autoApps": return .notch("app.badge.checkmark.fill", app(c.awake.autoApps), "Stays awake")
            case "dimUnderLid": return .lid("sun.min.fill", "Screen off")
            case "noDisplay": return .lid(c.awake.noDisplay == .sleep ? "moon.zzz.fill" : "bolt.fill", c.awake.noDisplay.label)
            case "closedLidMode": return .lid("display", c.awake.closedLidMode == .always ? "Always works" : "Works with a monitor")
            default: return .lid("cup.and.saucer.fill", "Keeps working")
            }
        case "bluetooth":
            switch s {
            case "connectActivity": return .notch("airpods.pro", "AirPods connected", "84%")
            case "proximityRSSI": return .dial("antenna.radiowaves.left.and.right", (c.bluetooth.proximityRSSI + 100) / 60, "\(Int(c.bluetooth.proximityRSSI)) dB")
            case "proximityDevice": return .lock("applewatch.radiowaves.left.and.right", c.bluetooth.proximityDevice.isEmpty ? "No device" : c.bluetooth.proximityDevice, true)
            default: return .lock("applewatch.radiowaves.left.and.right", "Out of reach", true)
            }
        case "body":
            switch s {
            case "dropLimit": return .shake("exclamationmark.triangle.fill", c.body.dropLimit, String(format: "%.1f g", c.body.dropLimit))
            case "drops": return .shake("exclamationmark.triangle.fill", 1.2, "Dropped")
            default: return .buzz(s == "bumpyPointer" ? "cursorarrow" : s == "bumpyText" ? "textformat" : "hand.point.up.left.fill", .ratchet, s == "bumpyPointer" ? "Buttons you can feel" : s == "bumpyText" ? "Text you can feel" : "Bumpy screen")
            }
        case "booth": return s == "daily" || s == "dailyHour" ? .clock(c.booth.dailyHour / 12, "camera.fill", String(format: "%d:%02d", Int(c.booth.dailyHour), Int(c.booth.dailyHour * 60) % 60)) : .own(.booth)
        case "camera":
            switch s {
            case "presence", "awayAction": return .lock("figure.walk", c.camera.awayAction.label, c.camera.awayAction == .lock)
            case "awayDelay": return .clock(c.camera.awayDelay / 60, "figure.walk", "\(Int(c.camera.awayDelay)) s")
            case "posture": return .notch("figure.seated.side.right", "Sit up straight", "")
            case "palmAction": return does("hand.raised.fill", c.camera.palmAction)
            case "peaceAction": return does("hand.thumbsup.fill", c.camera.peaceAction)
            default: return .own(.camera)
            }
        case "capture":
            switch s {
            case "shortcuts": return .keys(["⌃", "⇧", "4"], "camera.viewfinder", "Capture")
            case "colourFormat": return .notch("eyedropper.halffull", c.capture.colourFormat == .hex ? "#F55D27" : c.capture.colourFormat == .rgb ? "245, 93, 39" : c.capture.colourFormat == .hsl ? "16°, 91%, 56%" : "Color(…)", c.capture.colourFormat.label)
            default: return .own(.capture)
            }
        case "charge":
            if s == "low" { return k.last == "haptic" ? .buzz("battery.25percent", .thud, "Feel it too") : k.last == "sound" ? .sound("bell.fill", c.charge.low.sound.isEmpty ? "Silent" : c.charge.low.sound) : .low }
            switch s {
            case "announce": return .notch("bolt.fill", "Charged to \(Int(c.charge.limit))%", "Holding")
            case "heat", "heatLimit": return .dial("thermometer.medium", c.charge.heatLimit / 50, "\(Int(c.charge.heatLimit))°")
            case "fullBy", "fullByMinute", "fullByDays": return .clock(Double(c.charge.fullByMinute) / 720, "battery.100percent.bolt", s == "fullByDays" ? "\(c.charge.fullByDays.count) days" : String(format: "Full by %d:%02d", c.charge.fullByMinute / 60, c.charge.fullByMinute % 60))
            default: return .own(.battery)
            }
        case "clipboard": return s == "excludedApps" ? .notch("key.fill", app(c.clipboard.excludedApps), "Not kept") : s == "hotKey" ? .keys(glyphs(c.clipboard.hotKey.label), "doc.on.clipboard.fill", "Clipboard") : .own(.clipboard)
        case "disks": return .notch("internaldrive.fill", "Drive is busy", "120 MB/s")
        case "effects": return s == "hapticTimer" ? .buzz("timer", .double, "Time is up") : s.hasPrefix("metronome") ? .taps((0..<max(c.effects.metronomeBeats, 1)).map { $0 == 0 ? 3 : 1 }, "metronome.fill", "\(Int(c.effects.metronomeBPM)) bpm") : .glow(s == "keyboardFlash" ? .spark : s == "keyboardMusicPulse" ? .beat : .glow)
        case "face":
            switch s {
            case "nod": return does("arrow.up.and.down", c.face.nod)
            case "shake": return does("arrow.left.and.right", c.face.shake)
            case "headphones": return does("airpods.pro", c.face.nod)
            case "headScroll": return .scroll(0, -1, 1, "face.smiling")
            case "pointerSpeed": return .pointer(.speed, c.face.pointerSpeed)
            case "pointerClick": return .hand(c.face.pointerClick == .mouth ? "mouth.fill" : c.face.pointerClick == .dwell ? "timer" : "nosign", "cursorarrow.click.2", c.face.pointerClick.label)
            case "inkColour", "inkWidth": return .ink(c.face.inkWidth)
            case "behindBlur": return .lock("person.2.fill", "Blurred", false)
            default: return .own(.camera)
            }
        case "fans": return s == "chargerOnly" ? .notch("powerplug.fill", "Plugged in", "Fans up") : s == "points" || s == "hottest" ? .curve(s == "hottest" ? "Hottest spot" : "Fans") : .own(.fans)
        case "fingers":
            switch s {
            case "pattern": return .taps(c.fingers.pattern.map { $0 ? 3 : 1 }, c.fingers.squeezeAction.kind.symbol, c.fingers.squeezeAction.displayName)
            case "writing": return .ink(14)
            case "writingPause": return .dial("hand.draw.fill", c.fingers.writingPause / 2, ms(c.fingers.writingPause))
            case "compass", "compassLines": return .snap(.assist)
            default: return .own(.fingers)
            }
        case "fun":
            switch s {
            case "pet", "petName": return .own(.games)
            case "achievementNews": return .notch("trophy.fill", "First slap", "New")
            case "tally": return .own(.wrapped)
            case "tallyKeys": return .dial("keyboard.fill", c.fun.tallyKeys ? 0.72 : 0, c.fun.tallyKeys ? "7,204" : "0")
            default: return .sky
            }
        case "gestures":
            func tap(_ i: String, _ h: HapticPattern) -> Act { .buzz(i, h, h.label) }
            switch s {
            case "enabled", "texture", "textureStrength": return .own(.haptics)
            case "swipeUp": return tap("arrow.up", c.gestures.swipeUp)
            case "swipeDown": return tap("arrow.down", c.gestures.swipeDown)
            case "swipeSideways": return tap("arrow.left.arrow.right", c.gestures.swipeSideways)
            case "pinch": return tap("arrow.down.right.and.arrow.up.left", c.gestures.pinch)
            case "spread": return tap("arrow.up.left.and.arrow.down.right", c.gestures.spread)
            case "spaceChanged": return tap("rectangle.on.rectangle", c.gestures.spaceChanged)
            case "appSwitched": return tap("square.stack.fill", c.gestures.appSwitched)
            case "scrollTicks": return tap("arrow.up.and.down", c.gestures.scrollTicks)
            case "scrollTickSpacing": return .dial("arrow.up.and.down", c.gestures.scrollTickSpacing / 0.3, "Every \(Int(c.gestures.scrollTickSpacing * 100)) mm")
            case "swipeDistance": return .dial("hand.draw.fill", c.gestures.swipeDistance / 0.5, per(c.gestures.swipeDistance))
            case "textureSpacing": return .dial("square.grid.4x3.fill", c.gestures.textureSpacing / 3, String(format: "%.1f×", c.gestures.textureSpacing))
            case "textureTwoFingers": return .hand("hand.draw.fill", "hand.point.up.braille.fill", c.gestures.textureTwoFingers ? "Two fingers" : "One finger")
            case "mine": return .taps(c.gestures.mine.first ?? [3, 0, 1], "hand.tap.fill", "Your own")
            default: let e = k.count > 2 ? HapticEvent(rawValue: k[2]) : nil; return tap("hand.tap.fill", e.flatMap { c.gestures.events[$0.rawValue] } ?? .medium)
            }
        case "hinge":
            switch s {
            case "angleOverlay": return .own(.lid)
            case "fade", "fadeStart", "fadeEnd": return .lid("sun.min.fill", "\(Int(c.hinge.fadeStart))° to \(Int(c.hinge.fadeEnd))°")
            case "pauseMediaOnClose": return .lid("pause.fill", "Music pauses")
            case "creak", "creakVolume": return .lid("speaker.wave.2.fill", s == "creak" ? "Creeeak" : per(c.hinge.creakVolume))
            case "closeOpenAction": return .lid(c.hinge.closeOpenAction.kind.symbol, c.hinge.closeOpenAction.displayName)
            case "angleReminder": return .notch("angle", "Open the lid more", "105°")
            default: return .clock(c.hinge.breakMinutes / 60, "figure.walk", "Break after \(Int(c.hinge.breakMinutes)) min")
            }
        case "keyboard":
            switch s {
            case "sounds", "pack", "releases": return .sound(c.keyboard.pack.symbol, s == "releases" ? "Down and up" : c.keyboard.pack.label)
            case "volume": return .dial("speaker.wave.2.fill", c.keyboard.volume, per(c.keyboard.volume))
            case "quietOnCalls": return .notch("video.fill", "On a call", "Quiet keys")
            case "lights", "lightStyle": return .glow(c.keyboard.lightStyle)
            case "holdQuit", "holdSeconds", "holdSkips": return .keys(["⌘", "Q"], "xmark.app.fill", s == "holdSkips" ? app(c.keyboard.holdSkips) : String(format: "Hold %.1f s", c.keyboard.holdSeconds))
            case "showKeys", "showOnlyShortcuts": return s == "showKeys" ? .own(.keyboard) : c.keyboard.showOnlyShortcuts ? .keys(["⌘", "K"], "keyboard.fill", "Shortcuts") : .keys(["H", "I"], "keyboard.fill", "Every key")
            case "force", "forceLimit": return .shake("hand.tap.fill", c.keyboard.forceLimit / 50, "Softer")
            default: return .board
            }
        case "knock": let f = c.knock.codes.first; return .taps(f.map { $0.pattern.split(separator: " ").flatMap { n in Array(repeating: 2, count: Int(n) ?? 1) + [0] }.dropLast() } ?? [2, 2, 0, 2], f?.action.kind.symbol ?? "hand.tap.fill", f?.action.displayName ?? "Knock")
        case "launcher":
            switch s {
            case "hotKey": return .keys(c.launcher.hotKey == .none ? ["–"] : c.launcher.hotKey == .auto ? ["Auto"] : glyphs(c.launcher.hotKey.label), "magnifyingglass", "Launcher")
            case "links": return .rows("Links", c.launcher.links.suffix(4).map { ("link", $0.name) }, c.launcher.links.last?.name ?? "")
            case "snippets": return .rows("Snippets", c.launcher.snippets.suffix(4).map { ("text.quote", $0.keyword) }, c.launcher.snippets.last?.keyword ?? "")
            default: return .own(.launcher)
            }
        case "light": return s == "coverGesture" || s == "coverAction" ? does("hand.raised.fill", c.light.coverAction) : .day
        case "look": return .panel
        case "menuBar":
            switch s {
            case "alerts": let l = k.last ?? ""; return .notch(l.hasPrefix("cpu") ? "cpu.fill" : l == "memory" ? "memorychip.fill" : "internaldrive.fill", l.hasPrefix("cpu") ? "Processor is busy" : l == "memory" ? "Memory is full" : "Disk is nearly full", l.hasPrefix("cpu") ? "\(Int(c.menuBar.alerts.cpuLevel))%" : l == "memory" ? "" : "\(Int(c.menuBar.alerts.diskLevel)) GB")
            case "hiderEnabled": return .tidy
            case "autoCollapse": return .clock(c.menuBar.autoCollapse / 60, "chevron.left", "\(Int(c.menuBar.autoCollapse)) s")
            case "interval": return .clock(c.menuBar.interval / 10, "waveform.path.ecg", String(format: "Every %.0f s", c.menuBar.interval))
            case "widgets": return .rows("Menu bar", c.menuBar.widgets.suffix(5).map { ($0.symbol, $0.label) }, c.menuBar.widgets.last?.label ?? "")
            case "showGraphs", "combined": return .rows(s == "combined" ? "One icon" : "Graphs", [("cpu", "Processor"), ("memorychip", "Memory")], "Processor")
            default: return .own(.stats)
            }
        case "mixer": if s == "apps", k.count > 2, let a = c.mixer.apps[k.dropFirst(2).dropLast(k.count > 3 ? 1 : 0).joined(separator: ".")] { return .dial(a.muted ? "speaker.slash.fill" : "speaker.wave.2.fill", a.muted ? 0 : a.volume / 1.5, a.muted ? "Muted" : per(a.volume)) }; return .own(.mixer)
        case "monitors": return s == "keys" || s == "together" ? .own(.displays) : s == "volumeKeys" ? .keys(["F11", "F12"], "speaker.wave.2.fill", "Monitor") : s == "brightOnBattery" ? .notch("battery.75percent", "On battery", c.monitors.brightOnBattery ? "Still bright" : "Normal") : .dial("sun.max.fill", c.monitors.bright ? 0.5 + c.monitors.brightness / 2 : 0.5, c.monitors.bright ? "+" + per(c.monitors.brightness) : "Normal")
        case "motion":
            switch s {
            case "alarmAutoArmOnLock": return .lock("light.beacon.max.fill", "Alarm armed", true)
            case "alarmPhoto": return .notch("camera.fill", "Photo taken", "")
            case "alarmOnUnplug": return .notch("powerplug.fill", "Unplugged", "Alarm")
            case "carryLock": return .lock("figure.walk", "Carried off", true)
            case "lapToast": return .notch("laptopcomputer", "On your lap", "")
            case "sensorKey": return .keys([c.motion.sensorKey.glyph], "gyroscope", c.motion.sensorKey.label)
            case "alarmEnabled": return .own(.security)
            case "lidDialFunction": return .hand("laptopcomputer", c.motion.lidDialFunction.symbol, c.motion.lidDialFunction.label)
            default: return .own(.motion)
            }
        case "mouse":
            let m = c.mouse
            switch s {
            case "trackpadReverseVertical": return .scroll(0, m.trackpadReverseVertical ? 1 : -1, 1, "rectangle.and.hand.point.up.left.fill")
            case "trackpadReverseHorizontal": return .scroll(m.trackpadReverseHorizontal ? 1 : -1, 0, 1, "rectangle.and.hand.point.up.left.fill")
            case "wheelReverseHorizontal": return .scroll(m.wheelReverseHorizontal ? 1 : -1, 0, 1, "computermouse.fill")
            case "wheelPixels": return .scroll(0, -1, m.wheelPixels / 60, "computermouse.fill")
            case "smoothDistance": return .scroll(0, -1, m.smoothDistance / 90, "computermouse.fill")
            case "smoothDuration": return .dial("water.waves", m.smoothDuration / 0.5, ms(m.smoothDuration))
            case "middleDragScroll": return .scroll(0, -1, 1.6, "arrow.up.and.down.and.arrow.left.and.right")
            case "modCommand": return .keys(["⌘"], "scroll.fill", m.modCommand.label)
            case "modShift": return .keys(["⇧"], "scroll.fill", m.modShift.label)
            case "modOption": return .keys(["⌥"], "scroll.fill", m.modOption.label)
            case "modControl": return .keys(["⌃"], "scroll.fill", m.modControl.label)
            case "modifiersOnTrackpad": return .keys(["⌥"], "rectangle.and.hand.point.up.left.fill", "Trackpad too")
            case "pointerMode", "pointerAcceleration", "pointerSpeed": return .pointer(.speed, s == "pointerAcceleration" ? 0.4 + m.pointerAcceleration : s == "pointerMode" ? m.pointerMode == .linear ? 0.7 : m.pointerMode == .custom ? 1.5 : 1 : m.pointerSpeed)
            case "universalBackForward", "backForwardApps": return .hand("computermouse.fill", "chevron.backward", s == "backForwardApps" ? app(m.backForwardApps) : "Back")
            case "wheelLines": return .scroll(0, -1, m.wheelLines / 3, "computermouse.fill")
            case "buttonActions": let a = k.count > 2 ? m.buttonActions[k[2]] : m.buttonActions.values.first; return does("computermouse.fill", a ?? PadAction(.none))
            case "debounceMs": return .pointer(.click, m.debounceMs)
            case "excludedApps": return .notch("computermouse.fill", app(m.excludedApps), "Left alone")
            default: return .own(.mouse)
            }
        case "network": return s == "places" ? .notch("wifi", c.network.places.last.map { $0.ssid.isEmpty ? "Wi‑Fi" : $0.ssid } ?? "Wi‑Fi", c.network.places.last?.action.displayName ?? "") : .notch("arrow.up.arrow.down", "12 MB/s", "Network")
        case "notch":
            switch s {
            case "enabled", "form", "finish", "openWidth": return .own(.notch)
            case "musicActivity": return .notch("music.note", "Now playing", "Music")
            case "hud": return .notch("speaker.wave.2.fill", "Volume", "60%")
            case "batteryActivity": return .notch("bolt.fill", "Charging", "73%")
            case "slapActivity": return .notch("hand.raised.fill", "Slap", "2.1 g")
            case "portActivity": return .notch("cable.connector", "Drive plugged in", "10 Gb/s")
            case "calendar": return .notch("calendar", "Coffee with Alex", "15:00")
            case "shelf": return .notch("tray.full.fill", "2 files", "On the shelf")
            case "mirror": return .notch("camera.fill", "Mirror", "")
            case "left", "right": let v = s == "left" ? c.notch.left : c.notch.right; return .notch(s == "left" ? "arrow.left" : "arrow.right", v == .none ? "Empty" : v.label, "")
            case "haptics": return .buzz("rectangle.topthird.inset.filled", .light, "Tick")
            case "place", "virtualNotchOnOtherScreens": return .notch("display.2", s == "place" ? c.notch.place.label : "On every screen", "")
            case "buttons": return .rows("Buttons", c.notch.buttons.prefix(4).map { ($0.kind.symbol, $0.displayName) }, c.notch.buttons.last?.displayName ?? "")
            default: return .hover
            }
        case "ports": return .notch("cable.connector", s == "announce" ? "Drive plugged in" : "Ports", s == "announce" ? "10 Gb/s" : "Opens by itself")
        case "power": return s == "history" ? .curve("Battery") : .notch("thermometer.high", "Your Mac is hot", "94°")
        case "prompter": return .script
        case "ring":
            switch s {
            case "withCamera": return .notch("video.fill", "Camera on", "Light on")
            case "fullBrightness": return .dial("sun.max.fill", c.ring.fullBrightness ? 1 : 0.6, c.ring.fullBrightness ? "Full" : "As it is")
            case "pointer": return .pointer(.ring, 1)
            case "mirror": return .notch("camera.fill", "Mirror", "")
            case "screen", "extra": return .notch("display.2", s == "extra" ? "Extra bright" : c.ring.screen.isEmpty ? "Automatic" : "This screen", "")
            default: return .own(.calls)
            }
        case "slap":
            let a = c.slap
            switch s {
            case "sound": return .sound("hand.raised.fill", a.sound.label)
            case "volume": return .dial("speaker.wave.2.fill", a.volume, per(a.volume))
            case "dynamicVolume": return .sound("hand.raised.fill", a.dynamicVolume ? "Harder is louder" : "Always the same")
            case "announcer": return .sound("megaphone.fill", "Combo!")
            case "single": return .taps([3], a.single.kind.symbol, a.single.displayName)
            case "double": return .taps([3, 3], a.double.kind.symbol, a.double.displayName)
            case "triple": return .taps([3, 3, 3], a.triple.kind.symbol, a.triple.displayName)
            case "comboWindow": return .dial("timer", a.comboWindow, ms(a.comboWindow))
            case "sensitivity": return .shake("hand.raised.fill", 0.6 + Double(SlapSensitivity.allCases.firstIndex(of: a.sensitivity) ?? 0) * 0.5, a.sensitivity.label)
            case "haptics": return .buzz("hand.raised.fill", .thud, "Thud")
            case "flash": return .glow(.spark)
            case "ignoreWhileTyping": return .keys(["H", "I"], "hand.raised.slash.fill", "Not now")
            default: return .own(.slap)
            }
        case "switcher":
            switch s {
            case "place", "thisScreen", "bring": return .notch("display.2", s == "place" ? c.switcher.place.label : s == "bring" ? "Comes to this screen" : "Only this screen", "")
            case "hidden", "otherSpaces", "fullScreen": return .rows("Windows", [("note.text", "Notes"), ("envelope.fill", "Mail"), (s == "hidden" ? "eye.slash.fill" : s == "otherSpaces" ? "rectangle.on.rectangle" : "arrow.up.left.and.arrow.down.right", s == "hidden" ? "Hidden" : s == "otherSpaces" ? "Other spaces" : "Full screen")], s == "hidden" ? "Hidden" : s == "otherSpaces" ? "Other spaces" : "Full screen")
            default: return .own(.switcher)
            }
        case "tools":
            switch s {
            case "dockPreviews": return .own(.windows)
            case "dockDelay": return .clock(c.tools.dockDelay, "dock.rectangle", ms(c.tools.dockDelay))
            case "greenButton": return .snap(.full)
            case "ejectOnLid": return .lid("eject.fill", "Drive ejected")
            case "ejectOnSleep": return .notch("eject.fill", "Drive ejected", "Goes to sleep")
            case "watchWifi": return .notch("wifi.exclamationmark", "Someone new", "On your Wi‑Fi")
            case "lockAgain": return .clock(c.tools.lockAgain / 60, "lock.fill", "\(Int(c.tools.lockAgain)) min")
            case "squeezeUnlocks": return .hand("hand.pinch.fill", "lock.open.fill", "Unlocks")
            case "lock", "lockedApps": return .lock("app.badge.checkmark.fill", s == "lock" ? "App is locked" : "\(c.tools.lockedApps.count) locked", true)
            case "convertMaxSide": return .dial("photo.fill", c.tools.convertMaxSide == 0 ? 1 : c.tools.convertMaxSide / 5000, c.tools.convertMaxSide == 0 ? "As it is" : "\(Int(c.tools.convertMaxSide)) px")
            default: return .own(.files)
            }
        case "updates": return .notch("arrow.down.circle.fill", "New version", "Ready")
        case "voice": return s == "key" ? .keys([c.voice.key.glyph], "mic.fill", c.voice.key.label) : s == "language" || s == "tidy" ? .typing(s == "tidy" && !c.voice.tidy ? "hello um how are you" : "Hello, how are you?", s == "language" ? c.voice.language.isEmpty ? "Your language" : c.voice.language : "") : .own(.voice)
        case "wallpaper":
            switch s {
            case "enabled", "scene", "speed", "dim", "colours", "colour", "screens": return .own(.wallpaper)
            case "detail": return .dial("sparkles", Double((WallDetail.allCases.firstIndex(of: c.wallpaper.detail) ?? 0) + 1) / Double(WallDetail.allCases.count), c.wallpaper.detail.rawValue.capitalized)
            case "clicks", "follow": return .pointer(.ring, s == "clicks" ? 2 : 1)
            case "fps": return .dial("film.fill", c.wallpaper.fps / 60, "\(Int(c.wallpaper.fps)) a second")
            case "pauseOnBattery": return .notch("battery.75percent", "On battery", c.wallpaper.pauseOnBattery ? "Stands still" : "Keeps moving")
            case "shuffle": return .clock(c.wallpaper.shuffle / 60, "shuffle", c.wallpaper.shuffle == 0 ? "Never" : "\(Int(c.wallpaper.shuffle)) min")
            case "saverAfter": return .clock(c.wallpaper.saverAfter / 60, "moon.stars.fill", "\(Int(c.wallpaper.saverAfter)) min")
            case "picture", "video": return .notch(s == "video" ? "film.fill" : "photo.fill", (s == "video" ? c.wallpaper.video : c.wallpaper.picture).split(separator: "/").last.map(String.init) ?? "None", "")
            default: return .saver
            }
        case "windows":
            switch s {
            case "gap": return .own(.windows)
            case "edgeSnap": return .snap(.edge)
            case "cycleSizes": return .snap(.sizes)
            case "snapLayouts": return .snap(.bar)
            case "snapAssist": return .snap(.assist)
            case "flow": return .snap(.flow)
            case "restoreOnDrag": return .snap(.back)
            default: return .snap(.keys)
            }
        // the control pad
        case "bottomEdge": return .hand("arrow.left.and.right", c.bottomEdge.symbol, c.bottomEdge.label)
        case "topEdge": return .hand("arrow.left.and.right", c.topEdge.symbol, c.topEdge.label)
        case "trigger": return .keys([c.trigger.glyph], "square.grid.3x2.fill", c.trigger.label)
        case "holdDelay": return .dial("timer", c.holdDelay / 0.6, ms(c.holdDelay))
        case "sensitivity": return .dial("hand.draw.fill", c.sensitivity / 3, String(format: "%.1f×", c.sensitivity))
        case "edgeThickness": return .dial("rectangle.lefthalf.inset.filled", c.edgeThickness / 0.35, per(c.edgeThickness))
        case "externalTrackpads": return .hand("rectangle.and.hand.point.up.left.fill", "square.grid.3x2.fill", "Every trackpad")
        case "freezeCursor": return .pointer(.still, 1)
        case "hideCursor": return .pointer(.gone, 1)
        case "haptics": return .buzz("square.grid.3x2.fill", .light, "Tick")
        case "shapes": let e = c.shapes.first { !k.contains($0.key) ? false : true } ?? c.shapes.first; return .hand(e.flatMap { ShapeKind(rawValue: $0.key) } == nil ? "scribble" : "scribble.variable", e?.value.kind.symbol ?? "scribble", e?.value.displayName ?? "")
        case "widgetLook": return .widget
        case "columns", "rows", "buttons", "leftEdge", "rightEdge", "hudPosition", "hudScale", "enabled": return .own(.pad)
        default: return nil
        }
    }
    /// The speed-ups are settings of macOS.
    static func tweak(_ id: String) -> Act {
        switch id {
        case "missionControl": .rows("Mission Control", [("macwindow", "Notes"), ("macwindow", "Mail"), ("macwindow", "Music")], "Mail")
        case "dockHide", "launchBounce", "minimizeScale", "dimHidden": .dock(id)
        case "dragAnywhere": .keys(["⌃", "⌘"], "macwindow", "Drag anywhere")
        case "scrollAnim": .scroll(0, -1, 2.4, "arrow.down.to.line")
        case "keyRepeat": .typing("Yessssssssssss", "Hold a key")
        case "quickLook": .keys(["Space"], "eye.fill", "Quick Look")
        default: .snap(.full)
        }
    }
    /// "⌘ ⇧ V", or "Option–Space" in words, as keys.
    private static func glyphs(_ s: String) -> [String] { let m = s.filter { "⌘⇧⌥⌃".contains($0) }; if m.isEmpty { return [s] }; let r = s.filter { !"⌘⇧⌥⌃".contains($0) }.trimmingCharacters(in: .whitespaces); return m.map(String.init) + (r.isEmpty ? [] : [r]) }

    // MARK: Time

    static func off(_ path: String, _ c: Config) -> Bool { (value(path, c) as? NSNumber).map { CFGetTypeID($0) == CFBooleanGetTypeID() && !$0.boolValue } ?? false }
    /// How long it is to be seen.
    static func length(_ a: Act) -> Double { switch a { case .low: 5.2; case .snap, .hover, .script, .day: 4.6; case .own: 0; default: 3.6 } }
}

/// The picture of a moment, `t` seconds after it began.
struct MacMomentView: View {
    let m: MacMoment, act: MacMoment.Act, c: Config, t: Double, live: MacLive
    private var dark: Bool { LookBook.shared.dark }
    private var ink: Color { dark ? Dawn.cream : Dawn.ink }

    private func ease(_ x: Double) -> Double { let x = min(max(x, 0), 1); return x * x * (3 - 2 * x) }
    /// Arrives at `at` with a little spring.
    private func pop(_ at: Double) -> CGFloat { let x = t - at; return x <= 0 ? 0 : 1 - exp(-7.5 * x) * cos(11 * x) }
    private func mix(_ a: Double, _ b: Double, _ s: Double, _ e: Double) -> Double { a + (b - a) * ease((t - s) / (e - s)) }

    var body: some View {
        let off = m.off
        ZStack {
            scene.opacity(off ? 0.3 : 1).saturation(off ? 0 : 1)
            if off { Text("Off").font(.giant(40)).foregroundStyle(.white).padding(.horizontal, 34).padding(.vertical, 14).background(Capsule().fill(.black.opacity(0.78))).scaleEffect(pop(0.1)) }
        }
    }

    @ViewBuilder private var scene: some View {
        switch act {
        case .own: EmptyView()
        case let .notch(i, a, b): notch(i, a, b)
        case .low: low
        case let .dial(i, v, s): dial(i, v, s)
        case let .keys(k, i, s): keys(k, i, s)
        case let .hand(h, i, s): hand(h, i, s)
        case let .sound(i, s): sound(i, s)
        case let .buzz(i, h, s): buzz(i, h, s)
        case let .lid(i, s): VStack(spacing: 44) { lidGlyph; tag(i, s).scaleEffect(pop(1.0)) }
        case let .clock(v, i, s): clock(v, i, s)
        case let .rows(n, l, on): rows(n, l, on)
        case let .scroll(x, y, v, i): scroll(x, y, v, i)
        case let .pointer(p, v): pointer(p, v)
        case let .lock(i, s, shut): lock(i, s, shut)
        case let .snap(s): snap(s)
        case .hover: hover
        case let .glow(s): glow(s)
        case .board: board
        case let .taps(l, i, s): taps(l, i, s)
        case let .ink(w): writing(w)
        case let .curve(s): curve(s)
        case .day: day
        case .saver: saver
        case .script: script
        case .sky: ZStack { LinearGradient(colors: [Color(red: 0.2, green: 0.28, blue: 0.42), Color(red: 0.5, green: 0.6, blue: 0.72)], startPoint: .top, endPoint: .bottom); MacDemo(place: .wallpaper, c: c, t: t, live: live).sky; if c.fun.skyPiles { Ellipse().fill((c.fun.sky == .snow ? Color.white : c.fun.sky == .leaves ? Dawn.tangerine : c.fun.sky == .petals ? Color(red: 1, green: 0.7, blue: 0.8) : Color(red: 0.55, green: 0.72, blue: 0.95)).opacity(0.75)).frame(width: 1100, height: 60 + 60 * ease(t / 2.5)).frame(maxHeight: .infinity, alignment: .bottom).offset(y: 36) }; tag(c.fun.skyReal ? "location.fill" : c.fun.sky.symbol, c.fun.skyReal ? "As outside" : c.fun.sky.label).scaleEffect(pop(0.3)) }
        case .panel: panel
        case .widget: widget
        case let .dock(s): dock(s)
        case .tidy: tidy
        case let .shake(i, v, s): shake(i, v, s)
        case let .typing(s, n): VStack(spacing: 34) { HStack(spacing: 5) { Text(String(s.prefix(Int(max(t - 0.4, 0) * 14)))).font(.system(size: 50, weight: .semibold)); Rectangle().fill(Dawn.tangerine).frame(width: 5, height: 58).opacity(sin(t * 7) > 0 ? 1 : 0.15) }.foregroundStyle(ink); if !n.isEmpty { tag("globe", n) } }
        }
    }

    // MARK: Small pieces

    private func tag(_ i: String, _ s: String) -> some View { HStack(spacing: 14) { Image(systemName: i).foregroundStyle(Dawn.amber); if !s.isEmpty { Text(s).lineLimit(1) } }.font(.system(size: 31, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 30).frame(height: 76).background(Capsule().fill(.black.opacity(0.86))).frame(maxWidth: 780) }
    private func pane(_ tint: Color, night: Double = 0) -> some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(white: 1 - 0.88 * night)).overlay(alignment: .topLeading) {
            VStack(alignment: .leading, spacing: 13) { HStack(spacing: 8) { ForEach([Color.red, .yellow, .green], id: \.self) { Circle().fill($0).frame(width: 14, height: 14) } }.padding(.bottom, 8); Capsule().fill(tint).frame(width: 90, height: 14); ForEach(0..<3, id: \.self) { i in Capsule().fill((night > 0.5 ? Color.white : .black).opacity(0.14)).frame(maxWidth: [230, 190, 130][i]).frame(height: 10) } }.padding(16)
        }.clipped().shadow(color: .black.opacity(0.2), radius: 14, y: 6)
    }
    private var arrow: some View { Image(systemName: "cursorarrow").font(.system(size: 46, weight: .bold)).foregroundStyle(.black).background(Image(systemName: "cursorarrow").font(.system(size: 54, weight: .black)).foregroundStyle(.white)) }

    /// The shape that grows out of the notch.
    private func drop<V: View>(_ w: CGFloat, _ h: CGFloat, _ open: CGFloat, @ViewBuilder _ v: () -> V) -> some View {
        let o = max(open, 0)
        return UnevenRoundedRectangle(bottomLeadingRadius: 14 + 34 * min(o, 1), bottomTrailingRadius: 14 + 34 * min(o, 1), style: .continuous).fill(.black).frame(width: 150 + (w - 150) * o, height: 30 + (h - 30) * o)
            .overlay { v().frame(width: w, height: h).opacity(ease(Double(o - 0.6) / 0.35)).scaleEffect(0.8 + 0.2 * min(o, 1)) }.clipShape(Rectangle()).shadow(color: .black.opacity(0.35), radius: 26 * min(o, 1), y: 12).frame(maxHeight: .infinity, alignment: .top)
    }
    private func notch(_ i: String, _ a: String, _ b: String) -> some View {
        drop(b.isEmpty ? 560 : 720, 158, pop(0.25)) {
            HStack(spacing: 22) { Image(systemName: i).font(.system(size: 46, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 66).scaleEffect(pop(0.55)); Text(a).font(.system(size: 36, weight: .bold)).lineLimit(1).minimumScaleFactor(0.6); if !b.isEmpty { Spacer(minLength: 8); Text(b).font(.system(size: 29, weight: .semibold)).lineLimit(1).opacity(0.6) } }.foregroundStyle(.white).padding(.horizontal, 44).padding(.top, 22)
        }
    }
    private var low: some View {
        let l = c.charge.low, at = Int(l.level), again = l.again > 0 && t > 3.1, n = max(again ? at - l.again : at, 1)
        return ZStack {
            Rectangle().strokeBorder(Color.lowRed.opacity(0.28 + 0.22 * sin(t * 4)), lineWidth: 26).blur(radius: 18)
            drop(780, 210, l.stays || t < 2.7 ? pop(0.25) : t > 3.1 && l.again > 0 ? pop(3.1) : CGFloat(1 - ease((t - 2.7) / 0.35))) {
                HStack(spacing: 28) {
                    Canvas { g, s in LowBatteryPicture.draw(l.look, &g, s, max(t - 0.45, 0), false) }.frame(width: 132, height: 132)
                    VStack(alignment: .leading, spacing: 4) { Text(l.title).font(.system(size: 38, weight: .bold, design: .rounded)).lineLimit(1).minimumScaleFactor(0.6); Text("Plug in the charger").font(.system(size: 27, weight: .medium, design: .rounded)).opacity(0.6) }
                    Spacer(minLength: 8); Text("\(n)%").font(.system(size: 62, weight: .heavy, design: .rounded)).monospacedDigit().foregroundStyle(Color.lowRed).fixedSize()
                }.foregroundStyle(.white).padding(.horizontal, 42).padding(.top, 18)
            }
        }
    }
    private func dial(_ i: String, _ v: Double, _ s: String) -> some View {
        var from = v; if case let .dial(_, o, _)? = MacMoment.act(m.path, m.old) { from = o }
        let n = min(max(mix(from, v, 0.15, 0.7), 0), 1)
        return ZStack {
            Circle().trim(from: 0, to: 0.75).stroke(ink.opacity(0.13), style: StrokeStyle(lineWidth: 44, lineCap: .round)).rotationEffect(.degrees(135))
            Circle().trim(from: 0, to: max(0.75 * n, 0.002)).stroke(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .leading, endPoint: .trailing), style: StrokeStyle(lineWidth: 44, lineCap: .round)).rotationEffect(.degrees(135))
            VStack(spacing: 8) { Image(systemName: i).font(.system(size: 88, weight: .bold)).scaleEffect(0.85 + 0.3 * n); Text(s).font(.giant(50)).lineLimit(1).minimumScaleFactor(0.5).frame(width: 300) }.foregroundStyle(ink)
        }.frame(width: 440, height: 440).offset(y: 24)
    }
    private func keys(_ k: [String], _ i: String, _ s: String) -> some View {
        let down = ease((t - 0.5) / 0.14) - ease((t - 2.4) / 0.2)
        return VStack(spacing: 56) {
            HStack(spacing: 22) { ForEach(Array(k.enumerated()), id: \.offset) { n, x in
                let d = ease((t - 0.45 - Double(n) * 0.14) / 0.12) * (down > 0 || t < 2.4 ? 1 : 0) - ease((t - 2.4) / 0.2) * (t > 2.4 ? 0 : 0)
                Text(x).font(.system(size: x.count > 2 ? 46 : 84, weight: .bold)).lineLimit(1).foregroundStyle(d > 0.5 ? Dawn.mark : .white).padding(.horizontal, 34).frame(minWidth: 158).frame(height: 158)
                    .background(RoundedRectangle(cornerRadius: 34, style: .continuous).fill(d > 0.5 ? Dawn.tangerine : Color(white: 0.13))).offset(y: 14 * d).background(RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.55)).offset(y: 18)) } }
            tag(i, s).scaleEffect(pop(0.95)).opacity(t > 0.95 ? 1 : 0)
        }
    }
    private func hand(_ h: String, _ i: String, _ s: String) -> some View {
        let w = sin(min(max(t - 0.3, 0), 1.0) * .pi * 4) * 20
        return VStack(spacing: 40) {
            HStack(spacing: 54) {
                Image(systemName: h).font(.system(size: 170, weight: .bold)).foregroundStyle(ink).offset(x: w).frame(width: 250)
                HStack(spacing: 14) { ForEach(0..<3, id: \.self) { n in Circle().fill(Dawn.tangerine).frame(width: 20, height: 20).scaleEffect(max(0.2, ease((t - 0.7 - Double(n) * 0.12) / 0.2))) } }
                Image(systemName: i).font(.system(size: 104, weight: .bold)).foregroundStyle(Dawn.mark).frame(width: 220, height: 220).background(RoundedRectangle(cornerRadius: 60, style: .continuous).fill(Dawn.tangerine)).scaleEffect(pop(1.1))
            }
            Text(s).font(.giant(44)).foregroundStyle(ink).lineLimit(1).minimumScaleFactor(0.5).padding(.horizontal, 60).opacity(ease((t - 1.15) / 0.25))
        }
    }
    private func sound(_ i: String, _ s: String) -> some View {
        VStack(spacing: 30) {
            ZStack {
                ForEach(0..<4, id: \.self) { n in let x = (t * 0.9 + Double(n) * 0.25).truncatingRemainder(dividingBy: 1); Circle().stroke(Dawn.tangerine.opacity(1 - x), lineWidth: 14 * (1 - x) + 2).frame(width: 190 + 330 * x) }
                Image(systemName: i).font(.system(size: 96, weight: .bold)).foregroundStyle(Dawn.mark).frame(width: 200, height: 200).background(Circle().fill(Dawn.tangerine)).scaleEffect(1 + 0.07 * sin(t * 13))
            }.frame(height: 380)
            Text(s).font(.giant(46)).foregroundStyle(ink).lineLimit(1)
        }
    }
    private func buzz(_ i: String, _ h: HapticPattern?, _ s: String) -> some View {
        // the pattern itself, as bumps
        let seed = Double(HapticPattern.allCases.firstIndex(of: h ?? .medium) ?? 2), none = h == .off, x = none ? 0 : exp(-(t * 1.6).truncatingRemainder(dividingBy: 1) * 5) * sin(t * 90) * 12
        return VStack(spacing: 40) {
            RoundedRectangle(cornerRadius: 46, style: .continuous).fill(LinearGradient(colors: [Color(white: 0.34), Color(white: 0.2)], startPoint: .top, endPoint: .bottom)).frame(width: 520, height: 300).overlay {
                ZStack { if !none { ForEach(0..<2, id: \.self) { n in let y = (t * 1.6 + Double(n) * 0.5).truncatingRemainder(dividingBy: 1); Circle().stroke(Dawn.tangerine.opacity(1 - y), lineWidth: 9).frame(width: 120 + 170 * y) } }; Image(systemName: i).font(.system(size: 92, weight: .bold)).foregroundStyle(.white) }.offset(x: x)
            }.offset(x: x * 0.35)
            HStack(alignment: .center, spacing: 9) { ForEach(0..<20, id: \.self) { n in let a = none ? 0.05 : abs(sin(Double(n) * (0.55 + seed * 0.21) + seed)), on = Int(t * 14) % 26 >= n; Capsule().fill(on ? Dawn.tangerine : ink.opacity(0.2)).frame(width: 13, height: 12 + 62 * a) } }.frame(height: 78)
            Text(s).font(.giant(40)).foregroundStyle(ink).lineLimit(1)
        }
    }
    /// How far the lid is down, 0 to 1. The 3D one goes with it.
    static func shut(_ t: Double) -> Double { func e(_ x: Double) -> Double { let x = min(max(x, 0), 1); return x * x * (3 - 2 * x) }; return e((t - 0.35) / 0.8) - e((t - 2.3) / 0.9) }
    private var lidGlyph: some View {
        let a = 108 * (1 - Self.shut(t)) * .pi / 180
        return Canvas { g, s in
            let h = CGPoint(x: 170, y: 270); var p = Path(); p.move(to: h); p.addLine(to: CGPoint(x: h.x + cos(a) * 250, y: h.y - sin(a) * 250)); g.stroke(p, with: .color(ink), style: StrokeStyle(lineWidth: 20, lineCap: .round))
            var q = Path(); q.move(to: CGPoint(x: h.x, y: h.y + 14)); q.addLine(to: CGPoint(x: h.x + 280, y: h.y + 14)); g.stroke(q, with: .color(ink), style: StrokeStyle(lineWidth: 28, lineCap: .round))
            var r = Path(); r.addArc(center: h, radius: 92, startAngle: .radians(-a), endAngle: .zero, clockwise: false); g.stroke(r, with: .color(Dawn.tangerine), style: StrokeStyle(lineWidth: 12, lineCap: .round))
            g.draw(Text("\(Int(a * 180 / .pi))°").font(.giant(44)).foregroundStyle(ink), at: CGPoint(x: h.x + 190, y: h.y - 60))
        }.frame(width: 500, height: 310)
    }
    private func clock(_ v: Double, _ i: String, _ s: String) -> some View {
        var from = 0.0; if case let .clock(o, _, _)? = MacMoment.act(m.path, m.old), o != v { from = o }
        let n = mix(from, v, 0.15, 1.1)
        return HStack(spacing: 60) {
            ZStack {
                Circle().fill(Color.black.opacity(0.86)); Circle().trim(from: 0, to: min(max(n, 0.002), 1)).stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 26, lineCap: .round)).rotationEffect(.degrees(-90)).padding(26)
                ForEach(0..<12, id: \.self) { h in Capsule().fill(.white.opacity(0.5)).frame(width: 6, height: h % 3 == 0 ? 26 : 14).offset(y: -124).rotationEffect(.degrees(Double(h) * 30)) }
                Capsule().fill(.white).frame(width: 11, height: 112).offset(y: -50).rotationEffect(.degrees(n * 360)); Capsule().fill(Dawn.amber).frame(width: 6, height: 128).offset(y: -54).rotationEffect(.degrees(t * 130)); Circle().fill(.white).frame(width: 24, height: 24)
            }.frame(width: 370, height: 370)
            VStack(alignment: .leading, spacing: 20) { Image(systemName: i).font(.system(size: 92, weight: .bold)).foregroundStyle(Dawn.tangerine).scaleEffect(pop(0.95)).frame(height: 110); Text(s).font(.giant(46)).foregroundStyle(ink).lineLimit(2).minimumScaleFactor(0.6) }.frame(width: 330, alignment: .leading)
        }
    }
    private func rows(_ n: String, _ l: [(String, String)], _ on: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(n).font(.giant(36)).padding(.horizontal, 14).padding(.bottom, 8)
            if l.isEmpty { Text("Empty").font(.system(size: 30, weight: .semibold)).opacity(0.5).padding(14) }
            ForEach(Array(l.enumerated()), id: \.offset) { i, r in
                HStack(spacing: 20) { Image(systemName: r.0).font(.system(size: 32, weight: .bold)).frame(width: 50); Text(r.1).font(.system(size: 34, weight: .semibold)).lineLimit(1); Spacer() }.foregroundStyle(r.1 == on ? Dawn.mark : .white).padding(.horizontal, 20).frame(height: 78)
                    .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(r.1 == on ? Dawn.tangerine : .white.opacity(0.08))).scaleEffect(r.1 == on ? pop(0.55) : 1).offset(x: (1 - pop(0.1 + Double(i) * 0.08)) * 70)
            }
        }.foregroundStyle(.white).padding(26).frame(width: 600).background(RoundedRectangle(cornerRadius: 44, style: .continuous).fill(.black.opacity(0.86)))
    }
    private func scroll(_ x: CGFloat, _ y: CGFloat, _ v: Double, _ i: String) -> some View {
        let d = (t * 210 * v).truncatingRemainder(dividingBy: 232)
        return HStack(spacing: 56) {
            RoundedRectangle(cornerRadius: 24, style: .continuous).fill(.white).frame(width: 500, height: 440).overlay {
                Group { if y != 0 { VStack(spacing: 24) { ForEach(0..<9, id: \.self) { n in RoundedRectangle(cornerRadius: 18).fill([Dawn.tangerine, Dawn.sky][n % 2].opacity(0.85)).frame(width: 430, height: 92) } } } else { HStack(spacing: 24) { ForEach(0..<9, id: \.self) { n in RoundedRectangle(cornerRadius: 18).fill([Dawn.tangerine, Dawn.sky][n % 2].opacity(0.85)).frame(width: 92, height: 370) } } } }.fixedSize().offset(x: d * x, y: d * y)
            }.clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            VStack(spacing: 34) { Image(systemName: i).font(.system(size: 110, weight: .bold)); Image(systemName: y != 0 ? y < 0 ? "arrow.up" : "arrow.down" : x < 0 ? "arrow.left" : "arrow.right").font(.system(size: 90, weight: .black)).foregroundStyle(Dawn.tangerine).offset(x: x * 14 * sin(t * 6), y: y * 14 * sin(t * 6)) }.foregroundStyle(ink).frame(width: 210)
        }
    }
    private func pointer(_ p: MacMoment.Pointer, _ v: Double) -> some View {
        let a = t * 1.7 * (p == .speed ? max(v, 0.15) : 1), at = p == .still ? CGSize.zero : CGSize(width: sin(a) * 270, height: sin(a * 2) * 120)
        return ZStack {
            if p == .ring { ForEach(0..<(v > 1 ? 3 : 1), id: \.self) { n in let x = v > 1 ? (t * 0.8 + Double(n) / 3).truncatingRemainder(dividingBy: 1) : 0.5; Circle().stroke(Dawn.tangerine.opacity(v > 1 ? 1 - x : 0.9), lineWidth: 16).frame(width: 90 + 260 * x).offset(at) } }
            else { ForEach(1..<9, id: \.self) { n in let b = a - Double(n) * 0.075 * (p == .speed ? max(v, 0.3) : 1); if p != .still { Circle().fill(Dawn.tangerine.opacity((0.5 - Double(n) * 0.055) * (p == .gone ? 1 - ease((t - 0.8) / 0.5) : 1))).frame(width: 34 - Double(n) * 2.6).offset(x: sin(b) * 270, y: sin(b * 2) * 120) } } }
            if p == .click { ForEach(0..<2, id: \.self) { n in let x = (t * 1.4).truncatingRemainder(dividingBy: 1); Circle().stroke(n == 0 ? Dawn.tangerine : Color.gray.opacity(v > 0 ? 0.15 : 0.9), lineWidth: 12).frame(width: 60 + (120 + CGFloat(n) * 90) * x).opacity(1 - x).offset(at) } }
            arrow.offset(at).opacity(p == .gone ? 1 - ease((t - 0.8) / 0.5) : 1)
            if p == .still { Image(systemName: "hand.draw.fill").font(.system(size: 120, weight: .bold)).foregroundStyle(ink.opacity(0.4)).offset(x: 230 * sin(t * 2.4), y: 150) }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    private func lock(_ i: String, _ s: String, _ shut: Bool) -> some View {
        let d = ease((t - 0.7) / 0.6)
        return ZStack {
            pane(Dawn.tangerine).frame(width: 640, height: 400).blur(radius: 16 * d); Color.black.opacity((shut ? 0.8 : 0.35) * d)
            VStack(spacing: 40) { Image(systemName: t < 0.9 || !shut ? i : "lock.fill").font(.system(size: 150, weight: .bold)).foregroundStyle(t < 0.7 ? ink : .white).scaleEffect(t < 0.9 ? 1 : 0.8 + 0.2 * pop(0.9)); tag(i, s).scaleEffect(pop(1.1)) }
        }
    }
    private func snap(_ s: MacMoment.Snap) -> some View {
        let w = 916.0, h = 595.0, g = 14.0, half = CGRect(x: g, y: g + 26, width: w / 2 - g * 1.5, height: h - 2 * g - 26), free = CGRect(x: 250, y: 130, width: 420, height: 300)
        func between(_ a: CGRect, _ b: CGRect, _ k: Double) -> CGRect { CGRect(x: a.minX + (b.minX - a.minX) * k, y: a.minY + (b.minY - a.minY) * k, width: a.width + (b.width - a.width) * k, height: a.height + (b.height - a.height) * k) }
        let go = Double(pop(1.5)), drag = ease((t - 0.4) / 1.0)
        var r = free, ghost = 0.0, other: CGRect?, ptr: CGPoint? = nil
        let pulled = free.offsetBy(dx: -240 * drag, dy: 40 * drag)
        switch s {
        case .edge: r = t < 1.5 ? pulled : between(pulled, half, go); ghost = t < 1.5 ? ease((t - 1.0) / 0.3) : 0; ptr = CGPoint(x: t < 1.5 ? pulled.minX + 60 : 18, y: 190)
        case .sizes: let l = [0.5, 0.66, 0.34], n = min(Int(max(t - 0.6, 0) / 1.0), 3), a = n == 0 ? 0.5 : l[(n - 1) % 3], b = l[n % 3], k = Double(pop(0.6 + Double(n))); r = half; r.size.width = (w - 2 * g) * (a + (b - a) * (t < 0.6 ? 0 : k))
        case .bar: r = t < 1.7 ? free.offsetBy(dx: 0, dy: -70 * drag) : between(free.offsetBy(dx: 0, dy: -70), half, Double(pop(1.7))); ptr = CGPoint(x: 400, y: t < 1.7 ? 150 - 60 * drag : 90)
        case .assist: r = between(free, half, Double(pop(0.4))); other = CGRect(x: w / 2 + g / 2, y: half.minY, width: half.width, height: half.height)
        case .flow: let x = w / 2 + 170 * sin(max(t - 0.6, 0) * 2.2); r = CGRect(x: g, y: half.minY, width: x - g * 1.5, height: half.height); other = CGRect(x: x + g / 2, y: half.minY, width: w - x - g * 1.5, height: half.height); ptr = CGPoint(x: x, y: 320)
        case .back: r = t < 1.2 ? half : between(half, free, Double(pop(1.2))); ptr = CGPoint(x: t < 1.2 ? 120 : 330, y: t < 1.2 ? 60 : 150)
        case .keys: r = between(free, half, Double(pop(1.0)))
        case .full: r = between(free, CGRect(x: g, y: half.minY, width: w - 2 * g, height: half.height), Double(pop(1.0))); ptr = CGPoint(x: r.minX + 68, y: r.minY + 26)
        }
        return ZStack(alignment: .topLeading) {
            Color.clear
            if ghost > 0 { RoundedRectangle(cornerRadius: 20, style: .continuous).fill(Dawn.tangerine.opacity(0.4 * ghost)).frame(width: half.width, height: half.height).offset(x: half.minX, y: half.minY) }
            if let o = other { if s == .assist { VStack(spacing: 16) { ForEach(0..<2, id: \.self) { j in HStack(spacing: 16) { ForEach(0..<2, id: \.self) { i in pane([Dawn.sky, Dawn.amber, Dawn.deep, Dawn.sky][j * 2 + i]).overlay(RoundedRectangle(cornerRadius: 18).stroke(Dawn.tangerine, lineWidth: i + j == 0 && t > 1.8 ? 9 : 0)).scaleEffect(pop(0.8 + Double(j * 2 + i) * 0.1)) } } } }.padding(16).frame(width: o.width, height: o.height).opacity(1 - ease((t - 2.5) / 0.2)).offset(x: o.minX, y: o.minY)
                if t > 2.5 { pane(Dawn.sky).frame(width: o.width, height: o.height).scaleEffect(0.5 + 0.5 * pop(2.5)).offset(x: o.minX, y: o.minY) } } else { pane(Dawn.sky).frame(width: o.width, height: o.height).offset(x: o.minX, y: o.minY) } }
            pane(Dawn.tangerine).frame(width: max(r.width, 60), height: max(r.height, 60)).offset(x: r.minX, y: r.minY)
            if s == .bar { HStack(spacing: 18) { ForEach(0..<4, id: \.self) { i in HStack(spacing: 5) { ForEach(0..<[2, 3, 2, 4][i], id: \.self) { j in RoundedRectangle(cornerRadius: 6).fill(i == 0 && j == 0 && t > 1.2 ? Dawn.tangerine : .white.opacity(0.35)) } }.frame(width: 110, height: 64) } }.padding(18).background(RoundedRectangle(cornerRadius: 30, style: .continuous).fill(.black.opacity(0.86))).scaleEffect(pop(0.7), anchor: .top).opacity(1 - ease((t - 1.8) / 0.25)).frame(width: w).padding(.top, 24) }
            if s == .keys || s == .sizes { HStack(spacing: 14) { ForEach(["⌃", "⌥", "←"], id: \.self) { k in let d = s == .keys ? t > 0.8 && t < 1.3 : (max(t - 0.5, 0)).truncatingRemainder(dividingBy: 1) < 0.25 && t > 0.5; Text(k).font(.system(size: 50, weight: .bold)).foregroundStyle(d ? Dawn.mark : .white).frame(width: 96, height: 96).background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(d ? Dawn.tangerine : .black.opacity(0.86))) } }.frame(width: w, height: h - 40, alignment: .bottom) }
            if let p = ptr { arrow.offset(x: p.x, y: p.y) }
        }.frame(width: w, height: h)
    }
    /// The pointer goes up to the notch, waits, and leaves again.
    private var hover: some View {
        let n = c.notch, here = 0.75, open = here + n.hoverDelay * 2, away = 2.6, shut = away + n.closeDelay * 2, x = t < shut ? { () -> CGFloat in let x = (t - open) * n.speed; return x <= 0 ? 0 : 1 - exp(-7.5 * x) * cos(11 * x) }() : CGFloat(1 - ease((t - shut) * n.speed / 0.3)), y = 330 - 290 * ease((t - 0.2) / 0.55) + 330 * ease((t - away) / 0.5)
        let tall = 150 + 130 * (n.openHeight - 180) / 160, pages = n.pages, swipe = m.path.hasSuffix("swipe") ? ease((t - 1.7) / 0.35) : 0
        return ZStack(alignment: .top) {
            drop(min(n.openWidth, 860) + n.extraWidth * 0.3 * (1 - max(x, 0)), tall + 60, max(x, 0)) {
                VStack(spacing: 14) {
                    HStack(spacing: 20) { ForEach(Array(pages.prefix(5).enumerated()), id: \.offset) { i, p in Image(systemName: p.symbol).font(.system(size: 26, weight: .bold)).foregroundStyle(i == Int(swipe.rounded()) ? Dawn.tangerine : .white.opacity(0.5)) } }.padding(.top, 22)
                    HStack(spacing: 18) { ForEach(0..<3, id: \.self) { i in RoundedRectangle(cornerRadius: 22, style: .continuous).fill([Dawn.tangerine, Dawn.amber, Dawn.sky][i].opacity(0.9)) } }.offset(x: -420 * sin(swipe * .pi) * (swipe < 0.5 ? 1 : -1))
                }.padding(.horizontal, 36).padding(.bottom, 26)
            }
            arrow.offset(x: 30, y: y)
        }.frame(maxHeight: .infinity, alignment: .top)
    }
    private func keyboard(_ f: @escaping (Int, Int) -> Double, _ base: Color, _ on: Color) -> some View {
        VStack(spacing: 12) { ForEach(0..<4, id: \.self) { r in HStack(spacing: 12) { ForEach(0..<(r == 3 ? 7 : 11), id: \.self) { k in let v = min(max(f(r, k), 0), 1); RoundedRectangle(cornerRadius: 13, style: .continuous).fill(base).overlay(RoundedRectangle(cornerRadius: 13, style: .continuous).fill(on.opacity(v))).frame(width: r == 3 && k == 3 ? 58 * 5 + 48 : 58, height: 62).shadow(color: on.opacity(v), radius: 14 * v) } } } }
            .padding(24).background(RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.86)))
    }
    private func glow(_ s: KeyLightStyle) -> some View {
        keyboard({ r, k in let d = hypot(Double(k) - 5, (Double(r) - 1.5) * 1.1)
            switch s {
            case .ripple: return exp(-pow(d - (t * 6).truncatingRemainder(dividingBy: 8), 2) * 0.7)
            case .glow: return 0.5 + 0.5 * sin(t * 2.6)
            case .beat: let b = (t * 1.9).truncatingRemainder(dividingBy: 1); return Double(3 - r) < 4 * exp(-b * 2.2) * abs(sin(Double(k) * 1.7 + (t * 1.9).rounded(.down))) + 0.4 ? 0.95 : 0.08
            case .spark: let n = Int(t * 7); return (r * 11 + k &* 7 + n &* 13) % 9 == 0 ? 1 - (t * 7).truncatingRemainder(dividingBy: 1) * 0.6 : 0.05
            } }, Color(white: 0.17), dark ? Dawn.amber : Dawn.tangerine)
    }
    private var board: some View {
        let k: Color = switch c.keyboard.boardLook { case .cream: Dawn.cream; case .night: Color(white: 0.2); case .tangerine: Dawn.tangerine; case .sky: Dawn.sky; case .slate: Color(red: 0.42, green: 0.47, blue: 0.54) }
        return keyboard({ r, k in (r * 5 + k * 3 + Int(t * 5)) % 17 == 0 ? 0.55 : 0 }, k, .black).rotation3DEffect(.degrees(60 * c.keyboard.boardTilt), axis: (1, 0, 0), perspective: 0.5).scaleEffect(0.95 * c.keyboard.boardScale).offset(y: 60 * (1 - pop(0.1)))
    }
    private func taps(_ l: [Int], _ i: String, _ s: String) -> some View {
        let step = min(0.3, 1.5 / Double(max(l.count, 1))), end = 0.35 + step * Double(l.count)
        return VStack(spacing: 60) {
            HStack(spacing: 22) { ForEach(Array(l.prefix(16).enumerated()), id: \.offset) { n, v in let at = 0.35 + step * Double(n); Circle().fill(v == 0 ? ink.opacity(0.12) : t > at ? Dawn.tangerine : ink.opacity(0.2)).frame(width: 26 + 24 * CGFloat(v), height: 26 + 24 * CGFloat(v)).scaleEffect(v == 0 || t < at ? 1 : 1 + 0.55 * exp(-(t - at) * 7)) } }.scaleEffect(l.count > 8 ? 0.62 : 1).fixedSize().frame(width: 850, height: 150)
            tag(i, s).scaleEffect(pop(end + 0.1))
        }
    }
    private func writing(_ w: Double) -> some View {
        var p = Path(); p.move(to: CGPoint(x: 40, y: 210)); p.addCurve(to: CGPoint(x: 190, y: 60), control1: CGPoint(x: 60, y: 60), control2: CGPoint(x: 160, y: 10)); p.addCurve(to: CGPoint(x: 210, y: 250), control1: CGPoint(x: 220, y: 110), control2: CGPoint(x: 120, y: 240)); p.addCurve(to: CGPoint(x: 370, y: 90), control1: CGPoint(x: 300, y: 260), control2: CGPoint(x: 330, y: 160)); p.addCurve(to: CGPoint(x: 600, y: 170), control1: CGPoint(x: 420, y: 10), control2: CGPoint(x: 460, y: 330))
        let k = ease((t - 0.25) / 1.7), tone = m.path.hasPrefix("face") ? Tone(hex: c.face.inkColour).map { Color(red: Double($0.r), green: Double($0.g), blue: Double($0.b)) } ?? Dawn.tangerine : Dawn.tangerine, q = p.trimmedPath(from: 0, to: max(k, 0.001))
        return ZStack(alignment: .topLeading) { q.stroke(tone, style: StrokeStyle(lineWidth: w * 2.2, lineCap: .round, lineJoin: .round)); if let e = q.currentPoint { Image(systemName: "hand.point.up.left.fill").font(.system(size: 84, weight: .bold)).foregroundStyle(ink).offset(x: e.x + 4, y: e.y + 6) } }.frame(width: 640, height: 320)
    }
    private func curve(_ s: String) -> some View {
        let l: [CGPoint] = s == "Battery" ? [CGPoint(x: 0, y: 0.8), CGPoint(x: 0.2, y: 0.55), CGPoint(x: 0.4, y: 0.3), CGPoint(x: 0.55, y: 0.75), CGPoint(x: 0.7, y: 0.8), CGPoint(x: 1, y: 0.4)] : c.fans.points.map { CGPoint(x: min(max(($0.heat - 30) / 70, 0), 1), y: $0.speed) }
        return VStack(alignment: .leading, spacing: 22) {
            Text(s).font(.giant(36)).foregroundStyle(.white)
            Canvas { g, z in
                func at(_ p: CGPoint) -> CGPoint { CGPoint(x: 12 + p.x * (z.width - 24), y: z.height - 12 - p.y * (z.height - 24)) }
                for i in 0..<4 { var q = Path(); let y = 12 + (z.height - 24) * Double(i) / 3; q.move(to: CGPoint(x: 0, y: y)); q.addLine(to: CGPoint(x: z.width, y: y)); g.stroke(q, with: .color(.white.opacity(0.12)), lineWidth: 2) }
                var p = Path(); p.addLines(l.map(at)); g.stroke(p.trimmedPath(from: 0, to: max(ease(t / 1.2), 0.01)), with: .color(Dawn.tangerine), style: StrokeStyle(lineWidth: 13, lineCap: .round, lineJoin: .round))
                for (i, q) in l.enumerated() { let a = at(q), r = 15 * pop(0.2 + Double(i) * 0.14); g.fill(Path(ellipseIn: CGRect(x: a.x - r, y: a.y - r, width: 2 * r, height: 2 * r)), with: .color(.white)) }
                let x = 0.5 + 0.5 * sin(t * 1.4), q = p.trimmedPath(from: 0, to: max(x, 0.01)); if let e = q.currentPoint, t > 1.2 { g.fill(Path(ellipseIn: CGRect(x: e.x - 24, y: e.y - 24, width: 48, height: 48)), with: .color(Dawn.amber.opacity(m.path.hasSuffix("hottest") && c.fans.hottest ? 1 : 0.6))) }
            }.frame(width: 640, height: 300)
        }.padding(34).background(RoundedRectangle(cornerRadius: 44, style: .continuous).fill(.black.opacity(0.86)))
    }
    /// The sun goes down, and the window with it.
    private var day: some View {
        let x = (t / 2.3).truncatingRemainder(dividingBy: 2), sun = x < 1 ? 1 - ease(x) : ease(x - 1), lux = 100 * sun, night = c.light.autoDark ? ease((c.light.darkLux + 14 - lux) / 14) : 0
        return ZStack {
            LinearGradient(colors: [Color(red: 0.05 + 0.4 * sun, green: 0.07 + 0.65 * sun, blue: 0.2 + 0.75 * sun), Color(red: 0.12 + 0.88 * sun, green: 0.12 + 0.72 * sun, blue: 0.3 + 0.35 * sun)], startPoint: .top, endPoint: .bottom)
            Circle().fill(Dawn.amber).frame(width: 130, height: 130).shadow(color: Dawn.amber, radius: 60).offset(x: 310, y: 330 - 480 * sun)
            pane(Dawn.tangerine, night: night).frame(width: 470, height: 330).offset(x: -110, y: 10)
            tag(night > 0.5 ? "moon.stars.fill" : "sun.max.fill", m.path.hasSuffix("lightLux") ? "Light over \(Int(c.light.lightLux)) lux" : "\(Int(lux)) lux").offset(y: 232)
        }
    }
    private var saver: some View {
        ZStack {
            if let i = WallPainter.shared.still(c.wallpaper.saverScene.isDrawn ? c.wallpaper.saverScene : c.wallpaper.scene.isDrawn ? c.wallpaper.scene : .dawn, 687, 446, palette: c.wallpaper.palette, time: Float(20 + t)) { Image(decorative: i, scale: 1).resizable() }
            if c.wallpaper.saverClock { Text("9:41").font(.giant(170)).foregroundStyle(.white).shadow(color: .black.opacity(0.4), radius: 20).scaleEffect(0.94 + 0.06 * pop(0.2)) }
        }.opacity(0.25 + 0.75 * ease(t / 0.9))
    }
    private var script: some View {
        let p = c.prompter
        return ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.9)).frame(width: min(p.width * 1.25, 880), height: min(p.height * 1.9, 540)).overlay(alignment: .top) {
                Text(p.text.isEmpty ? "…" : p.text).font(.system(size: p.size * 1.55, weight: .semibold)).foregroundStyle(.white).multilineTextAlignment(.center).frame(width: min(p.width * 1.25, 880) - 60).fixedSize(horizontal: false, vertical: true).offset(y: 46 - t * p.speed * 0.8).scaleEffect(x: p.mirrored ? -1 : 1)
            }.clipShape(RoundedRectangle(cornerRadius: 34, style: .continuous))
            HStack(spacing: 14) { if p.voice { tag("waveform", "") }; if p.hidden { tag("eye.slash.fill", "") } }.scaleEffect(0.75).frame(maxHeight: .infinity, alignment: .bottom).padding(.bottom, 14)
        }
    }
    /// A panel of Tactile, in its look, and how it arrives.
    private var panel: some View {
        let a = c.alive, quick = 1 / a.speed.factor, k = m.path.hasPrefix("alive") ? { () -> CGFloat in let x = (t - 0.3) * quick; return x <= 0 ? 0 : 1 - exp(-5.5 * x) * cos(9 * x * a.strength.amount) * (0.7 + 0.5 * a.strength.amount) }() : pop(0.1), r = corner(34)
        return VStack(alignment: .leading, spacing: 20) {
            HStack { Text("TACTILE").font(.giant(52)).tracking(-1.5); Spacer(); Capsule().fill(Dawn.tangerine).frame(width: 78, height: 44).overlay(alignment: .trailing) { Circle().fill(.white).padding(5) } }.foregroundStyle(Dawn.text)
            HStack(spacing: 18) { ForEach(0..<3, id: \.self) { i in RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill([Dawn.tangerine, Dawn.amber, Dawn.sky][i]).frame(height: 118).overlay { Image(systemName: ["bolt.fill", "speaker.wave.2.fill", "sun.max.fill"][i]).font(.system(size: 44, weight: .bold)).foregroundStyle(Dawn.on([Dawn.tangerine, Dawn.amber, Dawn.sky][i])) }.scaleEffect(pop(0.25 + Double(i) * 0.1)) } }
            Capsule().fill(Dawn.text.opacity(0.14)).frame(height: 18).overlay(alignment: .leading) { Capsule().fill(Dawn.tangerine).frame(width: 300 + 90 * sin(t * 2), height: 18) }
            if m.path.hasPrefix("alive") { Text(a.style.label).font(.system(size: 30, weight: .bold)).foregroundStyle(Dawn.text) }
        }.padding(36).frame(width: 620).background(RoundedRectangle(cornerRadius: r, style: .continuous).fill(dark ? Color(white: 0.13) : Dawn.cream).shadow(color: .black.opacity(0.35), radius: 34, y: 16)).scaleEffect(x: k, y: max(2 - k, 0.02) * min(k * 2, 1))
    }
    /// Widgets on the desktop, in the colours they have now.
    private var widget: some View {
        let l = c.widgetLook, back: Color = l == .paper ? Dawn.cream : l == .dawn ? Dawn.tangerine : .black, on: Color = l == .paper ? Dawn.ink : l == .dawn ? Dawn.mark : .white
        return HStack(spacing: 34) { ForEach(0..<2, id: \.self) { i in VStack(alignment: .leading, spacing: 14) { Image(systemName: ["battery.75percent", "gauge.with.dots.needle.67percent"][i]).font(.system(size: 62, weight: .bold)).foregroundStyle(l == .dawn ? Dawn.mark : Dawn.tangerine); Spacer(); Text(["\(Int(live.battery))%", "\(Int(live.cpu * 100))%"][i]).font(.giant(70)).foregroundStyle(on) }.padding(36).frame(width: 300, height: 300, alignment: .leading).background(RoundedRectangle(cornerRadius: 62, style: .continuous).fill(back)).scaleEffect(pop(0.2 + Double(i) * 0.12)) } }
    }
    private func dock(_ s: String) -> some View {
        let up = s == "dockHide" ? pop(0.5) : 1, l: [Place] = [.launcher, .switcher, .mixer, .clipboard, .capture, .stats], small = s == "minimizeScale" ? ease((t - 0.7) / 0.25) - ease((t - 2.2) / 0.25) : 0
        return ZStack(alignment: .bottom) {
            Color.clear
            if s == "minimizeScale" { pane(Dawn.tangerine).frame(width: 460, height: 300).scaleEffect(1 - 0.85 * small).offset(x: 190 * small, y: -190 + 190 * small).opacity(1 - 0.7 * small) }
            HStack(spacing: 20) { ForEach(Array(l.enumerated()), id: \.offset) { i, p in
                Image(systemName: p.symbol).font(.system(size: 44, weight: .bold)).foregroundStyle(Dawn.on(p.tint)).frame(width: 100, height: 100).background(RoundedRectangle(cornerRadius: 26, style: .continuous).fill(p.tint)).opacity(s == "dimHidden" && (i == 1 || i == 4) ? 1 - 0.65 * ease((t - 0.5) / 0.4) : 1)
                    .overlay(alignment: .bottom) { if s == "launchBounce", i == 2 { Circle().fill(.white).frame(width: 12, height: 12).offset(y: 16).scaleEffect(pop(0.8)) } }
            } }.padding(24).background(RoundedRectangle(cornerRadius: 46, style: .continuous).fill(.black.opacity(0.45))).offset(y: 190 * (1 - up)).padding(.bottom, 30)
            if s == "dockHide" { arrow.offset(x: 60, y: -20) }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    private var tidy: some View {
        let shut = ease((t - 1.0) / 0.4) - ease((t - 2.5) / 0.4), l = ["cloud.fill", "wifi", "airpods", "paperclip", "bell.fill", "battery.75percent"]
        return VStack { HStack(spacing: 30) { Spacer(); ForEach(0..<4, id: \.self) { i in Image(systemName: l[i]).opacity(1 - shut).frame(width: 44 * (1 - shut)) }; Image(systemName: "chevron.left").rotationEffect(.degrees(180 * shut)).foregroundStyle(Dawn.tangerine).fontWeight(.black); Image(systemName: l[4]); Image(systemName: l[5]); Text("9:41") }.font(.system(size: 34, weight: .semibold)).foregroundStyle(.white).padding(.horizontal, 34).frame(height: 84).background(.black.opacity(0.84)); Spacer(); arrow.offset(x: 196, y: -218); Spacer() }
    }
    /// The Mac itself gets a knock: how hard it has to be.
    private func shake(_ i: String, _ v: Double, _ s: String) -> some View {
        let b = max(t - 0.4, 0).truncatingRemainder(dividingBy: 1.6), k = exp(-b * 4) * v, x = t < 0.4 ? 0 : k * sin(b * 40) * 26
        return VStack(spacing: 44) {
            ZStack { ForEach(0..<3, id: \.self) { n in Circle().stroke(Dawn.tangerine.opacity(max(0, 0.9 - b * 0.9 - Double(n) * 0.2)), lineWidth: 11).frame(width: 190 + b * 170 * v + CGFloat(n) * 44) }; Image(systemName: i).font(.system(size: 140, weight: .bold)).foregroundStyle(ink).scaleEffect(1 + 0.2 * k) }.frame(height: 340).offset(x: x, y: x * 0.4)
            Text(s).font(.giant(46)).foregroundStyle(ink).lineLimit(1)
        }
    }
}
