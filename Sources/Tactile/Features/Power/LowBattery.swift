import AppKit
import Combine
import SwiftUI

// MARK: - Config

struct LowBatteryConfig: Codable, Equatable {
    var enabled = true
    var level: Double = 10
    var look = LowBatteryLook.heart
    /// Empty: "Battery is low".
    var message = ""
    /// Stays small beside the notch until the charger is in.
    var stays = true
    /// Again after the charge fell this much more; 0 never.
    var again = 5
    /// A macOS sound; empty is none.
    var sound = ""
    var haptic = true

    var title: String { let m = message.trimmingCharacters(in: .whitespacesAndNewlines); return m.isEmpty ? "Battery is low" : String(m.prefix(40)) }
    static let sounds = ["Basso", "Blow", "Bottle", "Frog", "Funk", "Glass", "Hero", "Morse", "Ping", "Pop", "Purr", "Sosumi", "Submarine", "Tink"]
}

enum LowBatteryLook: String, Codable, CaseIterable, Identifiable {
    case heart, battery, warning, sleepy
    var id: String { rawValue }
    var label: String {
        switch self {
        case .heart: return "Breaking heart"
        case .battery: return "Empty battery"
        case .warning: return "Warning"
        case .sleepy: return "Sleepy eyes"
        }
    }
}

// MARK: - When

/// Decides when to say something. No side effects, so it can be tested without a battery.
struct LowBatteryBrain {
    enum News { case none, low, saved }
    /// The charge at the last alert.
    private(set) var told: Int?

    mutating func step(_ c: LowBatteryConfig, percent: Int, external: Bool) -> News {
        guard c.enabled else { told = nil; return .none }
        guard percent > 0 else { return .none } // not read yet, or no battery
        if external { defer { told = nil }; return told == nil ? .none : .saved }
        let level = Int(c.level.rounded())
        guard let t = told else {
            guard percent <= level else { return .none }
            told = percent; return .low
        }
        if percent > level + 2 { told = nil; return .none } // the reading may go up a little by itself
        guard c.again > 0, percent <= t - c.again else { return .none }
        told = percent; return .low
    }
}

final class LowBattery: ObservableObject {
    static let shared = LowBattery()
    /// Small, beside the closed notch.
    @Published private(set) var standing = false
    @Published private(set) var percent = 0
    private var brain = LowBatteryBrain()
    private var cancellables = Set<AnyCancellable>()
    private var sound: NSSound?
    private var card: NSPanel?
    private var cardEnd: DispatchWorkItem?
    private var config: LowBatteryConfig { ConfigStore.shared.config.charge.low }

    func start() {
        guard !ConfigStore.pretend else { return }
        PortMonitor.shared.$battery.receive(on: RunLoop.main).sink { [weak self] _ in self?.update() }.store(in: &cancellables)
        // waits until the slider rests
        ConfigStore.shared.$config.map(\.charge.low).removeDuplicates().dropFirst().debounce(for: .milliseconds(700), scheduler: RunLoop.main).sink { [weak self] _ in self?.update() }.store(in: &cancellables)
    }

    private func update() {
        guard CGDisplayIsAsleep(CGMainDisplayID()) == 0 else { return } // nobody would see it; it comes when the screen is on
        let b = PortMonitor.shared.battery, news = brain.step(config, percent: b.percent, external: b.external)
        let stand = brain.told != nil && config.stays
        if stand != standing { standing = stand }
        if b.percent != percent { percent = b.percent }
        switch news {
        case .none: break
        // a moment later, so it comes after the notch's own word about the charger
        case .low: DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { self.tell(b.percent, minutes: b.timeRemaining) }
        case .saved: DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { self.show(b.percent, minutes: 0, saved: true) }
        }
    }

    /// For pictures.
    func loadDemo() { standing = true; percent = 8 }

    /// The alert as it will be, for the button in the settings.
    func rehearse() { let b = PortMonitor.shared.battery; tell(Int(config.level.rounded()), minutes: b.external ? 0 : b.timeRemaining) }

    private func tell(_ percent: Int, minutes: Int) {
        show(percent, minutes: minutes, saved: false)
        if config.haptic { Haptics.play(HapticPattern.heartbeat) }
        play(config.sound)
    }

