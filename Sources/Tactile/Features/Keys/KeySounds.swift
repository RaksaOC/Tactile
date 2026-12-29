import AVFoundation
import AppKit

/// A pool of voices that answers at once. Everything it plays is made here, not recorded.
final class SoundPool {
    static let rate = 44_100.0
    private let engine = AVAudioEngine()
    private var players: [AVAudioPlayerNode] = [], next = 0
    private let format = AVAudioFormat(standardFormatWithSampleRate: SoundPool.rate, channels: 1)!
    private var rest: DispatchWorkItem?
    private let queue: DispatchQueue

    init(voices: Int, queue: DispatchQueue = .main) { self.queue = queue; for _ in 0..<voices { let p = AVAudioPlayerNode(); engine.attach(p); engine.connect(p, to: engine.mainMixerNode, format: format); players.append(p) } }

    static func buffer(_ s: [Float]) -> AVAudioPCMBuffer {
        let f = AVAudioFormat(standardFormatWithSampleRate: rate, channels: 1)!, b = AVAudioPCMBuffer(pcmFormat: f, frameCapacity: AVAudioFrameCount(max(s.count, 1)))!
        b.frameLength = AVAudioFrameCount(s.count); s.withUnsafeBufferPointer { p in if let a = p.baseAddress { b.floatChannelData![0].update(from: a, count: s.count) } }; return b
    }
    func play(_ b: AVAudioPCMBuffer, volume: Double, pan: Double = 0) {
        if !engine.isRunning { try? engine.start() }
        guard engine.isRunning else { return }
        let p = players[next]; next = (next + 1) % players.count
        p.stop(); p.volume = Float(volume); p.pan = Float(pan); p.scheduleBuffer(b, at: nil, options: []); p.play()
        rest?.cancel() // a running engine keeps the sound card awake
        let w = DispatchWorkItem { [weak self] in self?.engine.pause() }; rest = w
        queue.asyncAfter(deadline: .now() + 20, execute: w)
    }
    func stop() { engine.stop() }
}

/// The recipes of the typing sounds.
enum KeyVoice {
    enum Key: Int, CaseIterable { case letter, space, enter, delete }
    static func kind(_ code: Int64) -> Key { code == 49 ? .space : code == 36 || code == 76 ? .enter : code == 51 || code == 117 ? .delete : .letter }

    /// Rings of a struck body: frequency, loudness, how fast it dies.
    private static func ring(_ n: Int, _ modes: [(f: Double, a: Double, d: Double)], noise: Double, noiseDecay: Double, dark: Double, seed: Int) -> [Float] {
        var r = SeededRandom(seed: UInt64(seed + 3)), low = 0.0
        return (0..<n).map { i in
            let t = Double(i) / SoundPool.rate; var s = 0.0
            for m in modes { s += sin(2 * .pi * m.f * t) * m.a * exp(-t * m.d) }
            low += dark * ((r.next() * 2 - 1) - low)
            return Float((s + low * noise * exp(-t * noiseDecay)) * min(1, t / 0.0006))
        }
    }
    static func make(_ p: KeySoundPack, _ k: Key, down: Bool, seed: Int) -> [Float] {
        var r = SeededRandom(seed: UInt64(seed * 31 + 7)); let v = 0.94 + r.next() * 0.12
        let deep = (k == .space ? 0.68 : k == .enter ? 0.8 : k == .delete ? 0.9 : 1) * v, up = down ? 1.0 : 1.35, soft = down ? 1.0 : 0.42, S = Int(SoundPool.rate)
        var out: [Float]
        switch p {
        case .creamy: out = ring(S / 9, [(310 * deep * up, 0.55, 70), (640 * deep * up, 0.3, 95), (1180 * deep, 0.1, 150)], noise: 0.7, noiseDecay: 130, dark: 0.22, seed: seed)
        case .thocky: out = ring(S / 7, [(172 * deep * up, 0.8, 55), (395 * deep * up, 0.35, 80), (820 * deep, 0.1, 140)], noise: 0.55, noiseDecay: 110, dark: 0.13, seed: seed)
        case .clicky:
            out = ring(S / 9, [(420 * deep * up, 0.35, 90), (2700 * v, 0.2, 210)], noise: 0.6, noiseDecay: 160, dark: 0.4, seed: seed)
            let click = ring(S / 40, [(4300 * v, 0.6, 380), (6100 * v, 0.3, 500)], noise: 0.6, noiseDecay: 700, dark: 0.9, seed: seed + 9), at = down ? S / 90 : 0
            for i in click.indices where i + at < out.count { out[i + at] += click[i] }
        case .typewriter:
            out = ring(S / 6, [(1240 * v, 0.25, 60), (2130 * v, 0.2, 80), (330 * deep, 0.45, 60)], noise: 1, noiseDecay: 90, dark: 0.55, seed: seed)
            if down, k == .enter { let bell = ring(S, [(2093, 0.5, 5), (4186, 0.16, 8), (6280, 0.06, 12)], noise: 0, noiseDecay: 1, dark: 1, seed: 1); out += [Float](repeating: 0, count: bell.count - out.count); for i in bell.indices { out[i] += bell[i] * 0.7 } }
        case .raindrops:
            guard down else { return [0] }
            let f0 = (700 + r.next() * 900) * deep; var ph = 0.0
            out = (0..<S / 6).map { i in let t = Double(i) / SoundPool.rate; ph += 2 * .pi * f0 * (1 + 1.1 * t / 0.16) / SoundPool.rate; return Float(sin(ph) * exp(-t * 26) * min(1, t / 0.004) * 0.7) }
        case .bubbles:
            let f0 = (down ? 330 : 620) * (0.8 + r.next() * 0.5) * deep; var ph = 0.0
            out = (0..<S / 11).map { i in let t = Double(i) / SoundPool.rate; ph += 2 * .pi * f0 * pow(2, t / 0.05) / SoundPool.rate; return Float(sin(ph) * exp(-t * 34) * min(1, t / 0.003) * 0.8) }
        case .wood: out = ring(S / 8, [(560 * deep * up, 0.7, 60), (1310 * deep * up, 0.35, 95), (2240 * v, 0.12, 160)], noise: 0.3, noiseDecay: 260, dark: 0.3, seed: seed)
        case .arcade:
            guard down else { return [0] }
            let notes = k == .enter ? [523.0, 784, 1046] : k == .space ? [262.0] : k == .delete ? [392.0, 262] : [[440.0, 494, 523, 587, 659, 784][seed % 6]]
            out = notes.flatMap { f in (0..<S / 22).map { i in let t = Double(i) / SoundPool.rate; return Float((sin(2 * .pi * f * t) > 0 ? 0.28 : -0.28) * exp(-t * 22) * min(1, (1.0 / 22 - t) / 0.005)) } }
        }
        return out.map { Float(tanh(Double($0) * soft * 1.2)) }
    }
}

