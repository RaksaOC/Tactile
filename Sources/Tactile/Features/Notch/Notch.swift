import AppKit
import Combine
import SwiftUI
import UniformTypeIdentifiers

// MARK: - Model

enum NotchState { case closed, open }

enum Activity: Equatable {
    case hud(EdgeFunction, Double, Bool)
    case charging(Int, Bool)
    case slap(Int, Double)
    case toast(String, String)
    case port(String, String, String, Bool)
    case device(String, String, [DeviceBattery], Bool)
    case agent(AgentRun, AgentState)
    /// The charge, the minutes left, and whether the charger just came to the rescue.
    case low(Int, Int, Bool)

    var isTall: Bool {
        switch self {
        case .slap, .toast, .port, .device, .agent, .low: return true
        default: return false
        }
    }
}

final class NotchModel: ObservableObject {
    @Published var state: NotchState = .closed
    @Published var hovering = false
    /// The id of the tab on show.
    @Published var tab = ConfigStore.pretend ? "home" : UserDefaults.standard.string(forKey: "notchTab") ?? "home"
    /// The tab to go back to after a dragged file opened the shelf.
    private var kept: String?
    /// Which way the last change went, for the slide.
    @Published private(set) var forward = true
    private var config: NotchConfig { ConfigStore.shared.config.notch }
    /// One block that has the whole notch for a while: a game, the photo booth.
    @Published var stage: NotchBlock?
    var page: NotchPageSpec { if let s = stage { return NotchPageSpec(id: "stage", symbol: s.symbol, blocks: [s]) }; let l = config.pages; return l.first { $0.id == tab } ?? l[0] }

    func go(to id: String) {
        if stage != nil { stage = nil; NotchController.shared.pinned = false; if id == page.id { return } }
        let l = config.pages
        guard id != page.id, let a = l.firstIndex(where: { $0.id == page.id }), let b = l.firstIndex(where: { $0.id == id }) else { return }
        forward = b > a; kept = nil
        CameraMirror.shared.wanted = true // choosing the tab is asking for the camera; hovering is not
        if !ConfigStore.pretend { UserDefaults.standard.set(id, forKey: "notchTab") }
        // the tab that leaves must know the way before it goes
        DispatchQueue.main.async { withAnimation(.spring(response: 0.34, dampingFraction: 0.86)) { self.tab = id } }
    }
    /// Shows a tab for this one time.
    func borrow(_ id: String) { if id != page.id { kept = page.id; tab = id } }
    /// Closes on the tab you chose, so it is there next time.
    func leave() {
        state = .closed; stage = nil; CameraMirror.shared.wanted = false
        if let k = kept { kept = nil; tab = k }
    }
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

    static let agentWing: CGFloat = 78
    var agentsVisible: Bool { ConfigStore.shared.config.agents.closed && !AgentWatch.shared.busy.isEmpty && TheftAlarm.shared.state == .disarmed }

    var musicVisible: Bool {
        let np = NowPlaying.shared
        return ConfigStore.shared.config.notch.musicActivity && np.hasTrack && np.isPlaying
    }

    var frame: NotchFrame { NotchFrame(form: config.form, real: hasRealNotch, open: state == .open, notch: notchSize) }
    /// Nothing to show while closed.
    var bare: Bool {
        activity == nil && !LowBattery.shared.standing && !agentsVisible && !musicVisible && !FocusTimer.shared.running && !Metronome.shared.running && TheftAlarm.shared.state == .disarmed && config.left == .none && config.right == .none
    }

    /// Size of the body, or of all the pieces together (excluding the flared top corners).
    var visualSize: CGSize {
        let f = frame, n = f.seat
        if state == .open {
            let o = config.openSize(notch: notchSize), s = stage == nil ? o : CGSize(width: max(o.width, 640), height: max(o.height, 300))
            return CGSize(width: s.width, height: s.height + f.below)
        }
        var s = n
        if let a = activity {
            switch a {
            case .hud: s = CGSize(width: n.width + 2 * 84, height: n.height)
            case .charging: s = CGSize(width: n.width + 2 * 74, height: n.height)
            case .slap, .toast, .port, .device, .agent: s = CGSize(width: max(n.width + 2 * 90, 340), height: n.height + 38)
            case .low: s = CGSize(width: max(n.width + 2 * 90, 350), height: n.height + 58)
            }
        } else if LowBattery.shared.standing {
            s = CGSize(width: n.width + 2 * 58, height: n.height)
        } else if agentsVisible {
            s = CGSize(width: n.width + 2 * Self.agentWing, height: n.height)
        } else if musicVisible {
            s = CGSize(width: n.width + 2 * (n.height + 14), height: n.height)
        } else if FocusTimer.shared.running || Metronome.shared.running || TheftAlarm.shared.state != .disarmed {
            s = CGSize(width: n.width + 2 * 64, height: n.height)
        }
        s.width = max(s.width, n.width + 2 * config.wing)
        s.width = max(s.width, f.idle)
        if hovering { s.width += 20; s.height += 5 }
        return s
    }
}

// MARK: - Pace