    func play(_ name: String) {
        guard !name.isEmpty else { return }
        sound?.stop(); sound = NSSound(named: name); sound?.play()
    }

    private func show(_ percent: Int, minutes: Int, saved: Bool) {
        if NotchController.shared.showing { ActivityBus.shared.post(.lowBattery(percent: percent, minutes: minutes, saved: saved)) } else { float(percent, minutes, saved) }
    }

    /// Without a notch: the same words on a card at the top of the screen.
    private func float(_ percent: Int, _ minutes: Int, _ saved: Bool) {
        guard let s = NSScreen.main else { return }
        let size = CGSize(width: 340, height: 72)
        let p = card ?? NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        p.isOpaque = false; p.backgroundColor = .clear; p.hasShadow = true; p.level = .statusBar; p.ignoresMouseEvents = true; p.isReleasedWhenClosed = false; p.hidesOnDeactivate = false
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        p.contentView = NSHostingView(rootView: LowBatteryCard(percent: percent, minutes: minutes, saved: saved).frame(width: size.width, height: size.height)
            .background(RoundedRectangle(cornerRadius: corner(20), style: .continuous).fill(.black)).environment(\.colorScheme, .dark).foregroundStyle(.white))
        p.setFrame(NSRect(x: s.frame.midX - size.width / 2, y: s.visibleFrame.maxY - size.height - 10, width: size.width, height: size.height), display: true)
        p.orderFrontRegardless(); card = p
        cardEnd?.cancel()
        let w = DispatchWorkItem { [weak self] in self?.card?.orderOut(nil) }
        cardEnd = w; DispatchQueue.main.asyncAfter(deadline: .now() + (saved ? 3 : 7), execute: w)
    }
}

// MARK: - What it looks like

extension Color { static let lowRed = Color(red: 1, green: 0.27, blue: 0.27), savedGreen = Color(red: 0.25, green: 0.86, blue: 0.46) }

/// The picture, the words and the charge.
struct LowBatteryCard: View {
    let percent: Int
    let minutes: Int
    let saved: Bool
    @ObservedObject private var store = ConfigStore.shared

    var body: some View {
        let c = store.config.charge.low
        HStack(spacing: 12) {
            LowBatteryPicture(look: c.look, saved: saved).frame(width: 44, height: 44)
            VStack(alignment: .leading, spacing: 1) {
                Text(saved ? "Charging" : c.title).font(.system(size: 14, weight: .bold, design: .rounded)).lineLimit(1).minimumScaleFactor(0.7)
                Text(saved ? "That was close" : minutes > 0 ? "About \(Self.time(minutes)) left" : "Plug in the charger").font(.system(size: 11.5, weight: .medium, design: .rounded)).foregroundStyle(.lit.faint(0.6)).lineLimit(1)
            }
            Spacer(minLength: 4)
            Text("\(percent)%").font(.system(size: 22, weight: .heavy, design: .rounded)).monospacedDigit().foregroundStyle(saved ? Color.savedGreen : .lowRed).fixedSize()
        }
        .padding(.horizontal, 18)
        .accessibilityElement(children: .combine)
    }

    static func time(_ m: Int) -> String { m < 60 ? "\(m) min" : m % 60 == 0 ? "\(m / 60) h" : "\(m / 60) h \(m % 60) min" }
}

/// One of the pictures. Everything is drawn from the time, so it can also stand still.
struct LowBatteryPicture: View {
    let look: LowBatteryLook
    var saved = false
    var moves = true
    @State private var born = Date()
    @Environment(\.accessibilityReduceMotion) private var calm

    var body: some View {
        let still = calm || !moves
        TimelineView(.animation(minimumInterval: 1.0 / 40, paused: still)) { ctx in
            Canvas { g, size in Self.draw(look, &g, size, still ? Self.rest : ctx.date.timeIntervalSince(born), saved) }
        }
        .accessibilityHidden(true)
    }

    /// A moment that says it all without moving.
    static let rest = 2.3

