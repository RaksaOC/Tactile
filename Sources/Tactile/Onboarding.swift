import AppKit
import ApplicationServices
import Combine
import SwiftUI

// MARK: - Window

final class Onboarding {
    static let shared = Onboarding()
    static let doneKey = "onboarding.done.v1"

    private(set) var window: NSWindow?
    let model = OnboardingModel()

    static var needed: Bool { !UserDefaults.standard.bool(forKey: doneKey) }

    func show(step: Int = 0) {
        model.step = step
        if window == nil {
            let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 860, height: 600),
                             styleMask: [.titled, .closable, .fullSizeContentView], backing: .buffered, defer: false)
            w.titlebarAppearsTransparent = true
            w.titleVisibility = .hidden
            w.isMovableByWindowBackground = true
            w.isReleasedWhenClosed = false
            w.appearance = NSAppearance(named: .darkAqua)
            w.contentView = NSHostingView(rootView: OnboardingView(model: model, finish: { [weak self] in self?.finish() }))
            w.center()
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
    }

    func finish() {
        UserDefaults.standard.set(true, forKey: Self.doneKey)
        window?.close()
        if !AXIsProcessTrusted() { MainWindow.shared.show(.overview) }
    }
}

// MARK: - Tool picks

struct ToolPick: Identifiable {
    let id: String
    let title: String
    let detail: String
    let symbol: String
    let tint: Color
    let recommended: Bool
    let get: (Config) -> Bool
    let set: (inout Config, Bool) -> Void

    static let all: [ToolPick] = [
        ToolPick(id: "pad", title: "Control Pad", detail: "Hold Right ⌥: the trackpad becomes buttons", symbol: "hand.tap.fill", tint: .blue, recommended: true,
                 get: { $0.enabled }, set: { $0.enabled = $1 }),
        ToolPick(id: "windows", title: "Window Snapping", detail: "Drag to the top for layouts, ⌃⌥ + arrows", symbol: "rectangle.split.2x2.fill", tint: Color(red: 0.2, green: 0.55, blue: 0.95), recommended: true,
                 get: { $0.windows.snapLayouts && $0.windows.shortcuts }, set: { $0.windows.snapLayouts = $1; $0.windows.edgeSnap = $1; $0.windows.shortcuts = $1 }),
        ToolPick(id: "clip", title: "Clipboard History", detail: "Text, images and files. ⇧⌘V to paste any of them", symbol: "doc.on.clipboard.fill", tint: .teal, recommended: true,
                 get: { $0.clipboard.enabled }, set: { $0.clipboard.enabled = $1 }),
        ToolPick(id: "notch", title: "Living Notch", detail: "Music, charging, AirPods and quick tools in the notch", symbol: "rectangle.topthird.inset.filled", tint: .gray, recommended: true,
                 get: { $0.notch.enabled }, set: { $0.notch.enabled = $1 }),
        ToolPick(id: "hinge", title: "Hinge Fade", detail: "The screen fades as you close the lid, like a phone flip", symbol: "laptopcomputer", tint: .indigo, recommended: true,
                 get: { $0.hinge.fade }, set: { $0.hinge.fade = $1 }),
        ToolPick(id: "haptics", title: "Gesture Haptics", detail: "A tap under your fingers for Mission Control and Spaces", symbol: "waveform.path", tint: .pink, recommended: true,
                 get: { $0.gestures.enabled }, set: { $0.gestures.enabled = $1 }),
        ToolPick(id: "mouse", title: "Mouse & Scroll", detail: "Per-device scrolling, smooth wheel", symbol: "computermouse.fill", tint: .purple, recommended: true,
                 get: { $0.mouse.enabled }, set: { $0.mouse.enabled = $1 }),
        ToolPick(id: "stats", title: "Menu Bar Stats", detail: "CPU and memory at a glance, top processes on click", symbol: "chart.bar.fill", tint: .green, recommended: true,
                 get: { !$0.menuBar.stats.isEmpty }, set: { $0.menuBar.stats = $1 ? [.cpu, .memory] : [] }),
        ToolPick(id: "slap", title: "Slap", detail: "Slap the Mac to play a sound or pause music", symbol: "hand.raised.fill", tint: .orange, recommended: false,
                 get: { $0.slap.enabled }, set: { $0.slap.enabled = $1 }),
        ToolPick(id: "lid", title: "Closed-Lid Mode", detail: "Lid shut on an external display, no charger", symbol: "cup.and.saucer.fill", tint: .brown, recommended: false,
                 get: { $0.awake.closedLid }, set: { $0.awake.closedLid = $1 }),
        ToolPick(id: "knock", title: "Knock Codes", detail: "Knock a rhythm on the palm rest to run an action", symbol: "hand.point.up.left.fill", tint: Color(red: 0.75, green: 0.55, blue: 0.4), recommended: false,
                 get: { $0.knock.enabled }, set: { $0.knock.enabled = $1 }),
        ToolPick(id: "hider", title: "Tidy Menu Bar", detail: "Tuck menu bar icons away behind an arrow", symbol: "menubar.arrow.up.rectangle", tint: .mint, recommended: false,
                 get: { $0.menuBar.hiderEnabled }, set: { $0.menuBar.hiderEnabled = $1 }),
    ]
}