extension NotchConfig {
    static let speeds = 0.5...2.0
    private var pace: Double { min(max(speed, Self.speeds.lowerBound), Self.speeds.upperBound) }
    /// Opening has a little bounce; closing gets out of the way.
    func spring(open: Bool) -> Spring { open ? Spring(response: 0.42 / pace, dampingRatio: 0.76) : Spring(response: 0.23 / pace, dampingRatio: 0.94) }
    var contentIn: Animation { .smooth(duration: 0.35 / pace).delay(0.06 / pace) }
    var contentOut: Animation { .easeOut(duration: 0.08 / pace) }
}

// MARK: - Controller

final class NotchController {
    static let shared = NotchController()

    let model = NotchModel()
    private(set) var panel: NSPanel?
    /// Stays open without the pointer over it.
    var pinned = false
    private var tracker: Timer?
    private var openWork: DispatchWorkItem?
    private var closeWork: DispatchWorkItem?
    private var dragCount = NSPasteboard(name: .drag).changeCount
    private var cancellables = Set<AnyCancellable>()
    private var lastExternal: Bool?
    private var swipe = NotchSwipe()
    private var scrolls: Any?
    private static let windowSize = CGSize(width: NotchConfig.openWidths.upperBound + 60, height: NotchConfig.openHeights.upperBound + 140) // room for the widest, and its shadow

    private var config: NotchConfig { ConfigStore.shared.config.notch }

    func start() {
        layout()
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in
            self?.layout()
        }
        tracker = Timer(timeInterval: 1.0 / 20, repeats: true) { [weak self] _ in self?.trackMouse() }
        RunLoop.main.add(tracker!, forMode: .common)

        // Mission Control has the top of the screen to itself: no hover, no opening.
        MissionControl.shared.onChange = { [weak self] open in
            guard open, let self else { return }
            self.openWork?.cancel(); self.closeWork?.cancel()
            self.model.hovering = false; self.panel?.ignoresMouseEvents = true
            self.close()
        }
        MissionControl.shared.start()

