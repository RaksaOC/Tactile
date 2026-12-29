import AppKit
import ApplicationServices
import Carbon.HIToolbox
import Combine
import SwiftUI

// MARK: - Config

struct WindowsConfig: Codable, Equatable {
    var shortcuts = true
    /// Drag a window to the top of the screen to get the layouts bar.
    var snapLayouts = true
    /// Drag to a screen edge or corner for halves, quarters and full screen.
    var edgeSnap = true
    /// After snapping into a layout, offer the other windows for the empty zones.
    var snapAssist = true
    /// Pressing a half/third shortcut again cycles ½ → ⅔ → ⅓.
    var cycleSizes = true
    /// Pressing it again goes on to the next screen instead.
    var flow = true
    /// Dragging a snapped window away gives it back its old size.
    var restoreOnDrag = true
    var gap: Double = 0
}

// MARK: - Layout templates (unit rects, origin top-left)

struct SnapLayout: Identifiable {
    let id: Int
    let name: String
    let zones: [CGRect]

    static let all: [SnapLayout] = [
        SnapLayout(id: 0, name: "Halves", zones: [r(0, 0, 0.5, 1), r(0.5, 0, 0.5, 1)]),
        SnapLayout(id: 1, name: "Two-thirds", zones: [r(0, 0, 2.0 / 3, 1), r(2.0 / 3, 0, 1.0 / 3, 1)]),
        SnapLayout(id: 2, name: "Thirds", zones: [r(0, 0, 1.0 / 3, 1), r(1.0 / 3, 0, 1.0 / 3, 1), r(2.0 / 3, 0, 1.0 / 3, 1)]),
        SnapLayout(id: 3, name: "Wide centre", zones: [r(0, 0, 0.25, 1), r(0.25, 0, 0.5, 1), r(0.75, 0, 0.25, 1)]),
        SnapLayout(id: 4, name: "Main and stack", zones: [r(0, 0, 0.5, 1), r(0.5, 0, 0.5, 0.5), r(0.5, 0.5, 0.5, 0.5)]),
        SnapLayout(id: 5, name: "Quarters", zones: [r(0, 0, 0.5, 0.5), r(0.5, 0, 0.5, 0.5), r(0, 0.5, 0.5, 0.5), r(0.5, 0.5, 0.5, 0.5)]),
    ]

    private static func r(_ x: Double, _ y: Double, _ w: Double, _ h: Double) -> CGRect { CGRect(x: x, y: y, width: w, height: h) }

    /// Portrait screens get the same layouts stacked top to bottom.
    func zones(portrait: Bool) -> [CGRect] {
        portrait ? zones.map { CGRect(x: $0.minY, y: $0.minX, width: $0.height, height: $0.width) } : zones
    }
}

// MARK: - Actions & shortcuts

enum WinAction: String, CaseIterable, Identifiable {
    case leftHalf, rightHalf, topHalf, bottomHalf
    case topLeft, topRight, bottomLeft, bottomRight
    case firstThird, centerThird, lastThird, firstTwoThirds, lastTwoThirds
    case maximize, center, restore, larger, smaller
    case nextDisplay, previousDisplay, layouts

    var id: String { rawValue }

    var label: String {
        switch self {
        case .leftHalf: return "Left half"
        case .rightHalf: return "Right half"
        case .topHalf: return "Top half"
        case .bottomHalf: return "Bottom half"
        case .topLeft: return "Top left quarter"
        case .topRight: return "Top right quarter"
        case .bottomLeft: return "Bottom left quarter"
        case .bottomRight: return "Bottom right quarter"
        case .firstThird: return "First third"
        case .centerThird: return "Centre third"
        case .lastThird: return "Last third"
        case .firstTwoThirds: return "First two-thirds"
        case .lastTwoThirds: return "Last two-thirds"
        case .maximize: return "Maximise"
        case .center: return "Centre"
        case .restore: return "Restore"
        case .larger: return "Larger"
        case .smaller: return "Smaller"
        case .nextDisplay: return "Next display"
        case .previousDisplay: return "Previous display"
        case .layouts: return "Show snap layouts"
        }
    }

    var keyCode: Int {
        switch self {
        case .leftHalf: return kVK_LeftArrow
        case .rightHalf: return kVK_RightArrow
        case .topHalf: return kVK_UpArrow
        case .bottomHalf: return kVK_DownArrow
        case .topLeft: return kVK_ANSI_U
        case .topRight: return kVK_ANSI_I
        case .bottomLeft: return kVK_ANSI_J
        case .bottomRight: return kVK_ANSI_K
        case .firstThird: return kVK_ANSI_D
        case .centerThird: return kVK_ANSI_F
        case .lastThird: return kVK_ANSI_G
        case .firstTwoThirds: return kVK_ANSI_E
        case .lastTwoThirds: return kVK_ANSI_T
        case .maximize: return kVK_Return
        case .center: return kVK_ANSI_C
        case .restore: return kVK_Delete
        case .larger: return kVK_ANSI_Equal
        case .smaller: return kVK_ANSI_Minus
        case .nextDisplay: return kVK_RightArrow
        case .previousDisplay: return kVK_LeftArrow
        case .layouts: return kVK_ANSI_Z
        }
    }

    var usesCommand: Bool { self == .nextDisplay || self == .previousDisplay }

