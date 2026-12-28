import AppKit
import QuartzCore
import SwiftUI

/// Borderless, click-through overlay panel used by several features.
func makeOverlayPanel(frame: NSRect, level: NSWindow.Level = .statusBar) -> NSPanel {
    let p = NSPanel(contentRect: frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
    p.isOpaque = false
    p.backgroundColor = .clear
    p.hasShadow = false
    p.level = level
    p.ignoresMouseEvents = true
    p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
    p.hidesOnDeactivate = false
    p.isReleasedWhenClosed = false
    return p
}

var builtInScreen: NSScreen? {
    NSScreen.screens.first {
        guard let n = $0.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber else { return false }
        return CGDisplayIsBuiltin(n.uint32Value) != 0
    }
}

final class HingeModel: ObservableObject {
    @Published var angle: Double = 0
    @Published var fade: Double = 0      // 0 = fully visible, 1 = black
}

final class HingeController {
    static let shared = HingeController()

    let model = HingeModel()
    private var anglePanel: NSPanel?
    private var fadePanel: NSPanel?
    private var hideWork: DispatchWorkItem?
    private var shownFrom: Double?
    private var fadeDisabledUntilOpen = false
    private var lastChange = CACurrentMediaTime()
    private var pausedMedia = false
    private var failsafeTimer: Timer?

    private var config: HingeConfig { ConfigStore.shared.config.hinge }

    private var lastUpdate = CACurrentMediaTime()
    private var recent: [(t: Double, a: Double)] = []
    private var lastQuickAction = 0.0
    private var activeMinutes = 0
    private var badAngleMinutes = 0
    private var wellnessTimer: Timer?

    func start() {
        let sensor = LidAngleSensor.shared
        sensor.observe("hinge") { [weak self] a in self?.update(angle: a) }
        sensor.start()
        if let a = sensor.angle { model.angle = a }
        failsafeTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in self?.failsafe() }
        wellnessTimer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in self?.wellness() }
    }

    // MARK: Creak, quick close-and-open, reminders

    private func creak(from previous: Double, to angle: Double) {
        let now = CACurrentMediaTime()
        let dt = max(now - lastUpdate, 1.0 / 60)
        lastUpdate = now
        guard config.creak else { return }
        SoundEngine.shared.creak(speed: abs(angle - previous) / dt, angle: angle, volume: config.creakVolume)
    }

    /// Close the lid most of the way and open it again within about a second and a half.
    private func detectQuickCloseOpen(_ angle: Double) {
        let now = CACurrentMediaTime()
        recent.append((now, angle))
        recent.removeAll { now - $0.t > 2.5 }
        let action = config.closeOpenAction
        guard action.kind != .none, angle > 60, now - lastQuickAction > 3 else { return }
        guard let low = recent.lastIndex(where: { $0.a < 35 }), now - recent[low].t < 1.6,
              recent[..<low].contains(where: { $0.a > 60 }) else { return }
        lastQuickAction = now
        recent.removeAll()
        Haptics.strong()
        ActivityBus.shared.post(.toast(symbol: "laptopcomputer", text: "Lid flick → \(action.displayName)"))
        ActionRunner.run(action)
    }

    private func wellness() {
        let c = config
        let idle = CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: CGEventType(rawValue: ~0)!)
        let angle = model.angle
        guard angle > 20, idle < 120 else {
            if idle > 300 || angle <= 20 { activeMinutes = 0; badAngleMinutes = 0 }
            return
        }
        activeMinutes += 1
        if c.breakReminder, Double(activeMinutes) >= c.breakMinutes {
            activeMinutes = 0
            ActivityBus.shared.post(.toast(symbol: "figure.walk", text: "\(Int(c.breakMinutes)) min straight — take a break"))
            SoundEngine.shared.say("Time for a short break.", pitch: 1, rate: 0.5, volume: 0.6)
            KeyboardFX.shared.flash(duration: 0.4)
        }
        if angle < 90 || angle > 140 { badAngleMinutes += 1 } else { badAngleMinutes = 0 }
        if c.angleReminder, badAngleMinutes >= 15 {
            badAngleMinutes = 0
            let hint = angle < 90 ? "Screen is tilted forward (\(Int(angle))°) — tilt it back to about 110°" : "Screen is leaning far back (\(Int(angle))°) — bring it up to about 110°"
            ActivityBus.shared.post(.toast(symbol: "laptopcomputer", text: hint))
        }
    }

    var currentAngle: Double? { LidAngleSensor.shared.angle }

    // MARK: Updates

    private func update(angle: Double) {
        let previous = model.angle
        model.angle = angle
        lastChange = CACurrentMediaTime()
        let c = config
        creak(from: previous, to: angle)
        detectQuickCloseOpen(angle)

        if c.angleOverlay {
            if shownFrom == nil, abs(angle - previous) >= 1 { shownFrom = previous }
            if let from = shownFrom, abs(angle - from) >= 2 { showAngle() }
        }

        // Re-arm the fade once the lid is properly open again.
        if angle >= c.fadeStart { fadeDisabledUntilOpen = false }
        applyFade(angle: angle)
        handleMedia(angle: angle)
    }

    private func applyFade(angle: Double) {
        let c = config
        guard c.fade, !fadeDisabledUntilOpen, c.fadeStart > c.fadeEnd else { setFade(0); return }
        let p = min(max((c.fadeStart - angle) / (c.fadeStart - c.fadeEnd), 0), 1)
        setFade(p * p * (3 - 2 * p)) // smoothstep
    }

    private func setFade(_ p: Double) {
        if p <= 0.001 {
            if model.fade != 0 {
                withAnimation(.easeOut(duration: 0.25)) { model.fade = 0 }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
                    if self?.model.fade == 0 { self?.fadePanel?.orderOut(nil) }
                }
            }
            return
        }
        ensureFadePanel()
        withAnimation(.linear(duration: 0.08)) { model.fade = p }
    }

    private func failsafe() {
        // If the screen is dimmed but the person is clearly using the Mac, step out of the way.
        guard model.fade > 0.2 else { return }
        let now = CACurrentMediaTime()
        if now - InputActivity.lastKeyTime < 0.6 || now - InputActivity.lastClickTime < 0.6, now - lastChange > 2 {
            fadeDisabledUntilOpen = true
            setFade(0)
        }
    }

    private func handleMedia(angle: Double) {
        guard config.pauseMediaOnClose else { return }
        // Closing the lid to carry on on an external display shouldn't pause anything.
        if angle < config.fadeEnd + 4, !pausedMedia, NowPlaying.shared.isPlaying, !AwakeController.shared.continuingOnExternal {
            pausedMedia = true
            MediaKey.play.post()
        } else if angle > config.fadeStart, pausedMedia {
            pausedMedia = false
            MediaKey.play.post()
        }
    }

    // MARK: Panels

    private func ensureFadePanel() {
        guard let screen = builtInScreen ?? NSScreen.main else { return }
        if fadePanel == nil {
            let p = makeOverlayPanel(frame: screen.frame, level: NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.screenSaverWindow))))
            p.contentView = NSHostingView(rootView: FadeView(model: model))
            fadePanel = p
        }
        fadePanel?.setFrame(screen.frame, display: false)
        if fadePanel?.isVisible == false { fadePanel?.orderFrontRegardless() }
    }

    private func showAngle() {
        guard let screen = builtInScreen ?? NSScreen.main else { return }
        if anglePanel == nil {
            let p = makeOverlayPanel(frame: NSRect(x: 0, y: 0, width: 300, height: 230), level: NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.overlayWindow))))
            p.appearance = NSAppearance(named: .darkAqua)
            p.contentView = NSHostingView(rootView: AngleCard(model: model))
            anglePanel = p
        }
        guard let panel = anglePanel else { return }
        let vf = screen.visibleFrame
        let target = NSRect(x: vf.midX - 150, y: vf.minY + 40, width: 300, height: 230)
        if !panel.isUp, Alive.shared.on { panel.setFrame(target, display: true); if !panel.isVisible { panel.alphaValue = 1 }; panel.orderFrontRegardless(); Alive.shared.open(panel) }
        else if !panel.isVisible {
            panel.setFrame(target.offsetBy(dx: 0, dy: -16), display: true)
            panel.alphaValue = 0
            panel.orderFrontRegardless()
            NSAnimationContext.runAnimationGroup { ctx in
                ctx.duration = 0.22
                ctx.timingFunction = CAMediaTimingFunction(name: .easeOut)
                panel.animator().alphaValue = 1
                panel.animator().setFrame(target, display: true)
            }
        }
        hideWork?.cancel()
        let w = DispatchWorkItem { [weak self] in
            guard let self, let panel = self.anglePanel else { return }
            self.shownFrom = nil
            if Alive.shared.on { panel.leave(); return }
            NSAnimationContext.runAnimationGroup({ ctx in
                ctx.duration = 0.3
                panel.animator().alphaValue = 0
                panel.animator().setFrame(panel.frame.offsetBy(dx: 0, dy: -12), display: true)
            }, completionHandler: { if panel.alphaValue == 0 { panel.orderOut(nil) } })
        }
        hideWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4, execute: w)
    }
}