        ConfigStore.shared.$config.map(\.agents.enabled).removeDuplicates().dropFirst().receive(on: RunLoop.main).sink { AgentWatch.shared.set($0) }.store(in: &cancellables)
        AgentWatch.shared.onNews = { [weak self] run, state in
            let c = ConfigStore.shared.config.agents
            guard let self, c.notices else { return }
            // no need to tell what you are looking at
            if let h = run.host, NSWorkspace.shared.frontmostApplication?.processIdentifier == h, AgentWatch.shared.runs.filter({ $0.host == h }).count == 1 { return }
            if c.haptic { Haptics.play(.notchOpen) }
            if self.config.enabled, self.model.state == .closed { self.model.show(.agent(run, state), for: state == .waiting ? 6 : 4) }
        }
        scrolls = NSEvent.addLocalMonitorForEvents(matching: .scrollWheel) { [weak self] e in self?.swiped(e) == true ? nil : e }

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
        Publishers.CombineLatest(ConfigStore.shared.$config.map(\.notch.place).removeDuplicates(), ConfigStore.shared.$config.map(\.notch.virtualNotchOnOtherScreens).removeDuplicates())
            .dropFirst().receive(on: RunLoop.main).sink { [weak self] _ in self?.layout() }.store(in: &cancellables)
        ConfigStore.shared.$config.map(\.notch.enabled).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            if on { self?.layout() } else { self?.panel?.orderOut(nil) }
        }.store(in: &cancellables)
    }

    private func targetScreen() -> (NSScreen, Bool)? {
        func fits(_ s: NSScreen?) -> (NSScreen, Bool)? { s.flatMap { $0.safeAreaInsets.top > 0 ? ($0, true) : config.virtualNotchOnOtherScreens ? ($0, false) : nil } }
        switch config.place {
        case .auto: break
        case .main: if let f = fits(NSScreen.screens.first) { return f }
        case .pointer: if let f = fits(Self.pointed) { return f }
        }
        if let s = NSScreen.screens.first(where: { $0.safeAreaInsets.top > 0 }) { return (s, true) }
        guard config.virtualNotchOnOtherScreens, let s = NSScreen.main else { return nil }
        return (s, false)
    }

    /// Where the pointer is; the tests put it somewhere else.
    static var pointer: () -> NSPoint = { NSEvent.mouseLocation }
    private static var pointed: NSScreen? { let m = pointer(); return NSScreen.screens.first { NSMouseInRect(m, $0.frame, false) } }

    /// There is a notch on a screen to show something in.
    var showing: Bool { config.enabled && panel?.isVisible == true }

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
        let pad: CGFloat = model.state == .open ? 6 : 10, h = s.height + model.frame.top // the gap above a floating one belongs to it
        return NSRect(x: p.frame.midX - s.width / 2 - pad, y: p.frame.maxY - h - pad, width: s.width + 2 * pad, height: h + pad + 2)
    }

    private func trackMouse() {
        if config.place == .pointer, config.enabled, model.state == .closed, let s = Self.pointed, let p = panel, abs(p.frame.midX - s.frame.midX) > 1 || abs(p.frame.maxY - s.frame.maxY) > 1, targetScreen()?.0 == s { layout() }
        guard !MissionControl.shared.open, let rect = hitRect() else { return }
        let mouse = Self.pointer()
        let inside = rect.contains(mouse)
        if panel?.ignoresMouseEvents == inside { panel?.ignoresMouseEvents = !inside }

        // File drag heading for the notch: open the shelf.
        let pb = NSPasteboard(name: .drag)
        let dragging = NSEvent.pressedMouseButtons & 1 != 0 && pb.changeCount != dragCount
        if !dragging, NSEvent.pressedMouseButtons & 1 == 0 { dragCount = pb.changeCount }
        if dragging, inside, model.state == .closed, let shelf = config.page(with: .shelf) ?? config.page(with: .convert) {
            model.borrow(shelf.id)
            open()
        }

        if inside != model.hovering { setHover(inside) }
    }

    private func setHover(_ inside: Bool) {
        model.hovering = inside
        if inside {
            closeWork?.cancel()
            guard model.state == .closed else { return }
            if config.haptics { Haptics.play(.notchHover) }
            if config.openOnHover {
                openWork?.cancel()
                let w = DispatchWorkItem { [weak self] in self?.open() }
                openWork = w
                DispatchQueue.main.asyncAfter(deadline: .now() + max(config.hoverDelay, 0), execute: w)
            }
        } else {
            openWork?.cancel()
            guard model.state == .open, !pinned else { return }
            let w = DispatchWorkItem { [weak self] in self?.close() }
            closeWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + max(config.closeDelay, 0), execute: w)
        }
    }

    /// Gives a block the notch. False when there is no notch to use.
    @discardableResult func present(_ b: NotchBlock, pinned p: Bool) -> Bool {
        guard config.enabled, panel?.isVisible == true else { return false }
        openWork?.cancel(); closeWork?.cancel()
        withAnimation(.spring(response: 0.42, dampingFraction: 0.82)) { model.stage = b }
        open(); pinned = p
        return true
    }

    func open() {
        guard model.state != .open else { return }
        model.state = .open
        if config.haptics { Haptics.play(.notchOpen) }
        if config.page(with: .calendar) != nil { CalendarService.shared.refresh() }
    }

    func close() {
        guard model.state != .closed else { return }
        pinned = false
        model.leave()
    }

    /// Shows a width while it is being set.
    func peek(open: Bool) {
        guard config.enabled else { return }
        openWork?.cancel(); closeWork?.cancel()
        if open { model.state = .open } else { close(); return }
        let w = DispatchWorkItem { [weak self] in if self?.model.hovering == false { self?.close() } }
        closeWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6, execute: w)
    }

    /// Two fingers sideways over the open notch. True when the notch used it.
    private func swiped(_ e: NSEvent) -> Bool {
        guard config.swipe, model.state == .open, let p = panel, e.window === p else { return false }
        // a long shelf scrolls by itself; the row of tabs always turns the page
        let top = e.locationInWindow.y > p.frame.height - model.frame.top - model.frame.seat.height
        if !top, model.page.blocks.contains(.shelf), CGFloat(ShelfModel.shared.items.count) * 100 > model.visualSize.width / CGFloat(model.page.blocks.count) - 130 { return false }
        let phase: NotchSwipe.Phase = !e.momentumPhase.isEmpty ? .coasting : e.phase.contains(.began) || e.phase.contains(.mayBegin) ? .began : e.phase.contains(.ended) || e.phase.contains(.cancelled) ? .ended : e.phase.isEmpty ? .wheel : .moved
        let way = e.isDirectionInvertedFromDevice ? 1.0 : -1.0 // what the fingers did, whatever the scroll setting
        if let step = swipe.move(e.scrollingDeltaX * way, e.scrollingDeltaY * way, phase, now: CACurrentMediaTime()), let next = config.neighbour(of: model.page.id, step) {
            model.go(to: next)
            if config.haptics { Haptics.play(.detent) }
        }
        return phase != .ended && phase != .coasting && swipe.sideways && abs(e.scrollingDeltaX) > abs(e.scrollingDeltaY)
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
        case let .lowBattery(percent, minutes, saved):
            // behind an open notch nobody would see it: it waits
            guard model.state == .closed else { DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in self?.handle(e) }; return }
            model.show(.low(percent, minutes, saved), for: saved ? 3 : 7)
        }
    }
}

private final class NotchPanel: NSPanel {
    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }
}

// MARK: - Shape