final class KeySounds {
    static let shared = KeySounds()
    /// Never the main thread: a key must not wait for its sound.
    private let queue = DispatchQueue(label: "tactile.keysounds", qos: .userInteractive)
    private lazy var pool = SoundPool(voices: 12, queue: queue)
    private var made: KeySoundPack?, sounds: [Int: [AVAudioPCMBuffer]] = [:], turn = 0
    private func load(_ p: KeySoundPack) {
        guard made != p else { return }
        made = p; sounds = [:]
        for k in KeyVoice.Key.allCases { for d in [true, false] { sounds[k.rawValue * 2 + (d ? 0 : 1)] = (0..<5).map { SoundPool.buffer(KeyVoice.make(p, k, down: d, seed: $0 + k.rawValue * 5)) } } }
    }
    /// Everything made before the first key.
    func warm(_ p: KeySoundPack) { queue.async { self.load(p); _ = self.pool } }
    func play(_ code: Int64, down: Bool, pack: KeySoundPack, volume: Double) { queue.async { self.sound(code, down, pack, volume) } }
    private func sound(_ code: Int64, _ down: Bool, _ pack: KeySoundPack, _ volume: Double) {
        load(pack); turn = (turn + 1) % 5
        guard let b = sounds[KeyVoice.kind(code).rawValue * 2 + (down ? 0 : 1)]?[turn] else { return }
        // keys on the left come from the left
        let x = KeyMap.place(code).map { $0 * 2 - 1 } ?? 0
        pool.play(b, volume: volume * Double.random(in: 0.86...1), pan: x * 0.35)
    }
    func taste(_ p: KeySoundPack, _ v: Double) { for (i, c) in [Int64(17), 14, 9, 49, 36].enumerated() { DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.13) { self.play(c, down: true, pack: p, volume: v); DispatchQueue.main.asyncAfter(deadline: .now() + 0.07) { self.play(c, down: false, pack: p, volume: v) } } } }
}

// MARK: - The keyboard as a map

struct KeySpot: Identifiable { let code: Int64, face: String, top: String?, x: Double, y: Double, w: Double, h: Double; var id: Int64 { code } }

