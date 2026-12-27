import AppKit
import Combine
import SwiftUI
import UniformTypeIdentifiers

// MARK: - Model

enum NotchState { case closed, open }

enum NotchTab: String, CaseIterable, Identifiable {
    case home, shelf, mirror, tools
    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .home: return "house.fill"
        case .shelf: return "tray.full.fill"
        case .mirror: return "camera.fill"
        case .tools: return "square.grid.2x2.fill"
        }
    }
}

enum Activity: Equatable {
    case hud(EdgeFunction, Double, Bool)
    case charging(Int, Bool)
    case slap(Int, Double)
    case toast(String, String)
    case port(String, String, String, Bool)
    case device(String, String, [DeviceBattery], Bool)

    var isTall: Bool {
        switch self {
        case .slap, .toast, .port, .device: return true
        default: return false
        }
    }
}

final class NotchModel: ObservableObject {
    @Published var state: NotchState = .closed
    @Published var hovering = false
    @Published var tab: NotchTab = .home
    @Published var activity: Activity?
    @Published var notchSize = CGSize(width: 190, height: 32)
    @Published var hasRealNotch = true
    @Published var shake = 0
    @Published var dropTargeted = false
    /// Set while the trackpad control pad shows its own HUD.
    var suppressHUD = false
    private var expiry: DispatchWorkItem?

    func show(_ a: Activity, for seconds: Double) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.72)) { activity = a }
        expiry?.cancel()
        let w = DispatchWorkItem { [weak self] in
            withAnimation(.spring(response: 0.45, dampingFraction: 0.9)) { self?.activity = nil }
        }
        expiry = w
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: w)
    }

    var musicVisible: Bool {
        let np = NowPlaying.shared
        return ConfigStore.shared.config.notch.musicActivity && np.hasTrack && np.isPlaying
    }

    static let openSize = CGSize(width: 600, height: 214)

    /// Size of the black body (excluding the flared top corners).
    var visualSize: CGSize {
        let n = notchSize
        if state == .open { return CGSize(width: max(Self.openSize.width, n.width + 380), height: Self.openSize.height) }
        var s = n
        if let a = activity {
            switch a {
            case .hud: s = CGSize(width: n.width + 2 * 84, height: n.height)
            case .charging: s = CGSize(width: n.width + 2 * 74, height: n.height)
            case .slap, .toast, .port, .device: s = CGSize(width: max(n.width + 2 * 90, 340), height: n.height + 38)
            }
        } else if musicVisible {
            s = CGSize(width: n.width + 2 * (n.height + 14), height: n.height)
        } else if FocusTimer.shared.running || Metronome.shared.running || TheftAlarm.shared.state != .disarmed {
            s = CGSize(width: n.width + 2 * 64, height: n.height)
        }
        if hovering { s.width += 20; s.height += 5 }
        return s
    }
}

// MARK: - Controller

final class NotchController {
    static let shared = NotchController()

    let model = NotchModel()
    private(set) var panel: NSPanel?
    private var tracker: Timer?
    private var openWork: DispatchWorkItem?
    private var closeWork: DispatchWorkItem?
    private var dragCount = NSPasteboard(name: .drag).changeCount
    private var cancellables = Set<AnyCancellable>()
    private var lastExternal: Bool?
    private static let windowSize = CGSize(width: 820, height: 300)

    private var config: NotchConfig { ConfigStore.shared.config.notch }

    func start() {
        layout()
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in
            self?.layout()
        }
        tracker = Timer(timeInterval: 1.0 / 20, repeats: true) { [weak self] _ in self?.trackMouse() }
        RunLoop.main.add(tracker!, forMode: .common)

