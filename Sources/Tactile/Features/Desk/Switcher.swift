import AppKit
import Combine
import SwiftUI

// MARK: - Controller

/// Hold ⌥ (or ⌘) and press Tab: every window, the last used first. Let go to switch.
final class SwitcherController: ObservableObject {
    static let shared = SwitcherController()

    @Published private(set) var brain = SwitchBrain()
    @Published private(set) var grid = SwitchGrid()
    @Published private(set) var showing = false

    private(set) var panels: [NSPanel] = []
    var panel: NSPanel? { panels.first }
    /// Where the switcher is: decided when it opens, so moving the pointer doesn't take it along.
    private var spots: [NSScreen] = []
    private var active = false, ready = false, letGo = false
    /// Opened by a button or a gesture: nothing is held, so it stays until something is picked.
    private var sticky = false
    private var steps = 0, sameApp = false, run = 0
    private var flag: CGEventFlags = .maskAlternate
    private var watch: Timer?
    private var clicks: Any?
    private var pointer = NSPoint.zero
    private var recent: [CGWindowID] = []
    private var observer: AXObserver?
    private var cancellables = Set<AnyCancellable>()
    private var config: SwitcherConfig { ConfigStore.shared.config.switcher }

    func start() {
        ConfigStore.shared.$config.map(\.switcher).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            guard let self else { return }
            if !c.enabled { self.cancel() }
            KeyTap.shared.set("switcher", c.enabled ? { [weak self] in self?.key($0, $1) ?? false } : nil)
            if !c.previews || !c.enabled { WindowPreviews.shared.clear() }
        }.store(in: &cancellables)
        let n = NSWorkspace.shared.notificationCenter
        n.publisher(for: NSWorkspace.didActivateApplicationNotification).sink { [weak self] x in
            guard let self, self.config.enabled, let a = x.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication else { return }
            self.follow(a.processIdentifier)
        }.store(in: &cancellables)
        n.publisher(for: NSWorkspace.activeSpaceDidChangeNotification).debounce(for: 1, scheduler: RunLoop.main).sink { [weak self] _ in
            if let c = self?.config, c.enabled, c.otherSpaces || c.fullScreen { WindowFinder.shared.lookFurther() }
        }.store(in: &cancellables)
        NotificationCenter.default.publisher(for: NSApplication.didChangeScreenParametersNotification).sink { [weak self] _ in self?.cancel() }.store(in: &cancellables)
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak self] in
            guard let self, self.config.enabled, AXIsProcessTrusted() else { return }
            if let a = NSWorkspace.shared.frontmostApplication { self.follow(a.processIdentifier) }
            WindowFinder.shared.find { _ in WindowFinder.shared.lookFurther() }
        }
    }

    // MARK: Which was used last

    func used(_ id: CGWindowID) { recent.removeAll { $0 == id }; recent.insert(id, at: 0); if recent.count > 200 { recent.removeLast() } }

    /// Follows the focused window of the app in front, and only that one.
    private func follow(_ pid: pid_t) {
        if let o = observer { CFRunLoopRemoveSource(CFRunLoopGetMain(), AXObserverGetRunLoopSource(o), .defaultMode); observer = nil }
        guard pid != getpid() else { if let w = NSApp.mainWindow, w.windowNumber > 0 { used(CGWindowID(w.windowNumber)) }; return }
        let app = AXUIElementCreateApplication(pid)
        AXUIElementSetMessagingTimeout(app, 0.2)
        if let w: AXUIElement = AXWindow.copy(app, kAXFocusedWindowAttribute), let id = WindowFinder.id(w) { used(id) }
        var o: AXObserver?
        guard AXObserverCreate(pid, { _, e, _, me in
            guard let me, let id = WindowFinder.id(e) else { return }
            Unmanaged<SwitcherController>.fromOpaque(me).takeUnretainedValue().used(id)
        }, &o) == .success, let o else { return }
        AXObserverAddNotification(o, app, kAXFocusedWindowChangedNotification as CFString, Unmanaged.passUnretained(self).toOpaque())
        CFRunLoopAddSource(CFRunLoopGetMain(), AXObserverGetRunLoopSource(o), .defaultMode)
        observer = o
    }

    // MARK: Keys

    func key(_ type: CGEventType, _ e: CGEvent) -> Bool {
        let code = e.getIntegerValueField(.keyboardEventKeycode), f = e.flags
        if type == .flagsChanged { if active, !sticky, !f.contains(flag) { release() }; return false }
        guard type == .keyDown else { return false }
        if active { act(SwitchBrain.step(key: code, shift: f.contains(.maskShift))); return true }
        guard config.enabled, let want = config.key.flag else { return false }
        let held = f.intersection([.maskCommand, .maskAlternate, .maskControl])
        guard held == want else { return false }
        // With ⌥ the key above Tab types accents, so there it only works once the switcher is open.
        guard code == 48 || (code == 50 && want == .maskCommand) else { return false }
        flag = want
        begin(sameApp: code == 50, back: f.contains(.maskShift), sticky: false)
        return true
    }

    func act(_ s: SwitchBrain.Step) {
        guard ready else {                                       // pressed again before the list was there
            switch s { case .next: steps += 1; case .back: steps -= 1; case .cancel: cancel(); case .pick: letGo = true; default: break }
            return
        }
        switch s {
        case .next: brain.move(1); Haptics.play(.switcher)
        case .back: brain.move(-1); Haptics.play(.switcher)
        case .up: brain.jump(-1, centres: grid.centres)
        case .down: brain.jump(1, centres: grid.centres)
        case .cancel: cancel()
        case .pick: pick()
        case .sameApp: brain.toggleSameApp(); place()
        case .close: if let w = brain.current { WindowFinder.close(w); recheck() }
        case .minimize: if let w = brain.current { WindowFinder.minimize(w, !w.minimized); brain.mark([w.id]) { $0.minimized.toggle() } }
        case .hide:
            if let w = brain.current, w.pid != getpid(), let a = NSRunningApplication(processIdentifier: w.pid) {
                if w.hidden { a.unhide() } else { a.hide() }
                brain.mark(Set(brain.all.filter { $0.pid == w.pid }.map(\.id))) { $0.hidden = !w.hidden }
            }
        case .quit: if let w = brain.current, w.pid != getpid() { NSRunningApplication(processIdentifier: w.pid)?.terminate(); recheck() }
        case .fullScreen: if let w = brain.current { end(); used(w.id); WindowFinder.fullScreen(w, !w.fullScreen) }
        case .nextScreen:
            let all = Self.order(NSScreen.screens)
            guard all.count > 1, let w = brain.current, !w.fullScreen, !w.minimized, let i = SwitchScreens.index(w.frame, all.map { AXWindow.toAX($0.frame) }) else { break }
            let n = (i + 1) % all.count, f = SwitchScreens.moved(w.frame, from: AXWindow.toAX(all[i].visibleFrame), to: AXWindow.toAX(all[n].visibleFrame))
            WindowFinder.place(w, f); brain.mark([w.id]) { $0.frame = f; $0.screen = n + 1 }; place()
        case .ignore: break
        }
    }
    /// Left to right, then top to bottom: how they are numbered.
    static func order(_ l: [NSScreen]) -> [NSScreen] { l.sorted { ($0.frame.minX, -$0.frame.maxY) < ($1.frame.minX, -$1.frame.maxY) } }

    // MARK: Opening and closing

    /// Without a key held: a gesture, a pad button or the page.
    func toggle() { if active { cancel() } else if config.enabled { begin(sameApp: false, back: false, sticky: true) } }

    private func begin(sameApp s: Bool, back: Bool, sticky k: Bool) {
        active = true; ready = false; letGo = false; sticky = k; sameApp = s; steps = back ? -1 : 1; run += 1
        let n = run
        watch?.invalidate()
        // The key coming up can go unseen (a password field takes the keyboard): look at the keyboard itself.
        if !k { let t = Timer(timeInterval: 0.08, repeats: true) { [weak self] _ in guard let self else { return }; if !CGEventSource.flagsState(.combinedSessionState).contains(self.flag) { self.release() } }; RunLoop.main.add(t, forMode: .common); watch = t }
        let c = config
        WindowFinder.shared.find { [weak self] found in
            guard let self, self.active, self.run == n else { return }
            self.fill(found, c)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in if let self, self.active, self.run == n, !self.ready { self.end() } }
    }

    static func filter(_ l: [SwitchWindow], _ c: SwitcherConfig, screens: [CGRect] = [], at: Int? = nil) -> [SwitchWindow] {
        l.filter { w in
            (c.minimized || !w.minimized) && (c.hidden || !w.hidden) && (w.fullScreen ? c.fullScreen : c.otherSpaces || !w.elsewhere)
                && (!c.thisScreen || screens.isEmpty || at == nil || SwitchScreens.index(w.frame, screens) == at)
        }
    }

    private func fill(_ found: WindowFinder.Found, _ c: SwitcherConfig) {
        let front = found.z.first { id in found.windows.contains { $0.id == id } }
        if let front { used(front) }
        let all = Self.order(NSScreen.screens), frames = all.map { AXWindow.toAX($0.frame) }
        let working = front.flatMap { id in found.windows.first { $0.id == id } }.flatMap { SwitchScreens.index($0.frame, frames) }.map { all[$0] }
        spots = Self.spots(c.place, working)
        let windows = all.count < 2 ? found.windows : found.windows.map { w in w.with { $0.screen = SwitchScreens.index(w.frame, frames).map { $0 + 1 } } }
        let l = SwitchBrain.order(Self.filter(windows, c, screens: frames, at: c.place == .all ? nil : spots.first.flatMap(all.firstIndex)), z: found.z, recent: recent)
        open(l, front: front != nil && l.first?.id == front)
        if c.previews { WindowPreviews.shared.take(l.map(\.id), live: Set(found.windows.map(\.id))) }
    }

    func open(_ l: [SwitchWindow], front: Bool) {
        guard !l.isEmpty else { end(); return }
        brain.open(l, sameApp: sameApp, front: front, steps: steps)
        ready = true
        if letGo { pick(); return }
        place()
        // A quick tap switches without anything flashing by.
        let n = run
        DispatchQueue.main.asyncAfter(deadline: .now() + (sticky ? 0 : 0.09)) { [weak self] in if let self, self.active, self.run == n { self.show() } }
    }

    private static func spots(_ p: SwitchPlace, _ working: NSScreen?) -> [NSScreen] {
        switch p {
        case .pointer: return [screen()].compactMap { $0 }
        case .window: return [working ?? screen()].compactMap { $0 }
        case .main: return [NSScreen.screens.first].compactMap { $0 }
        case .all: return NSScreen.screens
        }
    }
    private static func screen() -> NSScreen? { let m = NSEvent.mouseLocation; return NSScreen.screens.first { $0.frame.contains(m) } ?? NSScreen.main }

    private func place() {
        if spots.isEmpty { spots = [Self.screen()].compactMap { $0 } }
        guard !spots.isEmpty else { return }
        let room = CGSize(width: spots.map(\.visibleFrame.width).min()!, height: spots.map(\.visibleFrame.height).min()!), l = brain.shown
        grid = SwitchGrid.make(l.map { $0.frame.height > 0 ? $0.frame.width / $0.frame.height : 1.5 }, previews: config.previews && WindowPreviews.allowed, within: CGSize(width: room.width * 0.86 - 40, height: room.height * 0.8 - 90))
        if showing { for (p, s) in zip(panels, spots) { fit(p, s.visibleFrame) } }
    }
    private func fit(_ p: NSPanel, _ f: NSRect) {
        let s = NSSize(width: max(grid.size.width, 320) + SwitcherView.margin * 2, height: min(grid.size.height, f.height * 0.8 - 90) + SwitcherView.foot + SwitcherView.margin * 2)
        p.setFrame(NSRect(x: f.midX - s.width / 2, y: f.midY - s.height / 2, width: s.width, height: s.height), display: true)
    }

    private func show() {
        guard !spots.isEmpty else { return }
        func make() -> NSPanel {
            let p = NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
            p.isOpaque = false; p.backgroundColor = .clear; p.hasShadow = false; p.level = .popUpMenu; p.hidesOnDeactivate = false; p.isReleasedWhenClosed = false
            p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .transient, .ignoresCycle]; p.acceptsMouseMovedEvents = true
            return p
        }
        while panels.count < spots.count { panels.append(make()) }
        pointer = NSEvent.mouseLocation; showing = true
        for (p, s) in zip(panels, spots) {
            p.contentView = NSHostingView(rootView: SwitcherView(switcher: self))
            fit(p, s.visibleFrame)
            p.orderFrontRegardless()
            Alive.shared.open(p)
        }
        clicks = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in self?.cancel() }
    }

    /// The pointer only counts once it has moved: it may happen to rest where the panel opens.
    func hover(_ i: Int) { let m = NSEvent.mouseLocation; if hypot(m.x - pointer.x, m.y - pointer.y) > 4 { brain.select(i) } }
    func click(_ i: Int) { brain.select(i); pick() }

    func release() { guard active else { return }; if ready { pick() } else { letGo = true; watch?.invalidate() } }
    private func pick() { 
        let w = brain.current, here = spots.first
        end()
        guard let w else { return }
        used(w.id)
        // Moved before it comes forward, so it doesn't flash on the other screen.
        let all = Self.order(NSScreen.screens)
        if config.bring, config.place != .all, all.count > 1, !w.fullScreen, let here, let to = all.firstIndex(of: here), let i = SwitchScreens.index(w.frame, all.map { AXWindow.toAX($0.frame) }), i != to {
            let f = SwitchScreens.moved(w.frame, from: AXWindow.toAX(all[i].visibleFrame), to: AXWindow.toAX(here.visibleFrame))
            WindowFinder.place(w, f)
            if w.minimized || w.hidden || w.elsewhere { DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { WindowFinder.place(w, f) } }      // some apps only listen once they show
        }
        WindowFinder.focus(w)
    }
    func cancel() { if active { end() } }
    private func end() {
        active = false; ready = false; showing = false; run += 1
        watch?.invalidate(); watch = nil
        if let clicks { NSEvent.removeMonitor(clicks) }; clicks = nil
        for p in panels { p.leave { [weak self, weak p] in if self?.showing != true { p?.contentView = nil } } }
        spots = []
        if config.enabled, config.otherSpaces || config.fullScreen { WindowFinder.shared.lookFurther() }
    }

    /// After closing or quitting: what is really gone leaves the list (an app may still be asking to save).
    private func recheck() {
        let n = run
        for d in [0.25, 0.8, 2] { DispatchQueue.main.asyncAfter(deadline: .now() + d) { [weak self] in
            guard let self, self.run == n, self.ready else { return }
            WindowFinder.shared.find { found in
                guard self.run == n, self.ready else { return }
                let gone = Set(self.brain.all.map(\.id)).subtracting(found.windows.map(\.id))
                guard !gone.isEmpty else { return }
                self.brain.remove(gone)
                if self.brain.all.isEmpty { self.end() } else { self.place() }
            }
        } }
    }

    // MARK: Pictures for the README

    static func demo() -> [SwitchWindow] {
        func icon(_ id: String) -> NSImage? { NSWorkspace.shared.urlForApplication(withBundleIdentifier: id).map { NSWorkspace.shared.icon(forFile: $0.path) } }
        let l: [(String, String, String, CGFloat, CGFloat)] = [("Weekend in Kampot", "Safari", "com.apple.Safari", 1400, 900), ("Packing list", "Notes", "com.apple.Notes", 900, 700), ("Beach", "Photos", "com.apple.Photos", 1300, 840), ("December", "Calendar", "com.apple.iCal", 1200, 820),
            ("Downloads", "Finder", "com.apple.finder", 920, 540), ("Budget", "TextEdit", "com.apple.TextEdit", 640, 800), ("Route", "Maps", "com.apple.Maps", 1200, 760), ("Tickets", "Preview", "com.apple.Preview", 700, 860)]
        return l.enumerated().map { i, w in SwitchWindow(id: CGWindowID(i + 1), pid: pid_t(1000 + i), title: w.0, app: w.1, icon: icon(w.2), frame: CGRect(x: 0, y: 0, width: w.3, height: w.4), minimized: i == 5, fullScreen: i == 6, screen: i % 3 == 2 ? 2 : 1) }
    }
    /// Made-up pages in Tactile's colours, for the pictures.
    static func demoPictures() -> [CGWindowID: NSImage] {
        let looks: [[NSColor]] = [[.init(Dawn.sky), .init(Dawn.cream)], [.white, .init(Dawn.cream)], [.init(Dawn.tangerine), .init(Dawn.amber)], [.white, .white], [.init(white: 0.97, alpha: 1), .white], [.white, .white], [.init(Dawn.sky), .init(Dawn.amber)], [.init(Dawn.amber), .init(Dawn.cream)]]
        return Dictionary(uniqueKeysWithValues: demo().enumerated().map { i, w in
            let s = NSSize(width: w.frame.width / 2.4, height: w.frame.height / 2.4)
            return (w.id, NSImage(size: s, flipped: true) { r in
                NSGradient(colors: looks[i])?.draw(in: r, angle: 70)
                NSColor(white: 0.93, alpha: 1).setFill(); NSRect(x: 0, y: 0, width: s.width, height: 22).fill()
                for (n, c) in [NSColor.systemRed, .systemYellow, .systemGreen].enumerated() { c.setFill(); NSBezierPath(ovalIn: NSRect(x: 8 + CGFloat(n) * 13, y: 7, width: 8, height: 8)).fill() }
                func bar(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ c: NSColor) { c.setFill(); NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: h), xRadius: min(h, 14) / 2, yRadius: min(h, 14) / 2).fill() }
                let ink = NSColor(Dawn.ink), pale = NSColor(white: 0, alpha: 0.13)
                switch i {
                case 3: for a in 0..<7 { for b in 0..<5 { bar(16 + CGFloat(a) * (s.width - 32) / 7, 58 + CGFloat(b) * (s.height - 74) / 5, (s.width - 32) / 7 - 5, (s.height - 74) / 5 - 5, (a + b * 3) % 5 == 0 ? NSColor(Dawn.amber) : NSColor(white: 0, alpha: 0.06)) } }; bar(16, 34, 110, 14, ink)
                case 2, 6: bar(s.width * 0.2, s.height * 0.62, s.width * 0.6, 26, NSColor(white: 1, alpha: 0.75)); bar(s.width * 0.42, s.height * 0.3, 64, 64, NSColor(Dawn.cream))
                default: bar(20, 44, s.width * 0.55, 20, ink); for n in 0..<Int((s.height - 90) / 20) { bar(20, 82 + CGFloat(n) * 20, (s.width - 40) * [1, 0.86, 0.94, 0.6][n % 4], 8, pale) }
                }
                return true
            })
        })
    }
    func showDemo() { active = true; sticky = true; steps = 1; sameApp = false; run += 1; open(Self.demo(), front: true) }
}