final class OnboardingModel: ObservableObject {
    @Published var step = 0
    @Published var picks: Set<String> = Set(ToolPick.all.filter(\.recommended).map(\.id))
    @Published var trusted = AXIsProcessTrusted()
    let steps = 5

    func apply() {
        var c = ConfigStore.shared.config
        for t in ToolPick.all { t.set(&c, picks.contains(t.id)) }
        ConfigStore.shared.config = c
    }
}

// MARK: - Views

struct OnboardingView: View {
    @ObservedObject var model: OnboardingModel
    let finish: () -> Void
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            OnboardingBackground()
            VStack(spacing: 0) {
                Group {
                    switch model.step {
                    case 0: WelcomeStep()
                    case 1: ControlPadStep()
                    case 2: PickStep(model: model)
                    case 3: PermissionStep(model: model)
                    default: DoneStep()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .move(edge: .leading).combined(with: .opacity)))
                .id(model.step)
                footer
            }
        }
        .frame(width: 860, height: 600)
        .onReceive(timer) { _ in model.trusted = AXIsProcessTrusted() }
    }

    private var footer: some View {
        HStack {
            HStack(spacing: 7) {
                ForEach(0..<model.steps, id: \.self) { i in
                    Capsule().fill(i == model.step ? Color.white : Color.white.opacity(0.25))
                        .frame(width: i == model.step ? 22 : 7, height: 7)
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.8), value: model.step)
            Spacer()
            if model.step > 0 && model.step < model.steps - 1 {
                Button("Back") { go(-1) }.buttonStyle(GlassButton(prominent: false))
            }
            Button(nextTitle) {
                if model.step == 2 { model.apply() }
                if model.step == model.steps - 1 { finish() } else { go(1) }
            }
            .buttonStyle(GlassButton(prominent: true))
            .keyboardShortcut(.defaultAction)
        }
        .padding(.horizontal, 36)
        .padding(.bottom, 28)
    }

    private var nextTitle: String {
        switch model.step {
        case 0: return "Take the tour"
        case 2: return "Turn on \(model.picks.count) tools"
        case 3: return model.trusted ? "Continue" : "Later"
        case model.steps - 1: return "Start using Tactile"
        default: return "Continue"
        }
    }

    private func go(_ d: Int) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.86)) { model.step = min(max(model.step + d, 0), model.steps - 1) }
    }
}

struct GlassButton: ButtonStyle {
    var prominent: Bool
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 13, weight: .semibold))
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(
                Capsule().fill(prominent ? AnyShapeStyle(LinearGradient(colors: [Color(red: 0.35, green: 0.6, blue: 1), Color(red: 0.55, green: 0.4, blue: 1)], startPoint: .leading, endPoint: .trailing)) : AnyShapeStyle(.ultraThinMaterial))
            )
            .overlay(Capsule().strokeBorder(Color.white.opacity(prominent ? 0.3 : 0.15)))
            .foregroundStyle(.white)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

/// Slowly drifting colour light behind frosted glass.
struct OnboardingBackground: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30)) { ctx in
            let t = ctx.date.timeIntervalSinceReferenceDate
            ZStack {
                Color(red: 0.04, green: 0.045, blue: 0.07)
                blob(Color(red: 0.3, green: 0.45, blue: 1), x: 0.25 + 0.08 * sin(t * 0.21), y: 0.3 + 0.1 * cos(t * 0.17), r: 420)
                blob(Color(red: 0.7, green: 0.35, blue: 1), x: 0.78 + 0.07 * cos(t * 0.19), y: 0.35 + 0.08 * sin(t * 0.23), r: 380)
                blob(Color(red: 0.1, green: 0.8, blue: 0.85), x: 0.55 + 0.1 * sin(t * 0.13), y: 0.95 + 0.05 * cos(t * 0.29), r: 360)
            }

        }
        .ignoresSafeArea()
    }

    private func blob(_ c: Color, x: Double, y: Double, r: CGFloat) -> some View {
        GeometryReader { g in
            Circle().fill(RadialGradient(colors: [c.opacity(0.5), c.opacity(0.18), c.opacity(0)], center: .center, startRadius: 0, endRadius: r * 0.9))
                .frame(width: r * 1.8, height: r * 1.8)
                .position(x: g.size.width * x, y: g.size.height * y)
        }
    }
}

