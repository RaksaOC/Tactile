import AppKit
import Combine
import SwiftUI

// MARK: - Animation & system tweaks (macOS defaults keys)

struct Tweak: Identifiable {
    enum Restart: String { case none, dock, finder, apps }
    struct Write { let domain: String; let key: String; let value: Any }

    let id: String
    let title: String
    let detail: String
    let group: String
    let writes: [Write]
    let restart: Restart

    static let all: [Tweak] = [
        Tweak(id: "missionControl", title: "Fast Mission Control", detail: "The Mission Control zoom takes a tenth of a second.",
              group: "Spaces & Mission Control", writes: [Write(domain: "com.apple.dock", key: "expose-animation-duration", value: 0.1)], restart: .dock),
        Tweak(id: "dockHide", title: "Instant Dock auto-hide", detail: "No delay before the hidden Dock appears, and it slides in fast.",
              group: "Dock", writes: [Write(domain: "com.apple.dock", key: "autohide-delay", value: 0.0),
                                      Write(domain: "com.apple.dock", key: "autohide-time-modifier", value: 0.15)], restart: .dock),
        Tweak(id: "launchBounce", title: "No bouncing icons", detail: "Apps don't bounce in the Dock while they open.",
              group: "Dock", writes: [Write(domain: "com.apple.dock", key: "launchanim", value: false)], restart: .dock),
        Tweak(id: "minimizeScale", title: "Quick minimize", detail: "Use the fast Scale effect instead of Genie.",
              group: "Dock", writes: [Write(domain: "com.apple.dock", key: "mineffect", value: "scale")], restart: .dock),
        Tweak(id: "dimHidden", title: "Dim hidden apps in the Dock", detail: "Apps hidden with ⌘H show a faded icon.",
              group: "Dock", writes: [Write(domain: "com.apple.dock", key: "showhidden", value: true)], restart: .dock),
        Tweak(id: "windowAnim", title: "No window open and close animations", detail: "New windows appear instantly instead of zooming in.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "NSAutomaticWindowAnimationsEnabled", value: false)], restart: .apps),
        Tweak(id: "resizeTime", title: "Instant sheets and resizing", detail: "Save dialogs and window resizes snap instead of animating.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "NSWindowResizeTime", value: 0.001)], restart: .apps),
        Tweak(id: "dragAnywhere", title: "Drag windows from anywhere with ⌃⌘", detail: "Hold Control and Command and drag any part of a window to move it.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "NSWindowShouldDragOnGesture", value: true)], restart: .apps),
        Tweak(id: "quickLook", title: "Instant Quick Look", detail: "The Quick Look panel opens without zooming.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "QLPanelAnimationDuration", value: 0.0)], restart: .apps),
        Tweak(id: "toolbarHover", title: "No toolbar title delay", detail: "Window title menus react straight away on hover.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "NSToolbarTitleViewRolloverDelay", value: 0.0)], restart: .apps),
        Tweak(id: "scrollAnim", title: "No animated page scrolling", detail: "Page Up/Down and Space jump instead of gliding.",
              group: "Windows", writes: [Write(domain: "NSGlobalDomain", key: "NSScrollAnimationEnabled", value: false)], restart: .apps),
        Tweak(id: "finderAnim", title: "No Finder animations", detail: "Get Info windows and folder opening are instant.",
              group: "Finder", writes: [Write(domain: "com.apple.finder", key: "DisableAllAnimations", value: true)], restart: .finder),
        Tweak(id: "keyRepeat", title: "Hold a key to repeat it", detail: "Holding a letter repeats it instead of showing the accent menu.",
              group: "Keyboard", writes: [Write(domain: "NSGlobalDomain", key: "ApplePressAndHoldEnabled", value: false)], restart: .apps),
    ]
}

final class TweakStore: ObservableObject {
    static let shared = TweakStore()
    @Published private(set) var enabled: Set<String> = []
    @Published var pendingRestart: Set<Tweak.Restart> = []

    init() { refresh() }

    func refresh() {
        enabled = Set(Tweak.all.filter { t in t.writes.allSatisfy { Self.matches(Self.read($0.domain, $0.key), $0.value) } }.map(\.id))
    }

    func set(_ t: Tweak, _ on: Bool) {
        for w in t.writes {
            if on {
                let (flag, value): (String, String) = {
                    switch w.value {
                    case let b as Bool: return ("-bool", b ? "true" : "false")
                    case let d as Double: return ("-float", String(d))
                    case let s as String: return ("-string", s)
                    default: return ("-string", "\(w.value)")
                    }
                }()
                Self.defaults(["write", w.domain, w.key, flag, value])
            } else {
                Self.defaults(["delete", w.domain, w.key])
            }
        }
        refresh()
        if t.restart != .none { pendingRestart.insert(t.restart) }
    }

    func restart(_ r: Tweak.Restart) {
        switch r {
        case .dock: Self.run("/usr/bin/killall", ["Dock"])
        case .finder: Self.run("/usr/bin/killall", ["Finder"])
        default: break
        }
        pendingRestart.remove(r)
    }

    func resetAll() {
        for t in Tweak.all where enabled.contains(t.id) { set(t, false) }
    }

    private static func read(_ domain: String, _ key: String) -> Any? {
        let app = domain == "NSGlobalDomain" ? kCFPreferencesAnyApplication : domain as CFString
        CFPreferencesAppSynchronize(app)
        return CFPreferencesCopyAppValue(key as CFString, app)
    }

    private static func matches(_ current: Any?, _ wanted: Any) -> Bool {
        guard let current else { return false }
        switch wanted {
        case let b as Bool: return (current as? NSNumber)?.boolValue == b
        case let d as Double: return abs(((current as? NSNumber)?.doubleValue ?? -999) - d) < 0.0001
        case let s as String: return (current as? String) == s
        default: return false
        }
    }

    private static func defaults(_ args: [String]) { run("/usr/bin/defaults", args) }

    private static func run(_ path: String, _ args: [String]) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: path)
        p.arguments = args
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        try? p.run()
        p.waitUntilExit()
    }
}

// MARK: - Gesture haptics

/// Watches the trackpad and answers what fingers do with the pattern chosen for it, and gives the pad its texture.
final class GestureHaptics {
    static let shared = GestureHaptics()

    private struct Track { var start: CGPoint; var startSpread: Double; var fired: Bool; var at: Double; var most: Int }
    private var track: Track?
    private var scrollAnchor: CGFloat?
    private var fingers = 0
    private var walker = TextureWalker()
    private var lastFrame = 0.0
    private var observers: [NSObjectProtocol] = []
    private var monitors: [Any] = []
    private var dragging = false
    private var plugged: Bool?
    private var cancellables = Set<AnyCancellable>()
    private var config: GestureHapticsConfig { ConfigStore.shared.config.gestures }

    func start() {
        MultitouchMonitor.shared.onGestureFrame = { [weak self] t in self?.frame(t) }
        let ws = NSWorkspace.shared.notificationCenter
        observers.append(ws.addObserver(forName: NSWorkspace.activeSpaceDidChangeNotification, object: nil, queue: .main) { _ in Haptics.play(.space) })
        observers.append(ws.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { _ in Haptics.play(.app) })
        PortMonitor.shared.$battery.map(\.external).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            if let was = self?.plugged, was != on { Haptics.play(on ? .plugIn : .unplug) }
            self?.plugged = on
        }.store(in: &cancellables)
        ConfigStore.shared.$config.map(\.gestures).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            MultitouchMonitor.shared.gestureListening = c.enabled
            HapticPlayer.shared.keepBeat(nil)
            self?.listen(c.enabled)
        }.store(in: &cancellables)
    }

    /// Clicks and drags, wherever they happen. Only that they happen is used, not what is clicked.
    private func listen(_ on: Bool) {
        if !on { monitors.forEach(NSEvent.removeMonitor); monitors = []; return }
        guard monitors.isEmpty else { return }
        let mask: NSEvent.EventTypeMask = [.leftMouseDown, .leftMouseUp, .rightMouseDown, .leftMouseDragged]
        let hear: (NSEvent) -> Void = { [weak self] e in
            guard let self, self.fingers > 0 else { return } // a mouse click has nothing to do with the trackpad
            switch e.type {
            case .leftMouseDown: self.dragging = false; Haptics.play(.press)
            case .rightMouseDown: Haptics.play(.rightClick)
            case .leftMouseDragged: if !self.dragging { self.dragging = true; Haptics.play(.dragStart) }
            case .leftMouseUp: Haptics.play(self.dragging ? .dragDrop : .release); self.dragging = false
            default: break
            }
        }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: mask, handler: hear) { monitors.append(m) }
        if let m = NSEvent.addLocalMonitorForEvents(matching: mask, handler: { hear($0); return $0 }) { monitors.append(m) }
    }