    var shortcut: String {
        let key: String = {
            switch self {
            case .leftHalf, .previousDisplay: return "←"
            case .rightHalf, .nextDisplay: return "→"
            case .topHalf: return "↑"
            case .bottomHalf: return "↓"
            case .maximize: return "↩"
            case .restore: return "⌫"
            case .larger: return "="
            case .smaller: return "−"
            default:
                let map: [WinAction: String] = [.topLeft: "U", .topRight: "I", .bottomLeft: "J", .bottomRight: "K", .firstThird: "D",
                                                 .centerThird: "F", .lastThird: "G", .firstTwoThirds: "E", .lastTwoThirds: "T", .center: "C", .layouts: "Z"]
                return map[self] ?? "?"
            }
        }()
        return (usesCommand ? "⌃⌥⌘" : "⌃⌥") + key
    }

    /// Target rect in units of the screen's visible frame (origin top-left), if it is a fixed position.
    var unit: CGRect? {
        switch self {
        case .leftHalf: return CGRect(x: 0, y: 0, width: 0.5, height: 1)
        case .rightHalf: return CGRect(x: 0.5, y: 0, width: 0.5, height: 1)
        case .topHalf: return CGRect(x: 0, y: 0, width: 1, height: 0.5)
        case .bottomHalf: return CGRect(x: 0, y: 0.5, width: 1, height: 0.5)
        case .topLeft: return CGRect(x: 0, y: 0, width: 0.5, height: 0.5)
        case .topRight: return CGRect(x: 0.5, y: 0, width: 0.5, height: 0.5)
        case .bottomLeft: return CGRect(x: 0, y: 0.5, width: 0.5, height: 0.5)
        case .bottomRight: return CGRect(x: 0.5, y: 0.5, width: 0.5, height: 0.5)
        case .firstThird: return CGRect(x: 0, y: 0, width: 1.0 / 3, height: 1)
        case .centerThird: return CGRect(x: 1.0 / 3, y: 0, width: 1.0 / 3, height: 1)
        case .lastThird: return CGRect(x: 2.0 / 3, y: 0, width: 1.0 / 3, height: 1)
        case .firstTwoThirds: return CGRect(x: 0, y: 0, width: 2.0 / 3, height: 1)
        case .lastTwoThirds: return CGRect(x: 1.0 / 3, y: 0, width: 2.0 / 3, height: 1)
        case .maximize: return CGRect(x: 0, y: 0, width: 1, height: 1)
        default: return nil
        }
    }

    /// Sizes a repeated press cycles through.
    var cycle: [CGRect]? {
        switch self {
        case .leftHalf: return [0.5, 2.0 / 3, 1.0 / 3].map { CGRect(x: 0, y: 0, width: $0, height: 1) }
        case .rightHalf: return [0.5, 2.0 / 3, 1.0 / 3].map { CGRect(x: 1 - $0, y: 0, width: $0, height: 1) }
        case .topHalf: return [0.5, 2.0 / 3, 1.0 / 3].map { CGRect(x: 0, y: 0, width: 1, height: $0) }
        case .bottomHalf: return [0.5, 2.0 / 3, 1.0 / 3].map { CGRect(x: 0, y: 1 - $0, width: 1, height: $0) }
        default: return nil
        }
    }
}

// MARK: - Accessibility window helpers (AX coordinates: origin top-left of the main screen)

enum AXWindow {
    static func focused() -> AXUIElement? {
        let system = AXUIElementCreateSystemWide()
        guard let app: AXUIElement = copy(system, kAXFocusedApplicationAttribute) else { return nil }
        return copy(app, kAXFocusedWindowAttribute)
    }