    static func draw(_ look: LowBatteryLook, _ g: inout GraphicsContext, _ size: CGSize, _ t: Double, _ saved: Bool) {
        let k = min(size.width, size.height) / 100
        g.translateBy(x: size.width / 2, y: size.height / 2); g.scaleBy(x: k, y: k) // from -50 to 50
        switch look {
        case .heart: heart(&g, t, saved)
        case .battery: battery(&g, t, saved)
        case .warning: warning(&g, t, saved)
        case .sleepy: sleepy(&g, t, saved)
        }
    }

    // 0 to 1 between two moments, soft at both ends
    private static func ramp(_ t: Double, _ a: Double, _ b: Double) -> Double { let x = min(max((t - a) / (b - a), 0), 1); return x * x * (3 - 2 * x) }
    private static func beat(_ t: Double, _ at: Double) -> Double { let x = (t - at) / 0.3; return x > 0 && x < 1 ? sin(x * .pi) : 0 }

    private static let heartPath: Path = {
        var p = Path()
        p.move(to: CGPoint(x: 0, y: -20))
        p.addCurve(to: CGPoint(x: -42, y: -14), control1: CGPoint(x: -8, y: -42), control2: CGPoint(x: -38, y: -42))
        p.addCurve(to: CGPoint(x: 0, y: 40), control1: CGPoint(x: -45, y: 8), control2: CGPoint(x: -18, y: 26))
        p.addCurve(to: CGPoint(x: 42, y: -14), control1: CGPoint(x: 18, y: 26), control2: CGPoint(x: 45, y: 8))
        p.addCurve(to: CGPoint(x: 0, y: -20), control1: CGPoint(x: 38, y: -42), control2: CGPoint(x: 8, y: -42))
        p.closeSubpath(); return p
    }()
    private static let crack = [CGPoint(x: 0, y: -22), CGPoint(x: -9, y: -10), CGPoint(x: 8, y: 2), CGPoint(x: -7, y: 14), CGPoint(x: 5, y: 25), CGPoint(x: 0, y: 42)]
    /// Everything on one side of the crack.
    private static func side(_ way: CGFloat) -> Path {
        var p = Path(); p.move(to: CGPoint(x: 0, y: -60)); crack.forEach { p.addLine(to: $0) }
        p.addLine(to: CGPoint(x: 0, y: 60)); p.addLine(to: CGPoint(x: way * 60, y: 60)); p.addLine(to: CGPoint(x: way * 60, y: -60)); p.closeSubpath(); return p
    }