// MARK: - The panel

struct SwitcherView: View {
    @ObservedObject var switcher: SwitcherController
    @ObservedObject private var previews = WindowPreviews.shared
    static let margin: CGFloat = 40, foot: CGFloat = 34

    var body: some View {
        let l = switcher.brain.shown, g = switcher.grid
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: SwitchGrid.gap) {
                        ForEach(g.rows, id: \.self) { row in
                            HStack(spacing: SwitchGrid.gap) {
                                ForEach(row, id: \.self) { i in
                                    if l.indices.contains(i), g.tile.indices.contains(i) {
                                        SwitchTile(window: l[i], image: previews.images[l[i].id], size: g.tile[i], on: i == switcher.brain.selection, big: ConfigStore.shared.config.switcher.previews && WindowPreviews.allowed)
                                            .onContinuousHover { if case .active = $0 { switcher.hover(i) } }
                                            .onTapGesture { switcher.click(i) }.id(l[i].id)
                                    }
                                }
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .scrollIndicators(.never).scrollBounceBehavior(.basedOnSize)
                .onChange(of: switcher.brain.selection) { if let w = switcher.brain.current { proxy.scrollTo(w.id) } }
            }
            if let w = switcher.brain.current {
                Text(w.title.isEmpty || w.title == w.app ? w.app : "\(w.app): \(w.title)").font(.system(size: 13, weight: .semibold)).lineLimit(1).truncationMode(.middle).foregroundStyle(.secondary)
                    .frame(height: Self.foot, alignment: .bottom)
            }
        }
        .padding(16).panelGlass(32).shadow(color: .black.opacity(0.28), radius: 16, y: 6).padding(Self.margin - 16)
    }
}