    static func copy<T>(_ el: AXUIElement, _ attr: String) -> T? {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &v) == .success, let v else { return nil }
        return v as? T
    }

    static func frame(_ w: AXUIElement) -> CGRect? {
        guard let p: AXValue = copy(w, kAXPositionAttribute), let s: AXValue = copy(w, kAXSizeAttribute) else { return nil }
        var point = CGPoint.zero, size = CGSize.zero
        AXValueGetValue(p, .cgPoint, &point)
        AXValueGetValue(s, .cgSize, &size)
        return CGRect(origin: point, size: size)
    }

    static func setFrame(_ w: AXUIElement, _ r: CGRect) {
        var pid: pid_t = 0
        AXUIElementGetPid(w, &pid)
        let app = AXUIElementCreateApplication(pid)
        // Apps with "enhanced UI" on (often due to other assistive apps) animate and fight the resize.
        let enhanced: Bool = copy(app, "AXEnhancedUserInterface") ?? false
        if enhanced { AXUIElementSetAttributeValue(app, "AXEnhancedUserInterface" as CFString, kCFBooleanFalse) }
        var origin = r.origin, size = r.size
        if let p = AXValueCreate(.cgPoint, &origin) { AXUIElementSetAttributeValue(w, kAXPositionAttribute as CFString, p) }
        if let s = AXValueCreate(.cgSize, &size) { AXUIElementSetAttributeValue(w, kAXSizeAttribute as CFString, s) }
        if let p = AXValueCreate(.cgPoint, &origin) { AXUIElementSetAttributeValue(w, kAXPositionAttribute as CFString, p) }
        if enhanced { AXUIElementSetAttributeValue(app, "AXEnhancedUserInterface" as CFString, kCFBooleanTrue) }
    }

    private static let systemWide: AXUIElement = {
        let s = AXUIElementCreateSystemWide()
        AXUIElementSetMessagingTimeout(s, 0.25)   // never stall a click on a hung app
        return s
    }()

    static func window(atAX point: CGPoint) -> AXUIElement? {
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(systemWide, Float(point.x), Float(point.y), &el) == .success, let el else { return nil }
        if (copy(el, kAXRoleAttribute) as String?) == kAXWindowRole { return el }
        return copy(el, kAXWindowAttribute)
    }

    static func pid(_ w: AXUIElement) -> pid_t { var p: pid_t = 0; AXUIElementGetPid(w, &p); return p }

    static func raise(_ w: AXUIElement) {
        AXUIElementPerformAction(w, kAXRaiseAction as CFString)
        NSRunningApplication(processIdentifier: pid(w))?.activate()
    }

    static var primaryHeight: CGFloat { NSScreen.screens.first?.frame.height ?? 0 }
    static func toAX(_ r: NSRect) -> CGRect { CGRect(x: r.minX, y: primaryHeight - r.maxY, width: r.width, height: r.height) }
    static func toNS(_ r: CGRect) -> NSRect { NSRect(x: r.minX, y: primaryHeight - r.maxY, width: r.width, height: r.height) }
    static func toAX(point p: NSPoint) -> CGPoint { CGPoint(x: p.x, y: primaryHeight - p.y) }

    static func screen(for axRect: CGRect) -> NSScreen? {
        let ns = toNS(axRect)
        return NSScreen.screens.max { $0.frame.intersection(ns).area < $1.frame.intersection(ns).area } ?? NSScreen.main
    }

    struct Candidate: Identifiable {
        let id = UUID()
        let element: AXUIElement
        let title: String
        let app: String
        let icon: NSImage?
    }

    /// Ordinary, visible windows on the current Space, front to back.
    static func candidates(excluding: AXUIElement?) -> [Candidate] {
        let onScreen = (CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]]) ?? []
        let visible: [(pid_t, CGRect)] = onScreen.compactMap { info in
            guard (info[kCGWindowLayer as String] as? Int) == 0, let pid = info[kCGWindowOwnerPID as String] as? pid_t,
                  let b = info[kCGWindowBounds as String] as? [String: CGFloat] else { return nil }
            return (pid, CGRect(x: b["X"] ?? 0, y: b["Y"] ?? 0, width: b["Width"] ?? 0, height: b["Height"] ?? 0))
        }
        var out: [(Int, Candidate)] = []
        for app in NSWorkspace.shared.runningApplications where app.activationPolicy == .regular && app.processIdentifier != getpid() {
            let axApp = AXUIElementCreateApplication(app.processIdentifier)
            guard let windows: [AXUIElement] = copy(axApp, kAXWindowsAttribute) else { continue }
            for w in windows {
                if let excluding, CFEqual(w, excluding) { continue }
                if (copy(w, kAXMinimizedAttribute) as Bool?) == true { continue }
                guard (copy(w, kAXSubroleAttribute) as String?) == kAXStandardWindowSubrole, let f = frame(w), f.width > 80 else { continue }
                guard let order = visible.firstIndex(where: { $0.0 == app.processIdentifier && abs($0.1.minX - f.minX) < 2 && abs($0.1.minY - f.minY) < 2 && abs($0.1.width - f.width) < 2 }) else { continue }
                let title: String = copy(w, kAXTitleAttribute) ?? ""
                out.append((order, Candidate(element: w, title: title.isEmpty ? (app.localizedName ?? "Window") : title,
                                             app: app.localizedName ?? "", icon: app.icon)))
            }
        }
        return out.sorted { $0.0 < $1.0 }.map(\.1)
    }
}

extension CGRect {
    var area: CGFloat { isNull ? 0 : width * height }
}

// MARK: - Window manager

final class WindowManager {
    static let shared = WindowManager()

    private var hotKeys: [HotKey] = []
    private var cancellables = Set<AnyCancellable>()
    /// Frame each window had before Tactile first moved it, and the frame Tactile gave it.
    private var memory: [(window: AXUIElement, original: CGRect, snapped: CGRect, asked: CGRect)] = []
    var config: WindowsConfig { ConfigStore.shared.config.windows }