private struct StepTitle: View {
    let eyebrow: String
    let title: String
    let subtitle: String
    var body: some View {
        VStack(spacing: 10) {
            Text(eyebrow.uppercased()).font(.system(size: 11, weight: .bold)).tracking(2).foregroundStyle(.white.opacity(0.55))
            Text(title).font(.system(size: 34, weight: .bold, design: .rounded)).multilineTextAlignment(.center)
            Text(subtitle).font(.system(size: 15)).foregroundStyle(.white.opacity(0.7)).multilineTextAlignment(.center).frame(maxWidth: 560)
        }
        .foregroundStyle(.white)
    }
}

// MARK: Step 1: welcome

struct WelcomeStep: View {
    @State private var shown = false
    private let icons: [(String, Color)] = [
        ("hand.tap.fill", .blue), ("rectangle.split.2x2.fill", Color(red: 0.2, green: 0.55, blue: 0.95)), ("doc.on.clipboard.fill", .teal),
        ("rectangle.topthird.inset.filled", .gray), ("hand.raised.fill", .orange), ("laptopcomputer", .indigo),
        ("cup.and.saucer.fill", .brown), ("computermouse.fill", .purple), ("chart.bar.fill", .green),
        ("cable.connector", .cyan), ("bolt.fill", .yellow), ("waveform.path", .pink),
        ("gyroscope", .red), ("sun.max.fill", .orange), ("hare.fill", Color(red: 0.95, green: 0.45, blue: 0.25)), ("menubar.rectangle", .mint),
    ]

    var body: some View {
        VStack(spacing: 34) {
            Spacer(minLength: 10)
            ZStack {
                ForEach(Array(icons.enumerated()), id: \.offset) { i, icon in
                    let base = Double(i) / Double(icons.count) * 2 * .pi - .pi / 2
                    let angle = base + 0.28 * sin(2 * base)   // even spacing along the ellipse
                    Image(systemName: icon.0)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(icon.1.gradient))
                        .shadow(color: icon.1.opacity(0.5), radius: 10)
                        .offset(x: shown ? cos(angle) * 270 : 0, y: shown ? sin(angle) * 98 : 0)
                        .scaleEffect(shown ? 1 : 0.2)
                        .opacity(shown ? 1 : 0)
                        .animation(.spring(response: 0.7, dampingFraction: 0.7).delay(Double(i) * 0.04), value: shown)
                }
                AppMark(size: 92)
                    .scaleEffect(shown ? 1 : 0.6)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: shown)
            }
            .frame(height: 230)
            StepTitle(eyebrow: "Welcome to Tactile", title: "Your Mac has superpowers.\nThis turns them on.",
                      subtitle: "The trackpad, the hinge, the sensors, the notch and the menu bar, put to work. One small app instead of ten.")
            Spacer(minLength: 10)
        }
        .padding(.top, 20)
        .onAppear { shown = true }
    }
}

/// The app's icon, glowing.
struct AppMark: View {
    var size: CGFloat
    var body: some View {
        Image(nsImage: NSApp.applicationIconImage ?? NSImage())
            .resizable()
            .interpolation(.high)
            .frame(width: size * 1.2, height: size * 1.2)
            .shadow(color: Color(red: 0.45, green: 0.45, blue: 1).opacity(0.55), radius: size * 0.3)
    }
}

// MARK: Step 2: the control pad, animated

struct ControlPadStep: View {
    var body: some View {
        VStack(spacing: 22) {
            StepTitle(eyebrow: "The headline act", title: "Your trackpad, as a control surface",
                      subtitle: "Hold Right ⌥ and touch the trackpad. A pad of buttons appears, mapped one-to-one to the glass under your finger. Slide, tap, or draw a shape.")
            ControlPadDemo().frame(height: 330)
        }
        .padding(.top, 34)
    }
}