        ActivityBus.shared.handlers.append { [weak self] e in self?.handle(e) }
        HUDFeed.shared.onChange = { [weak self] kind, value, muted in
            guard let self, self.config.enabled, self.config.hud, !self.model.suppressHUD, self.model.state == .closed else { return }
            self.model.show(.hud(kind, value, muted), for: 1.6)
        }
        PortMonitor.shared.$battery.receive(on: RunLoop.main).sink { [weak self] b in
            guard let self else { return }
            defer { self.lastExternal = b.external }
            guard let last = self.lastExternal, last != b.external, self.config.batteryActivity else { return }
            self.model.show(.charging(b.percent, b.external), for: b.external ? 3 : 2)
        }.store(in: &cancellables)
        ConfigStore.shared.$config.map(\.notch.enabled).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            if on { self?.layout() } else { self?.panel?.orderOut(nil) }
        }.store(in: &cancellables)
    }

    private func targetScreen() -> (NSScreen, Bool)? {
        if let s = NSScreen.screens.first(where: { $0.safeAreaInsets.top > 0 }) { return (s, true) }
        guard config.virtualNotchOnOtherScreens, let s = NSScreen.main else { return nil }
        return (s, false)
    }

    func layout() {
        guard config.enabled, let (screen, real) = targetScreen() else { panel?.orderOut(nil); return }
        var size = CGSize(width: 190, height: max(screen.frame.maxY - screen.visibleFrame.maxY, 24))
        if real, let l = screen.auxiliaryTopLeftArea?.width, let r = screen.auxiliaryTopRightArea?.width {
            size = CGSize(width: screen.frame.width - l - r, height: screen.safeAreaInsets.top)
        }
        model.notchSize = size
        model.hasRealNotch = real
        if panel == nil {
            let p = NotchPanel(contentRect: NSRect(origin: .zero, size: Self.windowSize),
                               styleMask: [.borderless, .nonactivatingPanel, .utilityWindow, .hudWindow], backing: .buffered, defer: false)
            p.isFloatingPanel = true
            p.isOpaque = false
            p.backgroundColor = .clear
            p.hasShadow = false
            p.level = NSWindow.Level(rawValue: NSWindow.Level.mainMenu.rawValue + 3)
            p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
            p.isMovable = false
            p.hidesOnDeactivate = false
            p.isReleasedWhenClosed = false
            p.ignoresMouseEvents = true
            let host = NSHostingView(rootView: NotchRootView(model: model, controller: self))
            host.wantsLayer = true
            host.layer?.backgroundColor = .clear
            p.contentView = host
            panel = p
        }
        let f = screen.frame
        panel?.setFrame(NSRect(x: f.midX - Self.windowSize.width / 2, y: f.maxY - Self.windowSize.height,
                               width: Self.windowSize.width, height: Self.windowSize.height), display: true)
        panel?.orderFrontRegardless()
    }

    // MARK: Mouse

    private func hitRect() -> NSRect? {
        guard let p = panel, p.isVisible else { return nil }
        let s = model.visualSize
        let pad: CGFloat = model.state == .open ? 6 : 10
        return NSRect(x: p.frame.midX - s.width / 2 - pad, y: p.frame.maxY - s.height - pad, width: s.width + 2 * pad, height: s.height + pad + 2)
    }

    private func trackMouse() {
        guard let rect = hitRect() else { return }
        let mouse = NSEvent.mouseLocation
        let inside = rect.contains(mouse)
        if panel?.ignoresMouseEvents == inside { panel?.ignoresMouseEvents = !inside }

        // File drag heading for the notch: open the shelf.
        let pb = NSPasteboard(name: .drag)
        let dragging = NSEvent.pressedMouseButtons & 1 != 0 && pb.changeCount != dragCount
        if !dragging, NSEvent.pressedMouseButtons & 1 == 0 { dragCount = pb.changeCount }
        if dragging, inside, config.shelf, model.state == .closed {
            model.tab = .shelf
            open()
        }

        if inside != model.hovering { setHover(inside) }
    }

    private func setHover(_ inside: Bool) {
        model.hovering = inside
        if inside {
            closeWork?.cancel()
            guard model.state == .closed else { return }
            if config.haptics { Haptics.tick() }
            if config.openOnHover {
                openWork?.cancel()
                let w = DispatchWorkItem { [weak self] in self?.open() }
                openWork = w
                DispatchQueue.main.asyncAfter(deadline: .now() + max(config.hoverDelay, 0), execute: w)
            }
        } else {
            openWork?.cancel()
            guard model.state == .open else { return }
            let w = DispatchWorkItem { [weak self] in self?.close() }
            closeWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: w)
        }
    }

    func open() {
        guard model.state != .open else { return }
        model.state = .open
        if config.haptics { Haptics.click() }
        if config.calendar { CalendarService.shared.refresh() }
    }

    func close() {
        guard model.state != .closed else { return }
        model.state = .closed
        if model.tab == .mirror { model.tab = .home }
    }

    func toggle() {
        if model.state == .open { close() } else {
            open()
            closeWork?.cancel()
            let w = DispatchWorkItem { [weak self] in if self?.model.hovering == false { self?.close() } }
            closeWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + 4, execute: w)
        }
    }

    // MARK: Events

    private func handle(_ e: LiveEvent) {
        guard config.enabled else { return }
        switch e {
        case let .slap(count, intensity):
            guard config.slapActivity else { return }
            model.show(.slap(count, intensity), for: 1.4)
            withAnimation(.linear(duration: 0.45)) { model.shake += 1 }
        case let .toast(symbol, text):
            model.show(.toast(symbol, text), for: 1.8)
        case let .port(symbol, title, detail, connected):
            guard config.portActivity else { return }
            model.show(.port(symbol, title, detail, connected), for: 3.2)
        case let .device(symbol, name, batteries, connected):
            model.show(.device(symbol, name, batteries, connected), for: connected ? 3.5 : 2.2)
        }
    }
}

private final class NotchPanel: NSPanel {
    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }
}

// MARK: - Shape

/// Notch silhouette: flat top whose corners flare outward into the menu bar, rounded bottom corners.
struct NotchShape: Shape {
    var topRadius: CGFloat
    var bottomRadius: CGFloat

    var animatableData: AnimatablePair<CGFloat, CGFloat> {
        get { .init(topRadius, bottomRadius) }
        set { topRadius = newValue.first; bottomRadius = newValue.second }
    }