    func start() {
        ConfigStore.shared.$config.map(\.windows).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.registerHotKeys(c.shortcuts)
            SnapDrag.shared.setEnabled(c.snapLayouts || c.edgeSnap)
        }.store(in: &cancellables)
    }

    private func registerHotKeys(_ on: Bool) {
        hotKeys.removeAll()
        guard on else { return }
        for (i, a) in WinAction.allCases.enumerated() {
            let mods = UInt32(controlKey | optionKey) | (a.usesCommand ? UInt32(cmdKey) : 0)
            if let hk = HotKey(keyCode: UInt32(a.keyCode), modifiers: mods, id: UInt32(100 + i), handler: { [weak self] in self?.perform(a) }) {
                hotKeys.append(hk)
            }
        }
    }

    // MARK: Actions

    func perform(_ a: WinAction, on own: AXUIElement? = nil) {
        if a == .layouts { SnapLayoutsBar.shared.showPicker(for: AXWindow.focused()); return }
        guard AXIsProcessTrusted(), let w = own ?? AXWindow.focused(), let f = AXWindow.frame(w), let screen = AXWindow.screen(for: f) else { return }
        let vf = AXWindow.toAX(screen.visibleFrame)
        switch a {
        case .restore:
            if let i = memory.firstIndex(where: { CFEqual($0.window, w) }) {
                AXWindow.setFrame(w, memory[i].original)
                memory.remove(at: i)
            }
        case .center:
            AXWindow.setFrame(w, CGRect(x: vf.midX - f.width / 2, y: vf.midY - f.height / 2, width: f.width, height: f.height))
        case .larger, .smaller:
            let d: CGFloat = a == .larger ? 30 : -30
            var r = f.insetBy(dx: -d, dy: -d).intersection(vf)
            if r.width < 200 || r.height < 150 { r = f }
            snap(w, to: r, from: f)
        case .nextDisplay, .previousDisplay:
            let screens = NSScreen.screens
            guard screens.count > 1, let i = screens.firstIndex(of: screen) else { return }
            let target = screens[(i + (a == .nextDisplay ? 1 : screens.count - 1)) % screens.count]
            let tvf = AXWindow.toAX(target.visibleFrame)
            let u = CGRect(x: (f.minX - vf.minX) / vf.width, y: (f.minY - vf.minY) / vf.height, width: f.width / vf.width, height: f.height / vf.height)
            snap(w, to: rect(u, in: tvf, gap: 0), from: f)
        default:
            guard var unit = a.unit else { return }
            // where it is now; some apps round their size, so what was asked of them counts too
            let asked = memory.first { CFEqual($0.window, w) && $0.snapped.isClose(to: f, tolerance: 6) }?.asked
            if let cycle = a.cycle, let i = cycle.firstIndex(where: { rect($0, in: vf).isClose(to: f) || asked?.isClose(to: rect($0, in: vf)) == true }) {
                let screens = NSScreen.screens
                if config.flow, let here = screens.firstIndex(of: screen), let next = Self.onward(a, from: here, screens.map { AXWindow.toAX($0.frame) }), let u = next.half.unit {
                    snap(w, to: rect(u, in: AXWindow.toAX(screens[next.screen].visibleFrame)), from: f)
                    return
                }
                if config.cycleSizes { unit = cycle[(i + 1) % cycle.count] }
            }
            snap(w, to: rect(unit, in: vf), from: f)
        }
    }

    /// Where a half goes when it is asked for again: the near half of the next screen. Sideways it goes around all screens, up and down only to one that is really there.
    static func onward(_ a: WinAction, from i: Int, _ screens: [CGRect]) -> (screen: Int, half: WinAction)? {
        guard screens.count > 1, screens.indices.contains(i) else { return nil }
        let here = screens[i]
        switch a {
        case .leftHalf, .rightHalf:
            let row = screens.indices.sorted { screens[$0].minX == screens[$1].minX ? screens[$0].minY < screens[$1].minY : screens[$0].minX < screens[$1].minX }, k = row.firstIndex(of: i)!
            return a == .rightHalf ? (row[(k + 1) % row.count], .leftHalf) : (row[(k + row.count - 1) % row.count], .rightHalf)
        case .topHalf, .bottomHalf:
            let up = a == .topHalf
            let there = screens.indices.filter { screens[$0].minX < here.maxX && screens[$0].maxX > here.minX && (up ? screens[$0].maxY <= here.minY + 1 : screens[$0].minY >= here.maxY - 1) }
            return there.min { abs(screens[$0].midY - here.midY) < abs(screens[$1].midY - here.midY) }.map { ($0, up ? .bottomHalf : .topHalf) }
        default: return nil
        }
    }

    func rect(_ unit: CGRect, in vf: CGRect, gap: Double? = nil) -> CGRect {
        let g = CGFloat(gap ?? config.gap)
        let r = CGRect(x: vf.minX + unit.minX * vf.width, y: vf.minY + unit.minY * vf.height, width: unit.width * vf.width, height: unit.height * vf.height)
        guard g > 0 else { return r.integral }
        // Full gap at the screen edges, half a gap between neighbours.
        let left = unit.minX < 0.001 ? g : g / 2, right = unit.maxX > 0.999 ? g : g / 2
        let top = unit.minY < 0.001 ? g : g / 2, bottom = unit.maxY > 0.999 ? g : g / 2
        return CGRect(x: r.minX + left, y: r.minY + top, width: r.width - left - right, height: r.height - top - bottom).integral
    }

    func snap(_ w: AXUIElement, to r: CGRect, from current: CGRect? = nil) {
        let before = current ?? AXWindow.frame(w) ?? r
        if let i = memory.firstIndex(where: { CFEqual($0.window, w) }) {
            memory[i].snapped = r; memory[i].asked = r
        } else {
            memory.append((w, before, r, r))
            if memory.count > 60 { memory.removeFirst() }
        }
        AXWindow.setFrame(w, r)
        Haptics.play(.snap)
        // Some apps round to their own size steps: remember what they actually took.
        if let actual = AXWindow.frame(w), let i = memory.firstIndex(where: { CFEqual($0.window, w) }) { memory[i].snapped = actual }
    }

    /// If the window is still where Tactile snapped it, the size it had before.
    func originalSize(of w: AXUIElement, current: CGRect) -> CGSize? {
        guard let m = memory.first(where: { CFEqual($0.window, w) }), m.snapped.isClose(to: current, tolerance: 6) else { return nil }
        return m.original.size
    }

    func forget(_ w: AXUIElement) { memory.removeAll { CFEqual($0.window, w) } }
}

extension CGRect {
    func isClose(to o: CGRect, tolerance: CGFloat = 3) -> Bool {
        abs(minX - o.minX) <= tolerance && abs(minY - o.minY) <= tolerance && abs(width - o.width) <= tolerance && abs(height - o.height) <= tolerance
    }
}

// MARK: - Drag to snap

