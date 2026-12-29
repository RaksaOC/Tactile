import AppKit
import Combine
import SwiftUI

// MARK: - Pulse

/// Finds a heartbeat in the tiny shakes of the wrist on the Mac. For fun: it is not a medical instrument.
enum Heartbeat {
    /// One-pole filters are enough here and never ring.
    static func band(_ x: [Double], rate: Double, low: Double, high: Double) -> [Double] {
        let a = 1 - exp(-2 * .pi * low / rate), b = 1 - exp(-2 * .pi * high / rate); var l1 = x.first ?? 0, l2 = 0.0, h1 = 0.0, h2 = 0.0
        return x.map { v in l1 += a * (v - l1); let y = v - l1; l2 += a * (y - l2); h1 += b * (y - l2 - h1); h2 += b * (h1 - h2); return h2 }
    }
    /// Beats per minute and how sure it is, 0…1.
    static func rate(_ axes: [[Double]], rate r: Double) -> (bpm: Double, sure: Double)? {
        guard let n = axes.map(\.count).min(), Double(n) > r * 5 else { return nil }
        let k = max(1, Int(r / 50)), slow = r / Double(k) // 50 samples a second are plenty
        // each beat shakes the body quickly; how strongly, over time, is the pulse
        var env = [Double](repeating: 0, count: n)
        for a in axes { let y = band(Array(a.suffix(n)), rate: r, low: 4, high: 16); for i in 0..<n { env[i] += y[i] * y[i] } }
        env = env.map { $0.squareRoot() }
        let quiet = band(env, rate: r, low: 0.6, high: 3.2), s = stride(from: Int(r), to: n, by: k).map { quiet[$0] }
        guard s.count > 60 else { return nil }
        let mean = s.reduce(0, +) / Double(s.count), z = s.map { $0 - mean }, zero = z.reduce(0) { $0 + $1 * $1 }
        guard zero > 0 else { return nil }
        func auto(_ d: Int) -> Double { var c = 0.0; for i in 0..<(z.count - d) { c += z[i] * z[i + d] }; return c / zero * Double(z.count) / Double(z.count - d) }
        let lo = Int(slow * 60 / 180), hi = Int(slow * 60 / 42); let c = (0...hi + 1).map(auto)
        var best = (0, 0.0)
        for d in lo...hi where c[d] > c[d - 1] && c[d] >= c[d + 1] && c[d] > best.1 * 1.12 { best = (d, c[d]) }
        guard best.1 > 0.18 else { return nil }
        let p = best.0, bend = c[p - 1] - 2 * c[p] + c[p + 1], fine = bend == 0 ? 0 : 0.5 * (c[p - 1] - c[p + 1]) / bend
        return (60 * slow / (Double(p) + fine), min(1, best.1))
    }
}

// MARK: - Bumps and falls

struct Knockdown: Codable, Equatable, Identifiable {
    var id = UUID()
    let at: Date
    /// How hard, in g.
    let force: Double
    /// How long it fell before that, in seconds.
    let fall: Double
    var height: Double { 0.5 * 9.81 * fall * fall * 100 } // cm
}
/// Falling weighs nothing; landing weighs a lot.
struct DropBrain {
    private var light = 0.0, fell = 0.0, landed = -10.0, peak = 0.0, open = false, last = -10.0
    var limit = 1.2
    mutating func step(_ g: Double, change: Double, t: Double) -> (force: Double, fall: Double)? {
        if g < 0.35 { if light == 0 { light = t }; if t - light > 0.09 { fell = t - light; landed = t } } else { light = 0 }
        if t - landed > 0.5 { fell = 0 }
        if change > limit, !open, t - last > 1.5 { open = true; peak = change; last = t }
        if open { peak = max(peak, change); if t - last > 0.15 { open = false; let f = fell; fell = 0; return (peak, f) } }
        return nil
    }
}
/// A bus shakes for a long time; a desk doesn't.
struct BumpyBrain {
    private(set) var on = false
    private var level = 0.0, since: Double?
    /// `shake` in thousandths of a g, asked about twice a second.
    mutating func step(_ shake: Double, _ t: Double) -> Bool {
        level += 0.12 * (shake - level)
        let want = on ? level > 9 : level > 18
        if want == on { since = nil } else if since == nil { since = t } else if t - since! > (on ? 25 : 8) { on = want; since = nil }
        return on
    }
}

