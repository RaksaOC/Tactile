import AppKit
import Combine
import SwiftUI

/// How the pet is, from how the Mac is.
extension Mood {
    static func of(battery: Double, charging: Bool, music: Bool, heat: Double, hour: Int, idle: Double, food: Double, petted: Double) -> Mood {
        if petted < 3 { return .loved }; if heat > 92 { return .hot }; if charging, battery < 99 { return .eating }; if battery < 20 || food < 0.15 { return .hungry }
        if music { return .dancing }; return idle > 180 || hour >= 23 || hour < 6 ? .sleepy : .happy
    }
}
struct PetLife: Codable, Equatable {
    var food = 0.8, joy = 0.7, at = Date(), born = Date()
    /// Things run down with the hours, gently: a weekend away does no harm.
    mutating func pass(_ now: Date) { let h = max(0, now.timeIntervalSince(at)) / 3600; food = max(0, food - h * 0.035); joy = max(0, joy - h * 0.025); at = now }
}
final class PetModel: ObservableObject {
    static let shared = PetModel()
    @Published private(set) var mood = Mood.happy
    @Published private(set) var life = PetLife()
    private var timer: Timer?, bag = Set<AnyCancellable>(), pat = -10.0
    private var on = false
    func start() {
        if !ConfigStore.pretend, let d = UserDefaults.standard.data(forKey: "pet.life"), let l = try? JSONDecoder().decode(PetLife.self, from: d) { life = l }
        ConfigStore.shared.$config.map(\.fun.pet).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] v in self?.on = v; self?.timer?.invalidate(); self?.timer = v && !ConfigStore.pretend ? Timer.scheduledTimer(withTimeInterval: 4, repeats: true) { _ in self?.look() } : nil; self?.look() }.store(in: &bag)
    }
    func look() {
        guard !ConfigStore.pretend else { return }
        let b = PortMonitor.shared.battery; life.pass(Date()); if b.external { life.food = min(1, life.food + 0.0012) }
        let m = Mood.of(battery: Double(b.percent), charging: b.external, music: NowPlaying.shared.isPlaying, heat: FanController.shared.thermal.socMax, hour: Calendar.current.component(.hour, from: Date()), idle: CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: .mouseMoved), food: life.food, petted: CACurrentMediaTime() - pat)
        if m != mood { withAnimation(.easeInOut(duration: 0.3)) { mood = m } }
        if let d = try? JSONEncoder().encode(life) { UserDefaults.standard.set(d, forKey: "pet.life") }
    }
    func stroke() { pat = CACurrentMediaTime(); life.joy = min(1, life.joy + 0.06); Haptics.play(.purr); Tally.shared.add(.petted); withAnimation { mood = .loved }; DispatchQueue.main.asyncAfter(deadline: .now() + 3.1) { self.look() } }
    func feed() { life.food = min(1, life.food + 0.25); Haptics.medium(); SoundEngine.shared.tone(660, seconds: 0.06, volume: 0.2); withAnimation { mood = .eating }; DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { self.look() } }
    func demo(_ m: Mood, _ l: PetLife = PetLife()) { mood = m; life = l }
}
/// Tac: a keycap with feet.
struct PetFace: View {
    var size: CGFloat = 24
    @ObservedObject private var pet = PetModel.shared
    @Environment(\.accessibilityReduceMotion) private var calm
    var fixed: Double? = nil
    var body: some View {
        TimelineView(.animation(minimumInterval: size > 60 ? 1 / 30 : 1 / 12, paused: calm || fixed != nil)) { t in
            Canvas { c, s in PetArt.draw(&c, s, pet.mood, fixed ?? t.date.timeIntervalSinceReferenceDate) }
        }
        .frame(width: size * 1.2, height: size).accessibilityLabel(pet.mood.says)
    }
}
struct PetBlock: View {
    @ObservedObject private var pet = PetModel.shared
    @ObservedObject private var store = ConfigStore.shared
    var body: some View {
        HStack(spacing: 14) {
            PetFace(size: 118).contentShape(Rectangle()).onTapGesture { pet.stroke() }.help("Pat")
            VStack(alignment: .leading, spacing: 9) {
                Text(store.config.fun.petName).font(.system(size: 19, weight: .black, design: .rounded)); Text(pet.mood.says).font(.system(size: 12.5, weight: .semibold)).opacity(0.7)
                bar("fork.knife", pet.life.food, Dawn.amber); bar("heart.fill", pet.life.joy, Dawn.red)
                HStack(spacing: 7) { small("Feed", "carrot.fill") { pet.feed() }; small("Pat", "hand.wave.fill") { pet.stroke() }; small("Play", "gamecontroller.fill") { Stage.show(.games) } }
            }
        }
        .foregroundStyle(.white).frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    private func bar(_ s: String, _ v: Double, _ c: Color) -> some View { HStack(spacing: 7) { Image(systemName: s).font(.system(size: 10, weight: .bold)).frame(width: 14); MeterBar(value: v, color: c, track: .white.opacity(0.14)).frame(width: 128, height: 7) } }
    private func small(_ t: String, _ s: String, _ r: @escaping () -> Void) -> some View { Button(action: r) { Label(t, systemImage: s).font(.system(size: 11.5, weight: .bold)).padding(.horizontal, 10).frame(height: 27).background(Capsule().fill(.white.opacity(0.13))) }.buttonStyle(PressableButtonStyle()) }
}