final class SnapDrag {
    static let shared = SnapDrag()

    private var monitors: [Any] = []
    private var window: AXUIElement?
    private var startFrame = CGRect.zero
    private var grab = CGPoint.zero
    private var confirmed = false
    private var target: (rect: CGRect, layout: SnapLayout?, zone: Int, screen: NSScreen)?
    private var lastDrag = 0.0

    func setEnabled(_ on: Bool) {
        monitors.forEach(NSEvent.removeMonitor)
        monitors.removeAll()
        guard on else { return }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: .leftMouseDown, handler: { [weak self] _ in self?.down() }) { monitors.append(m) }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: .leftMouseDragged, handler: { [weak self] _ in self?.dragged() }) { monitors.append(m) }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: .leftMouseUp, handler: { [weak self] _ in self?.up() }) { monitors.append(m) }
    }

    private func down() {
        reset()
        let p = AXWindow.toAX(point: NSEvent.mouseLocation)
        guard AXIsProcessTrusted(), let w = AXWindow.window(atAX: p), AXWindow.pid(w) != getpid(), let f = AXWindow.frame(w) else { return }
        // Only drags that start in the title bar area move windows.
        guard p.y - f.minY < 54, p.y >= f.minY else { return }
        window = w
        startFrame = f
        grab = CGPoint(x: p.x - f.minX, y: p.y - f.minY)
    }

    private func dragged() {
        guard let w = window else { return }
        let now = CACurrentMediaTime()
        guard now - lastDrag > 1.0 / 60 else { return }
        lastDrag = now
        let mouseNS = NSEvent.mouseLocation
        if !confirmed {
            guard let f = AXWindow.frame(w), hypot(f.minX - startFrame.minX, f.minY - startFrame.minY) > 3 else { return }
            confirmed = true
            if WindowManager.shared.config.restoreOnDrag, let size = WindowManager.shared.originalSize(of: w, current: startFrame) {
                // Pick the window up at the same relative spot of its title bar.
                let p = AXWindow.toAX(point: mouseNS)
                let x = p.x - size.width * (grab.x / max(startFrame.width, 1))
                AXWindow.setFrame(w, CGRect(x: x, y: p.y - min(grab.y, 20), width: size.width, height: size.height))
                WindowManager.shared.forget(w)
            }
        }
        updateTarget(mouseNS)
    }

    private func updateTarget(_ m: NSPoint) {
        let c = WindowManager.shared.config
        guard let screen = NSScreen.screens.first(where: { NSMouseInRect(m, $0.frame, false) }) else { clearTarget(); return }
        let vf = screen.visibleFrame, sf = screen.frame
        let axVF = AXWindow.toAX(vf)
        let bar = SnapLayoutsBar.shared

        // Top of the screen: the layouts bar.
        if c.snapLayouts, m.y >= vf.maxY - 10 || (bar.isVisible && bar.frame.insetBy(dx: -40, dy: -50).contains(m)) {
            bar.showForDrag(on: screen)
            if let hit = bar.hit(m) {
                let zones = hit.layout.zones(portrait: vf.height > vf.width)
                let r = WindowManager.shared.rect(zones[hit.zone], in: axVF)
                setTarget(r, hit.layout, hit.zone, screen)
                return
            }
            bar.highlight(nil)
            if c.edgeSnap, m.y >= vf.maxY - 10 { setTarget(WindowManager.shared.rect(CGRect(x: 0, y: 0, width: 1, height: 1), in: axVF), nil, 0, screen); return }
            clearTarget(keepBar: true)
            return
        }
        bar.hide()
        guard c.edgeSnap else { clearTarget(); return }
        let edge: CGFloat = 3, corner: CGFloat = 80
        // Edges shared with another display are for moving windows across, not snapping.
        let open = { (p: NSPoint) in !NSScreen.screens.contains { $0 != screen && NSMouseInRect(p, $0.frame, false) } }
        var unit: CGRect?
        if m.x <= sf.minX + edge, open(NSPoint(x: sf.minX - 4, y: m.y)) {
            unit = m.y > vf.maxY - corner ? CGRect(x: 0, y: 0, width: 0.5, height: 0.5)
                : m.y < vf.minY + corner ? CGRect(x: 0, y: 0.5, width: 0.5, height: 0.5) : CGRect(x: 0, y: 0, width: 0.5, height: 1)
        } else if m.x >= sf.maxX - edge, open(NSPoint(x: sf.maxX + 4, y: m.y)) {
            unit = m.y > vf.maxY - corner ? CGRect(x: 0.5, y: 0, width: 0.5, height: 0.5)
                : m.y < vf.minY + corner ? CGRect(x: 0.5, y: 0.5, width: 0.5, height: 0.5) : CGRect(x: 0.5, y: 0, width: 0.5, height: 1)
        } else if m.y <= sf.minY + edge, open(NSPoint(x: m.x, y: sf.minY - 4)) {
            unit = CGRect(x: 0, y: 0.5, width: 1, height: 0.5)
        }
        if let unit { setTarget(WindowManager.shared.rect(unit, in: axVF), nil, 0, screen) } else { clearTarget() }
    }

    private func setTarget(_ r: CGRect, _ layout: SnapLayout?, _ zone: Int, _ screen: NSScreen) {
        target = (r, layout, zone, screen)
        SnapPreview.shared.show(AXWindow.toNS(r))
    }

    private func clearTarget(keepBar: Bool = false) {
        target = nil
        SnapPreview.shared.hide()
        if !keepBar { SnapLayoutsBar.shared.hide() }
    }

    private func up() {
        defer { reset() }
        guard confirmed, let w = window, let t = target else { return }
        WindowManager.shared.snap(w, to: t.rect)
        if let layout = t.layout, WindowManager.shared.config.snapAssist {
            SnapAssist.shared.show(layout: layout, filled: t.zone, screen: t.screen, exclude: w)
        }
    }

    private func reset() {
        window = nil
        confirmed = false
        target = nil
        SnapPreview.shared.hide()
        if !SnapLayoutsBar.shared.pickerMode { SnapLayoutsBar.shared.hide() }
    }
}