    func path(in r: CGRect) -> Path {
        let t = topRadius, b = min(bottomRadius, (r.height - t) / 1.0, (r.width - 2 * t) / 2)
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addQuadCurve(to: CGPoint(x: r.minX + t, y: r.minY + t), control: CGPoint(x: r.minX + t, y: r.minY))
        p.addLine(to: CGPoint(x: r.minX + t, y: r.maxY - b))
        p.addQuadCurve(to: CGPoint(x: r.minX + t + b, y: r.maxY), control: CGPoint(x: r.minX + t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t - b, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.maxX - t, y: r.maxY - b), control: CGPoint(x: r.maxX - t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t, y: r.minY + t))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.minY), control: CGPoint(x: r.maxX - t, y: r.minY))
        p.closeSubpath()
        return p
    }
}

struct ShakeEffect: GeometryEffect {
    var animatableData: CGFloat
    func effectValue(size: CGSize) -> ProjectionTransform {
        let x = sin(animatableData * .pi * 6) * 7 * (1 - (animatableData - floor(animatableData)))
        return ProjectionTransform(CGAffineTransform(translationX: x, y: 0))
    }
}

// MARK: - Root view

struct NotchRootView: View {
    @ObservedObject var model: NotchModel
    let controller: NotchController
    @ObservedObject private var player = NowPlaying.shared
    @ObservedObject private var timer = FocusTimer.shared
    @ObservedObject private var metronome = Metronome.shared
    @ObservedObject private var alarm = TheftAlarm.shared
    @ObservedObject private var disks = DiskMonitor.shared
    @Namespace private var ns

    var body: some View {
        let size = model.visualSize
        let open = model.state == .open
        let tr: CGFloat = open ? 16 : 7
        let br: CGFloat = open ? 30 : (model.activity?.isTall == true ? 18 : 11)
        VStack(spacing: 0) {
            ZStack(alignment: .top) {
                NotchShape(topRadius: tr, bottomRadius: br)
                    .fill(Color.black)
                    .overlay(
                        NotchShape(topRadius: tr, bottomRadius: br)
                            .stroke(model.dropTargeted ? Dawn.tangerine : Color.white.opacity(open ? 0.08 : 0), lineWidth: model.dropTargeted ? 2 : 1)
                    )
                    .shadow(color: .black.opacity(open ? 0.55 : 0), radius: 18, y: 8)
                content(open: open)
                    .padding(.horizontal, tr)
                    .frame(width: size.width + 2 * tr, height: size.height, alignment: .top)
                    .clipShape(NotchShape(topRadius: tr, bottomRadius: br))
            }
            .frame(width: size.width + 2 * tr, height: size.height)
            .overlay(alignment: .bottomTrailing) {
                if !open, ConfigStore.shared.config.disks.notchLED, disks.reading || disks.writing {
                    Circle().fill(disks.writing ? Color.orange : Color.green)
                        .frame(width: 5, height: 5)
                        .shadow(color: disks.writing ? .orange : .green, radius: 3)
                        .padding(.trailing, tr + br * 0.6)
                        .padding(.bottom, 4)
                        .transition(.opacity)
                }
            }
            .modifier(ShakeEffect(animatableData: CGFloat(model.shake)))
            .contentShape(NotchShape(topRadius: tr, bottomRadius: br))
            .onTapGesture { if !open { controller.open() } }
            .onDrop(of: [.fileURL], isTargeted: $model.dropTargeted) { providers in
                for p in providers {
                    _ = p.loadObject(ofClass: URL.self) { url, _ in
                        if let url { DispatchQueue.main.async { ShelfModel.shared.add([url]) } }
                    }
                }
                model.tab = .shelf
                return true
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .animation(open ? .spring(response: 0.42, dampingFraction: 0.76) : .spring(response: 0.38, dampingFraction: 0.92), value: model.state)
        .animation(.spring(response: 0.32, dampingFraction: 0.62), value: model.hovering)
        .animation(.spring(response: 0.4, dampingFraction: 0.74), value: model.activity)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: player.isPlaying)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: timer.running)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: metronome.running)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: alarm.state)
        .animation(.easeOut(duration: 0.12), value: disks.reading || disks.writing)
        .environment(\.colorScheme, .dark)
        .foregroundStyle(.white)
    }

    @ViewBuilder
    private func content(open: Bool) -> some View {
        if open {
            OpenNotchView(model: model, ns: ns)
                .transition(.asymmetric(insertion: .opacity.combined(with: .scale(scale: 0.92, anchor: .top)).animation(.smooth(duration: 0.35).delay(0.06)),
                                        removal: .opacity.animation(.easeOut(duration: 0.12))))
        } else if let a = model.activity {
            ActivityView(activity: a, notch: model.notchSize)
                .transition(.blurReplace)
                .id(activityID(a))
        } else if model.musicVisible {
            MusicWings(notch: model.notchSize, ns: ns)
                .transition(.blurReplace)
        } else if alarm.state != .disarmed {
            Wings(notch: model.notchSize, wing: 64) {
                Image(systemName: alarm.state == .triggered ? "light.beacon.max.fill" : "lock.shield.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(alarm.state == .triggered ? .red : .green)
                    .symbolEffect(.pulse, isActive: alarm.state == .triggered)
            } right: {
                Text(alarmLabel).font(.system(size: 11, weight: .semibold, design: .rounded)).monospacedDigit()
            }
            .transition(.blurReplace)
        } else if metronome.running {
            Wings(notch: model.notchSize, wing: 64) {
                Text("\(Int(metronome.bpm))").font(.system(size: 12, weight: .bold, design: .rounded)).monospacedDigit()
            } right: {
                HStack(spacing: 3) {
                    ForEach(0..<min(metronome.beats, 6), id: \.self) { i in
                        Circle().fill(i == metronome.beat ? (i == 0 ? Color.orange : Color.white) : Color.white.opacity(0.2))
                            .frame(width: 5, height: 5)
                    }
                }
            }
            .transition(.blurReplace)
        } else if timer.running {
            Wings(notch: model.notchSize, wing: 64) {
                Image(systemName: "timer").font(.system(size: 13, weight: .bold)).foregroundStyle(.orange)
            } right: {
                Text(FocusTimer.format(timer.remaining)).font(.system(size: 12, weight: .semibold, design: .rounded)).monospacedDigit()
                    .contentTransition(.numericText(countsDown: true))
            }
            .transition(.blurReplace)
        }
    }

    private var alarmLabel: String {
        switch alarm.state {
        case .arming(let n): return "in \(n)s"
        case .armed: return "Armed"
        case .triggered: return "ALARM"
        case .disarmed: return ""
        }
    }

    private func activityID(_ a: Activity) -> String {
        switch a {
        case .hud(let k, _, _): return "hud-\(k.rawValue)"
        case .charging: return "charging"
        case .slap: return "slap"
        case .toast(let s, let t): return "toast-\(s)-\(t)"
        case .port(_, let t, _, _): return "port-\(t)"
        case .device(_, let n, _, let c): return "device-\(n)-\(c)"
        }
    }
}

