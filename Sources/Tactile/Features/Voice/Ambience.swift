import AVFoundation
import Combine
import SwiftUI

/// Sounds for working, made on this Mac: no recordings, no loops you start to notice.
enum AmbientSound: String, CaseIterable, Identifiable {
    case rain, storm, cafe, fire, waves, wind, night, train, brown, stream
    var id: String { rawValue }
    var label: String { self == .cafe ? "Café" : self == .brown ? "Deep noise" : rawValue.capitalized }
    var symbol: String {
        switch self {
        case .rain: return "cloud.rain.fill"; case .storm: return "cloud.bolt.rain.fill"; case .cafe: return "cup.and.saucer.fill"; case .fire: return "flame.fill"; case .waves: return "water.waves"
        case .wind: return "wind"; case .night: return "moon.stars.fill"; case .train: return "tram.fill"; case .brown: return "waveform"; case .stream: return "drop.fill"
        }
    }
    /// 24 seconds whose end flows into the start.
    func make(rate: Double = 44_100, seconds: Double = 24) -> [Float] {
        let n = Int(rate * seconds), fade = Int(rate * 1.5), all = n + fade
        var r = SeededRandom(seed: UInt64(AmbientSound.allCases.firstIndex(of: self)! + 101)), o = [Double](repeating: 0, count: all)
        func white() -> Double { r.next() * 2 - 1 }
        func lows(_ k: Double, _ gain: Double, _ shape: (Double) -> Double) { var l = 0.0; for i in 0..<all { l += k * (white() - l); o[i] += l * gain * shape(Double(i) / rate) } }
        func band(_ k1: Double, _ k2: Double, _ gain: Double, _ shape: (Double) -> Double) { var a = 0.0, b = 0.0; for i in 0..<all { let w = white(); a += k1 * (w - a); b += k2 * (w - b); o[i] += (a - b) * gain * shape(Double(i) / rate) } }
        func ping(_ at: Double, _ f: Double, _ a: Double, _ d: Double, _ bend: Double = 0) { let s = Int(at * rate); var ph = 0.0; for i in 0..<Int(min(5 / d, 2) * rate) where s + i < all && s + i >= 0 { let t = Double(i) / rate; ph += 2 * .pi * f * (1 + bend * t) / rate; o[s + i] += sin(ph) * a * exp(-t * d) * min(1, t / 0.002) } }
        func crack(_ at: Double, _ a: Double, _ d: Double) { let s = Int(at * rate); var l = 0.0; for i in 0..<Int(6 / d * rate) where s + i < all { l += 0.5 * (white() - l); o[s + i] += l * a * exp(-Double(i) / rate * d) } }
        let long = Double(all) / rate
        switch self {
        case .rain, .storm:
            band(0.7, 0.18, 0.34) { 0.9 + 0.1 * sin($0 * 0.7) }; lows(0.03, 0.5) { _ in 1 }
            for _ in 0..<Int(long * 26) { ping(r.next() * long, 900 + r.next() * 2600, 0.03 + r.next() * 0.05, 90, 3) }
            if self == .storm { for k in 0..<3 { let at = 3 + Double(k) * 7.5 + r.next() * 2; var l = 0.0, m = 0.0; for i in 0..<Int(5 * rate) where Int(at * rate) + i < all { let t = Double(i) / rate; l += 0.012 * (white() - l); m += 0.03 * (l - m); o[Int(at * rate) + i] += m * 22 * min(1, t / 0.2) * exp(-t * 0.9) * (0.7 + 0.3 * sin(t * 9)) } } }
        case .brown: lows(0.012, 3.4) { _ in 1 }
        case .wind: band(0.09, 0.02, 3.2) { 0.45 + 0.35 * sin($0 * 0.52) + 0.2 * sin($0 * 1.31 + 1) }; band(0.2, 0.1, 0.6) { max(0, sin($0 * 0.4 + 2)) }
        case .waves: band(0.35, 0.05, 0.75) { t in let p = (t / 8).truncatingRemainder(dividingBy: 1); return p < 0.35 ? pow(p / 0.35, 2) : pow(1 - (p - 0.35) / 0.65, 1.7) }; lows(0.02, 1) { _ in 0.8 }
        case .stream: band(0.5, 0.2, 0.3) { _ in 1 }; for _ in 0..<Int(long * 34) { ping(r.next() * long, 380 + r.next() * 900, 0.05 + r.next() * 0.06, 42, 5) }
        case .fire: lows(0.02, 1.3) { 0.8 + 0.2 * sin($0 * 1.9) }; band(0.3, 0.1, 0.12) { _ in 1 }
            for _ in 0..<Int(long * 9) { crack(r.next() * long, 0.2 + pow(r.next(), 3) * 0.9, 160 + r.next() * 260) }
        case .night: lows(0.02, 0.35) { _ in 1 }
            for c in 0..<3 { var t = r.next(); let f = 3900 + Double(c) * 420, gap = 0.75 + Double(c) * 0.23; while t < long { for k in 0..<4 { ping(t + Double(k) * 0.045, f, 0.045, 60) }; t += gap + r.next() * 0.12 } }
            for _ in 0..<4 { let t = r.next() * long; ping(t, 420, 0.1, 5, -0.15); ping(t + 0.7, 400, 0.08, 4, -0.1) }
        case .train: lows(0.03, 1.5) { _ in 1 }; var t = 0.0; while t < long { for k in [0.0, 0.16, 0.62, 0.78] { crack(t + k, 0.5, 45); ping(t + k, 88, 0.3, 24) }; t += 2.0 }
        case .cafe: // many voices at once are vowels nobody can follow
            for v in 0..<9 {
                let f0 = 95 + r.next() * 130, pan = 0.5 + r.next() * 0.5; var ph = 0.0, on = 0.0, want = 0.0, next = r.next() * 2, form = 500.0, form2 = 1500.0, y = [0.0, 0.0, 0.0, 0.0]
                for i in 0..<all {
                    let t = Double(i) / rate
                    if t > next { want = r.next() > 0.38 ? 0.5 + r.next() * 0.5 : 0; form = 300 + r.next() * 550; form2 = 900 + r.next() * 1300; next = t + 0.09 + r.next() * 0.2 + (r.next() > 0.93 ? 1.6 : 0) }
                    on += 0.0006 * (want - on); ph += f0 * (1 + 0.06 * sin(t * 2.1 + Double(v))) / rate
                    let x = (ph.truncatingRemainder(dividingBy: 1) < 0.12 ? 1.0 : -0.13) * on
                    for (q, f) in [form, form2].enumerated() { let w = 2 * Double.pi * f / rate, rr = 0.985, z = x + 2 * rr * cos(w) * y[q * 2] - rr * rr * y[q * 2 + 1]; y[q * 2 + 1] = y[q * 2]; y[q * 2] = z; o[i] += z * (q == 0 ? 0.006 : 0.003) * pan }
                }
            }
            lows(0.04, 0.5) { _ in 1 }; for _ in 0..<Int(long * 0.9) { let t = r.next() * long, f = 2400 + r.next() * 2200; ping(t, f, 0.05, 16); ping(t, f * 1.52, 0.03, 22) }
        }
        for i in 0..<fade { let k = Double(i) / Double(fade); o[i] = o[i] * sin(k * .pi / 2) + o[n + i] * cos(k * .pi / 2) }
        let loud = (o[..<n].reduce(0) { $0 + $1 * $1 } / Double(n)).squareRoot(), g = loud > 0 ? 0.13 / loud : 1
        return o[..<n].map { Float(tanh($0 * g)) }
    }
}