// MARK: - Overlays

private func overlayPanel(_ rect: NSRect, clickable: Bool, level: NSWindow.Level = .floating) -> NSPanel {
    let p = ClickPanel(contentRect: rect, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
    p.isOpaque = false
    p.backgroundColor = .clear
    p.hasShadow = false
    p.level = level
    p.ignoresMouseEvents = !clickable
    p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .transient, .ignoresCycle]
    p.isReleasedWhenClosed = false
    return p
}

private final class ClickPanel: NSPanel {
    override var canBecomeKey: Bool { true }
}

/// Translucent rectangle showing where the window will land.
final class SnapPreview {
    static let shared = SnapPreview()
    private var panel: NSPanel?

    func show(_ rect: NSRect) {
        if panel == nil {
            let p = overlayPanel(rect, clickable: false)
            p.contentView = NSHostingView(rootView: Color.clear.panelGlass(14, tint: Dawn.tangerine.opacity(0.3))
                .overlay(RoundedRectangle(cornerRadius: corner(14), style: .continuous).strokeBorder(Dawn.tangerine.opacity(0.8), lineWidth: 2))
                .padding(4))
            panel = p
        }
        guard let panel else { return }
        if panel.isUp {
            NSAnimationContext.runAnimationGroup { ctx in
                ctx.duration = 0.12
                panel.animator().setFrame(rect, display: true)
            }
        } else {
            panel.setFrame(rect, display: true)
            panel.alphaValue = 0
            panel.orderFrontRegardless()
            if !Alive.shared.open(panel, hold: true) { NSAnimationContext.runAnimationGroup { ctx in ctx.duration = 0.12; panel.animator().alphaValue = 1 } }
        }
    }

    func hide() { if panel?.isUp == true { panel?.leave() } }
}

/// Windows 11-style bar of layouts at the top of the screen.
final class SnapLayoutsBar {
    static let shared = SnapLayoutsBar()

    final class Model: ObservableObject {
        @Published var highlighted: (layout: Int, zone: Int)?
        @Published var portrait = false
        @Published var clickable = false
    }

    static let tile = CGSize(width: 96, height: 60)
    static let spacing: CGFloat = 12
    static let padding: CGFloat = 14

    let model = Model()
    private var panel: NSPanel?
    private var pickTarget: AXUIElement?
    private var screen: NSScreen?
    private var monitors: [Any] = []
    private(set) var pickerMode = false

    var isVisible: Bool { panel?.isUp ?? false }
    var window: NSPanel? { panel }
    var frame: NSRect { panel?.frame ?? .zero }

    private var size: NSSize {
        let n = CGFloat(SnapLayout.all.count)
        return NSSize(width: Self.padding * 2 + n * Self.tile.width + (n - 1) * Self.spacing, height: Self.padding * 2 + Self.tile.height + 16)
    }

    private func ensurePanel(on screen: NSScreen, clickable: Bool) {
        self.screen = screen
        model.portrait = screen.visibleFrame.height > screen.visibleFrame.width
        model.clickable = clickable
        let s = size
        let rect = NSRect(x: screen.visibleFrame.midX - s.width / 2, y: screen.visibleFrame.maxY - s.height - 8, width: s.width, height: s.height)
        if panel == nil {
            let p = overlayPanel(rect, clickable: clickable, level: .popUpMenu)
            p.appearance = NSAppearance(named: .darkAqua)
            p.contentView = NSHostingView(rootView: SnapBarView(model: model, pick: { [weak self] l, z in self?.picked(l, z) }))
            panel = p
        }
        panel?.ignoresMouseEvents = !clickable
        if !isVisible || panel?.frame != rect {
            panel?.setFrame(rect, display: true)
        }
        if !isVisible {
            panel?.alphaValue = 0
            panel?.orderFrontRegardless()
            if panel.map({ Alive.shared.open($0) }) != true { NSAnimationContext.runAnimationGroup { ctx in ctx.duration = 0.15; panel?.animator().alphaValue = 1 } }
            panel?.ignoresMouseEvents = !clickable
        }
    }

    func showForDrag(on screen: NSScreen) {
        guard !pickerMode else { return }
        ensurePanel(on: screen, clickable: false)
    }