/// Lays content out to the left and right of the physical notch.
struct Wings<L: View, R: View>: View {
    let notch: CGSize
    let wing: CGFloat
    @ViewBuilder var left: L
    @ViewBuilder var right: R

    var body: some View {
        HStack(spacing: 0) {
            left.frame(width: wing, height: notch.height)
            Spacer(minLength: notch.width)
            right.frame(width: wing, height: notch.height)
        }
        .frame(height: notch.height)
    }
}

// MARK: - Closed-state activities

private struct MusicWings: View {
    let notch: CGSize
    let ns: Namespace.ID
    @ObservedObject private var player = NowPlaying.shared

    var body: some View {
        Wings(notch: notch, wing: notch.height + 14) {
            Artwork(image: player.artwork, size: notch.height - 10, radius: 6)
                .matchedGeometryEffect(id: "art", in: ns)
        } right: {
            Visualizer(playing: player.isPlaying, bars: 4, maxHeight: notch.height * 0.5)
        }
    }
}

private struct ActivityView: View {
    let activity: Activity
    let notch: CGSize
    @State private var pulse = false

    var body: some View {
        switch activity {
        case let .hud(kind, value, muted):
            Wings(notch: notch, wing: 84) {
                Image(systemName: hudSymbol(kind, value, muted))
                    .font(.system(size: 14, weight: .semibold))
                    .contentTransition(.symbolEffect(.replace))
            } right: {
                HStack(spacing: 6) {
                    GeometryReader { g in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color.white.opacity(0.18))
                            Capsule().fill(Color.white).frame(width: max(4, g.size.width * value))
                        }
                    }
                    .frame(height: 5)
                    Text("\(Int((value * 100).rounded()))").font(.system(size: 10, weight: .semibold, design: .rounded)).monospacedDigit()
                        .frame(width: 22, alignment: .trailing)
                }
                .padding(.trailing, 6)
                .animation(.spring(response: 0.25, dampingFraction: 0.8), value: value)
            }
        case let .charging(percent, plugged):
            Wings(notch: notch, wing: 74) {
                Image(systemName: plugged ? "bolt.fill" : "powerplug")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(plugged ? .green : .white)
                    .scaleEffect(pulse ? 1.15 : 0.9)
                    .onAppear { withAnimation(.easeInOut(duration: 0.6).repeatForever()) { pulse = true } }
            } right: {
                HStack(spacing: 4) {
                    Text("\(percent)%").font(.system(size: 12, weight: .semibold, design: .rounded)).monospacedDigit()
                    BatteryGlyph(level: Double(percent) / 100, charging: plugged)
                }
            }
        case let .slap(count, intensity):
            tall(icon: "hand.raised.fill", tint: .yellow, title: count > 1 ? "Slap ×\(count)" : "Slap!",
                 detail: nil, meter: intensity)
        case let .toast(symbol, text):
            tall(icon: symbol, tint: Dawn.tangerine, title: text, detail: nil, meter: nil)
        case let .port(symbol, title, detail, connected):
            tall(icon: symbol, tint: connected ? .green : .gray, title: title, detail: detail, meter: nil)
        case let .device(symbol, name, batteries, connected):
            VStack(spacing: 0) {
                Wings(notch: notch, wing: 60) {
                    Image(systemName: symbol).font(.system(size: 14, weight: .bold)).foregroundStyle(connected ? Dawn.sky : Color.gray)
                        .symbolEffect(.bounce, value: name)
                } right: {
                    Image(systemName: connected ? "checkmark.circle.fill" : "xmark.circle.fill").foregroundStyle(connected ? Dawn.sky : Color.gray).font(.system(size: 12))
                }
                HStack(spacing: 10) {
                    Text(connected ? name : "\(name) disconnected").font(.system(size: 13, weight: .semibold, design: .rounded)).lineLimit(1)
                    ForEach(batteries, id: \.self) { b in
                        HStack(spacing: 3) {
                            Text(b.label == "Battery" ? "" : String(b.label.prefix(1))).foregroundStyle(.white.opacity(0.55))
                            BatteryGlyph(level: Double(b.percent) / 100, charging: false)
                            Text("\(b.percent)%").monospacedDigit()
                        }
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                    }
                }
                .frame(height: 34)
                .padding(.horizontal, 14)
            }
        }
    }

    private func tall(icon: String, tint: Color, title: String, detail: String?, meter: Double?) -> some View {
        VStack(spacing: 0) {
            Wings(notch: notch, wing: 60) {
                Image(systemName: icon).font(.system(size: 14, weight: .bold)).foregroundStyle(tint)
                    .symbolEffect(.bounce, value: title)
            } right: {
                if let m = meter {
                    Capsule().fill(LinearGradient(colors: [.yellow, .orange, .red], startPoint: .leading, endPoint: .trailing))
                        .frame(width: 10 + 34 * m, height: 5)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(tint.opacity(0.8)).font(.system(size: 12))
                }
            }
            HStack(spacing: 6) {
                Text(title).font(.system(size: 13, weight: .semibold, design: .rounded)).lineLimit(1)
                if let d = detail {
                    Text(d).font(.system(size: 12, design: .rounded)).foregroundStyle(.white.opacity(0.6)).lineLimit(1)
                }
            }
            .frame(height: 34)
            .padding(.horizontal, 14)
        }
    }

    private func hudSymbol(_ k: EdgeFunction, _ v: Double, _ muted: Bool) -> String {
        switch k {
        case .volume: return muted ? "speaker.slash.fill" : v < 0.33 ? "speaker.wave.1.fill" : v < 0.66 ? "speaker.wave.2.fill" : "speaker.wave.3.fill"
        case .brightness: return v < 0.5 ? "sun.min.fill" : "sun.max.fill"
        default: return "light.max"
        }
    }
}

