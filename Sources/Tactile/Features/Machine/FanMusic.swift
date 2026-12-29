import SwiftUI

/// The fans sing: a note is a speed, because the hum rises with the turns.
struct FanTune: Identifiable {
    let id: String
    /// Semitones over the lowest note, and how long, in beats. nil is a rest.
    let notes: [(Int?, Double)]
    static let all: [FanTune] = [
        FanTune(id: "Twinkle Twinkle", notes: [(0, 1), (0, 1), (7, 1), (7, 1), (9, 1), (9, 1), (7, 2), (5, 1), (5, 1), (4, 1), (4, 1), (2, 1), (2, 1), (0, 2)]),
        FanTune(id: "Ode to Joy", notes: [(4, 1), (4, 1), (5, 1), (7, 1), (7, 1), (5, 1), (4, 1), (2, 1), (0, 1), (0, 1), (2, 1), (4, 1), (4, 1.5), (2, 0.5), (2, 2)]),
        FanTune(id: "Frère Jacques", notes: [(0, 1), (2, 1), (4, 1), (0, 1), (0, 1), (2, 1), (4, 1), (0, 1), (4, 1), (5, 1), (7, 2), (4, 1), (5, 1), (7, 2)]),
        FanTune(id: "Siren", notes: [(0, 2), (12, 2), (0, 2), (12, 2), (0, 2)]),
    ]
    /// Part of the fan's range for a note. The octave over `low` fits under the top speed.
    static func share(_ semi: Int, min a: Double, max b: Double) -> Double {
        guard b > a, a > 0 else { return 0 }
        let low = Swift.max(a * 1.15, b * 0.42), rpm = Swift.min(low * pow(2, Double(semi) / 12), b); return (rpm - a) / (b - a)
    }
}
final class FanMusic: ObservableObject {
    static let shared = FanMusic()
    @Published private(set) var playing: String?
    @Published private(set) var at = 0
    @Published var beat = 1.6
    private var work: DispatchWorkItem?
    func play(_ t: FanTune) {
        stop(); let f = FanController.shared
        guard f.ready, !f.thermal.fans.isEmpty, !ConfigStore.pretend else { return }
        guard f.thermal.socMax < 88 else { f.message = "Too hot for music. Let it cool down first."; return }
        playing = t.id; at = 0; f.retain(); step(t, 0)
    }
    private func step(_ t: FanTune, _ i: Int) {
        guard playing == t.id else { return }
        guard t.notes.indices.contains(i), let fan = FanController.shared.thermal.fans.first else { stop(); return }
        at = i; let n = t.notes[i]
        FanController.shared.play(n.0.map { FanTune.share($0, min: Double(fan.min), max: Double(fan.max)) } ?? 0)
        let w = DispatchWorkItem { [weak self] in self?.step(t, i + 1) }; work = w; DispatchQueue.main.asyncAfter(deadline: .now() + n.1 * beat, execute: w)
    }
    func stop() { work?.cancel(); guard playing != nil else { return }; playing = nil; FanController.shared.play(nil); FanController.shared.release() }
    func demo(_ id: String, _ n: Int) { playing = id; at = n }
}
struct FanMusicSection: View {
    @ObservedObject private var m = FanMusic.shared
    @ObservedObject private var f = FanController.shared
    var body: some View {
        Section {
            ForEach(FanTune.all) { t in
                let on = m.playing == t.id
                HStack(spacing: 14) {
                    Button { on ? m.stop() : m.play(t) } label: { Image(systemName: on ? "stop.circle.fill" : "play.circle.fill").font(.system(size: 26)).foregroundStyle(Dawn.tangerine) }.buttonStyle(.plain).accessibilityLabel(on ? "Stop" : "Play \(t.id)")
                    Text(t.id).fontWeight(.semibold).frame(width: 130, alignment: .leading)
                    HStack(alignment: .bottom, spacing: 3) { ForEach(Array(t.notes.enumerated()), id: \.offset) { i, n in RoundedRectangle(cornerRadius: 2).fill(on && i == m.at ? Dawn.tangerine : Dawn.text.opacity(on && i < m.at ? 0.5 : 0.2)).frame(width: CGFloat(n.1) * 14, height: CGFloat(6 + (n.0 ?? 0) * 2)) } }.frame(height: 32, alignment: .bottom)
                }
            }
            SliderRow(title: "A note lasts", value: $m.beat, range: 0.8...3) { String(format: "%.1f s", $0) }
        } header: { Text("Fan music") }
        .disabled(!f.ready)
    }
}
