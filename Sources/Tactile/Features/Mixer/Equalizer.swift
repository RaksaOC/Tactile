import CSound
import SwiftUI

// MARK: - The curve

/// Ten bands, an octave apart. The outer two are shelves, so the ends of the range move as a whole.
enum Equalizer {
    static let bands: [Double] = [32, 64, 125, 250, 500, 1000, 2000, 4000, 8000, 16000]
    static let range = 12.0
    static func label(_ hz: Double) -> String { hz >= 1000 ? "\(Int(hz / 1000))k" : "\(Int(hz))" }

    static func filters(_ gains: [Double], rate: Double) -> [ts_biquad] {
        zip(bands, gains).enumerated().compactMap { i, b in
            guard abs(b.1) > 0.05, b.0 < rate * 0.45 else { return nil }
            return i == 0 ? shelf(b.0 * 1.4, b.1, rate, low: true) : i == bands.count - 1 ? shelf(b.0 * 0.7, b.1, rate, low: false) : bell(b.0, b.1, rate)
        }
    }

    // Audio EQ Cookbook, Robert Bristow-Johnson
    private static func bell(_ f: Double, _ db: Double, _ rate: Double) -> ts_biquad {
        let a = pow(10, db / 40), w = 2 * .pi * f / rate, al = sin(w) / (2 * 1.41)
        return make(1 + al * a, -2 * cos(w), 1 - al * a, 1 + al / a, -2 * cos(w), 1 - al / a)
    }
    private static func shelf(_ f: Double, _ db: Double, _ rate: Double, low: Bool) -> ts_biquad {
        let a = pow(10, db / 40), w = 2 * .pi * f / rate, c = cos(w) * (low ? 1 : -1), k = 2 * a.squareRoot() * sin(w) / 2 * 2.0.squareRoot()
        let s = low ? 1.0 : -1.0
        return make(a * ((a + 1) - (a - 1) * c + k), s * 2 * a * ((a - 1) - (a + 1) * c), a * ((a + 1) - (a - 1) * c - k),
                    (a + 1) + (a - 1) * c + k, s * -2 * ((a - 1) + (a + 1) * c), (a + 1) + (a - 1) * c - k)
    }
    private static func make(_ b0: Double, _ b1: Double, _ b2: Double, _ a0: Double, _ a1: Double, _ a2: Double) -> ts_biquad {
        ts_biquad(b0: Float(b0 / a0), b1: Float(b1 / a0), b2: Float(b2 / a0), a1: Float(a1 / a0), a2: Float(a2 / a0))
    }

    /// Loudness change at one frequency, in dB.
    static func response(_ filters: [ts_biquad], at f: Double, rate: Double) -> Double {
        let w = 2 * .pi * f / rate
        func size(_ x: Double, _ y: Double, _ z: Double) -> Double { let re = x + y * cos(w) + z * cos(2 * w), im = y * sin(w) + z * sin(2 * w); return re * re + im * im }
        return filters.reduce(0) { $0 + 10 * log10(max(size(Double($1.b0), Double($1.b1), Double($1.b2)), 1e-12) / max(size(1, Double($1.a1), Double($1.a2)), 1e-12)) }
    }
    /// Turning bands up makes everything louder; this takes most of it back so loud songs keep their punch.
    static func headroom(_ filters: [ts_biquad], rate: Double) -> Double {
        guard !filters.isEmpty else { return 1 }
        let top = stride(from: 1.4, through: 4.3, by: 0.05).map { response(filters, at: pow(10, $0), rate: rate) }.max() ?? 0
        return pow(10, -max(top - 3, 0) / 20)
    }
}

