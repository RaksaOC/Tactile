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
            w.appearance = NSAppearance(named: .aqua)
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
        ToolPick(id: "pad", title: "Control Pad", detail: "Hold Right ⌥: the trackpad becomes buttons", symbol: "hand.tap.fill", tint: Dawn.tangerine, recommended: true,
                 get: { $0.enabled }, set: { $0.enabled = $1 }),
        ToolPick(id: "windows", title: "Window Snapping", detail: "Drag to the top for layouts, ⌃⌥ + arrows", symbol: "rectangle.split.2x2.fill", tint: Dawn.sky, recommended: true,
                 get: { $0.windows.snapLayouts && $0.windows.shortcuts }, set: { $0.windows.snapLayouts = $1; $0.windows.edgeSnap = $1; $0.windows.shortcuts = $1 }),
        ToolPick(id: "clip", title: "Clipboard History", detail: "Text, images and files. ⇧⌘V to paste any of them", symbol: "doc.on.clipboard.fill", tint: Dawn.tangerine, recommended: true,
                 get: { $0.clipboard.enabled }, set: { $0.clipboard.enabled = $1 }),
        ToolPick(id: "notch", title: "Living Notch", detail: "Music, charging, AirPods and quick tools in the notch", symbol: "rectangle.topthird.inset.filled", tint: Dawn.ink, recommended: true,
                 get: { $0.notch.enabled }, set: { $0.notch.enabled = $1 }),
        ToolPick(id: "hinge", title: "Hinge Fade", detail: "The screen fades as you close the lid, like a phone flip", symbol: "laptopcomputer", tint: Dawn.sky, recommended: true,
                 get: { $0.hinge.fade }, set: { $0.hinge.fade = $1 }),
        ToolPick(id: "haptics", title: "Gesture Haptics", detail: "A tap under your fingers for Mission Control and Spaces", symbol: "waveform.path", tint: Dawn.amber, recommended: true,
                 get: { $0.gestures.enabled }, set: { $0.gestures.enabled = $1 }),
        ToolPick(id: "mouse", title: "Mouse & Scroll", detail: "Per-device scrolling, smooth wheel", symbol: "computermouse.fill", tint: Dawn.steel, recommended: true,
                 get: { $0.mouse.enabled }, set: { $0.mouse.enabled = $1 }),
        ToolPick(id: "stats", title: "Menu Bar Stats", detail: "CPU and memory at a glance, top processes on click", symbol: "chart.bar.fill", tint: Dawn.ink, recommended: true,
                 get: { !$0.menuBar.stats.isEmpty }, set: { $0.menuBar.stats = $1 ? [.cpu, .memory] : [] }),
        ToolPick(id: "slap", title: "Slap", detail: "Slap the Mac to play a sound or pause music", symbol: "hand.raised.fill", tint: Dawn.tangerine, recommended: false,
                 get: { $0.slap.enabled }, set: { $0.slap.enabled = $1 }),
        ToolPick(id: "lid", title: "Closed-Lid Mode", detail: "Lid shut on an external display, no charger", symbol: "cup.and.saucer.fill", tint: Dawn.amber, recommended: false,
                 get: { $0.awake.closedLid }, set: { $0.awake.closedLid = $1 }),
        ToolPick(id: "knock", title: "Knock Codes", detail: "Knock a rhythm on the palm rest to run an action", symbol: "hand.point.up.left.fill", tint: Dawn.steel, recommended: false,
                 get: { $0.knock.enabled }, set: { $0.knock.enabled = $1 }),
        ToolPick(id: "hider", title: "Tidy Menu Bar", detail: "Tuck menu bar icons away behind an arrow", symbol: "menubar.arrow.up.rectangle", tint: Dawn.ink, recommended: false,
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

struct GlassButton: ButtonStyle {
    var prominent: Bool
    var type: Color = Dawn.ink
    func makeBody(configuration: Configuration) -> some View {
        Group {
            if prominent {
                configuration.label.padding(.horizontal, 24).padding(.vertical, 13)
                    .background(Capsule().fill(type)).foregroundStyle(type == Dawn.ink ? Color.white : Dawn.ink)
            } else {
                configuration.label.padding(.horizontal, 20).padding(.vertical, 13)
                    .modifier(Glass(shape: Capsule())).foregroundStyle(type)
            }
        }
        .font(.system(size: 15, weight: .bold).width(.expanded))
        .contentShape(Capsule())
        .scaleEffect(configuration.isPressed ? 0.94 : 1)
        .animation(.spring(response: 0.25, dampingFraction: 0.55), value: configuration.isPressed)
    }
}

/// Slowly drifting colour. (Gradients, not blur: cheap, and screenshots can capture it.)
struct OnboardingBackground: View {
    var step = 0
    @Environment(\.accessibilityReduceMotion) private var calm
    var body: some View {
        let f = Floor.at(step)
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: calm)) { ctx in
            let t = ctx.date.timeIntervalSinceReferenceDate
            ZStack {
                f.base
                blob(f.a, x: 0.12 + 0.08 * sin(t * 0.31), y: 0.85 + 0.1 * cos(t * 0.27), r: 520)
                blob(f.b, x: 0.66 + 0.09 * cos(t * 0.29), y: 0.42 + 0.1 * sin(t * 0.33), r: 400)
                blob(f.c, x: 0.94 + 0.06 * sin(t * 0.23), y: 0.08 + 0.08 * cos(t * 0.39), r: 470)
            }
        }
        .ignoresSafeArea()
    }

    private func blob(_ c: Color, x: Double, y: Double, r: CGFloat) -> some View {
        GeometryReader { g in
            Circle().fill(RadialGradient(colors: [c, c.opacity(0.75), c.opacity(0.25), c.opacity(0)], center: .center, startRadius: 0, endRadius: r * 0.9))
                .frame(width: r * 1.8, height: r * 1.8)
                .position(x: g.size.width * x, y: g.size.height * y)
        }
    }
}