private struct SwitchTile: View {
    let window: SwitchWindow
    let image: NSImage?
    let size: CGSize
    let on: Bool
    let big: Bool

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                if big, let image {
                    Image(nsImage: image).resizable().scaledToFit().clipShape(RoundedRectangle(cornerRadius: corner(9), style: .continuous)).shadow(color: .black.opacity(0.25), radius: 5, y: 2)
                } else if let icon = window.icon {
                    Image(nsImage: icon).resizable().interpolation(.high).scaledToFit().frame(maxWidth: 84, maxHeight: 84)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity).opacity(window.minimized || window.hidden ? 0.6 : 1)
            HStack(spacing: 6) {
                if big, image != nil, let icon = window.icon { Image(nsImage: icon).resizable().frame(width: 20, height: 20) }
                Text(window.name).font(.system(size: 12, weight: .semibold)).lineLimit(1).truncationMode(.tail)
                if let n = window.screen { Text("\(n)").font(.system(size: 9.5, weight: .bold, design: .rounded)).foregroundStyle(.secondary).padding(.horizontal, 5).frame(height: 14).overlay(RoundedRectangle(cornerRadius: corner(3.5)).strokeBorder(.secondary, lineWidth: 1.2)).help("Screen \(n)") }
                if let b = window.badge { Image(systemName: b).font(.system(size: 9, weight: .bold)).foregroundStyle(.secondary) }
            }
            .frame(height: 20)
        }
        .padding(10).frame(width: size.width, height: size.height)
        .background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(on ? Dawn.tangerine.opacity(0.42) : .clear))
        .overlay(RoundedRectangle(cornerRadius: corner(18), style: .continuous).strokeBorder(on ? Dawn.tangerine : .clear, lineWidth: 2))
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore).accessibilityLabel("\(window.app), \(window.name)").accessibilityAddTraits(on ? [.isButton, .isSelected] : .isButton)
    }
}