/// Notch silhouette: flat top whose corners flare outward into the menu bar, rounded bottom corners.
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
    @ObservedObject private var store = ConfigStore.shared
    @ObservedObject private var agents = AgentWatch.shared
    @ObservedObject private var low = LowBattery.shared
    @Namespace private var ns

    var body: some View {
        let size = model.visualSize, look = store.config.notch, f = model.frame
        let open = model.state == .open
        let shape = f.shape(tall: model.activity?.isTall == true), tr = shape.topRadius, br = shape.bottomRadius
        // boxes: the two sides of the closed one are apart too
        let apart = look.form == .boxes && !open && !model.bare && model.activity?.isTall != true
        let whole = open ? look.form.whole : !apart
        VStack(spacing: 0) {
            ZStack(alignment: .top) {
                if whole { NotchSkin(shape: shape, finish: look.finish, lifted: open || f.loose, hot: model.dropTargeted) }
                // over an empty view: contents wider than the growing body would stretch the cut with them
                Color.clear
                    .overlay(alignment: .top) { content(open: open).environment(\.wingSkin, apart ? look.finish : nil).padding(.horizontal, tr) }
                    .frame(width: size.width + 2 * tr, height: size.height)
                    .clipShape(NotchCut(shape: shape, on: whole))
            }
            .frame(width: size.width + 2 * tr, height: size.height)
            .overlay(alignment: .bottomTrailing) {
                if !open, ConfigStore.shared.config.disks.notchLED, disks.reading || disks.writing {
                    Circle().fill(disks.writing ? Dawn.tangerine : Color.green)
                        .frame(width: 5, height: 5)
                        .shadow(color: disks.writing ? .orange : .green, radius: 3)
                        .padding(.trailing, tr + min(br, 14) * 0.6)
                        .padding(.bottom, 4)
                        .transition(.opacity)
                }
            }
            .modifier(ShakeEffect(animatableData: CGFloat(model.shake)))
            .contentShape(shape)
            .onTapGesture { if !open { controller.open() } }
            .onDrop(of: [.fileURL], isTargeted: $model.dropTargeted) { providers in
                for p in providers {
                    _ = p.loadObject(ofClass: URL.self) { url, _ in
                        if let url { DispatchQueue.main.async { ShelfModel.shared.add([url]) } }
                    }
                }
                if let p = ConfigStore.shared.config.notch.page(with: .shelf) { model.go(to: p.id) }
                return true
            }
            .padding(.top, f.top)
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .animation(.spring(store.config.notch.spring(open: open)), value: model.state)
        .animation(.spring(response: 0.32, dampingFraction: 0.62), value: model.hovering)
        .animation(.spring(response: 0.3, dampingFraction: 0.85), value: store.config.notch)
        .animation(.spring(response: 0.4, dampingFraction: 0.74), value: model.activity)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: player.isPlaying)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: agents.busy.map(\.id))
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: timer.running)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: low.standing)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: metronome.running)
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: alarm.state)
        .animation(.easeOut(duration: 0.12), value: disks.reading || disks.writing)
        .environment(\.colorScheme, look.finish.light ? .light : .dark)
        .foregroundStyle(.lit)
    }

    @ViewBuilder
    private func content(open: Bool) -> some View {
        if open {
            OpenNotchView(model: model, ns: ns)
                .transition(.asymmetric(insertion: .opacity.combined(with: .scale(scale: 0.92, anchor: .top)).animation(store.config.notch.contentIn),
                                        removal: .opacity.animation(store.config.notch.contentOut)))
        } else if let a = model.activity {
            ActivityView(activity: a, notch: model.frame.seat)
                .transition(.blurReplace)
                .id(activityID(a))
        } else if low.standing {
            // stands still: moving would use the last of the battery
            Wings(notch: model.frame.seat, wing: 58) {
                LowBatteryPicture(look: store.config.charge.low.look, moves: false).frame(width: 21, height: 21)
            } right: {
                Text("\(low.percent)%").font(.system(size: 12, weight: .bold, design: .rounded)).monospacedDigit().foregroundStyle(Color.lowRed)
            }
            .transition(.blurReplace)
        } else if model.agentsVisible {
            AgentWings(notch: model.frame.seat, wing: NotchModel.agentWing, art: model.musicVisible ? AnyView(Artwork(image: player.artwork, size: model.frame.seat.height - 10, radius: 6)) : nil)
                .transition(.blurReplace)
        } else if model.musicVisible {
            MusicWings(notch: model.frame.seat, ns: ns)
                .transition(.blurReplace)
        } else if alarm.state != .disarmed {
            Wings(notch: model.frame.seat, wing: 64) {
                Image(systemName: alarm.state == .triggered ? "light.beacon.max.fill" : "lock.shield.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(alarm.state == .triggered ? .red : .green)
                    .symbolEffect(.pulse, isActive: alarm.state == .triggered)
            } right: {
                Text(alarmLabel).font(.system(size: 11, weight: .semibold, design: .rounded)).monospacedDigit()
            }
            .transition(.blurReplace)
        } else if metronome.running {
            Wings(notch: model.frame.seat, wing: 64) {
                Text("\(Int(metronome.bpm))").font(.system(size: 12, weight: .bold, design: .rounded)).monospacedDigit()
            } right: {
                HStack(spacing: 3) {
                    ForEach(0..<min(metronome.beats, 6), id: \.self) { i in
                        Circle().fill(i == metronome.beat ? (i == 0 ? Dawn.tangerine : Color.lit) : Color.lit.opacity(0.2))
                            .frame(width: 5, height: 5)
                    }
                }
            }
            .transition(.blurReplace)
        } else if timer.running {
            Wings(notch: model.frame.seat, wing: 64) {
                Image(systemName: "timer").font(.system(size: 13, weight: .bold)).foregroundStyle(Dawn.tangerine)
            } right: {
                Text(FocusTimer.format(timer.remaining)).font(.system(size: 12, weight: .semibold, design: .rounded)).monospacedDigit()
                    .contentTransition(.numericText(countsDown: true))
            }
            .transition(.blurReplace)
        } else if store.config.notch.left != .none || store.config.notch.right != .none {
            let w = store.config.notch.wing
            Wings(notch: model.frame.seat, wing: w) { GlanceView(glance: store.config.notch.left).padding(.horizontal, 4) } right: { GlanceView(glance: store.config.notch.right).padding(.horizontal, 4) }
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
        case .agent(let r, let s): return "agent-\(r.id)-\(s.rawValue)"
        case .low(_, _, let saved): return "low-\(saved)"
        }
    }
}