    private static func heart(_ g: inout GraphicsContext, _ time: Double, _ saved: Bool) {
        // two beats, a crack, it falls apart, and it pulls itself together again
        let t = saved ? time : time.truncatingRemainder(dividingBy: 3.8)
        let apart = saved ? 1 - ramp(t, 0.1, 0.5) : ramp(t, 1.35, 1.65) - ramp(t, 3.25, 3.6)
        let line = saved ? 1 - ramp(t, 0.4, 0.6) : ramp(t, 1.0, 1.35) - ramp(t, 3.5, 3.7)
        let loop = saved ? max(0, t - 0.6).truncatingRemainder(dividingBy: 1.1) : t
        let s = 1 + 0.13 * (beat(loop, 0.1) + 0.7 * beat(loop, saved ? 0.42 : 0.55))
        let color = saved ? Color.savedGreen : .lowRed, wobble = saved ? 0 : sin(t * 9) * 1.2 * apart
        for way in [CGFloat(-1), 1] {
            var h = g
            h.scaleBy(x: s, y: s)
            h.translateBy(x: way * 4 * apart, y: 40 + 3 * apart); h.rotate(by: .degrees(Double(way) * (13 * apart + wobble * 0.5))); h.translateBy(x: 0, y: -40)
            if apart > 0 { h.clip(to: side(way)) } else if way > 0 { continue } // whole: in one piece, without a seam
            h.fill(heartPath, with: .linearGradient(Gradient(colors: [color, saved ? Color(red: 0.12, green: 0.62, blue: 0.32) : Color(red: 0.76, green: 0.12, blue: 0.2)]), startPoint: CGPoint(x: 0, y: -36), endPoint: CGPoint(x: 0, y: 42)))
            if way < 0 { h.fill(Path(ellipseIn: CGRect(x: -32, y: -27, width: 15, height: 9)), with: .color(.white.opacity(0.55))) }
        }
        if line > 0, apart < 0.98 {
            var p = Path(); p.addLines(crack)
            var h = g; h.scaleBy(x: s, y: s)
            h.stroke(p.trimmedPath(from: 0, to: line), with: .color(.black.opacity(0.9 * (1 - apart))), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
        }
    }

    private static func battery(_ g: inout GraphicsContext, _ time: Double, _ saved: Bool) {
        let t = saved ? time : time.truncatingRemainder(dividingBy: 3.2), color = saved ? Color.savedGreen : .lowRed
        let level = saved ? 0.1 + 0.9 * ramp(t, 0.1, 0.9) : 0.75 - 0.65 * ramp(t, 0.1, 1.2)
        let glow = saved || t < 1.3 ? 1 : 0.55 + 0.45 * cos((t - 2.3) * 2 * .pi / 0.6)
        g.rotate(by: .degrees(saved ? 0 : (ramp(t, 1.2, 1.25) - ramp(t, 1.55, 1.6)) * sin(t * 50) * 4))
        g.stroke(Path(roundedRect: CGRect(x: -42, y: -22, width: 76, height: 44), cornerRadius: 12), with: .color(.white.opacity(0.85)), lineWidth: 5)
        g.fill(Path(roundedRect: CGRect(x: 38, y: -8, width: 6, height: 16), cornerRadius: 3), with: .color(.white.opacity(0.85)))
        g.fill(Path(roundedRect: CGRect(x: -35, y: -15, width: max(8, 62 * level), height: 30), cornerRadius: min(7, max(8, 62 * level) / 2)), with: .color(color.opacity(glow)))
        if saved { bolt(&g, ramp(t, 0.5, 0.9)) }
    }

    private static func bolt(_ g: inout GraphicsContext, _ a: Double) {
        var p = Path(); p.addLines([CGPoint(x: 1, y: -17), CGPoint(x: -14, y: 3), CGPoint(x: -5, y: 3), CGPoint(x: -8, y: 17), CGPoint(x: 7, y: -3), CGPoint(x: -2, y: -3)]); p.closeSubpath()
        g.fill(p, with: .color(.white.opacity(a)))
    }

    private static func warning(_ g: inout GraphicsContext, _ time: Double, _ saved: Bool) {
        let t = saved ? time : time.truncatingRemainder(dividingBy: 1.6), ring = saved ? 0 : ramp(t, 0, 1.2)
        if saved {
            let s = 0.6 + 0.4 * ramp(t, 0, 0.3); g.scaleBy(x: s, y: s)
            g.fill(Path(ellipseIn: CGRect(x: -36, y: -36, width: 72, height: 72)), with: .color(.savedGreen))
            var p = Path(); p.addLines([CGPoint(x: -16, y: 1), CGPoint(x: -4, y: 13), CGPoint(x: 17, y: -11)])
            g.stroke(p.trimmedPath(from: 0, to: max(0.01, ramp(t, 0.2, 0.5))), with: .color(.black), style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round)); return
        }
        var p = Path(); p.addLines([CGPoint(x: 0, y: -30), CGPoint(x: 34, y: 28), CGPoint(x: -34, y: 28)]); p.closeSubpath()
        var o = g; o.scaleBy(x: 1 + 0.35 * ring, y: 1 + 0.35 * ring)
        o.stroke(p, with: .color(Color.lowRed.opacity(0.6 * (1 - ring))), style: StrokeStyle(lineWidth: 5, lineJoin: .round))
        g.rotate(by: .degrees(sin(t * 34) * 5 * (1 - ramp(t, 0.1, 0.6))))
        g.fill(p, with: .color(.lowRed)); g.stroke(p, with: .color(.lowRed), style: StrokeStyle(lineWidth: 13, lineJoin: .round))
        g.fill(Path(roundedRect: CGRect(x: -4, y: -15, width: 8, height: 24), cornerRadius: 4), with: .color(.white)); g.fill(Path(ellipseIn: CGRect(x: -4.500, y: 15, width: 9, height: 9)), with: .color(.white))
    }