/// One word, as wide as the window. The letters fall in one by one.
private struct GiantWord: View {
    let text: String
    var size: CGFloat
    @State private var shown = Glass<Capsule>.drawn
    var body: some View {
        HStack(spacing: -size * 0.03) {
            ForEach(Array(text.enumerated()), id: \.offset) { i, ch in
                Text(String(ch))
                    .offset(y: shown ? 0 : size * 1.3)
                    .rotationEffect(.degrees(shown ? 0 : (i % 2 == 0 ? -24 : 24)))
                    .animation(.spring(response: 0.5, dampingFraction: 0.62).delay(Double(i) * 0.045), value: shown)
            }
        }
        .font(.system(size: size, weight: .black).width(.expanded))
        .lineLimit(1).fixedSize()
        .frame(height: size * 0.84)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(text)
        .accessibilityAddTraits(.isHeader)
        .onAppear { shown = true }
    }
}

private struct Line: View {
    let text: String
    init(_ t: String) { text = t }
    var body: some View { Text(text).font(.system(size: 19, weight: .bold).width(.expanded)).multilineTextAlignment(.center) }
}

// MARK: - Views

struct OnboardingView: View {
    @ObservedObject var model: OnboardingModel
    let finish: () -> Void
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            OnboardingBackground(step: model.step).id("floor\(model.step)").transition(.opacity)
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
            .padding(.bottom, 84)
            .transition(.asymmetric(insertion: .scale(scale: 0.92).combined(with: .opacity), removal: .scale(scale: 1.15).combined(with: .opacity)))
            .id(model.step)
            VStack { Spacer(); footer }
        }
        .foregroundStyle(Floor.at(model.step).type)
        .frame(width: 860, height: 600)
        .onReceive(timer) { _ in model.trusted = AXIsProcessTrusted() }
    }

    private var footer: some View {
        let type = Floor.at(model.step).type
        return HStack(spacing: 10) {
            HStack(spacing: 6) {
                ForEach(0..<model.steps, id: \.self) { i in
                    Capsule().fill(type.opacity(i == model.step ? 1 : 0.25)).frame(width: i == model.step ? 34 : 9, height: 9)
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.65), value: model.step)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Step \(model.step + 1) of \(model.steps)")
            Spacer()
            if model.step > 0 && model.step < model.steps - 1 {
                Button("Back") { go(-1) }.buttonStyle(GlassButton(prominent: false, type: type))
            }
            Button(nextTitle) {
                if model.step == 2 { model.apply() }
                if model.step == model.steps - 1 { finish() } else { go(1) }
            }
            .buttonStyle(GlassButton(prominent: true, type: type))
            .keyboardShortcut(.defaultAction)
        }
        .padding(.horizontal, 32)
        .padding(.bottom, 28)
    }

    private var nextTitle: String {
        switch model.step {
        case 0: return "Feel it"
        case 2: return model.picks.isEmpty ? "None for now" : "Turn on \(model.picks.count)"
        case 3: return model.trusted ? "Next" : "Later"
        case model.steps - 1: return "Start"
        default: return "Next"
        }
    }

    private func go(_ d: Int) {
        withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) { model.step = min(max(model.step + d, 0), model.steps - 1) }
    }
}

