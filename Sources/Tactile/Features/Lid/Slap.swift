import AppKit
import AVFoundation
import Foundation
import QuartzCore

/// Recent user input, so typing or clicking (which shakes the chassis a little) isn't taken for a slap.
enum InputActivity {
    static var lastKeyTime: CFTimeInterval = 0
    static var lastClickTime: CFTimeInterval = 0
    /// Our own Taptic Engine pulses also shake the chassis.
    static var lastHapticTime: CFTimeInterval = 0

    /// True when the chassis was probably shaken by typing, clicking or a haptic pulse.
    static func recentlyBusy(key: Double = 0.35, click: Double = 0.25) -> Bool {
        let now = CACurrentMediaTime()
        return now - lastKeyTime < key || now - lastClickTime < click || now - lastHapticTime < 0.2
    }
}

// MARK: - Detector

/// Impact detector for the accelerometer stream: gravity removed with a slow low-pass filter,
/// an adaptive noise floor, and an amplitude + jerk trigger with a short peak hold and refractory period.
final class SlapDetector {
    var thresholds: (amp: Double, jerk: Double, big: Double)

    private let rate = SPUStream.rate
    private var n = 0
    private var gravity = (0.0, 0.0, 0.0)
    private var prev = (0.0, 0.0, 0.0)
    private var noise = 0.02
    private var noiseDev = 0.01
    private var inImpact = false
    private var peak = 0.0
    private var impactStart = 0.0
    private var refractoryUntil = 0.0

    init(thresholds: (amp: Double, jerk: Double, big: Double)) { self.thresholds = thresholds }

    /// Returns the peak amplitude (g) when an impact finishes.
    func process(_ x: Double, _ y: Double, _ z: Double) -> Double? {
        let dt = 1 / rate
        let t = Double(n) * dt
        n += 1
        if n == 1 { gravity = (x, y, z); return nil }

        let ag = exp(-dt / 0.5)
        gravity = (ag * gravity.0 + (1 - ag) * x, ag * gravity.1 + (1 - ag) * y, ag * gravity.2 + (1 - ag) * z)
        let lin = (x - gravity.0, y - gravity.1, z - gravity.2)
        let mag = (lin.0 * lin.0 + lin.1 * lin.1 + lin.2 * lin.2).squareRoot()
        let jerk = (abs(lin.0 - prev.0) + abs(lin.1 - prev.1) + abs(lin.2 - prev.2)) * rate
        prev = lin
        if t < 0.3 { return nil }

        if mag < noise + 4 * noiseDev + 0.02 {
            let an = exp(-dt / 1.25)
            noise = an * noise + (1 - an) * mag
            noiseDev = an * noiseDev + (1 - an) * abs(mag - noise)
        }
        let dynamic = max(thresholds.amp, noise + 7 * noiseDev)

        if inImpact {
            peak = max(peak, mag)
            if mag < dynamic * 0.5 || t - impactStart > 0.05 {
                inImpact = false
                refractoryUntil = t + 0.14
                return peak
            }
            return nil
        }
        guard t >= refractoryUntil else { return nil }
        if (mag >= dynamic && jerk >= thresholds.jerk) || mag >= thresholds.big {
            inImpact = true
            peak = mag
            impactStart = t
        }
        return nil
    }

    static func intensity(_ amp: Double) -> Double {
        let t = min(max((amp - 0.15) / (1.8 - 0.15), 0), 1)
        return log(1 + t * 99) / log(100)
    }
}

// MARK: - Sounds

final class SoundEngine {
    static let shared = SoundEngine()

    private let engine = AVAudioEngine()
    private var players: [AVAudioPlayerNode] = []
    private var nextPlayer = 0
    private let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
    private var smacks: [AVAudioPCMBuffer] = []
    private var cartoons: [AVAudioPCMBuffer] = []
    private let speech = AVSpeechSynthesizer()
    private var customPlayers: [AVAudioPlayer] = []

    private static let systemSounds = ["Pop", "Tink", "Bottle", "Frog", "Funk", "Glass", "Hero", "Morse", "Ping", "Purr", "Sosumi", "Submarine", "Basso", "Blow"]

    private static let lines: [[String]] = [
        ["Hey.", "Huh?", "Ow.", "Excuse me?", "Hmm?", "Was that a tap?"],
        ["Ouch!", "Hey! Stop that!", "Ow ow ow!", "Rude!", "Why?!", "Not cool!"],
        ["OUCH!", "What was that for?!", "Okay, okay, I'm awake!", "Watch it!", "That really hurt!", "I have feelings, you know!"],
    ]

    private let sirenPlayer = AVAudioPlayerNode()
    private var creaks: [AVAudioPCMBuffer] = []
    private var clicks: [AVAudioPCMBuffer] = []
    private var lastCreak = 0.0