// MARK: - Page

struct SwitcherPage: View {
    @ObservedObject var store: ConfigStore
    @State private var allowed = WindowPreviews.allowed
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    private let keys: [(String, String)] = [("Tab  →", "Next"), ("⇧Tab  ←", "Back"), ("`", "This app only"), ("W", "Close"), ("M", "Minimise"), ("H", "Hide"), ("↑ ↓", "Rows"), ("↩", "Switch"), ("Q", "Quit"), ("F", "Full screen"), ("D", "Next screen"), ("Esc", "Never mind")]

    var body: some View {
        PageForm(heroHeight: 212) {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    Text(store.config.switcher.key == .none ? "Pick a shortcut" : store.config.switcher.key.label).font(.giant(34))
                    Spacer()
                    Button("Open") { SwitcherController.shared.toggle() }.buttonStyle(.borderedProminent).controlSize(.large).disabled(!store.config.switcher.enabled)
                }
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10) {
                    ForEach(keys, id: \.0) { k, name in
                        HStack { Text(k).fontWeight(.semibold); Spacer(minLength: 4); Text(name).font(.system(size: 11)).foregroundStyle(.white.faint(0.55)) }
                            .font(.system(size: 12.5)).lineLimit(1).padding(.horizontal, 12).frame(height: 32).background(Pill().fill(.white.opacity(0.1)))
                    }
                }
            }
            .padding(.horizontal, 8)
        } content: {
            Section {
                Toggle("Switcher", isOn: $store.config.switcher.enabled)
                Picker("Shortcut", selection: $store.config.switcher.key) { ForEach(SwitchKey.allCases) { Text($0.label).tag($0) } }
            } footer: { Footnote("Hold the first key, press Tab until you reach the window, and let go. A quick tap goes back to the last window.") }
            Section {
                Toggle("Show a picture of each window", isOn: $store.config.switcher.previews)
                if store.config.switcher.previews, !allowed {
                    LabeledContent("Needs Screen Recording") { Button("Allow…") { if !CGRequestScreenCaptureAccess(), let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture") { NSWorkspace.shared.open(u) } } }
                }
            } footer: { Footnote("Pictures stay in memory and are never saved. Without them you get big icons.") }
            Section {
                Toggle("Minimised windows", isOn: $store.config.switcher.minimized)
                Toggle("Windows of hidden apps", isOn: $store.config.switcher.hidden)
                Toggle("Full screen windows", isOn: $store.config.switcher.fullScreen)
                Toggle("Windows on other Spaces", isOn: $store.config.switcher.otherSpaces)
            } header: { Text("Show") }
            Section {
                Picker("Open on", selection: $store.config.switcher.place) { ForEach(SwitchPlace.allCases) { Text($0.label).tag($0) } }
                Toggle("Only windows on that screen", isOn: $store.config.switcher.thisScreen).disabled(store.config.switcher.place == .all)
                Toggle("Bring the window to that screen", isOn: $store.config.switcher.bring).disabled(store.config.switcher.place == .all)
            } header: { Text("Several screens") } footer: { Footnote("Windows carry the number of their screen, counted from the left. A full screen window stays on its own screen.") }
        }
        .onReceive(timer) { _ in allowed = WindowPreviews.allowed }
    }
}