final class BodyLab: ObservableObject {
    static let shared = BodyLab()
    @Published private(set) var log: [Knockdown] = []
    @Published private(set) var bumpy = false
    @Published private(set) var shake = 0.0
    // pulse
    @Published private(set) var reading = false
    @Published private(set) var bpm: Double?
    @Published private(set) var sure = 0.0
    @Published private(set) var wave: [Double] = []
    @Published private(set) var beat = 0
    /// The last few readings, for the widget.
    @Published private(set) var beats: [WidgetSnapshot.Beat] = []
    private let lock = NSLock()
    private var axes: [[Double]] = [[], [], []], g: Vec3?, drop = DropBrain(), power = 0.0, bus = BumpyBrain(), timer: Timer?, slow: Timer?, nextBeat = 0.0, found: [Double] = []
    private var bag = Set<AnyCancellable>(), modeWas: CGDisplayMode?
    private var file: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("bumps.json") }

    func start() {
        if !ConfigStore.pretend, let d = try? Data(contentsOf: file), let l = try? JSONDecoder().decode([Knockdown].self, from: d) { log = l }
        if !ConfigStore.pretend, let d = UserDefaults.standard.data(forKey: "pulse.last"), let l = try? JSONDecoder().decode([WidgetSnapshot.Beat].self, from: d) { beats = l }
        ConfigStore.shared.$config.map(\.body).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in self?.apply(c) }.store(in: &bag)
    }
    private func apply(_ c: BodyConfig) {
        lock.lock(); drop.limit = c.dropLimit; lock.unlock()
        if !c.bumpy, bumpy { ride(false) }
        slow?.invalidate(); slow = nil
        guard c.drops || c.bumpy, !ConfigStore.pretend else { SPUStream.accelerometer.unsubscribe("body"); return }
        SPUStream.accelerometer.subscribe("body") { [weak self] x, y, z, t in
            guard let self else { return }
            let a = Vec3(x: x, y: y, z: z); self.lock.lock()
            let g = (self.g ?? a) * 0.99 + a * 0.01; self.g = g; let d = (a - g).length; self.power += 0.004 * (d * d - self.power)
            let hit = self.drop.step(a.length, change: d, t: t); self.lock.unlock()
            if let hit { DispatchQueue.main.async { if ConfigStore.shared.config.body.drops { self.add(Knockdown(at: Date(), force: hit.force, fall: hit.fall)) } } }
        }
        if c.bumpy { slow = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.lock.lock(); let v = self.power.squareRoot() * 1000; self.lock.unlock(); self.shake = v
            let on = self.bus.step(InputActivity.recentlyBusy() ? min(v, 12) : v, CACurrentMediaTime()); if on != self.bumpy { self.ride(on) }
        } }
    }
    private func add(_ k: Knockdown) {
        log.insert(k, at: 0); if log.count > 400 { log.removeLast() }
        if let d = try? JSONEncoder().encode(log) { try? d.write(to: file, options: .atomic) }
        toast(k.fall > 0 ? "arrow.down.to.line" : "exclamationmark.triangle.fill", k.fall > 0 ? String(format: "Fell about %.0f cm", k.height) : String(format: "Bumped at %.1f g", k.force))
    }
    func clear() { log = []; if !ConfigStore.pretend { try? FileManager.default.removeItem(at: file) } }

    // MARK: Bumpy ride

    /// The next bigger way to draw the same screen, still sharp.
    static func bigger(_ now: (w: Int, h: Int, px: Int), _ all: [(w: Int, h: Int, px: Int)]) -> Int? {
        let a = Double(now.w) / Double(now.h)
        return all.indices.filter { all[$0].px > all[$0].w && all[$0].w < now.w && Double(all[$0].w) >= Double(now.w) * 0.6 && abs(Double(all[$0].w) / Double(all[$0].h) - a) < 0.02 }.max { all[$0].w < all[$1].w }
    }
    func ride(_ on: Bool) {
        guard on != bumpy else { return }
        bumpy = on; let c = ConfigStore.shared.config.body
        guard !ConfigStore.pretend else { return }
        if on {
            if c.bumpyPointer { PointerTuner.shared.steady(true) }
            let id = DisplayBrightness.displayID
            if c.bumpyText, CGDisplayIsBuiltin(id) != 0, let m = CGDisplayCopyDisplayMode(id), let l = CGDisplayCopyAllDisplayModes(id, [kCGDisplayShowDuplicateLowResolutionModes: true] as CFDictionary) as? [CGDisplayMode] {
                let ok = l.filter { $0.isUsableForDesktopGUI() && $0.refreshRate == m.refreshRate }
                if let i = Self.bigger((m.width, m.height, m.pixelWidth), ok.map { ($0.width, $0.height, $0.pixelWidth) }) { modeWas = m; CGDisplaySetDisplayMode(id, ok[i], nil) }
            }
            toast("bus.fill", "Bumpy ride: bigger and steadier")
        } else {
            PointerTuner.shared.steady(false)
            if let m = modeWas { modeWas = nil; CGDisplaySetDisplayMode(DisplayBrightness.displayID, m, nil) }
            toast("table.furniture.fill", "Smooth again")
        }
    }
    func shutdown() { if bumpy { bumpy = false; PointerTuner.shared.steady(false); if let m = modeWas { CGDisplaySetDisplayMode(DisplayBrightness.displayID, m, nil) } } }

    // MARK: Pulse

    func read(_ on: Bool) {
        guard on != reading else { return }
        if !on, let v = bpm, !ConfigStore.pretend { beats = (beats + [.init(at: Date(), bpm: Int(v.rounded()))]).suffix(12); if let d = try? JSONEncoder().encode(beats) { UserDefaults.standard.set(d, forKey: "pulse.last") } }
        reading = on; timer?.invalidate(); timer = nil
        guard on, !ConfigStore.pretend else { SPUStream.accelerometer.unsubscribe("pulse"); return }
        lock.lock(); axes = [[], [], []]; lock.unlock(); bpm = nil; sure = 0; found = []
        SPUStream.accelerometer.subscribe("pulse") { [weak self] x, y, z, _ in
            guard let self else { return }
            self.lock.lock(); for (i, v) in [x, y, z].enumerated() { self.axes[i].append(v); if self.axes[i].count > 3500 { self.axes[i].removeFirst(500) } }; self.lock.unlock()
        }
        var n = 0
        let t = Timer(timeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.lock.lock(); let a = self.axes; self.lock.unlock(); n += 1
            let r = SPUStream.rate, y = a[2].suffix(Int(r * 4)); if y.count > 200 { let w = Heartbeat.band(Array(y), rate: r, low: 4, high: 16); self.wave = stride(from: 150, to: w.count, by: 5).map { w[$0] * 1000 } }
            if n % 10 == 0 { DispatchQueue.global(qos: .userInitiated).async { let p = Heartbeat.rate(a, rate: r); DispatchQueue.main.async {
                guard self.reading else { return }
                if let p { self.sure = p.sure; if p.sure > 0.3 { self.found.append(p.bpm); if self.found.count > 7 { self.found.removeFirst() }; if self.found.count >= 3 { self.bpm = self.found.sorted()[self.found.count / 2] } } } else { self.sure *= 0.7 }
            } } }
            let now = CACurrentMediaTime(); if let b = self.bpm, now > self.nextBeat { self.nextBeat = now + 60 / b; self.beat += 1 }
        }
        RunLoop.main.add(t, forMode: .common); timer = t
    }
    func demo() {
        bpm = 68; sure = 0.74; reading = true
        wave = (0..<180).map { i in let p = Double(i % 45) / 45; return exp(-pow((p - 0.2) * 22, 2)) * 1.0 - exp(-pow((p - 0.29) * 20, 2)) * 0.6 + sin(Double(i) * 0.9) * 0.05 }
        let now = Date(); log = [(2.4, 0.31, -3600.0 * 5), (1.5, 0, -3600.0 * 29), (1.9, 0, -3600.0 * 80), (1.3, 0, -3600.0 * 200)].map { Knockdown(at: now.addingTimeInterval($0.2), force: $0.0, fall: $0.1) }; shake = 21; bumpy = true
    }
}