    private init() {
        for _ in 0..<4 {
            let p = AVAudioPlayerNode()
            engine.attach(p)
            engine.connect(p, to: engine.mainMixerNode, format: format)
            players.append(p)
        }
        engine.attach(sirenPlayer)
        engine.connect(sirenPlayer, to: engine.mainMixerNode, format: format)
        smacks = (0..<6).map { makeSmack(seed: $0) }
        cartoons = (0..<3).map { makeBoing(seed: $0) } + (0..<3).map { makeBonk(seed: $0) }
        creaks = (0..<8).map { makeCreak(seed: $0) }
        clicks = [makeClick(freq: 1900), makeClick(freq: 1250)]
    }

    // MARK: Extra voices (hinge creak, alarm siren, metronome, tones)

    /// A short stick-slip grain; call repeatedly while the lid moves.
    func creak(speed: Double, angle: Double, volume: Double) {
        let now = CACurrentMediaTime()
        guard speed > 4, now - lastCreak > 0.045 else { return }
        lastCreak = now
        let idx = min(Int(angle / 140 * Double(creaks.count)), creaks.count - 1)
        let v = Float(min(1, speed / 120) * volume)
        playBuffer(creaks[max(idx, 0)], volume: v, pitch: 0)
    }

    func metronomeClick(accent: Bool, volume: Double) {
        playBuffer(clicks[accent ? 0 : 1], volume: Float(volume), pitch: 0)
    }

    func tone(_ freq: Double, seconds: Double, volume: Double) {
        let b = buffer(seconds: seconds) { _, t in
            let env = min(1, t / 0.005) * min(1, (seconds - t) / 0.01)
            return Float(sin(2 * .pi * freq * t) * env * 0.5)
        }
        playBuffer(b, volume: Float(volume), pitch: 0)
    }

    private(set) var sirenOn = false

    func siren(_ on: Bool) {
        guard on != sirenOn else { return }
        sirenOn = on
        if on {
            if !engine.isRunning { try? engine.start() }
            var phase = 0.0
            let b = buffer(seconds: 1.2) { _, t in
                // Two-tone wail between 700 and 1500 Hz.
                let f = 1100 + 400 * sin(2 * .pi * t / 1.2 - .pi / 2)
                phase += 2 * .pi * f / 44_100
                let sq = sin(phase) + 0.3 * sin(3 * phase)
                return Float(sq * 0.45)
            }
            sirenPlayer.volume = 1
            sirenPlayer.scheduleBuffer(b, at: nil, options: .loops)
            sirenPlayer.play()
        } else {
            sirenPlayer.stop()
        }
    }

    private func makeCreak(seed: Int) -> AVAudioPCMBuffer {
        var rng = SeededRandom(seed: UInt64(seed + 11))
        let f = 380 + Double(seed) * 70      // resonance rises with angle
        var y1 = 0.0, y2 = 0.0
        let r = 0.995, w = 2 * Double.pi * f / 44_100
        let a1 = 2 * r * cos(w), a2 = -r * r
        var nextPulse = 0.0
        return buffer(seconds: 0.07) { _, t in
            var x = 0.0
            if t >= nextPulse {
                x = 0.6 + rng.next() * 0.4
                nextPulse = t + 0.004 + rng.next() * 0.006
            }
            let y = x + a1 * y1 + a2 * y2
            y2 = y1; y1 = y
            let env = min(1, t / 0.004) * max(0, 1 - t / 0.07)
            return Float(y * 0.035 * env)
        }
    }

    private func makeClick(freq: Double) -> AVAudioPCMBuffer {
        buffer(seconds: 0.05) { _, t in Float(sin(2 * .pi * freq * t) * exp(-t * 90) * 0.7) }
    }

    func play(pack: SoundPack, intensity: Double, volume: Double) {
        let v = Float(min(max(volume, 0), 1))
        switch pack {
        case .none: break
        case .voice: say(Self.lines[min(Int(intensity * 3), 2)].randomElement()!, pitch: 0.85 + intensity * 0.6, rate: 0.5 + intensity * 0.12, volume: v)
        case .smack: playBuffer(smacks.randomElement()!, volume: v, pitch: intensity)
        case .cartoon: playBuffer(cartoons.randomElement()!, volume: v, pitch: intensity)
        case .system:
            let s = NSSound(contentsOfFile: "/System/Library/Sounds/\(Self.systemSounds.randomElement()!).aiff", byReference: true)
            s?.volume = v
            s?.play()
        case .custom: playCustom(volume: v)
        }
    }