    /// Keyboard (⌃⌥Z): pick a layout and zone for the focused window by clicking.
    func showPicker(for window: AXUIElement?) {
        guard let window, let f = AXWindow.frame(window), let screen = AXWindow.screen(for: f) else { return }
        pickTarget = window
        pickerMode = true
        ensurePanel(on: screen, clickable: true)
        panel?.makeKey()
        if let m = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .keyDown], handler: { [weak self] _ in self?.hide() }) { monitors.append(m) }
        if let m = NSEvent.addLocalMonitorForEvents(matching: .keyDown, handler: { [weak self] e in
            if e.keyCode == UInt16(kVK_Escape) { self?.hide(); return nil }
            return e
        }) { monitors.append(m) }
    }

    private func picked(_ layoutID: Int, _ zone: Int) {
        guard let w = pickTarget, let screen, let layout = SnapLayout.all.first(where: { $0.id == layoutID }) else { hide(); return }
        let zones = layout.zones(portrait: screen.visibleFrame.height > screen.visibleFrame.width)
        WindowManager.shared.snap(w, to: WindowManager.shared.rect(zones[zone], in: AXWindow.toAX(screen.visibleFrame)))
        AXWindow.raise(w)
        hide()
        if WindowManager.shared.config.snapAssist { SnapAssist.shared.show(layout: layout, filled: zone, screen: screen, exclude: w) }
    }

    func highlight(_ h: (Int, Int)?) {
        let changed = model.highlighted?.layout != h?.0 || model.highlighted?.zone != h?.1
        if changed { model.highlighted = h.map { (layout: $0.0, zone: $0.1) } }
    }

    /// Which zone of which layout the pointer is over (screen coordinates).
    func hit(_ m: NSPoint) -> (layout: SnapLayout, zone: Int)? {
        guard let panel, isVisible else { return nil }
        let f = panel.frame
        let local = CGPoint(x: m.x - f.minX, y: f.maxY - m.y)   // origin top-left
        for (i, layout) in SnapLayout.all.enumerated() {
            let tile = CGRect(x: Self.padding + CGFloat(i) * (Self.tile.width + Self.spacing), y: Self.padding, width: Self.tile.width, height: Self.tile.height)
            guard tile.insetBy(dx: -5, dy: -8).contains(local) else { continue }
            let zones = layout.zones(portrait: model.portrait)
            for (z, u) in zones.enumerated() {
                let zr = CGRect(x: tile.minX + u.minX * tile.width, y: tile.minY + u.minY * tile.height, width: u.width * tile.width, height: u.height * tile.height)
                if zr.insetBy(dx: -2, dy: -6).contains(local) {
                    highlight((layout.id, z))
                    return (layout, z)
                }
            }
        }
        highlight(nil)
        return nil
    }

    func hide() {
        monitors.forEach(NSEvent.removeMonitor)
        monitors.removeAll()
        pickerMode = false
        pickTarget = nil
        model.highlighted = nil
        if isVisible { panel?.leave() }
    }
}

struct SnapBarView: View {
    @ObservedObject var model: SnapLayoutsBar.Model
    let pick: (Int, Int) -> Void

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: SnapLayoutsBar.spacing) {
                ForEach(SnapLayout.all) { layout in
                    LayoutTile(layout: layout, portrait: model.portrait,
                               highlighted: model.highlighted?.layout == layout.id ? model.highlighted?.zone : nil,
                               onPick: model.clickable ? { pick(layout.id, $0) } : nil)
                        .frame(width: SnapLayoutsBar.tile.width, height: SnapLayoutsBar.tile.height)
                }
            }
            Text(model.clickable ? "Click where this window should go" : "Drop on a zone")
                .font(.system(size: 10, weight: .medium)).foregroundStyle(.secondary)
        }
        .padding(SnapLayoutsBar.padding)
        .padding(.bottom, -4)
        .panelGlass(22)
        .environment(\.colorScheme, .dark)
    }
}

struct LayoutTile: View {
    let layout: SnapLayout
    var portrait = false
    var highlighted: Int?
    var onPick: ((Int) -> Void)?

    var body: some View {
        GeometryReader { g in
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: corner(8)).fill(Color.black.opacity(0.35))
                ForEach(Array(layout.zones(portrait: portrait).enumerated()), id: \.offset) { i, u in
                    let r = CGRect(x: u.minX * g.size.width, y: u.minY * g.size.height, width: u.width * g.size.width, height: u.height * g.size.height).insetBy(dx: 2, dy: 2)
                    RoundedRectangle(cornerRadius: corner(5))
                        .fill(highlighted == i ? Dawn.tangerine : Color.white.opacity(0.22))
                        .frame(width: r.width, height: r.height)
                        .offset(x: r.minX, y: r.minY)
                        .onTapGesture { onPick?(i) }
                }
            }
        }
        .animation(.easeOut(duration: 0.1), value: highlighted)
    }
}

/// After snapping into a layout, the empty zones offer the other open windows.
final class SnapAssist {
    static let shared = SnapAssist()
    private var panels: [NSPanel] = []
    private var monitors: [Any] = []
    private var remaining: [(zone: Int, rect: CGRect)] = []
    private var used: [AXUIElement] = []

