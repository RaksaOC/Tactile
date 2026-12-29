import AppKit
import Combine
import SwiftUI

/// How the pet is, from how the Mac is.
enum Mood: String, CaseIterable { case happy, sleepy, hungry, eating, dancing, hot, loved
    static func of(battery: Double, charging: Bool, music: Bool, heat: Double, hour: Int, idle: Double, food: Double, petted: Double) -> Mood {
        if petted < 3 { return .loved }; if heat > 92 { return .hot }; if charging, battery < 99 { return .eating }; if battery < 20 || food < 0.15 { return .hungry }
        if music { return .dancing }; return idle > 180 || hour >= 23 || hour < 6 ? .sleepy : .happy
    }
    var says: String { switch self { case .happy: return "All good"; case .sleepy: return "Zzz"; case .hungry: return "So hungry"; case .eating: return "Nom nom, electricity"; case .dancing: return "This is my song"; case .hot: return "It's boiling in here"; case .loved: return "Again!" } }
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
            Canvas { c, s in Self.draw(&c, s, pet.mood, fixed ?? t.date.timeIntervalSinceReferenceDate) }
        }
        .frame(width: size * 1.2, height: size).accessibilityLabel(pet.mood.says)
    }
    static func draw(_ c: inout GraphicsContext, _ s: CGSize, _ m: Mood, _ t: Double) {
        let u = min(s.width / 1.2, s.height), beat = m == .dancing ? sin(t * 9) : m == .loved ? sin(t * 12) * 0.5 : sin(t * 2.2) * 0.35, breathe = m == .sleepy ? sin(t * 1.4) * 0.03 : 0
        let hop = m == .dancing ? abs(sin(t * 9)) * u * 0.09 : m == .loved ? abs(sin(t * 6)) * u * 0.07 : 0, low = m == .hungry || m == .sleepy ? u * 0.05 : 0
        c.translateBy(x: s.width / 2, y: s.height - u * 0.06)
        c.fill(Path(ellipseIn: CGRect(x: -u * 0.36, y: -u * 0.03, width: u * 0.72, height: u * 0.08)), with: .color(.black.opacity(0.25)))
        let walk = m == .dancing ? sin(t * 9) * u * 0.05 : 0, dark = Color(red: 0.72, green: 0.27, blue: 0.07), hot = m == .hot
        for (x, d) in [(-0.2, walk), (0.2, -walk)] { c.fill(Path(roundedRect: CGRect(x: u * x - u * 0.09 + d, y: -u * 0.1, width: u * 0.18, height: u * 0.12), cornerRadius: u * 0.05), with: .color(dark)) }
        c.translateBy(x: 0, y: -u * 0.07 - hop + low); c.rotate(by: .degrees(m == .dancing ? beat * 7 : m == .loved ? beat * 5 : 0)); c.scaleBy(x: 1 - breathe, y: 1 + breathe)
        // the cap: a wide foot, a smaller top, light from above
        let w = u * 0.82, h = u * 0.72, body = Path { p in p.move(to: CGPoint(x: -w / 2, y: -h * 0.12)); p.addQuadCurve(to: CGPoint(x: -w * 0.36, y: -h * 0.9), control: CGPoint(x: -w * 0.47, y: -h * 0.6)); p.addQuadCurve(to: CGPoint(x: -w * 0.24, y: -h), control: CGPoint(x: -w * 0.34, y: -h)); p.addLine(to: CGPoint(x: w * 0.24, y: -h)); p.addQuadCurve(to: CGPoint(x: w * 0.36, y: -h * 0.9), control: CGPoint(x: w * 0.34, y: -h)); p.addQuadCurve(to: CGPoint(x: w / 2, y: -h * 0.12), control: CGPoint(x: w * 0.47, y: -h * 0.6)); p.addQuadCurve(to: CGPoint(x: w * 0.4, y: 0), control: CGPoint(x: w / 2, y: 0)); p.addLine(to: CGPoint(x: -w * 0.4, y: 0)); p.addQuadCurve(to: CGPoint(x: -w / 2, y: -h * 0.12), control: CGPoint(x: -w / 2, y: 0)) }
        c.fill(body, with: .linearGradient(Gradient(colors: hot ? [Color(red: 1, green: 0.42, blue: 0.3), Color(red: 0.8, green: 0.12, blue: 0.08)] : [Color(red: 1, green: 0.6, blue: 0.34), Color(red: 0.93, green: 0.39, blue: 0.13)]), startPoint: CGPoint(x: 0, y: -h), endPoint: .zero))
        c.fill(Path(roundedRect: CGRect(x: -w * 0.3, y: -h * 0.95, width: w * 0.6, height: h * 0.7), cornerRadius: u * 0.13), with: .color(.white.opacity(0.17)))
        let ink = Color(red: 0.16, green: 0.07, blue: 0.04), blink = m != .sleepy && t.truncatingRemainder(dividingBy: 3.7) < 0.13, ey = -h * 0.63, look = sin(t * 0.7) * u * 0.02
        for x in [-0.13, 0.13] {
            let p = CGPoint(x: u * x + look, y: ey)
            if m == .sleepy || blink || m == .loved || m == .dancing { var e = Path(); let up = m == .loved || m == .dancing ? -1.0 : 1.0; e.move(to: CGPoint(x: p.x - u * 0.06, y: p.y)); e.addQuadCurve(to: CGPoint(x: p.x + u * 0.06, y: p.y), control: CGPoint(x: p.x, y: p.y + u * 0.07 * up)); c.stroke(e, with: .color(ink), style: StrokeStyle(lineWidth: u * 0.035, lineCap: .round)) }
            else { c.fill(Path(ellipseIn: CGRect(x: p.x - u * 0.05, y: p.y - u * 0.065, width: u * 0.1, height: u * 0.13)), with: .color(ink)); c.fill(Path(ellipseIn: CGRect(x: p.x - u * 0.012, y: p.y - u * 0.045, width: u * 0.04, height: u * 0.04)), with: .color(.white)) }
        }
        for x in [-0.23, 0.23] { c.fill(Path(ellipseIn: CGRect(x: u * x - u * 0.045, y: -h * 0.5, width: u * 0.09, height: u * 0.055)), with: .color(Color(red: 1, green: 0.3, blue: 0.3).opacity(0.45))) }
        let my = -h * 0.42; var mouth = Path()
        switch m {
        case .eating: let o = abs(sin(t * 8)) * u * 0.07 + u * 0.02; c.fill(Path(ellipseIn: CGRect(x: -u * 0.05, y: my - o / 2, width: u * 0.1, height: o)), with: .color(ink))
        case .hungry, .hot: mouth.move(to: CGPoint(x: -u * 0.06, y: my + u * 0.03)); mouth.addQuadCurve(to: CGPoint(x: u * 0.06, y: my + u * 0.03), control: CGPoint(x: 0, y: my - u * 0.04))
        case .sleepy: c.stroke(Path(ellipseIn: CGRect(x: -u * 0.022, y: my, width: u * 0.045, height: u * 0.045)), with: .color(ink), lineWidth: u * 0.022)
        default: mouth.move(to: CGPoint(x: -u * 0.07, y: my)); mouth.addQuadCurve(to: CGPoint(x: u * 0.07, y: my), control: CGPoint(x: 0, y: my + u * 0.09))
        }
        c.stroke(mouth, with: .color(ink), style: StrokeStyle(lineWidth: u * 0.03, lineCap: .round))
        guard u > 40 else { return }
        func sign(_ s: String, _ x: Double, _ y: Double, _ z: Double, _ k: Color, _ a: Double) { var g = c; g.opacity = a; g.draw(Text(s).font(.system(size: u * z, weight: .heavy, design: .rounded)).foregroundColor(k), at: CGPoint(x: u * x, y: -h - u * y)) }
        for i in 0..<3 { let q = (t * 0.5 + Double(i) / 3).truncatingRemainder(dividingBy: 1), a = sin(q * .pi), x = 0.3 + q * 0.16 + Double(i % 2) * 0.05
            switch m { case .sleepy: sign("z", x, q * 0.25 - 0.1, 0.07 + q * 0.07, .white, a); case .loved: sign("♥", x - 0.62 * Double(i % 2), q * 0.25 - 0.08, 0.1, Color(red: 1, green: 0.35, blue: 0.4), a); case .dancing: sign("♪", x - 0.68 * Double(i % 2), q * 0.25 - 0.08, 0.12, .white, a); default: break } }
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