struct BodyPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var b = BodyLab.shared
    var body: some View {
        PageForm(heroHeight: 190, wide: 660) {
            HStack(spacing: 26) {
                VStack(spacing: 4) {
                    Image(systemName: "heart.fill").font(.system(size: 58)).foregroundStyle(Dawn.red.gradient).symbolEffect(.bounce.down, value: b.beat)
                    Text(b.bpm.map { "\(Int($0.rounded()))" } ?? "--").font(.giant(40)).monospacedDigit().contentTransition(.numericText())
                    Text("beats a minute").font(.system(size: 11, weight: .semibold)).foregroundStyle(.white.faint(0.6))
                }
                .frame(width: 130)
                VStack(alignment: .leading, spacing: 10) {
                    Sparkline(values: b.wave.count > 2 ? b.wave : Array(repeating: 0, count: 40), color: Dawn.red, fill: false).frame(maxHeight: .infinity)
                    HStack {
                        HeroButton(title: b.reading ? "Stop" : "Read my pulse", symbol: b.reading ? "stop.fill" : "heart.fill", main: true) { b.read(!b.reading) }
                        Text(b.reading ? (b.bpm == nil ? "Rest your wrist beside the trackpad and keep still…" : b.sure > 0.5 ? "Clear signal" : "Weak signal, keep still") : "Rest your wrist beside the trackpad.").font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.7))
                    }
                }
            }
            .padding(6)
        } content: {
            Section("Drop log") {
                Toggle("Write down bumps and falls", isOn: $store.config.body.drops)
                SliderRow(title: "From", value: $store.config.body.dropLimit, range: 0.6...4) { String(format: "%.1f g", $0) }
                if b.log.isEmpty { Text("No bumps. Well done.").foregroundStyle(.secondary) }
                ForEach(b.log.prefix(12)) { k in
                    HStack(spacing: 12) {
                        Image(systemName: k.fall > 0 ? "arrow.down.to.line" : "burst.fill").foregroundStyle(k.fall > 0 ? Dawn.red : Dawn.tangerine).font(.system(size: 15, weight: .bold)).frame(width: 24)
                        Text(k.fall > 0 ? String(format: "Fell about %.0f cm", k.height) : "Bump").fontWeight(.semibold)
                        Text(k.at, format: .dateTime.day().month().hour().minute()).foregroundStyle(.secondary)
                        Spacer(); MeterBar(value: k.force / 4, color: k.fall > 0 ? Dawn.red : Dawn.tangerine, track: Dawn.text.opacity(0.1)).frame(width: 90, height: 7); Text(String(format: "%.1f g", k.force)).monospacedDigit().frame(width: 50, alignment: .trailing)
                    }
                }
                if !b.log.isEmpty { Button("Clear the log") { b.clear() } }
            }
            Section("Bumpy ride") {
                Toggle("Notice when I'm on a bus or a train", isOn: $store.config.body.bumpy)
                Toggle("Make everything bigger", isOn: $store.config.body.bumpyText)
                Toggle("Slow the pointer down", isOn: $store.config.body.bumpyPointer)
                LabeledContent("Now") { HStack { Label(b.bumpy ? "Bumpy" : "Smooth", systemImage: b.bumpy ? "bus.fill" : "table.furniture.fill"); Text(String(format: "%.0f mg", b.shake)).monospacedDigit().foregroundStyle(.secondary); Button(b.bumpy ? "End it" : "Start it now") { b.ride(!b.bumpy) } } }
            }
        }
        .onDisappear { b.read(false) }
    }
}