    func say(_ text: String, pitch: Double = 1, rate: Double = 0.5, volume: Float = 0.9) {
        let u = AVSpeechUtterance(string: text)
        u.pitchMultiplier = Float(min(max(pitch, 0.5), 2))
        u.rate = min(max(Float(rate), AVSpeechUtteranceMinimumSpeechRate), AVSpeechUtteranceMaximumSpeechRate)
        u.volume = volume
        if speech.isSpeaking { speech.stopSpeaking(at: .immediate) }
        speech.speak(u)
    }

    private func playBuffer(_ buffer: AVAudioPCMBuffer, volume: Float, pitch: Double) {
        if !engine.isRunning { try? engine.start() }
        guard engine.isRunning else { return }
        let p = players[nextPlayer]
        nextPlayer = (nextPlayer + 1) % players.count
        p.stop()
        p.volume = volume
        p.scheduleBuffer(buffer, at: nil, options: [])
        p.play()
    }

    private func playCustom(volume: Float) {
        let folder = ConfigStore.shared.soundsFolder
        let exts: Set<String> = ["mp3", "wav", "aiff", "aif", "m4a", "caf"]
        let files = (try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil))?
            .filter { exts.contains($0.pathExtension.lowercased()) } ?? []
        guard let url = files.randomElement(), let p = try? AVAudioPlayer(contentsOf: url) else {
            playBuffer(smacks.randomElement()!, volume: volume, pitch: 0.5)
            return
        }
        p.volume = volume
        p.play()
        customPlayers.append(p)
        customPlayers.removeAll { !$0.isPlaying && $0 !== p }
    }

    // MARK: Synthesis

    private func buffer(seconds: Double, _ fill: (Int, Double) -> Float) -> AVAudioPCMBuffer {
        let frames = AVAudioFrameCount(seconds * format.sampleRate)
        let b = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frames)!
        b.frameLength = frames
        let data = b.floatChannelData![0]
        for i in 0..<Int(frames) { data[i] = fill(i, Double(i) / format.sampleRate) }
        return b
    }

    /// A slap: a bright noise crack over a short low thump.
    private func makeSmack(seed: Int) -> AVAudioPCMBuffer {
        var rng = SeededRandom(seed: UInt64(seed + 1))
        let crackDecay = 0.012 + Double(seed) * 0.002
        let thumpFreq = 90 + Double(seed) * 12
        var last: Float = 0
        return buffer(seconds: 0.25) { _, t in
            let noise = Float(rng.next() * 2 - 1)
            let hp = noise - last * 0.6   // crude high-pass for a sharper crack
            last = noise
            let crack = hp * Float(exp(-t / crackDecay))
            let thump = Float(sin(2 * .pi * thumpFreq * t * (1 - t)) * exp(-t / 0.045)) * 0.8
            return (crack * 0.9 + thump) * 0.8
        }
    }

    private func makeBoing(seed: Int) -> AVAudioPCMBuffer {
        var phase = 0.0
        let base = 160 + Double(seed) * 40
        return buffer(seconds: 0.6) { _, t in
            let f = base + 260 * (1 - exp(-t * 9)) + 40 * sin(2 * .pi * 11 * t) * exp(-t * 3)
            phase += 2 * .pi * f / 44_100
            return Float(sin(phase) * exp(-t * 4.5)) * 0.6
        }
    }

    private func makeBonk(seed: Int) -> AVAudioPCMBuffer {
        let f1 = 620 + Double(seed) * 90, f2 = f1 * 1.62
        return buffer(seconds: 0.3) { _, t in
            let tone = sin(2 * .pi * f1 * t) * exp(-t * 22) + 0.5 * sin(2 * .pi * f2 * t) * exp(-t * 30)
            let click = t < 0.003 ? (1 - t / 0.003) : 0
            return Float(tone * 0.6 + click * 0.5)
        }
    }
}

struct SeededRandom {
    private var state: UInt64
    init(seed: UInt64) { state = seed &* 0x9E37_79B9_7F4A_7C15 }
    mutating func next() -> Double {
        state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
        return Double(state >> 11) / Double(1 << 53)
    }
}

// MARK: - Screen flash

final class ScreenFlash {
    private static var windows: [NSWindow] = []

    static func flash(intensity: Double) {
        for screen in NSScreen.screens {
            let w = NSWindow(contentRect: screen.frame, styleMask: .borderless, backing: .buffered, defer: false, screen: screen)
            w.isOpaque = false
            w.backgroundColor = NSColor.white
            w.ignoresMouseEvents = true
            w.level = .screenSaver
            w.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
            w.isReleasedWhenClosed = false
            w.alphaValue = CGFloat(0.15 + intensity * 0.35)
            w.orderFrontRegardless()
            windows.append(w)
            NSAnimationContext.runAnimationGroup({ ctx in
                ctx.duration = 0.35
                w.animator().alphaValue = 0
            }, completionHandler: {
                w.orderOut(nil)
                windows.removeAll { $0 === w }
            })
        }
    }
}