    private static func sleepy(_ g: inout GraphicsContext, _ time: Double, _ saved: Bool) {
        // the lids get heavy, it catches itself, and nods off again
        let t = saved ? time : time.truncatingRemainder(dividingBy: 4)
        let shut = saved ? 1 - ramp(t, 0.1, 0.3) + beat(t, 1.3) : 0.35 + 0.4 * ramp(t, 0.2, 1.1) - 0.45 * ramp(t, 1.15, 1.3) + 0.65 * ramp(t, 1.6, 2.2) - 0.6 * ramp(t, 3.7, 4)
        let nod = saved ? 0 : 7 * (ramp(t, 0.2, 1.1) - ramp(t, 1.15, 1.3) + ramp(t, 1.6, 2.3) - ramp(t, 3.7, 4)), high = 40 * max(0.12, 1 - min(max(shut, 0), 1))
        g.translateBy(x: 0, y: nod)
        for x in [CGFloat(-20), 20] { g.fill(Path(roundedRect: CGRect(x: x - 11, y: 14 - high, width: 22, height: high), cornerRadius: min(11, high / 2)), with: .color(saved ? .savedGreen : .white)) }
        guard !saved else { return }
        for i in 0..<2 {
            let z = (t - 1.9 - Double(i) * 0.6) / 1.3; guard z > 0, z < 1 else { continue }
            let s = 7 + 5 * z, x = 20 + 10 * z + Double(i) * 13, y = -20 - 22 * z - nod
            var p = Path(); p.addLines([CGPoint(x: x, y: y), CGPoint(x: x + s, y: y), CGPoint(x: x, y: y + s), CGPoint(x: x + s, y: y + s)])
            g.stroke(p, with: .color(Color.lowRed.opacity(sin(z * .pi))), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
        }
    }
}

// MARK: - Settings

struct LowBatterySection: View {
    @ObservedObject var store: ConfigStore

    var body: some View {
        let c = store.config.charge.low
        Section("Low battery") {
            Toggle("Alert me when the battery is low", isOn: $store.config.charge.low.enabled)
            if c.enabled {
                SliderRow(title: "At", value: Binding(get: { c.level }, set: { store.config.charge.low.level = $0.rounded() }), range: 3...50) { "\(Int($0))%" }
                HStack(spacing: 10) { ForEach(LowBatteryLook.allCases) { l in choice(l, c.look == l).tryOn { $0.charge.low.look = l } } }.padding(.vertical, 4)
                TextField("Message", text: $store.config.charge.low.message, prompt: Text("Battery is low"))
                Toggle("Stay beside the notch until I plug in", isOn: $store.config.charge.low.stays)
                Picker("Remind me again", selection: $store.config.charge.low.again) {
                    Text("Never").tag(0); Text("Every 1%").tag(1); Text("Every 2%").tag(2); Text("Every 5%").tag(5)
                }
                Picker("Sound", selection: $store.config.charge.low.sound) { Text("None").tag(""); Divider(); ForEach(LowBatteryConfig.sounds, id: \.self) { Text($0).tag($0) } }
                    .onChange(of: c.sound) { _, s in LowBattery.shared.play(s) }
                Toggle("Tap the trackpad like a heartbeat", isOn: $store.config.charge.low.haptic)
                Button("Try it") { LowBattery.shared.rehearse() }
            }
        }
    }

    private func choice(_ l: LowBatteryLook, _ on: Bool) -> some View {
        Button { store.config.charge.low.look = l } label: {
            VStack(spacing: 6) {
                LowBatteryPicture(look: l, moves: on).frame(width: 46, height: 46).frame(maxWidth: .infinity).frame(height: 70)
                    .background(RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(.black))
                    .overlay(RoundedRectangle(cornerRadius: corner(14), style: .continuous).strokeBorder(on ? Dawn.tangerine : Dawn.text.opacity(0.12), lineWidth: on ? 2.5 : 1))
                Text(l.label).font(.system(size: 11.5, weight: on ? .bold : .medium)).foregroundStyle(Dawn.text).lineLimit(1).minimumScaleFactor(0.8)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }
}