/// Lays content out to the left and right of the physical notch.
struct Wings<L: View, R: View>: View {
    let notch: CGSize
    let wing: CGFloat
    @ViewBuilder var left: L
    @ViewBuilder var right: R
    @Environment(\.wingSkin) private var skin

    var body: some View {
        if let skin {
            HStack(spacing: max(notch.width - 18, 6)) {
                left.frame(width: wing, height: notch.height - 2).notchPiece(60, skin)
                right.padding(.leading, 9).frame(width: wing, height: notch.height - 2).notchPiece(60, skin)
            }
            .frame(height: notch.height)
        } else {
            HStack(spacing: 0) {
                left.frame(width: wing, height: notch.height)
                Spacer(minLength: notch.width)
                right.frame(width: wing, height: notch.height)
            }
            .frame(height: notch.height)
        }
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
                            Pill().fill(Color.lit.opacity(0.18))
                            Pill().fill(Color.lit).frame(width: max(4, g.size.width * value))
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
                    .foregroundStyle(plugged ? .green : .lit)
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
        case let .agent(run, state):
            VStack(spacing: 0) { Color.clear.frame(height: notch.height); AgentNotice(run: run, state: state).frame(maxHeight: .infinity) }
        case let .low(percent, minutes, saved):
            VStack(spacing: 0) { Color.clear.frame(height: notch.height); LowBatteryCard(percent: percent, minutes: minutes, saved: saved).frame(maxHeight: .infinity).padding(.bottom, 6) }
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
                            Text(b.label == "Battery" ? "" : String(b.label.prefix(1))).foregroundStyle(.lit.faint(0.55))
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
                    Pill().fill(LinearGradient(colors: [.yellow, .orange, .red], startPoint: .leading, endPoint: .trailing))
                        .frame(width: 10 + 34 * m, height: 5)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(tint.opacity(0.8)).font(.system(size: 12))
                }
            }
            HStack(spacing: 6) {
                Text(title).font(.system(size: 13, weight: .semibold, design: .rounded)).lineLimit(1)
                if let d = detail {
                    Text(d).font(.system(size: 12, design: .rounded)).foregroundStyle(.lit.faint(0.6)).lineLimit(1)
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
                RoundedRectangle(cornerRadius: corner(3)).strokeBorder(Color.primary.opacity(0.5), lineWidth: 1)
                RoundedRectangle(cornerRadius: corner(1.5))
                    .fill(charging ? Color.green : level < 0.2 ? Color.red : Color.primary)
                    .frame(width: max(2, 18 * level))
                    .padding(2)
            }
            .frame(width: 24, height: 12)
            RoundedRectangle(cornerRadius: corner(1)).fill(Color.primary.opacity(0.5)).frame(width: 2, height: 4)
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
        .clipShape(RoundedRectangle(cornerRadius: corner(radius), style: .continuous))
    }
}

/// Animated equalizer bars, driven by the sound itself or, without it, by whether something plays.
/// They are plain layers: SwiftUI would lay out the whole notch again for every step.
struct Visualizer: View {
    let playing: Bool
    let bars: Int
    let maxHeight: CGFloat

    var body: some View {
        if ConfigStore.pretend {
            HStack(spacing: 2.5) { ForEach(0..<bars, id: \.self) { i in
                Pill().fill(LinearGradient(colors: [Dawn.tangerine, .orange], startPoint: .bottom, endPoint: .top)).frame(width: 3, height: max(3, maxHeight * (playing ? VisualizerBars.V.wave(i, 2.6) : 0.15)))
            } }.frame(height: maxHeight)
        } else {
            VisualizerBars(playing: playing, bars: bars, high: maxHeight).frame(width: CGFloat(bars) * 5.5 - 2.5, height: maxHeight)
        }
    }
}
private struct VisualizerBars: NSViewRepresentable {
    let playing: Bool, bars: Int, high: CGFloat
    func makeNSView(context: Context) -> V { V() }
    func updateNSView(_ v: V, context: Context) { v.set(playing, bars, high) }

