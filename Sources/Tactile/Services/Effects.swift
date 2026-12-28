import AppKit
import Combine
import QuartzCore

// MARK: - Haptic Morse & minute repeater

/// Plays patterns on the trackpad's Taptic Engine (felt with a finger resting on the trackpad).
final class HapticMorse: ObservableObject {
    static let shared = HapticMorse()

    @Published private(set) var playing = false
    @Published private(set) var current = ""
    private var work: [DispatchWorkItem] = []

    static let code: [Character: String] = [
        "a": ".-", "b": "-...", "c": "-.-.", "d": "-..", "e": ".", "f": "..-.", "g": "--.", "h": "....", "i": "..",
        "j": ".---", "k": "-.-", "l": ".-..", "m": "--", "n": "-.", "o": "---", "p": ".--.", "q": "--.-", "r": ".-.",
        "s": "...", "t": "-", "u": "..-", "v": "...-", "w": ".--", "x": "-..-", "y": "-.--", "z": "--..",
        "0": "-----", "1": ".----", "2": "..---", "3": "...--", "4": "....-", "5": ".....", "6": "-....", "7": "--...",
        "8": "---..", "9": "----.",
    ]

    enum Pulse { case weak, strong, gap(Double) }

    /// Morse: dot = light tap, dash = firm tap; letters and words separated by pauses.
    func play(text: String, unit: Double = 0.12, audible: Bool = false) {
        var seq: [Pulse] = []
        for ch in text.lowercased() {
            if ch == " " { seq.append(.gap(unit * 7)); continue }
            guard let m = Self.code[ch] else { continue }
            for s in m { seq.append(s == "." ? .weak : .strong); seq.append(.gap(s == "." ? unit * 1.6 : unit * 2.6)) }
            seq.append(.gap(unit * 3))
        }
        run(seq, label: text, audible: audible)
    }

    /// Like a minute-repeater watch: hours as firm taps, quarter hours as double taps, then minutes as light taps.
    func tellTime(audible: Bool = false) {
        let c = Calendar.current.dateComponents([.hour, .minute], from: Date())
        var h = (c.hour ?? 0) % 12
        if h == 0 { h = 12 }
        let m = c.minute ?? 0
        var seq: [Pulse] = []
        for _ in 0..<h { seq += [.strong, .gap(0.42)] }
        seq.append(.gap(0.6))
        for _ in 0..<(m / 15) { seq += [.strong, .gap(0.13), .weak, .gap(0.5)] }
        seq.append(.gap(0.6))
        for _ in 0..<(m % 15) { seq += [.weak, .gap(0.3)] }
        run(seq, label: String(format: "%d:%02d", h, m), audible: audible)
    }

    func run(_ seq: [Pulse], label: String, audible: Bool = false) {
        stop()
        playing = true
        current = label
        var t = 0.0
        for p in seq {
            switch p {
            case .gap(let g): t += g
            case .weak, .strong:
                let strong: Bool = { if case .strong = p { return true }; return false }()
                let w = DispatchWorkItem {
                    strong ? Haptics.strong() : Haptics.weak()
                    if audible { SoundEngine.shared.tone(strong ? 660 : 990, seconds: strong ? 0.12 : 0.05, volume: 0.4) }
                }
                work.append(w)
                DispatchQueue.main.asyncAfter(deadline: .now() + t, execute: w)
            }
        }
        let end = DispatchWorkItem { [weak self] in self?.playing = false; self?.current = "" }
        work.append(end)
        DispatchQueue.main.asyncAfter(deadline: .now() + t + 0.2, execute: end)
    }

    func stop() {
        work.forEach { $0.cancel() }
        work.removeAll()
        playing = false
        current = ""
    }
}

// MARK: - Metronome

final class Metronome: ObservableObject {
    static let shared = Metronome()

    @Published private(set) var running = false
    @Published private(set) var beat = 0
    @Published var audible = true
    private var timer: DispatchSourceTimer?
    private var count = 0

    var bpm: Double { min(max(ConfigStore.shared.config.effects.metronomeBPM, 30), 260) }
    var beats: Int { min(max(ConfigStore.shared.config.effects.metronomeBeats, 1), 12) }