/// A looping, scripted demo: the key goes down, the pad appears, a finger taps two buttons and draws a circle.
struct ControlPadDemo: View {
    static let period = 9.0
    /// Freezes the animation at one moment (screenshots).
    static var fixedTime: Double?
    private let symbols = ["playpause.fill", "rectangle.3.group", "camera.viewfinder", "speaker.slash.fill", "menubar.dock.rectangle", "square.grid.3x3.fill"]
    private let names = ["Play / Pause", "Mission Control", "Screenshot", "Mute", "Show Desktop", "Launchpad"]

    /// Finger position on the trackpad (0…1, origin top-left) and whether it touches, at time t.
    static func finger(_ t: Double) -> (CGPoint, Bool, String?) {
        func lerp(_ a: CGPoint, _ b: CGPoint, _ k: Double) -> CGPoint {
            let e = k < 0.5 ? 2 * k * k : 1 - pow(-2 * k + 2, 2) / 2
            return CGPoint(x: a.x + (b.x - a.x) * e, y: a.y + (b.y - a.y) * e)
        }
        let c0 = CGPoint(x: 0.5, y: 0.5), play = CGPoint(x: 1.0 / 6, y: 0.27), mc = CGPoint(x: 0.5, y: 0.27), desk = CGPoint(x: 0.5, y: 0.73)
        switch t {
        case ..<1.2: return (c0, false, nil)
        case ..<2.0: return (lerp(c0, play, (t - 1.2) / 0.8), true, nil)
        case ..<2.7: return (play, true, "Play / Pause")
        case ..<3.4: return (lerp(play, mc, (t - 2.7) / 0.7), true, nil)
        case ..<4.1: return (mc, true, "Mission Control")
        case ..<4.7: return (lerp(mc, desk, (t - 4.1) / 0.6), true, nil)
        case ..<5.2: return (desk, true, "Show Desktop")
        case ..<7.4:
            // draw a circle
            let k = (t - 5.2) / 2.2
            let a = -Double.pi / 2 + k * 2 * .pi
            return (CGPoint(x: 0.5 + 0.22 * cos(a), y: 0.5 + 0.3 * sin(a)), true, k > 0.92 ? "◯ Circle → Screenshot tool" : nil)
        case ..<8.0: return (CGPoint(x: 0.5, y: 0.2), false, "◯ Circle → Screenshot tool")
        default: return (c0, false, nil)
        }
    }