enum KeyMap {
    static let width = 14.5
    /// A MacBook's keys in units of one key.
    static let keys: [KeySpot] = {
        var out: [KeySpot] = []
        func row(_ y: Double, _ h: Double, _ l: [(Int64, String, String?, Double)]) { var x = 0.0; for k in l { out.append(KeySpot(code: k.0, face: k.1, top: k.2, x: x, y: y, w: k.3, h: h)); x += k.3 } }
        row(0, 0.72, [(53, "esc", nil, 1.5)] + [(122, "F1"), (120, "F2"), (99, "F3"), (118, "F4"), (96, "F5"), (97, "F6"), (98, "F7"), (100, "F8"), (101, "F9"), (109, "F10"), (103, "F11"), (111, "F12")].map { ($0.0, $0.1, nil, 1.0) } + [(-1, "", nil, 1)])
        row(0.72, 1, [(50, "`", "~", 1), (18, "1", "!", 1), (19, "2", "@", 1), (20, "3", "#", 1), (21, "4", "$", 1), (23, "5", "%", 1), (22, "6", "^", 1), (26, "7", "&", 1), (28, "8", "*", 1), (25, "9", "(", 1), (29, "0", ")", 1), (27, "-", "_", 1), (24, "=", "+", 1), (51, "delete", nil, 1.5)])
        row(1.72, 1, [(48, "tab", nil, 1.5), (12, "Q", nil, 1), (13, "W", nil, 1), (14, "E", nil, 1), (15, "R", nil, 1), (17, "T", nil, 1), (16, "Y", nil, 1), (32, "U", nil, 1), (34, "I", nil, 1), (31, "O", nil, 1), (35, "P", nil, 1), (33, "[", "{", 1), (30, "]", "}", 1), (42, "\\", "|", 1)])
        row(2.72, 1, [(57, "caps", nil, 1.75), (0, "A", nil, 1), (1, "S", nil, 1), (2, "D", nil, 1), (3, "F", nil, 1), (5, "G", nil, 1), (4, "H", nil, 1), (38, "J", nil, 1), (40, "K", nil, 1), (37, "L", nil, 1), (41, ";", ":", 1), (39, "'", "\"", 1), (36, "return", nil, 1.75)])
        row(3.72, 1, [(56, "shift", nil, 2.25), (6, "Z", nil, 1), (7, "X", nil, 1), (8, "C", nil, 1), (9, "V", nil, 1), (11, "B", nil, 1), (45, "N", nil, 1), (46, "M", nil, 1), (43, ",", "<", 1), (47, ".", ">", 1), (44, "/", "?", 1), (60, "shift", nil, 2.25)])
        row(4.72, 1, [(63, "fn", nil, 1), (59, "⌃", nil, 1), (58, "⌥", nil, 1), (55, "⌘", nil, 1.25), (49, "", nil, 5), (54, "⌘", nil, 1.25), (61, "⌥", nil, 1), (123, "◀", nil, 1)])
        out += [KeySpot(code: 126, face: "▲", top: nil, x: 12.5, y: 4.72, w: 1, h: 0.5), KeySpot(code: 125, face: "▼", top: nil, x: 12.5, y: 5.22, w: 1, h: 0.5), KeySpot(code: 124, face: "▶", top: nil, x: 13.5, y: 4.72, w: 1, h: 1)]
        return out.filter { $0.code >= 0 }
    }()
    private static let places = Dictionary(keys.map { ($0.code, ($0.x + $0.w / 2) / width) }, uniquingKeysWith: { a, _ in a })
    /// 0 at the left of the keyboard, 1 at the right.
    static func place(_ c: Int64) -> Double? { places[c] }
    static func name(_ c: Int64) -> String {
        switch c {
        case 49: return "space"; case 36: return "↩"; case 51: return "⌫"; case 53: return "esc"; case 48: return "⇥"; case 123: return "←"; case 124: return "→"; case 125: return "↓"; case 126: return "↑"; case 117: return "⌦"
        default: return keys.first { $0.code == c }?.face ?? "•"
        }
    }
    static func modifiers(_ f: CGEventFlags) -> [String] { [(CGEventFlags.maskControl, "⌃"), (.maskAlternate, "⌥"), (.maskShift, "⇧"), (.maskCommand, "⌘")].filter { f.contains($0.0) }.map(\.1) }
    /// Which modifier key a flagsChanged is about, and whether it went down.
    static func modifierDown(_ code: Int64, _ f: CGEventFlags) -> Bool {
        let r = f.rawValue
        switch code { case 56: return r & 0x2 != 0; case 60: return r & 0x4 != 0; case 59: return r & 0x1 != 0; case 58: return r & 0x20 != 0; case 61: return r & 0x40 != 0; case 55: return r & 0x8 != 0; case 54: return r & 0x10 != 0; case 63: return f.contains(.maskSecondaryFn); case 57: return f.contains(.maskAlphaShift); default: return false }
    }
}