// MARK: Step 1: welcome

struct WelcomeStep: View {
    @State private var shown = Glass<Capsule>.drawn
    @Environment(\.accessibilityReduceMotion) private var calm
    private let icons = ["hand.tap.fill", "rectangle.split.2x2.fill", "doc.on.clipboard.fill", "rectangle.topthird.inset.filled", "hand.raised.fill", "laptopcomputer",
                         "cup.and.saucer.fill", "computermouse.fill", "chart.bar.fill", "cable.connector", "bolt.fill", "waveform.path"]

    var body: some View {
        VStack(spacing: 20) {
            TimelineView(.animation(minimumInterval: 1.0 / 60, paused: calm || ControlPadDemo.fixedTime != nil)) { ctx in
                let turn = calm ? 0 : ctx.date.timeIntervalSinceReferenceDate * 0.16
                ZStack {
                    ForEach(Array(icons.enumerated()), id: \.offset) { i, icon in
                        let a = Double(i) / Double(icons.count) * 2 * .pi + turn, depth = (sin(a) + 1) / 2
                        Image(systemName: icon)
                            .font(.system(size: 23, weight: .bold))
                            .frame(width: 58, height: 58)
                            .modifier(Glass(shape: RoundedRectangle(cornerRadius: 18, style: .continuous), fill: 0.34))
                            .scaleEffect(shown ? 0.62 + 0.5 * depth : 0.1)
                            .offset(x: shown ? cos(a) * 330 : 0, y: shown ? sin(a) * 82 : 0)
                            .opacity(shown ? 1 : 0)
                            .animation(.spring(response: 0.8, dampingFraction: 0.66).delay(Double(i) * 0.03), value: shown)
                            .zIndex(depth > 0.5 ? 2 : 0)
                    }
                    AppMark(size: 176).scaleEffect(shown ? 1 : 0.5).animation(.spring(response: 0.6, dampingFraction: 0.5), value: shown).zIndex(1)
                }
            }
            .frame(height: 262)
            GiantWord(text: "TACTILE", size: 158)
            Line("The only Mac utility app you will ever need.")
        }
        .padding(.top, 18)
        .onAppear { shown = true }
    }
}