    var body: some View {
        TimelineView(.animation) { ctx in
            let t = Self.fixedTime ?? ctx.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: Self.period)
            let held = t > 0.5 && t < 8.2
            let (p, touching, caption) = Self.finger(t)
            let padOpacity = held ? min(1, (t - 0.5) / 0.35) * (t > 7.9 ? max(0, (8.2 - t) / 0.3) : 1) : 0
            HStack(spacing: 46) {
                // The HUD on screen
                VStack(spacing: 14) {
                    hud(p: p, touching: touching, t: t)
                        .opacity(padOpacity)
                        .scaleEffect(0.92 + 0.08 * padOpacity)
                    Text(caption ?? " ")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .padding(.horizontal, 14).padding(.vertical, 6)
                        .background(Capsule().fill(.ultraThinMaterial))
                        .opacity(caption == nil ? 0 : 1)
                        .animation(.easeOut(duration: 0.2), value: caption)
                }
                // The laptop deck: key + trackpad
                VStack(spacing: 18) {
                    keycap(down: held)
                    trackpad(p: p, touching: touching, t: t)
                }
            }
            .foregroundStyle(.white)
        }
    }

    private func hud(p: CGPoint, touching: Bool, t: Double) -> some View {
        let w: CGFloat = 330, h: CGFloat = 200
        let col = min(2, Int(p.x * 3)), row = min(1, Int(p.y * 2))
        let active = touching && !(t > 5.2 && t < 8.0)
        return ZStack {
            RoundedRectangle(cornerRadius: 22, style: .continuous).fill(.ultraThinMaterial)
            RoundedRectangle(cornerRadius: 22, style: .continuous).strokeBorder(Color.white.opacity(0.2))
            VStack(spacing: 10) {
                ForEach(0..<2) { r in
                    HStack(spacing: 10) {
                        ForEach(0..<3) { c in
                            let i = r * 3 + c
                            let on = active && col == c && row == r
                            VStack(spacing: 6) {
                                Image(systemName: symbols[i]).font(.system(size: 22, weight: .semibold))
                                Text(names[i]).font(.system(size: 9.5, weight: .medium)).lineLimit(1)
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(on ? Color.accentColor.opacity(0.85) : Color.white.opacity(0.08)))
                            .scaleEffect(on ? 1.05 : 1)
                            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: on)
                        }
                    }
                }
            }
            .padding(14)
            // Drawn path for the circle gesture
            if t > 5.2 && t < 8.0 {
                Path { path in
                    let steps = 60
                    let end = min(1, (t - 5.2) / 2.2)
                    for s in 0...Int(Double(steps) * end) {
                        let a = -Double.pi / 2 + Double(s) / Double(steps) * 2 * .pi
                        let pt = CGPoint(x: (0.5 + 0.22 * cos(a)) * w, y: (0.5 + 0.3 * sin(a)) * h)
                        if s == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
                    }
                }
                .stroke(LinearGradient(colors: [.cyan, .purple], startPoint: .leading, endPoint: .trailing), style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                .shadow(color: .cyan.opacity(0.8), radius: 8)
            }
            // Cursor mirroring the finger
            Circle().fill(.white).frame(width: 12, height: 12)
                .shadow(color: .white, radius: touching ? 8 : 0)
                .position(x: p.x * w, y: p.y * h)
                .opacity(touching ? 1 : 0.4)
        }
        .frame(width: w, height: h)
    }

    private func keycap(down: Bool) -> some View {
        HStack(spacing: 8) {
            ForEach(["⌘", "⌥"], id: \.self) { k in
                let lit = k == "⌥" && down
                VStack(alignment: .trailing, spacing: 2) {
                    Text(k).font(.system(size: 17, weight: .medium))
                    Text(k == "⌘" ? "command" : "option").font(.system(size: 8))
                }
                .frame(width: 66, height: 44, alignment: .bottomTrailing)
                .padding(.trailing, 6).padding(.bottom, 4)
                .background(RoundedRectangle(cornerRadius: 7).fill(lit ? Color.accentColor.opacity(0.9) : Color(white: 0.13)))
                .overlay(RoundedRectangle(cornerRadius: 7).strokeBorder(Color.white.opacity(0.12)))
                .shadow(color: lit ? .accentColor.opacity(0.8) : .black.opacity(0.4), radius: lit ? 10 : 2, y: lit ? 0 : 2)
                .offset(y: lit ? 2 : 0)
                .animation(.easeOut(duration: 0.12), value: lit)
            }
        }
    }

    private func trackpad(p: CGPoint, touching: Bool, t: Double) -> some View {
        let w: CGFloat = 270, h: CGFloat = 170
        return ZStack {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(LinearGradient(colors: [Color(white: 0.2), Color(white: 0.12)], startPoint: .top, endPoint: .bottom))
            RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(Color.white.opacity(0.14))
            // faint mapping grid while the key is held
            if t > 0.5 && t < 8.2 {
                Path { path in
                    for i in 1..<3 { path.move(to: CGPoint(x: w * CGFloat(i) / 3, y: 10)); path.addLine(to: CGPoint(x: w * CGFloat(i) / 3, y: h - 10)) }
                    path.move(to: CGPoint(x: 10, y: h / 2)); path.addLine(to: CGPoint(x: w - 10, y: h / 2))
                }
                .stroke(Color.white.opacity(0.08), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
            }
            Circle()
                .fill(RadialGradient(colors: [.white.opacity(0.9), .white.opacity(0.2)], center: .center, startRadius: 2, endRadius: 22))
                .frame(width: 34, height: 34)
                .scaleEffect(touching ? 1 : 0.6)
                .opacity(touching ? 0.9 : 0)
                .position(x: p.x * w, y: p.y * h)
                .animation(.easeOut(duration: 0.15), value: touching)
        }
        .frame(width: w, height: h)
        .shadow(color: .black.opacity(0.5), radius: 18, y: 10)
    }
}

// MARK: Step 3: pick tools

struct PickStep: View {
    @ObservedObject var model: OnboardingModel