enum EQPreset: String, Codable, CaseIterable, Identifiable {
    case flat, bass, laptop, voice, bright, warm, late
    var id: String { rawValue }
    var label: String {
        switch self {
        case .flat: return "Flat"
        case .bass: return "More bass"
        case .laptop: return "Laptop speakers"
        case .voice: return "Clear voices"
        case .bright: return "Bright"
        case .warm: return "Warm"
        case .late: return "Late night"
        }
    }
    var gains: [Double] {
        switch self {
        case .flat: return Array(repeating: 0, count: 10)
        case .bass: return [6, 6, 4.5, 2, 0, 0, 0, 0, 0, 0]
        case .laptop: return [-6, -2, 4, 3.5, 0, -1, 0, 1.5, 3, 3]
        case .voice: return [-6, -5, -3, -1, 1, 3, 4.5, 3.5, 1, -1]
        case .bright: return [0, 0, 0, -1, -0.5, 0, 1.5, 3, 4.5, 5]
        case .warm: return [2, 3, 3, 2, 1, 0, -1, -2, -3, -3.5]
        case .late: return [-8, -6, -3, 0, 1.5, 2, 2, 1, -1, -2]
        }
    }
}

// MARK: - The curve you drag

struct EQCurve: View {
    @Binding var gains: [Double]
    let on: Bool
    @State private var held: Int?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height - 20, rate = 48_000.0
            let filters = Equalizer.filters(gains, rate: rate)
            let x = { (i: Int) in w * (CGFloat(i) + 0.5) / 10 }, y = { (db: Double) in h * CGFloat(0.5 - db / (Equalizer.range * 2 + 4)) }
            let line = Path { p in
                for i in 0...120 {
                    let t = Double(i) / 120, f = 32 * pow(2, t * 10 - 0.5)
                    let pt = CGPoint(x: w * t, y: y(min(max(Equalizer.response(filters, at: min(f, 22_000), rate: rate), -13.5), 13.5)))
                    if i == 0 { p.move(to: pt) } else { p.addLine(to: pt) }
                }
            }
            ZStack(alignment: .topLeading) {
                ForEach([-12.0, 0, 12], id: \.self) { db in Rectangle().fill(.white.opacity(db == 0 ? 0.22 : 0.08)).frame(width: w, height: 1).offset(y: y(db)) }
                Path { p in p.addPath(line); p.addLine(to: CGPoint(x: w, y: y(0))); p.addLine(to: CGPoint(x: 0, y: y(0))); p.closeSubpath() }
                    .fill(LinearGradient(colors: [Dawn.tangerine.opacity(0.55), Dawn.amber.opacity(0.25)], startPoint: .leading, endPoint: .trailing))
                line.stroke(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .leading, endPoint: .trailing), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
                ForEach(0..<10, id: \.self) { i in
                    Circle().fill(Dawn.cream).frame(width: held == i ? 20 : 14, height: held == i ? 20 : 14).position(x: x(i), y: y(gains[i]))
                    Text(held == i ? String(format: "%+.0f", gains[i]) : Equalizer.label(Equalizer.bands[i])).font(.system(size: 10.5, weight: .bold)).monospacedDigit()
                        .foregroundStyle(.white.opacity(held == i ? 1 : 0.55)).position(x: x(i), y: h + 12)
                }
            }
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { d in
                let i = held ?? min(max(Int(d.startLocation.x / w * 10), 0), 9)
                held = i
                let db = min(max(((0.5 - Double(d.location.y / h)) * (Equalizer.range * 2 + 4)).rounded(), -Equalizer.range), Equalizer.range)
                if db != gains[i] { gains[i] = db; if db == 0 { Haptics.click() } }
            }.onEnded { _ in held = nil })
            .onTapGesture(count: 2) { p in gains[min(max(Int(p.x / w * 10), 0), 9)] = 0 }
            .animation(.easeOut(duration: 0.12), value: held)
        }
        .opacity(on ? 1 : 0.4)
        .accessibilityElement(children: .contain).accessibilityLabel("Equaliser")
        .overlay { HStack(spacing: 0) { ForEach(0..<10, id: \.self) { i in
            Color.clear.accessibilityElement().accessibilityLabel("\(Equalizer.label(Equalizer.bands[i])) hertz").accessibilityValue("\(Int(gains[i])) decibels")
                .accessibilityAdjustableAction { d in gains[i] = min(max(gains[i] + (d == .increment ? 1 : -1), -12), 12) }
        } }.allowsHitTesting(false) }
    }
}