    final class V: NSView {
        private var layers: [CAGradientLayer] = [], bag = Set<AnyCancellable>(), playing = false, high: CGFloat = 0, real = false
        override init(frame: NSRect) {
            super.init(frame: frame); wantsLayer = true
            AudioSpectrum.shared.$running.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] r in self?.real = r; self?.go() }.store(in: &bag)
            AudioSpectrum.shared.$bands.sink { [weak self] b in self?.show(b) }.store(in: &bag)
        }
        required init?(coder: NSCoder) { nil }
        static func wave(_ i: Int, _ t: Double) -> CGFloat { let p = Double(i) * 1.7; return 0.25 + 0.75 * abs(sin(t * (3.1 + Double(i) * 0.9) + p) * cos(t * 1.3 + p * 0.5)) }

        func set(_ p: Bool, _ n: Int, _ h: CGFloat) {
            let same = p == playing && n == layers.count && h == high; playing = p; high = h
            if n != layers.count {
                layers.forEach { $0.removeFromSuperlayer() }
                layers = (0..<n).map { i in
                    let l = CAGradientLayer(); l.startPoint = CGPoint(x: 0.5, y: 0); l.endPoint = CGPoint(x: 0.5, y: 1); l.cornerRadius = 1.5; l.masksToBounds = true
                    l.position = CGPoint(x: CGFloat(i) * 5.5 + 1.5, y: h / 2); l.bounds = CGRect(x: 0, y: 0, width: 3, height: 3); layer?.addSublayer(l); return l
                }
            }
            let c = [NSColor(Dawn.tangerine).cgColor, NSColor.orange.cgColor]; for l in layers { l.colors = c }
            if !same { go() }
        }
        override func viewDidMoveToWindow() { super.viewDidMoveToWindow(); go() }
        /// Without the sound itself the bars follow a wave that repeats, which costs the app nothing.
        private func go() {
            for (i, l) in layers.enumerated() {
                l.removeAnimation(forKey: "wave"); tall(l, 0.15)
                guard playing, !real, window != nil else { continue }
                let a = CAKeyframeAnimation(keyPath: "bounds.size.height"), n = 120
                a.values = (0...n).map { max(3, high * Self.wave(i, Double($0) / 15)) }; a.duration = 8; a.autoreverses = true; a.repeatCount = .infinity; a.isRemovedOnCompletion = false
                a.preferredFrameRateRange = CAFrameRateRange(minimum: 15, maximum: 30, preferred: 30); l.add(a, forKey: "wave")
            }
        }
        private func show(_ b: [Float]) {
            guard real, playing, !b.isEmpty else { return }
            CATransaction.begin(); CATransaction.setAnimationDuration(0.06)
            for (i, l) in layers.enumerated() { tall(l, max(0.12, CGFloat(b[min(b.count - 1, i * b.count / max(layers.count, 1) + 1)]))) }
            CATransaction.commit()
        }
        private func tall(_ l: CALayer, _ v: CGFloat) { l.bounds.size.height = max(3, high * v) }
    }
}

// MARK: - Open state

private struct OpenNotchView: View {
    @ObservedObject var model: NotchModel
    let ns: Namespace.ID
    @ObservedObject private var store = ConfigStore.shared
    @ObservedObject private var ports = PortMonitor.shared

    private func status(extras: Bool) -> some View {
        HStack(spacing: 8) {
            if extras {
                if store.config.network.speedInNotch { NetSpeedLabel() }
                else if let a = HingeController.shared.currentAngle {
                    Label("\(Int(a))°", systemImage: "laptopcomputer").font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(.lit.faint(0.6)).labelStyle(.titleAndIcon)
                }
            }
            Text("\(ports.battery.percent)%").font(.system(size: 11, weight: .semibold, design: .rounded)).monospacedDigit()
            BatteryGlyph(level: Double(ports.battery.percent) / 100, charging: ports.battery.external)
        }
        .fixedSize()
    }

    private var look: NotchConfig { store.config.notch }

    private var tabs: some View {
        HStack(spacing: 4) {
            ForEach(look.pages) { t in
                Button { model.go(to: t.id) } label: {
                    Image(systemName: t.symbol)
                        .font(.system(size: 12, weight: .semibold))
                        .frame(width: look.pages.count > 4 ? 25 : 30, height: 22)
                        .background {
                            if model.page.id == t.id {
                                Pill().fill(Color.lit.opacity(0.16)).matchedGeometryEffect(id: "tab", in: ns)
                            }
                        }
                        .contentShape(Pill())
                }
                .buttonStyle(.plain)
                .foregroundStyle(model.page.id == t.id ? .lit : .lit.opacity(0.5))
            }
        }
    }
    /// what doesn't fit beside the tabs is left out, not squeezed
    private var facts: some View { ViewThatFits(in: .horizontal) { status(extras: true); status(extras: false) } }

    private var header: some View {
        let seat = model.frame.seat, side: CGFloat = look.form == .island ? 14 : 6
        return Wings(notch: seat, wing: max((model.visualSize.width - seat.width) / 2, 100)) {
            HStack { tabs; Spacer(minLength: 0) }.padding(.leading, side)
        } right: {
            facts.frame(maxWidth: .infinity, alignment: .trailing).padding(.trailing, side + 2)
        }
    }

    private var page: some View {
        NotchPageView(page: model.page, ns: ns, targeted: model.dropTargeted, boxes: look.form.split ? look.finish : nil)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .id(model.page.id)
    }