    var body: some View {
        VStack(spacing: 22) {
            StepTitle(eyebrow: "Make it yours", title: "Pick your tools",
                      subtitle: "We've switched on the ones most people love. Change anything now or later in Tactile's sidebar.")
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                ForEach(ToolPick.all) { t in
                    let on = model.picks.contains(t.id)
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            if on { model.picks.remove(t.id) } else { model.picks.insert(t.id) }
                        }
                    } label: {
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: t.symbol).font(.system(size: 15, weight: .semibold))
                                .frame(width: 32, height: 32)
                                .background(RoundedRectangle(cornerRadius: 9, style: .continuous).fill(t.tint.gradient))
                            VStack(alignment: .leading, spacing: 3) {
                                HStack(spacing: 5) {
                                    Text(t.title).font(.system(size: 13, weight: .semibold))
                                    if t.recommended { Text("★").font(.system(size: 9)).foregroundStyle(.yellow) }
                                }
                                Text(t.detail).font(.system(size: 10.5)).foregroundStyle(.white.opacity(0.6)).lineLimit(2).fixedSize(horizontal: false, vertical: true)
                            }
                            Spacer(minLength: 0)
                            Image(systemName: on ? "checkmark.circle.fill" : "circle")
                                .font(.system(size: 17))
                                .foregroundStyle(on ? Color.accentColor : .white.opacity(0.35))
                        }
                        .padding(11)
                        .frame(maxWidth: .infinity, minHeight: 68, alignment: .topLeading)
                        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(.ultraThinMaterial).opacity(on ? 1 : 0.55))
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(on ? Color.accentColor.opacity(0.7) : Color.white.opacity(0.1), lineWidth: on ? 1.5 : 1))
                        .foregroundStyle(.white)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 36)
        }
        .padding(.top, 34)
    }
}

// MARK: Step 4: permission

struct PermissionStep: View {
    @ObservedObject var model: OnboardingModel

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 0)
            ZStack {
                Circle().fill(model.trusted ? Color.green.opacity(0.25) : Color.blue.opacity(0.22)).frame(width: 130, height: 130).blur(radius: 10)
                Image(systemName: model.trusted ? "checkmark.seal.fill" : "hand.raised.circle.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(model.trusted ? Color.green : Color.white)
                    .contentTransition(.symbolEffect(.replace))
            }
            StepTitle(eyebrow: "One permission", title: model.trusted ? "You're all set" : "Let Tactile feel the trackpad",
                      subtitle: model.trusted
                        ? "Accessibility is on. The control pad, window snapping and mouse tools can do their thing."
                        : "macOS asks you to allow Accessibility so Tactile can read gestures, move windows and press keys for you. Nothing leaves your Mac.")
            if !model.trusted {
                Button("Open Accessibility settings") {
                    let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
                    _ = AXIsProcessTrustedWithOptions(opts)
                    NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")!)
                }
                .buttonStyle(GlassButton(prominent: true))
                Text("Switch Tactile on in the list. This page updates by itself.").font(.caption).foregroundStyle(.white.opacity(0.5))
            }
            Spacer(minLength: 0)
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: model.trusted)
    }
}

// MARK: Step 5: done

struct DoneStep: View {
    private let tips: [(String, String, String)] = [
        ("⌥", "Hold Right ⌥, touch the trackpad", "The control pad"),
        ("⇧⌘V", "Paste from history", "Text, images, files"),
        ("⌃⌥←", "Snap a window left", "Or drag it to the top"),
        ("⌃⌥Z", "Pick a layout", "Windows 11-style zones"),
    ]

    var body: some View {
        VStack(spacing: 30) {
            Spacer(minLength: 0)
            AppMark(size: 76)
            StepTitle(eyebrow: "Ready", title: "A few moves to try first",
                      subtitle: "Everything lives in the Tactile window and the hand icon in the menu bar.")
            HStack(spacing: 14) {
                ForEach(tips, id: \.0) { k, title, sub in
                    VStack(spacing: 10) {
                        Text(k).font(.system(size: 20, weight: .semibold, design: .rounded))
                            .frame(minWidth: 54, minHeight: 44).padding(.horizontal, 8)
                            .background(RoundedRectangle(cornerRadius: 9).fill(Color(white: 0.14)))
                            .overlay(RoundedRectangle(cornerRadius: 9).strokeBorder(Color.white.opacity(0.15)))
                            .shadow(color: .black.opacity(0.4), radius: 2, y: 2)
                        Text(title).font(.system(size: 12, weight: .semibold)).multilineTextAlignment(.center)
                        Text(sub).font(.system(size: 10.5)).foregroundStyle(.white.opacity(0.55))
                    }
                    .padding(14)
                    .frame(width: 170, height: 150)
                    .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.ultraThinMaterial))
                    .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(Color.white.opacity(0.1)))
                }
            }
            .foregroundStyle(.white)
            Spacer(minLength: 0)
        }
    }
}
