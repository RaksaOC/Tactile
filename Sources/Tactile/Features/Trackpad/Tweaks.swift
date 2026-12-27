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

enum HapticStrength: String, Codable, CaseIterable, Identifiable {
    case off, light, medium, strong
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    func fire() {
        switch self {
        case .off: break
        case .light: Haptics.weak()
        case .medium: Haptics.medium()
        case .strong: Haptics.strong()
        }
    }
}

struct GestureHapticsConfig: Codable, Equatable {
    var enabled = false
    var swipeUp: HapticStrength = .medium      // Mission Control
    var swipeDown: HapticStrength = .medium    // App Exposé
    var swipeSideways: HapticStrength = .medium   // switch Space / full-screen app
    var pinch: HapticStrength = .medium        // Launchpad / Apps
    var spread: HapticStrength = .medium       // Show Desktop
    var spaceChanged: HapticStrength = .off
    var appSwitched: HapticStrength = .off
    var scrollTicks: HapticStrength = .off
    var scrollTickSpacing: Double = 0.08
    var swipeDistance: Double = 0.16
}

/// Watches raw trackpad touches for system gestures and answers them with a tap,
/// like a detent: Mission Control, App Exposé, Spaces, Launchpad, Show Desktop, and scroll ticks.
final class GestureHaptics {
    static let shared = GestureHaptics()

    private struct Track { var start: CGPoint; var startSpread: Double; var fired: Bool }
    private var track: Track?
    private var scrollAnchor: CGFloat?
    private var observers: [NSObjectProtocol] = []
    private var cancellables = Set<AnyCancellable>()
    private var config: GestureHapticsConfig { ConfigStore.shared.config.gestures }

    func start() {
        MultitouchMonitor.shared.onGestureFrame = { [weak self] t in self?.frame(t) }
        let ws = NSWorkspace.shared.notificationCenter
        observers.append(ws.addObserver(forName: NSWorkspace.activeSpaceDidChangeNotification, object: nil, queue: .main) { [weak self] _ in
            guard let c = self?.config, c.enabled else { return }
            c.spaceChanged.fire()
        })
        observers.append(ws.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { [weak self] _ in
            guard let c = self?.config, c.enabled else { return }
            c.appSwitched.fire()
        })
        ConfigStore.shared.$config.map(\.gestures).removeDuplicates().receive(on: RunLoop.main).sink { c in
            MultitouchMonitor.shared.gestureListening = c.enabled
        }.store(in: &cancellables)
    }

    private func frame(_ touches: [PadTouch]) {
        let c = config
        guard c.enabled else { return }
        let down = touches.filter(\.isDown)
        let aspect = Double(MultitouchMonitor.shared.aspect)
        if down.count >= 3 {
            let cx = down.map(\.x).reduce(0, +) / CGFloat(down.count)
            let cy = down.map(\.y).reduce(0, +) / CGFloat(down.count)
            let spread = down.map { hypot(Double($0.x - cx) * aspect, Double($0.y - cy)) }.reduce(0, +) / Double(down.count)
            if track == nil { track = Track(start: CGPoint(x: cx, y: cy), startSpread: max(spread, 0.001), fired: false) }
            guard var t = track, !t.fired else { return }
            let dx = Double(cx - t.start.x) * aspect, dy = Double(cy - t.start.y)
            let ratio = spread / t.startSpread
            if down.count >= 4, ratio < 0.62 {
                c.pinch.fire(); t.fired = true
            } else if down.count >= 4, ratio > 1.55 {
                c.spread.fire(); t.fired = true
            } else if max(abs(dx), abs(dy)) > c.swipeDistance {
                if abs(dy) > abs(dx) { (dy > 0 ? c.swipeUp : c.swipeDown).fire() } else { c.swipeSideways.fire() }
                t.fired = true
            }
            track = t
            scrollAnchor = nil
        } else if down.count == 2, track == nil, c.scrollTicks != .off {
            let cy = (down[0].y + down[1].y) / 2
            if let a = scrollAnchor {
                if abs(cy - a) >= CGFloat(c.scrollTickSpacing) {
                    c.scrollTicks.fire()
                    scrollAnchor = cy
                }
            } else {
                scrollAnchor = cy
            }
        } else if down.count <= 1 {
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
                Image(systemName: "hare.fill").font(.system(size: 34)).foregroundStyle(.orange)
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(tweaks.enabled.count) of \(Tweak.all.count) speed-ups on").font(.system(size: 22, weight: .bold, design: .rounded)).foregroundStyle(.white)
                    Text("Snappier macOS, plus a tap under your fingers for every gesture").font(.callout).foregroundStyle(.white.opacity(0.7))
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
                Toggle("Tap the trackpad for system gestures", isOn: $store.config.gestures.enabled)
                strength("Swipe up (Mission Control)", $store.config.gestures.swipeUp)
                strength("Swipe down (App Exposé)", $store.config.gestures.swipeDown)
                strength("Swipe sideways (Spaces)", $store.config.gestures.swipeSideways)
                strength("Pinch with four fingers (Apps)", $store.config.gestures.pinch)
                strength("Spread four fingers (Show Desktop)", $store.config.gestures.spread)
                strength("Two-finger scroll ticks", $store.config.gestures.scrollTicks)
                if store.config.gestures.scrollTicks != .off {
                    SliderRow(title: "Tick spacing", value: $store.config.gestures.scrollTickSpacing, range: 0.03...0.2) { String(format: "%.0f%% of the pad", $0 * 100) }
                }
                strength("Space changed", $store.config.gestures.spaceChanged)
                strength("Switched app", $store.config.gestures.appSwitched)
                SliderRow(title: "Swipe distance before the tap", value: $store.config.gestures.swipeDistance, range: 0.06...0.35) { String(format: "%.0f%%", $0 * 100) }
            } header: { Text("Gesture haptics") } footer: {
                Footnote("Three- and four-finger swipes get a click the moment they commit, like a detent. Haptics can only be felt while a finger is on the trackpad.")
            }
        }
    }

    private func strength(_ title: String, _ b: Binding<HapticStrength>) -> some View {
        Picker(title, selection: b) {
            ForEach(HapticStrength.allCases) { Text($0.label).tag($0) }
        }
    }
}