struct BatteryGlyph: View {
    let level: Double
    let charging: Bool

    var body: some View {
        HStack(spacing: 1) {
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 3).strokeBorder(Color.primary.opacity(0.5), lineWidth: 1)
                RoundedRectangle(cornerRadius: 1.5)
                    .fill(charging ? Color.green : level < 0.2 ? Color.red : Color.primary)
                    .frame(width: max(2, 18 * level))
                    .padding(2)
            }
            .frame(width: 24, height: 12)
            RoundedRectangle(cornerRadius: 1).fill(Color.primary.opacity(0.5)).frame(width: 2, height: 4)
        }
    }
}

struct Artwork: View {
    let image: NSImage?
    let size: CGFloat
    let radius: CGFloat

    var body: some View {
        Group {
            if let image {
                Image(nsImage: image).resizable().aspectRatio(contentMode: .fill)
            } else {
                ZStack {
                    LinearGradient(colors: [Dawn.amber, Dawn.sky], startPoint: .topLeading, endPoint: .bottomTrailing)
                    Image(systemName: "music.note").font(.system(size: size * 0.4, weight: .bold))
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

/// Animated equalizer bars (driven by play state).
struct Visualizer: View {
    let playing: Bool
    let bars: Int
    let maxHeight: CGFloat
    @ObservedObject private var spectrum = AudioSpectrum.shared

    var body: some View {
        if spectrum.running {
            HStack(spacing: 2.5) {
                ForEach(0..<bars, id: \.self) { i in
                    let idx = min(spectrum.bands.count - 1, i * spectrum.bands.count / max(bars, 1) + 1)
                    let v = playing ? CGFloat(max(0.12, spectrum.bands[max(idx, 0)])) : 0.15
                    Capsule()
                        .fill(LinearGradient(colors: [Dawn.tangerine, .orange], startPoint: .bottom, endPoint: .top))
                        .frame(width: 3, height: max(3, maxHeight * v))
                }
            }
            .frame(height: maxHeight)
            .animation(.linear(duration: 0.05), value: spectrum.bands)
        } else {
            simulated
        }
    }

    private var simulated: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: !playing)) { ctx in
            let t = ctx.date.timeIntervalSinceReferenceDate
            HStack(spacing: 2.5) {
                ForEach(0..<bars, id: \.self) { i in
                    let phase = Double(i) * 1.7
                    let v = playing ? (0.25 + 0.75 * abs(sin(t * (3.1 + Double(i) * 0.9) + phase) * cos(t * 1.3 + phase * 0.5))) : 0.15
                    Capsule()
                        .fill(LinearGradient(colors: [Dawn.tangerine, .orange], startPoint: .bottom, endPoint: .top))
                        .frame(width: 3, height: max(3, maxHeight * v))
                }
            }
            .frame(height: maxHeight)
        }
    }
}

// MARK: - Open state

private struct OpenNotchView: View {
    @ObservedObject var model: NotchModel
    let ns: Namespace.ID
    @ObservedObject private var ports = PortMonitor.shared

    private var tabs: [NotchTab] {
        let c = ConfigStore.shared.config.notch
        return NotchTab.allCases.filter { ($0 != .shelf || c.shelf) && ($0 != .mirror || c.mirror) }
    }

    var body: some View {
        VStack(spacing: 10) {
            // Header row sits beside the physical notch.
            Wings(notch: model.notchSize, wing: 200) {
                HStack(spacing: 4) {
                    ForEach(tabs) { t in
                        Button { withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) { model.tab = t } } label: {
                            Image(systemName: t.symbol)
                                .font(.system(size: 12, weight: .semibold))
                                .frame(width: 30, height: 22)
                                .background {
                                    if model.tab == t {
                                        Capsule().fill(Color.white.opacity(0.16)).matchedGeometryEffect(id: "tab", in: ns)
                                    }
                                }
                                .contentShape(Capsule())
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(model.tab == t ? .white : .white.opacity(0.5))
                    }
                    Spacer()
                }
                .padding(.leading, 6)
            } right: {
                HStack(spacing: 8) {
                    Spacer()
                    if ConfigStore.shared.config.network.speedInNotch {
                        NetSpeedLabel()
                    }
                    if !ConfigStore.shared.config.network.speedInNotch, let a = HingeController.shared.currentAngle {
                        Label("\(Int(a))°", systemImage: "laptopcomputer").font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6)).labelStyle(.titleAndIcon)
                    }
                    Text("\(ports.battery.percent)%").font(.system(size: 11, weight: .semibold, design: .rounded)).monospacedDigit()
                    BatteryGlyph(level: Double(ports.battery.percent) / 100, charging: ports.battery.external)
                }
                .padding(.trailing, 8)
            }

            Group {
                switch model.tab {
                case .home: HomeTab(ns: ns)
                case .shelf: ShelfTab(targeted: model.dropTargeted)
                case .mirror: MirrorTab()
                case .tools: ToolsTab()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .transition(.blurReplace)
            .id(model.tab)
            .padding(.horizontal, 18)
            .padding(.bottom, 16)
        }
    }
}

struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.86 : 1)
            .opacity(configuration.isPressed ? 0.7 : 1)
            .animation(.spring(response: 0.2, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

private struct HomeTab: View {
    let ns: Namespace.ID
    @ObservedObject private var player = NowPlaying.shared
    @ObservedObject private var calendar = CalendarService.shared

    var body: some View {
        HStack(spacing: 16) {
            HStack(spacing: 14) {
                Artwork(image: player.artwork, size: 96, radius: 16)
                    .matchedGeometryEffect(id: "art", in: ns)
                    .shadow(color: .black.opacity(0.5), radius: 8, y: 4)
                    .scaleEffect(player.isPlaying ? 1 : 0.92)
                VStack(alignment: .leading, spacing: 6) {
                    Text(player.hasTrack ? player.title : "Nothing playing")
                        .font(.system(size: 15, weight: .semibold, design: .rounded)).lineLimit(1)
                    Text(player.hasTrack ? player.artist : "Play something in Music or Spotify")
                        .font(.system(size: 12, design: .rounded)).foregroundStyle(.white.opacity(0.6)).lineLimit(1)
                    Scrubber()
                    HStack(spacing: 22) {
                        Button { player.previous() } label: { Image(systemName: "backward.fill") }
                        Button { player.togglePlay() } label: {
                            Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                                .font(.system(size: 22))
                                .contentTransition(.symbolEffect(.replace))
                        }
                        Button { player.next() } label: { Image(systemName: "forward.fill") }
                        Spacer()
                        Visualizer(playing: player.isPlaying, bars: 5, maxHeight: 16)
                    }
                    .font(.system(size: 16))
                    .buttonStyle(PressableButtonStyle())
                }
            }
            .frame(maxWidth: .infinity)

            if ConfigStore.shared.config.notch.calendar {
                Rectangle().fill(Color.white.opacity(0.1)).frame(width: 1)
                CalendarPanel(calendar: calendar).frame(width: 170)
            }
        }
    }
}

private struct Scrubber: View {
    @ObservedObject private var player = NowPlaying.shared
    @State private var dragValue: Double?

    var body: some View {
        TimelineView(.periodic(from: .now, by: 0.5)) { _ in
            let pos = dragValue ?? player.currentPosition
            let frac = player.duration > 0 ? pos / player.duration : 0
            VStack(spacing: 3) {
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.18))
                        Capsule().fill(Color.white).frame(width: max(0, g.size.width * frac))
                    }
                    .frame(height: dragValue == nil ? 4 : 7)
                    .frame(maxHeight: .infinity)
                    .contentShape(Rectangle())
                    .gesture(DragGesture(minimumDistance: 0)
                        .onChanged { v in dragValue = max(0, min(1, v.location.x / g.size.width)) * player.duration }
                        .onEnded { _ in if let d = dragValue { player.seek(to: d) }; dragValue = nil })
                    .animation(.spring(response: 0.25), value: dragValue == nil)
                }
                .frame(height: 10)
                HStack {
                    Text(FocusTimer.format(pos)); Spacer(); Text("-" + FocusTimer.format(max(0, player.duration - pos)))
                }
                .font(.system(size: 9.5, weight: .medium, design: .rounded)).monospacedDigit().foregroundStyle(.white.opacity(0.5))
            }
        }
        .opacity(player.hasTrack ? 1 : 0.35)
    }
}