    func show(layout: SnapLayout, filled: Int, screen: NSScreen, exclude: AXUIElement) {
        close()
        let axVF = AXWindow.toAX(screen.visibleFrame)
        let zones = layout.zones(portrait: screen.visibleFrame.height > screen.visibleFrame.width)
        remaining = zones.enumerated().filter { $0.offset != filled }.map { ($0.offset, WindowManager.shared.rect($0.element, in: axVF)) }
        used = [exclude]
        let candidates = AXWindow.candidates(excluding: exclude)
        guard !candidates.isEmpty, !remaining.isEmpty else { return }
        for zone in remaining {
            let p = overlayPanel(AXWindow.toNS(zone.rect), clickable: true)
            p.contentView = NSHostingView(rootView: AssistZoneView(candidates: candidates, choose: { [weak self] c in self?.assign(c, to: zone.zone) }))
            p.orderFrontRegardless()
            Alive.shared.open(p)
            p.identifier = NSUserInterfaceItemIdentifier("zone-\(zone.zone)")
            panels.append(p)
        }
        panels.first?.makeKey()
        if let m = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .keyDown], handler: { [weak self] _ in self?.close() }) { monitors.append(m) }
        if let m = NSEvent.addLocalMonitorForEvents(matching: .keyDown, handler: { [weak self] e in
            if e.keyCode == UInt16(kVK_Escape) { self?.close(); return nil }
            return e
        }) { monitors.append(m) }
    }

    private func assign(_ c: AXWindow.Candidate, to zone: Int) {
        guard let i = remaining.firstIndex(where: { $0.zone == zone }) else { return }
        WindowManager.shared.snap(c.element, to: remaining[i].rect)
        AXWindow.raise(c.element)
        used.append(c.element)
        remaining.remove(at: i)
        panels.first { $0.identifier?.rawValue == "zone-\(zone)" }.map { $0.leave() }
        panels.removeAll { $0.identifier?.rawValue == "zone-\(zone)" }
        if remaining.isEmpty { close() } else {
            // Refresh the other zones without the window just placed.
            let left = AXWindow.candidates(excluding: nil).filter { cand in !used.contains { CFEqual($0, cand.element) } }
            if left.isEmpty { close(); return }
            for p in panels {
                guard let z = p.identifier.flatMap({ Int($0.rawValue.dropFirst(5)) }) else { continue }
                p.contentView = NSHostingView(rootView: AssistZoneView(candidates: left, choose: { [weak self] c in self?.assign(c, to: z) }))
            }
            panels.first?.makeKey()
        }
    }

    func close() {
        monitors.forEach(NSEvent.removeMonitor)
        monitors.removeAll()
        panels.forEach { $0.leave() }
        panels.removeAll()
        remaining.removeAll()
    }
}

struct AssistZoneView: View {
    let candidates: [AXWindow.Candidate]
    let choose: (AXWindow.Candidate) -> Void

    var body: some View {
        ZStack {
            Color.clear.panelGlass(16)
            RoundedRectangle(cornerRadius: corner(16), style: .continuous).strokeBorder(Dawn.tangerine.opacity(0.6), lineWidth: 2)
            VStack(spacing: 10) {
                Text("Choose a window").font(.headline)
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150, maximum: 220), spacing: 10)], spacing: 10) {
                        ForEach(candidates.prefix(16)) { c in
                            Button { choose(c) } label: {
                                VStack(spacing: 6) {
                                    if let icon = c.icon { Image(nsImage: icon).resizable().frame(width: 40, height: 40) }
                                    Text(c.title).font(.system(size: 11, weight: .medium)).lineLimit(2).multilineTextAlignment(.center)
                                    Text(c.app).font(.system(size: 10)).foregroundStyle(.secondary).lineLimit(1)
                                }
                                .frame(maxWidth: .infinity).padding(10)
                                .background(RoundedRectangle(cornerRadius: corner(10)).fill(Color.primary.opacity(0.07)))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 12)
                }
                Text("Esc to skip").font(.caption2).foregroundStyle(.secondary)
            }
            .padding(.vertical, 14)
        }
        .padding(6)
    }
}

// MARK: - Page

struct WindowsPage: View {
    @ObservedObject var store: ConfigStore

    var body: some View {
        PageForm(heroHeight: 130, wide: 720) {
            VStack(spacing: 10) {
                HStack(spacing: 14) {
                    ForEach(SnapLayout.all) { l in
                        VStack(spacing: 4) {
                            LayoutTile(layout: l).frame(width: 96, height: 60)
                            Text(l.name).font(.caption2).foregroundStyle(.white.faint(0.6))
                        }
                    }
                }
            }
            .environment(\.colorScheme, .dark)
        } content: {
            Section {
                Toggle("Show snap layouts when dragging a window to the top", isOn: $store.config.windows.snapLayouts)
                Toggle("Snap to screen edges and corners while dragging", isOn: $store.config.windows.edgeSnap)
                Toggle("Offer other windows to fill the rest of the layout", isOn: $store.config.windows.snapAssist)
                Toggle("Dragging a snapped window away restores its size", isOn: $store.config.windows.restoreOnDrag)
                SliderRow(title: "Gap between windows", value: $store.config.windows.gap, range: 0...30) { $0 < 1 ? "None" : "\(Int($0)) pt" }
            } header: { Text("Snapping") }
            Section {
                Toggle("Keyboard shortcuts", isOn: $store.config.windows.shortcuts)
                Toggle("Pressing a half again moves on to the next screen", isOn: $store.config.windows.flow)
                Toggle("Pressing a half again cycles ½ → ⅔ → ⅓", isOn: $store.config.windows.cycleSizes).disabled(store.config.windows.flow && NSScreen.screens.count > 1)
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading, spacing: 6) {
                    ForEach(WinAction.allCases) { a in
                        HStack {
                            Text(a.label)
                            Spacer()
                            Text(a.shortcut).font(.system(size: 12, weight: .medium, design: .rounded)).foregroundStyle(.secondary)
                        }
                        .padding(.trailing, 16)
                    }
                }
                .font(.system(size: 12))
            } header: { Text("Shortcuts") }
            DockAndGreenSections(store: store)
            Section {
                Button("Open Desktop & Dock settings…") {
                    NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.Desktop-Settings.extension")!)
                }
            }
        }
    }
}