    var body: some View {
        switch look.form {
        case .notch, .island, .drawer:
            VStack(spacing: 10) {
                header // beside the physical notch
                page.transition(.push(from: model.forward ? .trailing : .leading))
                    .padding(.horizontal, 18).padding(.bottom, 16)
            }
            .padding(.top, look.form == .island ? 6 : 0)
        case .boxes:
            VStack(spacing: 8) {
                HStack {
                    tabs.padding(.horizontal, 5).frame(height: 32).notchPiece(16, look.finish)
                    Spacer(minLength: 8)
                    facts.padding(.horizontal, 12).frame(height: 32).notchPiece(16, look.finish)
                }
                page.transition(.opacity.combined(with: .scale(scale: 0.96)))
            }
        case .drops:
            VStack(spacing: 8) {
                header.background { NotchSkin(shape: NotchShape(topRadius: 9, bottomRadius: 14), finish: look.finish).padding(.horizontal, -9) }
                page.transition(.opacity.combined(with: .offset(y: -14)))
            }
        case .bubbles:
            VStack(spacing: 10) {
                page.transition(.opacity.combined(with: .scale(scale: 0.96))).padding(18).notchPiece(30, look.finish)
                HStack(spacing: 8) {
                    ForEach(look.pages) { t in
                        let on = model.page.id == t.id
                        Button { model.go(to: t.id) } label: {
                            Image(systemName: t.symbol).font(.system(size: 14, weight: .bold)).foregroundStyle(on ? Dawn.mark : .lit)
                                .frame(width: NotchFrame.bubble, height: NotchFrame.bubble)
                                .background { Circle().fill(on ? Dawn.tangerine : .clear) }
                                .background { NotchSkin(shape: Circle(), finish: look.finish) }
                                .contentShape(Circle())
                        }
                        .buttonStyle(PressableButtonStyle())
                    }
                    status(extras: false).padding(.horizontal, 13).frame(height: NotchFrame.bubble).notchPiece(NotchFrame.bubble / 2, look.finish)
                }
            }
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

struct MusicBlock: View {
    let ns: Namespace.ID
    var tight = false
    /// The cover travels from the closed notch; not when it would leave its box on the way.
    var flies = true
    @ObservedObject private var player = NowPlaying.shared
    var body: some View {
            HStack(spacing: 14) {
                Artwork(image: player.artwork, size: tight ? 62 : 96, radius: tight ? 12 : 16)
                    .matchedGeometryEffect(id: flies ? "art" : "art in its box", in: ns)
                    .shadow(color: .black.opacity(0.5), radius: 8, y: 4)
                    .scaleEffect(player.isPlaying ? 1 : 0.92)
                VStack(alignment: .leading, spacing: 6) {
                    Text(player.hasTrack ? player.title : "Nothing playing")
                        .font(.system(size: 15, weight: .semibold, design: .rounded)).lineLimit(1)
                    Text(player.hasTrack ? player.artist : "Play something in Music or Spotify")
                        .font(.system(size: 12, design: .rounded)).foregroundStyle(.lit.faint(0.6)).lineLimit(1)
                    Scrubber()
                    HStack(spacing: tight ? 14 : 22) {
                        Button { player.previous() } label: { Image(systemName: "backward.fill") }
                        Button { player.togglePlay() } label: {
                            Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                                .font(.system(size: 22))
                                .contentTransition(.symbolEffect(.replace))
                        }
                        Button { player.next() } label: { Image(systemName: "forward.fill") }
                        Spacer()
                        if !tight { Visualizer(playing: player.isPlaying, bars: 5, maxHeight: 16) }
                    }
                    .font(.system(size: 16))
                    .buttonStyle(PressableButtonStyle())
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
                        Pill().fill(Color.lit.opacity(0.18))
                        Pill().fill(Color.lit).frame(width: max(0, g.size.width * frac))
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
                .font(.system(size: 9.5, weight: .medium, design: .rounded)).monospacedDigit().foregroundStyle(.lit.faint(0.5))
            }
        }
        .opacity(player.hasTrack ? 1 : 0.35)
    }
}

struct CalendarPanel: View {
    @ObservedObject var calendar: CalendarService

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(Date(), format: .dateTime.weekday(.abbreviated)).font(.system(size: 12, weight: .semibold)).foregroundStyle(.red)
                Text(Date(), format: .dateTime.day()).font(.system(size: 22, weight: .bold, design: .rounded))
                Text(Date(), format: .dateTime.month(.abbreviated)).font(.system(size: 12)).foregroundStyle(.lit.faint(0.6))
            }
            if calendar.status == .fullAccess || calendar.status == .authorized {
                if calendar.events.isEmpty {
                    Text("No upcoming events").font(.system(size: 11.5)).foregroundStyle(.lit.faint(0.5))
                }
                ForEach(calendar.events, id: \.eventIdentifier) { e in
                    HStack(spacing: 6) {
                        Pill().fill(Color(nsColor: e.calendar.color)).frame(width: 3, height: 24)
                        VStack(alignment: .leading, spacing: 0) {
                            Text(e.title ?? "Event").font(.system(size: 11.5, weight: .medium)).lineLimit(1)
                            Text(e.isAllDay ? "All day" : e.startDate.formatted(date: Calendar.current.isDateInToday(e.startDate) ? .omitted : .abbreviated, time: .shortened))
                                .font(.system(size: 10)).foregroundStyle(.lit.faint(0.5))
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

struct ShelfTab: View {
    let targeted: Bool
    @ObservedObject private var shelf = ShelfModel.shared

    var body: some View {
        if shelf.items.isEmpty {
            RoundedRectangle(cornerRadius: corner(18), style: .continuous)
                .strokeBorder(style: StrokeStyle(lineWidth: 1.5, dash: [6, 5]))
                .foregroundStyle(targeted ? Dawn.tangerine : .lit.opacity(0.25))
                .background(RoundedRectangle(cornerRadius: corner(18)).fill(targeted ? Dawn.tangerine.opacity(0.12) : .clear))
                .overlay(VStack(spacing: 6) {
                    Image(systemName: "tray.and.arrow.down.fill").font(.system(size: 24)).symbolEffect(.bounce, value: targeted)
                    Text("Drop files here to keep them handy").font(.system(size: 12, weight: .medium))
                }.foregroundStyle(.lit.faint(0.7)))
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
                            .background(RoundedRectangle(cornerRadius: corner(12)).fill(Color.lit.opacity(0.06)))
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

struct MirrorTab: View {
    @ObservedObject private var camera = CameraMirror.shared

    var body: some View {
        Group {
            if ConfigStore.pretend {
                RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(.lit.opacity(0.08)).overlay(Image(systemName: "person.crop.circle.fill").font(.system(size: 44)).foregroundStyle(.lit.opacity(0.35)))
            } else if camera.denied {
                VStack(spacing: 6) {
                    Image(systemName: "video.slash.fill").font(.system(size: 22))
                    Text("Camera access is off for Tactile").font(.system(size: 12))
                    Button("Open Privacy Settings") {
                        if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera") { NSWorkspace.shared.open(u) }
                    }.buttonStyle(.plain).foregroundStyle(Dawn.tangerine).font(.system(size: 12, weight: .medium))
                }
            } else if !camera.wanted {
                Button { camera.wanted = true } label: {
                    VStack(spacing: 7) { Image(systemName: "camera.fill").font(.system(size: 22)); Text("Show me").font(.system(size: 12, weight: .semibold)) }
                        .foregroundStyle(.lit.faint(0.7)).frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(.lit.opacity(0.08))).contentShape(Rectangle())
                }.buttonStyle(.plain)
            } else {
                CameraPreview(session: camera.session)
                    .clipShape(RoundedRectangle(cornerRadius: corner(18), style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: corner(18), style: .continuous).strokeBorder(Color.lit.opacity(0.1)))
            }
        }
        .onAppear { if !ConfigStore.pretend, camera.wanted { camera.start() } }
        .onChange(of: camera.wanted) { _, on in if !ConfigStore.pretend { on ? camera.start() : camera.stop() } }
        .onDisappear { camera.stop() }
    }
}

struct TimerBlock: View {
    @ObservedObject private var timer = FocusTimer.shared
    var body: some View {
            VStack(spacing: 8) {
                ZStack {
                    Circle().stroke(Color.lit.opacity(0.12), lineWidth: 6)
                    Circle().trim(from: 0, to: timer.running ? 1 - timer.progress : 0)
                        .stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 6, lineCap: .round))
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
                            .background(Pill().fill(Color.lit.opacity(0.1)))
                    }
                }
            }
    }
}

struct StatsBlock: View {
    @ObservedObject private var stats = SystemStats.shared
    @ObservedObject private var hinge = HingeController.shared.model
    @ObservedObject private var power = PowerLab.shared
    @ObservedObject private var net = NetworkLab.shared
    var body: some View {
            Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 7) {
                statRow("cpu", "CPU", String(format: "%.0f%%", stats.cpu * 100), stats.cpu)
                statRow("memorychip", "Memory", String(format: "%.1f / %.0f GB", stats.memoryUsed, stats.memoryTotal), stats.memoryUsed / max(stats.memoryTotal, 1))
                statRow("thermometer.medium", "SoC", power.thermal.soc > 0 ? String(format: "%.0f°C%@", power.thermal.soc, power.thermal.fans.isEmpty ? "" : String(format: "  ·  %.0f rpm", power.thermal.fans.map(\.actual).max() ?? 0)) : "—", min(power.thermal.soc / 105, 1))
                statRow("wifi", "Wi‑Fi", net.rssi != 0 ? "\(net.rssi) dBm  ·  ↓\(NetworkLab.rate(net.down))" : "Off", min(max(Double(net.rssi + 90) / 50, 0), 1))
                statRow("laptopcomputer", "Lid angle", "\(Int(hinge.angle))°", min(hinge.angle / 135, 1))
            }
        .onAppear { stats.retain(); power.retainUI(); net.retain() }
        .onDisappear { stats.release(); power.releaseUI(); net.release() }
    }

    private func statRow(_ icon: String, _ label: String, _ value: String, _ frac: Double) -> some View {
        GridRow {
            Image(systemName: icon).foregroundStyle(.lit.faint(0.6)).frame(width: 16)
            VStack(alignment: .leading, spacing: 3) {
                HStack {
                    Text(label).foregroundStyle(.lit.faint(0.6))
                    Spacer()
                    Text(value).monospacedDigit().contentTransition(.numericText())
                }
                .font(.system(size: 11, weight: .medium, design: .rounded))
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Pill().fill(Color.lit.opacity(0.1))
                        Pill().fill(Dawn.tangerine).frame(width: g.size.width * min(max(frac, 0), 1))
                    }
                }
                .frame(height: 3)
                .animation(.spring(response: 0.4), value: frac)
            }
        }
    }

}

struct ToolsBlock: View {
    @ObservedObject private var metronome = Metronome.shared
    var body: some View {
            VStack(spacing: 6) {
                tool("square.grid.2x2.fill", "Tactile") { MainWindow.shared.show() }
                tool(metronome.running ? "metronome.fill" : "metronome", metronome.running ? "Stop beat" : "Metronome") { metronome.toggle() }
                tool("clock.badge", "Feel time") { HapticMorse.shared.tellTime() }
                tool("lock.shield.fill", "Alarm") { TheftAlarm.shared.arm() }
            }
    }

    private func tool(_ icon: String, _ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(label, systemImage: icon)
                .lineLimit(1)
                .font(.system(size: 11.5, weight: .medium))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 10).padding(.vertical, 6)
                .background(Pill().fill(Color.lit.opacity(0.08)))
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
        .foregroundStyle(.lit.faint(0.7))
        .onAppear { net.retain() }
        .onDisappear { net.release() }
    }
}