private struct CalendarPanel: View {
    @ObservedObject var calendar: CalendarService

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(Date(), format: .dateTime.weekday(.abbreviated)).font(.system(size: 12, weight: .semibold)).foregroundStyle(.red)
                Text(Date(), format: .dateTime.day()).font(.system(size: 22, weight: .bold, design: .rounded))
                Text(Date(), format: .dateTime.month(.abbreviated)).font(.system(size: 12)).foregroundStyle(.white.opacity(0.6))
            }
            if calendar.status == .fullAccess || calendar.status == .authorized {
                if calendar.events.isEmpty {
                    Text("No upcoming events").font(.system(size: 11.5)).foregroundStyle(.white.opacity(0.5))
                }
                ForEach(calendar.events, id: \.eventIdentifier) { e in
                    HStack(spacing: 6) {
                        Capsule().fill(Color(nsColor: e.calendar.color)).frame(width: 3, height: 24)
                        VStack(alignment: .leading, spacing: 0) {
                            Text(e.title ?? "Event").font(.system(size: 11.5, weight: .medium)).lineLimit(1)
                            Text(e.isAllDay ? "All day" : e.startDate.formatted(date: Calendar.current.isDateInToday(e.startDate) ? .omitted : .abbreviated, time: .shortened))
                                .font(.system(size: 10)).foregroundStyle(.white.opacity(0.5))
                        }
                    }
                }
            } else {
                Button("Show my calendar") {
                    if calendar.status == .notDetermined { calendar.refresh() }
                    else if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Calendars") { NSWorkspace.shared.open(u) }
                }
                .buttonStyle(.plain).font(.system(size: 11.5, weight: .medium)).foregroundStyle(Dawn.tangerine)
            }
            Spacer(minLength: 0)
        }
    }
}