final class Ambience: ObservableObject {
    static let shared = Ambience()
    @Published private(set) var getting = Set<String>()
    private let engine = AVAudioEngine()
    private var players: [String: AVAudioPlayerNode] = [:], fades: Timer?, target: [String: Double] = [:]
    private var bag = Set<AnyCancellable>()

    func start() {
        ConfigStore.shared.$config.map(\.ambience).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in self?.apply(c) }.store(in: &bag)
        FocusTimer.shared.$running.removeDuplicates().dropFirst().receive(on: RunLoop.main).sink { on in if ConfigStore.shared.config.ambience.withTimer { ConfigStore.shared.config.ambience.on = on } }.store(in: &bag)
    }
    private func apply(_ c: AmbienceConfig) {
        guard !ConfigStore.pretend else { return }
        for s in AmbientSound.allCases {
            let v = c.on ? (c.levels[s.rawValue] ?? 0) * c.volume : 0
            target[s.rawValue] = v
            if v > 0, players[s.rawValue] == nil, !getting.contains(s.rawValue) { get(s) }
        }
        guard fades == nil else { return }
        let t = Timer(timeInterval: 0.04, repeats: true) { [weak self] _ in self?.fade() }; RunLoop.main.add(t, forMode: .common); fades = t
    }
    private func fade() {
        var moving = false
        for (k, p) in players { let v = Float(target[k] ?? 0), d = v - p.volume; if abs(d) > 0.004 { p.volume += d * 0.12; moving = true } else { p.volume = v; if v == 0 { p.stop(); engine.detach(p); players[k] = nil } } }
        if !moving { fades?.invalidate(); fades = nil; if players.isEmpty { engine.stop() } }
    }
    private func get(_ s: AmbientSound) {
        getting.insert(s.rawValue)
        DispatchQueue.global(qos: .userInitiated).async {
            let b = SoundPool.buffer(s.make())
            DispatchQueue.main.async {
                self.getting.remove(s.rawValue)
                guard self.players[s.rawValue] == nil, (self.target[s.rawValue] ?? 0) > 0 else { return }
                let p = AVAudioPlayerNode(); self.engine.attach(p); self.engine.connect(p, to: self.engine.mainMixerNode, format: b.format)
                if !self.engine.isRunning { try? self.engine.start() }
                guard self.engine.isRunning else { return }
                p.volume = 0; p.scheduleBuffer(b, at: nil, options: .loops); p.play(); self.players[s.rawValue] = p
                self.apply(ConfigStore.shared.config.ambience)
            }
        }
    }
}