// MARK: - Views

/// Closing iris + fade, applied to the built-in display as the lid closes.
private struct FadeView: View {
    @ObservedObject var model: HingeModel

    var body: some View {
        GeometryReader { geo in
            let p = model.fade
            let r = max(geo.size.width, geo.size.height) * 0.75
            ZStack {
                Color.black.opacity(pow(p, 1.6))
                RadialGradient(colors: [.clear, .black],
                               center: .center,
                               startRadius: r * (1 - p) * 0.7,
                               endRadius: r * (1.15 - p * 0.6))
                    .opacity(min(1, p * 1.8))
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

struct AngleCard: View {
    @ObservedObject var model: HingeModel

    private var posture: String {
        switch model.angle {
        case ..<8: return "Closed"
        case ..<45: return "Nearly closed"
        case ..<95: return "Upright"
        case ..<125: return "Comfortable"
        default: return "Wide open"
        }
    }

    var body: some View {
        VStack(spacing: 10) {
            HingeDiagram(angle: model.angle)
                .frame(height: 120)
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("\(Int(model.angle.rounded()))°")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText(value: model.angle))
                    .animation(.snappy(duration: 0.15), value: Int(model.angle))
                Text(posture)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }
        }
        .padding(20)
        .frame(width: 280, height: 210)
        .panelGlass(30)
        .environment(\.colorScheme, .dark)
        .padding(10)
    }
}

/// Side view of the MacBook: the base is flat, the lid rotates about the hinge.
struct HingeDiagram: View {
    let angle: Double

    var body: some View {
        Canvas { ctx, size in
            let hinge = CGPoint(x: size.width * 0.38, y: size.height * 0.86)
            let base = size.width * 0.5
            let lid = size.height * 0.78
            // Base
            var b = Path()
            b.move(to: hinge)
            b.addLine(to: CGPoint(x: hinge.x + base, y: hinge.y))
            ctx.stroke(b, with: .color(.white.opacity(0.85)), style: StrokeStyle(lineWidth: 7, lineCap: .round))
            // Angle arc
            let a = Angle.degrees(-min(max(angle, 0), 180))
            var arc = Path()
            arc.addArc(center: hinge, radius: 34, startAngle: .degrees(0), endAngle: a, clockwise: true)
            ctx.stroke(arc, with: .color(Dawn.tangerine), style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [2, 5]))
            // Lid (rotates from lying on the base, counter-clockwise)
            let rad = min(max(angle, 0), 180) * .pi / 180
            let tip = CGPoint(x: hinge.x + cos(rad) * lid, y: hinge.y - sin(rad) * lid)
            var l = Path()
            l.move(to: hinge)
            l.addLine(to: tip)
            ctx.stroke(l, with: .linearGradient(Gradient(colors: [.white, Dawn.tangerine]), startPoint: hinge, endPoint: tip),
                       style: StrokeStyle(lineWidth: 7, lineCap: .round))
            // Screen glow on the lid's inner face
            ctx.fill(Path(ellipseIn: CGRect(x: hinge.x - 6, y: hinge.y - 6, width: 12, height: 12)), with: .color(.white))
        }
        .animation(.interactiveSpring(response: 0.25, dampingFraction: 0.85), value: angle)
    }
}