private struct ShelfTab: View {
    let targeted: Bool
    @ObservedObject private var shelf = ShelfModel.shared

    var body: some View {
        if shelf.items.isEmpty {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(style: StrokeStyle(lineWidth: 1.5, dash: [6, 5]))
                .foregroundStyle(targeted ? Dawn.tangerine : .white.opacity(0.25))
                .background(RoundedRectangle(cornerRadius: 18).fill(targeted ? Dawn.tangerine.opacity(0.12) : .clear))
                .overlay(VStack(spacing: 6) {
                    Image(systemName: "tray.and.arrow.down.fill").font(.system(size: 24)).symbolEffect(.bounce, value: targeted)
                    Text("Drop files here to keep them handy").font(.system(size: 12, weight: .medium))
                }.foregroundStyle(.white.opacity(0.7)))
                .scaleEffect(targeted ? 1.02 : 1)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: targeted)
        } else {
            HStack(spacing: 12) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(shelf.items, id: \.self) { url in
                            VStack(spacing: 4) {
                                Image(nsImage: NSWorkspace.shared.icon(forFile: url.path)).resizable().frame(width: 52, height: 52)
                                Text(url.lastPathComponent).font(.system(size: 10)).lineLimit(2).multilineTextAlignment(.center).frame(width: 76)
                            }
                            .padding(6)
                            .background(RoundedRectangle(cornerRadius: 12).fill(Color.white.opacity(0.06)))
                            .onDrag { NSItemProvider(contentsOf: url) ?? NSItemProvider() }
                            .onTapGesture(count: 2) { NSWorkspace.shared.open(url) }
                            .contextMenu {
                                Button("Open") { NSWorkspace.shared.open(url) }
                                Button("Show in Finder") { NSWorkspace.shared.activateFileViewerSelecting([url]) }
                                Button("AirDrop") { shelf.airDrop([url]) }
                                Divider()
                                Button("Remove from Shelf") { withAnimation { shelf.items.removeAll { $0 == url } } }
                            }
                            .transition(.scale.combined(with: .opacity))
                        }
                    }
                }
                VStack(spacing: 8) {
                    Button { shelf.airDrop(shelf.items) } label: { Label("AirDrop", systemImage: "airplayaudio") }
                    Button { withAnimation { shelf.items.removeAll() } } label: { Label("Clear", systemImage: "trash") }
                }
                .buttonStyle(.plain)
                .font(.system(size: 11.5, weight: .medium))
                .frame(width: 80)
            }
            .animation(.spring(response: 0.35, dampingFraction: 0.75), value: shelf.items)
        }
    }
}

private struct MirrorTab: View {
    @ObservedObject private var camera = CameraMirror.shared

    var body: some View {
        Group {
            if camera.denied {
                VStack(spacing: 6) {
                    Image(systemName: "video.slash.fill").font(.system(size: 22))
                    Text("Camera access is off for Tactile").font(.system(size: 12))
                    Button("Open Privacy Settings") {
                        if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera") { NSWorkspace.shared.open(u) }
                    }.buttonStyle(.plain).foregroundStyle(Dawn.tangerine).font(.system(size: 12, weight: .medium))
                }
            } else {
                CameraPreview(session: camera.session)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(Color.white.opacity(0.1)))
            }
        }
        .onAppear { camera.start() }
        .onDisappear { camera.stop() }
    }
}