    func toggle() { running ? stop() : start() }

    func start() {
        stop()
        running = true
        count = 0
        let t = DispatchSource.makeTimerSource(flags: .strict, queue: .main)
        t.schedule(deadline: .now(), repeating: 60 / bpm, leeway: .milliseconds(1))
        t.setEventHandler { [weak self] in self?.tick() }
        t.resume()
        timer = t
    }

    func restartIfRunning() { if running { start() } }

    func stop() {
        timer?.cancel()
        timer = nil
        running = false
        beat = 0
    }

    private func tick() {
        let accent = count % beats == 0
        beat = count % beats
        count += 1
        accent ? Haptics.strong() : Haptics.weak()
        if audible { SoundEngine.shared.metronomeClick(accent: accent, volume: 0.6) }
        if ConfigStore.shared.config.effects.keyboardFlash, accent { KeyboardFX.shared.flash(duration: 0.08) }
    }
}

// MARK: - Keyboard backlight effects

final class KeyboardFX: ObservableObject {
    static let shared = KeyboardFX()

    @Published private(set) var mode = "Off"
    private var timer: Timer?
    private var saved: Double?
    private var flashing = false
    private var alarmOn = false
    private var cancellables = Set<AnyCancellable>()

    private var config: EffectsConfig { ConfigStore.shared.config.effects }

    func start() {
        FocusTimer.shared.$running.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.reevaluate() }.store(in: &cancellables)
        NowPlaying.shared.$isPlaying.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.reevaluate() }.store(in: &cancellables)
        ConfigStore.shared.$config.map(\.effects).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.reevaluate() }
        }.store(in: &cancellables)
        ActivityBus.shared.handlers.append { [weak self] e in
            guard let self, self.config.keyboardFlash else { return }
            switch e {
            case .slap, .port, .device, .lowBattery: self.flash(duration: 0.18)
            case .toast: self.flash(duration: 0.12)
            }
        }
    }

    private func begin() {
        if saved == nil { saved = KeyboardBacklight.get() }
        HUDFeed.shared.ignoreKeyboard = true
    }

    private func end() {
        timer?.invalidate(); timer = nil
        if let s = saved { KeyboardBacklight.set(s) }
        saved = nil
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { if self.timer == nil, !self.flashing { HUDFeed.shared.ignoreKeyboard = false } }
        mode = "Off"
    }

    func reevaluate() {
        if alarmOn { return }
        if config.keyboardBreathing, FocusTimer.shared.running { run(mode: "Breathing (focus timer)") { t in 0.08 + 0.55 * (0.5 - 0.5 * cos(t * 2 * .pi / 5)) }; return }
        if config.keyboardMusicPulse, NowPlaying.shared.isPlaying {
            AudioSpectrum.shared.retain(key: "keyboard")
            run(mode: "Music pulse") { _ in
                let l = AudioSpectrum.shared.level
                return 0.05 + min(0.95, l * 1.6)
            }
            return
        }
        AudioSpectrum.shared.release(key: "keyboard")
        if timer != nil { end() }
    }

    private func run(mode: String, _ f: @escaping (Double) -> Double) {
        begin()
        self.mode = mode
        timer?.invalidate()
        let start = CACurrentMediaTime()
        let t = Timer(timeInterval: 1.0 / 24, repeats: true) { _ in
            KeyboardBacklight.set(min(max(f(CACurrentMediaTime() - start), 0), 1))
        }
        RunLoop.main.add(t, forMode: .common)
        timer = t
    }

    func flash(duration: Double = 0.15) {
        guard timer == nil, !flashing else { return }
        flashing = true
        begin()
        KeyboardBacklight.set(1)
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            self.flashing = false
            if self.timer == nil { self.end() }
        }
    }

    func alarm(_ on: Bool) {
        alarmOn = on
        if on {
            var lit = false
            begin()
            mode = "Alarm"
            timer?.invalidate()
            let t = Timer(timeInterval: 0.15, repeats: true) { _ in lit.toggle(); KeyboardBacklight.set(lit ? 1 : 0) }
            RunLoop.main.add(t, forMode: .common)
            timer = t
        } else {
            end()
            reevaluate()
        }
    }
}