    private func frame(_ touches: [PadTouch]) {
        let c = config
        guard c.enabled else { return }
        let now = CACurrentMediaTime(), dt = now - lastFrame
        lastFrame = now
        let down = touches.filter(\.isDown)
        if down.count > fingers { if down.count == 1 { Haptics.play(.touch) } else if down.count == 2 { Haptics.play(.twoTouch) } }
        if down.count != fingers { walker.lift(); fingers = down.count }
        feel(down, c, dt)
        gestures(down, c, now)
    }

    private func feel(_ down: [PadTouch], _ c: GestureHapticsConfig, _ dt: Double) {
        let on = c.texture != .off && (down.count == 1 || (down.count == 2 && c.textureTwoFingers))
        if let beat = c.texture.beat {
            HapticPlayer.shared.keepBeat(on ? beat / max(c.textureSpacing > 1 ? 1 / c.textureSpacing : 2 - c.textureSpacing, 0.3) : nil, c.textureStrength > 0.7 ? HapticPattern.firm : c.textureStrength > 0.35 ? HapticPattern.mid : HapticPattern.tick)
            return
        }
        guard on, let t = down.first else { return }
        let p = CGPoint(x: t.x * MultitouchMonitor.shared.aspect, y: t.y)
        if let id = walker.move(to: p, dt: dt, texture: c.texture, spacing: c.textureSpacing, strength: c.textureStrength) { HapticPlayer.shared.bump(id) }
    }