// MARK: - Controller

final class SlapController: ObservableObject {
    static let shared = SlapController()

    @Published private(set) var running = false
    @Published private(set) var lastIntensity = 0.0
    @Published private(set) var todayCount = UserDefaults.standard.integer(forKey: "slap.today")
    @Published private(set) var hardest = UserDefaults.standard.double(forKey: "slap.hardest")

    private let detector = SlapDetector(thresholds: SlapSensitivity.medium.thresholds)
    private var combo = 0
    private var comboWork: DispatchWorkItem?
    /// Paused (e.g. while the trackpad control pad is in use).
    var suppressed = false

    private var config: SlapConfig { ConfigStore.shared.config.slap }

    func start() {
        let acc = Accelerometer.shared
        detector.thresholds = config.sensitivity.thresholds
        acc.subscribe("slap") { [weak self] x, y, z, _ in
            guard let self, let amp = self.detector.process(x, y, z) else { return }
            DispatchQueue.main.async { self.handle(amplitude: amp) }
        }
        running = acc.available
        rollDay()
    }

    func stop() {
        Accelerometer.shared.unsubscribe("slap")
        running = false
    }

    /// Minimum amplitude that counts as a slap right now (knocks stay below it).
    var slapThreshold: Double { config.enabled ? config.sensitivity.thresholds.amp : .infinity }

    func apply(_ c: SlapConfig) {
        detector.thresholds = c.sensitivity.thresholds
        if c.enabled, !running { start() } else if !c.enabled, running { stop() }
    }

    /// Simulate a slap (menu item / settings button).
    func test(intensity: Double = 0.6) { handle(amplitude: 0.15 + intensity * 1.65, force: true) }

    private func handle(amplitude: Double, force: Bool = false) {
        let c = config
        guard c.enabled || force else { return }
        if !force {
            guard !suppressed else { return }
            if c.ignoreWhileTyping, InputActivity.recentlyBusy() { return }
        }
        let intensity = SlapDetector.intensity(amplitude)
        lastIntensity = intensity
        combo += 1
        bumpStats(amplitude)

        let volume = c.dynamicVolume ? c.volume * (0.35 + 0.65 * intensity) : c.volume
        SoundEngine.shared.play(pack: c.sound, intensity: intensity, volume: volume)
        if c.haptics { Haptics.play(.slap) }
        if c.flash { ScreenFlash.flash(intensity: intensity) }
        ActivityBus.shared.post(.slap(count: combo, intensity: intensity))

        comboWork?.cancel()
        let n = combo
        let w = DispatchWorkItem { [weak self] in self?.resolve(n) }
        comboWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + max(c.comboWindow, 0.2), execute: w)
    }

    private func resolve(_ n: Int) {
        combo = 0
        let c = config
        let action: PadAction = n == 1 ? c.single : n == 2 ? c.double : c.triple
        if c.announcer, n >= 2 {
            let words = [2: "Double slap!", 3: "Triple slap!", 4: "Quad combo!", 5: "Five hit combo!"]
            SoundEngine.shared.say(words[n] ?? "\(n) hit combo! Unstoppable!", pitch: 1.1, rate: 0.52)
        }
        if action.kind != .none {
            ActionRunner.run(action)
            ActivityBus.shared.post(.toast(symbol: action.kind.symbol, text: action.displayName))
        }
    }

    private func rollDay() {
        let today = Calendar.current.startOfDay(for: Date()).timeIntervalSince1970
        if UserDefaults.standard.double(forKey: "slap.day") != today {
            UserDefaults.standard.set(today, forKey: "slap.day")
            todayCount = 0
            UserDefaults.standard.set(0, forKey: "slap.today")
        }
    }

    private func bumpStats(_ amp: Double) {
        rollDay()
        todayCount += 1
        UserDefaults.standard.set(todayCount, forKey: "slap.today")
        if amp > hardest {
            hardest = amp
            UserDefaults.standard.set(amp, forKey: "slap.hardest")
        }
    }
}

// MARK: - Activity bus (feeds the notch's live activities)

enum LiveEvent {
    case slap(count: Int, intensity: Double)
    case toast(symbol: String, text: String)
    case port(symbol: String, title: String, detail: String, connected: Bool)
    case device(symbol: String, name: String, batteries: [DeviceBattery], connected: Bool)
    case lowBattery(percent: Int, minutes: Int, saved: Bool)
}

struct DeviceBattery: Equatable, Hashable {
    let label: String
    let percent: Int
}

final class ActivityBus {
    static let shared = ActivityBus()
    var handlers: [(LiveEvent) -> Void] = []
    func post(_ e: LiveEvent) { handlers.forEach { $0(e) } }
}