// MARK: - Appearance (dark mode)

enum Appearance {
    static var isDark: Bool {
        UserDefaults.standard.string(forKey: "AppleInterfaceStyle") == "Dark"
            || NSApp.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
    }

    static func setDark(_ dark: Bool) {
        let src = "tell application \"System Events\" to tell appearance preferences to set dark mode to \(dark)"
        DispatchQueue.global(qos: .userInitiated).async {
            var err: NSDictionary?
            NSAppleScript(source: src)?.executeAndReturnError(&err)
            if let err { NSLog("Tactile dark mode: \(err)") }
        }
    }
}

// MARK: - Ambient light

final class LightController: ObservableObject {
    static let shared = LightController()

    @Published private(set) var lux: Double?
    @Published private(set) var history: [Double] = Array(repeating: 0, count: 120)
    @Published private(set) var covered = false

    private var timer: Timer?
    private var uiUsers = 0
    private var baseline: Double?
    private var coverStart: Double?
    private var darkSince: Double?
    private var brightSince: Double?
    private var lastAction = 0.0
    private var cancellables = Set<AnyCancellable>()

    private var config: LightConfig { ConfigStore.shared.config.light }

    func start() {
        ConfigStore.shared.$config.map(\.light).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.reschedule() }
        }.store(in: &cancellables)
        reschedule()
    }

    func retainUI() { uiUsers += 1; reschedule() }
    func releaseUI() { uiUsers = max(0, uiUsers - 1); reschedule() }

    private func reschedule() {
        let c = config
        let interval: Double? = (c.enabled && c.coverGesture) || uiUsers > 0 ? 0.1 : (c.enabled && c.autoDark ? 2 : nil)
        timer?.invalidate(); timer = nil
        guard let interval, AmbientLightSensor.shared.available else { return }
        let t = Timer(timeInterval: interval, repeats: true) { [weak self] _ in self?.tick(interval) }
        RunLoop.main.add(t, forMode: .common)
        timer = t
        tick(interval)
    }

    private func tick(_ dt: Double) {
        guard let v = AmbientLightSensor.shared.read() else { return }
        lux = v
        if uiUsers > 0 {
            var h = history
            h.removeFirst()
            h.append(v)
            history = h
        }
        let now = CACurrentMediaTime()
        let c = config
        guard c.enabled else { return }

        if c.coverGesture {
            let b = baseline ?? v
            if !covered { baseline = b + (v - b) * min(1, dt / 3) }
            if !covered, b > 5, v < b * 0.2 {
                covered = true
                coverStart = now
            } else if covered, v > (baseline ?? 0) * 0.6 {
                covered = false
                if let s = coverStart, (0.25...2.0).contains(now - s), now - lastAction > 2, c.coverAction.kind != .none {
                    lastAction = now
                    Haptics.strong()
                    ActivityBus.shared.post(.toast(symbol: "hand.raised.fill", text: "Wave → \(c.coverAction.displayName)"))
                    ActionRunner.run(c.coverAction)
                }
                coverStart = nil
            } else if covered, let s = coverStart, now - s > 3 {
                // Lights went out rather than a hand: re-baseline.
                covered = false
                baseline = v
                coverStart = nil
            }
        }

        if c.autoDark, !covered {
            if v < c.darkLux { darkSince = darkSince ?? now; brightSince = nil }
            else if v > c.lightLux { brightSince = brightSince ?? now; darkSince = nil }
            else { darkSince = nil; brightSince = nil }
            if let d = darkSince, now - d > 30, !Appearance.isDark {
                darkSince = nil
                Appearance.setDark(true)
                ActivityBus.shared.post(.toast(symbol: "moon.fill", text: "Room got dark — Dark Mode"))
            }
            if let b = brightSince, now - b > 30, Appearance.isDark {
                brightSince = nil
                Appearance.setDark(false)
                ActivityBus.shared.post(.toast(symbol: "sun.max.fill", text: "Bright room — Light Mode"))
            }
        }
    }
}