    private func gestures(_ down: [PadTouch], _ c: GestureHapticsConfig, _ now: Double) {
        let aspect = Double(MultitouchMonitor.shared.aspect)
        if down.count >= 3 {
            let cx = down.map(\.x).reduce(0, +) / CGFloat(down.count)
            let cy = down.map(\.y).reduce(0, +) / CGFloat(down.count)
            let spread = down.map { hypot(Double($0.x - cx) * aspect, Double($0.y - cy)) }.reduce(0, +) / Double(down.count)
            if track == nil || track!.most < down.count && !track!.fired {
                track = Track(start: CGPoint(x: cx, y: cy), startSpread: max(spread, 0.001), fired: false, at: track?.at ?? now, most: down.count)
            }
            guard var t = track, !t.fired else { return }
            let dx = Double(cx - t.start.x) * aspect, dy = Double(cy - t.start.y)
            let ratio = spread / t.startSpread
            if down.count >= 4, ratio < 0.62 {
                Haptics.play(.pinch); t.fired = true
            } else if down.count >= 4, ratio > 1.55 {
                Haptics.play(.spread); t.fired = true
            } else if max(abs(dx), abs(dy)) > c.swipeDistance {
                Haptics.play(abs(dy) > abs(dx) ? (dy > 0 ? .swipeUp : .swipeDown) : (dx > 0 ? .swipeRight : .swipeLeft))
                t.fired = true
            }
            track = t
            scrollAnchor = nil
        } else if down.count == 2, track == nil, c[.scroll] != .off {
            let cy = (down[0].y + down[1].y) / 2
            if let a = scrollAnchor {
                if abs(cy - a) >= CGFloat(c.scrollTickSpacing) { Haptics.play(.scroll); scrollAnchor = cy }
            } else {
                scrollAnchor = cy
            }
        } else if down.count <= 1 {
            if let t = track, !t.fired, t.most == 3, now - t.at < 0.3 { Haptics.play(.threeTap) }
            track = nil
            scrollAnchor = nil
        }
    }
}

// MARK: - Page

struct TweaksPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var tweaks = TweakStore.shared

    private var groups: [String] {
        var seen: [String] = []
        for t in Tweak.all where !seen.contains(t.group) { seen.append(t.group) }
        return seen
    }

    var body: some View {
        PageForm(heroHeight: 90) {
            HStack(spacing: 20) {
                Image(systemName: "hare.fill").font(.system(size: 34)).foregroundStyle(Dawn.tangerine)
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(tweaks.enabled.count) of \(Tweak.all.count) speed-ups on").font(.system(size: 22, weight: .bold, design: .rounded)).foregroundStyle(.white)
                    Text("Snappier macOS, plus a tap under your fingers for every gesture").font(.callout).foregroundStyle(.white.faint(0.7))
                }
                Spacer()
                ForEach(Array(tweaks.pendingRestart).sorted(by: { $0.rawValue < $1.rawValue }), id: \.self) { r in
                    if r == .dock || r == .finder {
                        Button("Restart \(r == .dock ? "Dock" : "Finder")") { tweaks.restart(r) }.buttonStyle(.borderedProminent)
                    }
                }
            }
            .padding(.horizontal, 8)
        } content: {
            ForEach(groups, id: \.self) { g in
                Section {
                    ForEach(Tweak.all.filter { $0.group == g }) { t in
                        Toggle(isOn: Binding(get: { tweaks.enabled.contains(t.id) }, set: { tweaks.set(t, $0) })) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(t.title)
                                Text(t.detail).font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                    if g == "Spaces & Mission Control" {
                        LabeledContent("Switch Spaces with a quick fade") {
                            Button("Open Reduce Motion…") {
                                NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Display")!)
                            }
                        }
                    }
                } header: { Text(g) }
            }
            Section {
                if tweaks.pendingRestart.contains(.apps) {
                    Text("Window and keyboard changes apply to apps as you reopen them.").font(.caption).foregroundStyle(.secondary)
                }
                Button("Turn all speed-ups off") { tweaks.resetAll() }
            } footer: {
                Footnote("Each switch writes or removes one standard macOS setting (defaults), so turning it off puts macOS back exactly as it was.")
            }

            Section {
                LabeledContent("Taps and textures for every gesture") { Button("Haptics & Keyboard") { MainWindow.shared.show(.haptics) } }
            }
        }
    }
}