private struct ToolsTab: View {
    @ObservedObject private var timer = FocusTimer.shared
    @ObservedObject private var stats = SystemStats.shared
    @ObservedObject private var slap = SlapController.shared
    @ObservedObject private var hinge = HingeController.shared.model
    @ObservedObject private var power = PowerLab.shared
    @ObservedObject private var net = NetworkLab.shared
    @ObservedObject private var metronome = Metronome.shared

    var body: some View {
        HStack(spacing: 14) {
            // Timer
            VStack(spacing: 8) {
                ZStack {
                    Circle().stroke(Color.white.opacity(0.12), lineWidth: 6)
                    Circle().trim(from: 0, to: timer.running ? 1 - timer.progress : 0)
                        .stroke(Color.orange, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 0.5), value: timer.remaining)
                    Text(timer.running ? FocusTimer.format(timer.remaining) : "Timer")
                        .font(.system(size: 14, weight: .semibold, design: .rounded)).monospacedDigit()
                        .contentTransition(.numericText(countsDown: true))
                }
                .frame(width: 78, height: 78)
                .onTapGesture { if timer.running { timer.cancel() } }
                HStack(spacing: 4) {
                    ForEach([1, 5, 15, 25], id: \.self) { m in
                        Button("\(m)m") { timer.start(minutes: Double(m)) }
                            .buttonStyle(.plain)
                            .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                            .padding(.horizontal, 6).padding(.vertical, 3)
                            .background(Capsule().fill(Color.white.opacity(0.1)))
                    }
                }
            }
            .frame(width: 150)

            Rectangle().fill(Color.white.opacity(0.1)).frame(width: 1)

            // Live sensors
            Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 7) {
                statRow("cpu", "CPU", String(format: "%.0f%%", stats.cpu * 100), stats.cpu)
                statRow("memorychip", "Memory", String(format: "%.1f / %.0f GB", stats.memoryUsed, stats.memoryTotal), stats.memoryUsed / max(stats.memoryTotal, 1))
                statRow("thermometer.medium", "SoC", power.thermal.soc > 0 ? String(format: "%.0f°C%@", power.thermal.soc, power.thermal.fans.isEmpty ? "" : String(format: "  ·  %.0f rpm", power.thermal.fans.map(\.actual).max() ?? 0)) : "—", min(power.thermal.soc / 105, 1))
                statRow("wifi", "Wi‑Fi", net.rssi != 0 ? "\(net.rssi) dBm  ·  ↓\(NetworkLab.rate(net.down))" : "Off", min(max(Double(net.rssi + 90) / 50, 0), 1))
                statRow("laptopcomputer", "Lid angle", "\(Int(hinge.angle))°", min(hinge.angle / 135, 1))
            }
            .frame(maxWidth: .infinity)

            Rectangle().fill(Color.white.opacity(0.1)).frame(width: 1)

            VStack(spacing: 6) {
                tool("square.grid.2x2.fill", "Tactile") { MainWindow.shared.show() }
                tool(metronome.running ? "metronome.fill" : "metronome", metronome.running ? "Stop beat" : "Metronome") { metronome.toggle() }
                tool("clock.badge", "Feel time") { HapticMorse.shared.tellTime() }
                tool("lock.shield.fill", "Alarm") { TheftAlarm.shared.arm() }
            }
            .frame(width: 124)
        }
        .onAppear { stats.retain(); power.retainUI(); net.retain() }
        .onDisappear { stats.release(); power.releaseUI(); net.release() }
    }

    private func statRow(_ icon: String, _ label: String, _ value: String, _ frac: Double) -> some View {
        GridRow {
            Image(systemName: icon).foregroundStyle(.white.opacity(0.6)).frame(width: 16)
            VStack(alignment: .leading, spacing: 3) {
                HStack {
                    Text(label).foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    Text(value).monospacedDigit().contentTransition(.numericText())
                }
                .font(.system(size: 11, weight: .medium, design: .rounded))
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.1))
                        Capsule().fill(Dawn.tangerine).frame(width: g.size.width * min(max(frac, 0), 1))
                    }
                }
                .frame(height: 3)
                .animation(.spring(response: 0.4), value: frac)
            }
        }
    }

    private func tool(_ icon: String, _ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(label, systemImage: icon)
                .lineLimit(1)
                .font(.system(size: 11.5, weight: .medium))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 10).padding(.vertical, 6)
                .background(Capsule().fill(Color.white.opacity(0.08)))
        }
        .buttonStyle(PressableButtonStyle())
    }
}


/// Live download / upload speed for the open notch header.
struct NetSpeedLabel: View {
    @ObservedObject private var net = NetworkLab.shared
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "arrow.down").foregroundStyle(.green)
            Text(NetworkLab.rate(net.down)).monospacedDigit()
            Image(systemName: "arrow.up").foregroundStyle(Dawn.sky)
            Text(NetworkLab.rate(net.up)).monospacedDigit()
        }
        .lineLimit(1)
        .fixedSize()
        .font(.system(size: 10, weight: .medium, design: .rounded))
        .foregroundStyle(.white.opacity(0.7))
        .onAppear { net.retain() }
        .onDisappear { net.release() }
    }
}