struct SoundMixGrid: View {
    @ObservedObject var store: ConfigStore
    var small = false
    var ink = Color.white
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: small ? 78 : 150), spacing: small ? 8 : 12)], spacing: small ? 8 : 12) {
            ForEach(AmbientSound.allCases) { s in
                let v = Binding(get: { store.config.ambience.levels[s.rawValue] ?? 0 }, set: { store.config.ambience.levels[s.rawValue] = $0; if $0 > 0 { store.config.ambience.on = true } }), on = v.wrappedValue > 0
                VStack(spacing: small ? 4 : 9) {
                    Button { v.wrappedValue = on ? 0 : 0.5 } label: {
                        VStack(spacing: 5) { Image(systemName: s.symbol).font(.system(size: small ? 15 : 24, weight: .bold)).frame(height: small ? 18 : 30); Text(s.label).font(.system(size: small ? 10 : 13, weight: .bold)).lineLimit(1) }.frame(maxWidth: .infinity).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    Slider(value: v, in: 0...1).controlSize(.mini).tint(small ? Dawn.tangerine : Dawn.mark).accessibilityLabel(s.label)
                }
                .foregroundStyle(small ? ink : on ? Dawn.mark : Dawn.text).padding(small ? 8 : 14)
                .background(RoundedRectangle(cornerRadius: corner(small ? 12 : 18), style: .continuous).fill(small ? ink.opacity(on ? 0.2 : 0.07) : on ? Dawn.tangerine : Dawn.text.opacity(0.07)))
            }
        }
    }
}
struct SoundsBlock: View { @ObservedObject var store: ConfigStore; var body: some View { ScrollView(showsIndicators: false) { SoundMixGrid(store: store, small: true) } } }

struct AmbiencePage: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        let c = store.config.ambience, on = AmbientSound.allCases.filter { (c.levels[$0.rawValue] ?? 0) > 0 }
        PageForm(heroHeight: 120) {
            HeroLine(title: on.isEmpty ? "Quiet" : on.map(\.label).joined(separator: " + "), line: "") { HeroButton(title: c.on ? "Stop" : "Play", symbol: c.on ? "stop.fill" : "play.fill", main: true) { store.config.ambience.on.toggle() } }
        } content: {
            Section { SoundMixGrid(store: store).padding(.vertical, 6) }
            Section { SliderRow(title: "All together", value: $store.config.ambience.volume, range: 0...1) { "\(Int($0 * 100))%" }; Toggle("Play during the focus timer", isOn: $store.config.ambience.withTimer) }
        }
    }
}