/// The mark on its own, without the icon's tile: a T, and the fingertip that presses a dent into it.
struct AppMark: View {
    var size: CGFloat
    var body: some View {
        Canvas { g, box in
            // drawn on a 512 square; the mark spans 74...478 by 76...426
            g.scaleBy(x: box.width / 404, y: box.width / 404)
            g.translateBy(x: -74, y: -76)
            let dot = CGPoint(x: 362, y: 172), tang = Color(red: 1, green: 0.353, blue: 0.122)
            let circle = { (r: CGFloat) in Path(ellipseIn: CGRect(x: dot.x - r, y: dot.y - r, width: r * 2, height: r * 2)) }
            g.drawLayer { t in
                let ink = GraphicsContext.Shading.color(Color(red: 0.043, green: 0.047, blue: 0.051))
                t.fill(Path(roundedRect: CGRect(x: 80, y: 116, width: 316, height: 116), cornerRadius: 36, style: .circular), with: ink)
                t.fill(Path(roundedRect: CGRect(x: 194, y: 180, width: 124, height: 240), cornerRadius: 36, style: .circular), with: ink)
                t.blendMode = .clear
                t.fill(circle(76), with: .color(.black))
            }
            g.fill(circle(52), with: .color(tang))
            var wave = Path()
            wave.addArc(center: dot, radius: 98, startAngle: .radians(-0.96), endAngle: .radians(0.96), clockwise: false)
            g.stroke(wave, with: .color(tang), style: StrokeStyle(lineWidth: 24, lineCap: .round))
        }
        .frame(width: size, height: size * 350 / 404)
        .accessibilityHidden(true)
    }
}

// MARK: Step 2: the control pad, animated

struct ControlPadStep: View {
    var body: some View {
        VStack(spacing: 20) {
            GiantWord(text: "TOUCH", size: 170)
            Line("Hold right ⌥. Tap, slide, draw.")
            ControlPadDemo().frame(height: 268)
        }
        .padding(.top, 30)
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
            return (CGPoint(x: 0.5 + 0.22 * cos(a), y: 0.5 + 0.3 * sin(a)), true, k > 0.92 ? "Circle: screenshot" : nil)
        case ..<8.0: return (CGPoint(x: 0.5, y: 0.2), false, "Circle: screenshot")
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
                        .font(.system(size: 13, weight: .semibold, design: .default))
                        .padding(.horizontal, 14).padding(.vertical, 6)
                        .background(Capsule().fill(Dawn.tangerine))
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
        let w: CGFloat = 370, h: CGFloat = 214
        let col = min(2, Int(p.x * 3)), row = min(1, Int(p.y * 2))
        let active = touching && !(t > 5.2 && t < 8.0)
        return ZStack {
            RoundedRectangle(cornerRadius: 22, style: .continuous).fill(Color.white.opacity(0.10))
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
                            .foregroundStyle(on ? Dawn.ink : .white)
                            .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(on ? Dawn.cream : Color.white.opacity(0.10)))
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
                .stroke(Dawn.amber, style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                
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
                .background(RoundedRectangle(cornerRadius: 7).fill(lit ? Dawn.tangerine : Color(white: 0.13)))
                .overlay(RoundedRectangle(cornerRadius: 7).strokeBorder(Color.white.opacity(0.12)))
                .shadow(color: lit ? Dawn.tangerine.opacity(0.8) : .black.opacity(0.4), radius: lit ? 10 : 2, y: lit ? 0 : 2)
                .offset(y: lit ? 2 : 0)
                .animation(.easeOut(duration: 0.12), value: lit)
            }
        }
    }

    private func trackpad(p: CGPoint, touching: Bool, t: Double) -> some View {
        let w: CGFloat = 300, h: CGFloat = 176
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
    @State private var hover: String?

    var body: some View {
        VStack(spacing: 20) {
            GiantWord(text: "PICK", size: 128)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10) {
                ForEach(ToolPick.all) { t in tile(t) }
            }
            .padding(.horizontal, 32)
            Text(ToolPick.all.first { $0.id == hover }?.detail ?? "Change it any time.")
                .font(.system(size: 14, weight: .semibold))
        }
        .padding(.top, 34)
    }

    private func tile(_ t: ToolPick) -> some View {
        let on = model.picks.contains(t.id)
        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
                if on { model.picks.remove(t.id) } else { model.picks.insert(t.id) }
            }
        } label: {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Image(systemName: t.symbol).font(.system(size: 21, weight: .bold)).foregroundStyle(on ? Dawn.amber : Dawn.ink)
                    Spacer()
                    Image(systemName: on ? "checkmark.circle.fill" : "circle").font(.system(size: 17, weight: .semibold)).foregroundStyle(on ? Color.white : Dawn.ink.opacity(0.4))
                }
                Spacer(minLength: 0)
                Text(t.title).font(.system(size: 14, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8)
            }
            .padding(13)
            .frame(maxWidth: .infinity).frame(height: 88)
            .foregroundStyle(on ? Color.white : Dawn.ink)
            .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(on ? Dawn.ink : .clear))
            .modifier(Glass(shape: RoundedRectangle(cornerRadius: 20, style: .continuous), fill: on ? 0 : 0.34))
            .scaleEffect(hover == t.id ? 1.03 : 1)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { h in withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) { if h { hover = t.id } else if hover == t.id { hover = nil } } }
        .accessibilityLabel(t.title).accessibilityHint(t.detail).accessibilityAddTraits(on ? .isSelected : [])
    }
}

// MARK: Step 4: permission

struct PermissionStep: View {
    @ObservedObject var model: OnboardingModel

    var body: some View {
        VStack(spacing: 24) {
            // The switch they are about to flip, as big as it feels
            ZStack(alignment: model.trusted ? .trailing : .leading) {
                Capsule().fill(model.trusted ? Dawn.tangerine : Dawn.ink.opacity(0.14))
                Circle().fill(.white).padding(11).shadow(color: Dawn.ink.opacity(0.25), radius: 12, y: 6)
                    .overlay(Image(systemName: model.trusted ? "checkmark" : "hand.point.up.left.fill").font(.system(size: 46, weight: .heavy)).foregroundStyle(Dawn.ink))
            }
            .frame(width: 270, height: 148)
            .accessibilityHidden(true)
            GiantWord(text: model.trusted ? "READY" : "ALLOW", size: 160).id(model.trusted)
            Line(model.trusted ? "Accessibility is on." : "Turn on Accessibility.")
            if !model.trusted {
                Text("It lets Tactile read gestures, move windows and press keys. Nothing leaves your Mac.").font(.system(size: 14, weight: .medium))
                Button("Open Settings") {
                    let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
                    _ = AXIsProcessTrustedWithOptions(opts)
                    NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")!)
                }
                .buttonStyle(GlassButton(prominent: true))
            }
        }
        .padding(.top, 24)
        .animation(.spring(response: 0.5, dampingFraction: 0.6), value: model.trusted)
    }
}

// MARK: Step 5: done

struct DoneStep: View {
    private let tips: [([String], String)] = [(["⌥"], "Touch"), (["⇧", "⌘", "V"], "Paste"), (["⌃", "⌥", "←"], "Snap"), (["⌃", "⌥", "Z"], "Layouts")]

    var body: some View {
        VStack(spacing: 34) {
            GiantWord(text: "GO", size: 250)
            HStack(spacing: 12) {
                ForEach(tips, id: \.1) { keys, name in
                    VStack(spacing: 14) {
                        HStack(spacing: 5) {
                            ForEach(keys, id: \.self) { k in
                                Text(k).font(.system(size: 21, weight: .bold)).foregroundStyle(.white)
                                    .frame(width: 44, height: 44)
                                    .background(RoundedRectangle(cornerRadius: 11, style: .continuous).fill(Dawn.ink))
                                    .overlay(alignment: .bottom) { Capsule().fill(.white.opacity(0.2)).frame(height: 2).padding(.horizontal, 9).padding(.bottom, 2) }
                            }
                        }
                        Text(name).font(.system(size: 17, weight: .bold).width(.expanded))
                    }
                    .frame(width: 190, height: 128)
                    .modifier(Glass(shape: RoundedRectangle(cornerRadius: 26, style: .continuous), fill: 0.32))
                }
            }
        }
        .padding(.top, 28)
    }
}
