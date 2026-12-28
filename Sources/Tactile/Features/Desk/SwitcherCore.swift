import AppKit
import ApplicationServices
import ScreenCaptureKit

// MARK: - Config

enum SwitchKey: String, Codable, CaseIterable, Identifiable {
    case optTab, cmdTab, none
    var id: String { rawValue }
    var label: String { self == .optTab ? "⌥Tab" : self == .cmdTab ? "⌘Tab" : "None" }
    var flag: CGEventFlags? { self == .optTab ? .maskAlternate : self == .cmdTab ? .maskCommand : nil }
}

/// Where the switcher opens.
enum SwitchPlace: String, Codable, CaseIterable, Identifiable {
    case pointer, window, main, all
    var id: String { rawValue }
    var label: String { self == .pointer ? "The screen with the pointer" : self == .window ? "The screen I'm working on" : self == .main ? "The main screen" : "Every screen" }
}

struct SwitcherConfig: Codable, Equatable {
    var enabled = true
    var key: SwitchKey = .optTab
    var previews = true
    var minimized = true
    var hidden = true
    var otherSpaces = true
    var fullScreen = true
    var place: SwitchPlace = .pointer
    /// Only the windows on the screen it opens on.
    var thisScreen = false
    /// The window comes to the screen the switcher is on.
    var bring = false
}

// MARK: - A window

struct SwitchWindow: Identifiable {
    let id: CGWindowID
    let pid: pid_t
    var title: String
    var app: String
    var icon: NSImage?
    var frame: CGRect
    var minimized = false
    var hidden = false
    var fullScreen = false
    /// Which screen, counted from 1; nil when there is only one.
    var screen: Int?
    /// On a Space that isn't showing.
    var elsewhere = false
    /// nil for Tactile's own windows and in tests.
    var element: AXUIElement?

    func with(_ change: (inout SwitchWindow) -> Void) -> SwitchWindow { var w = self; change(&w); return w }
    var name: String { title.isEmpty ? app : title }
    var badge: String? { minimized ? "minus" : hidden ? "eye.slash.fill" : fullScreen ? "arrow.up.left.and.arrow.down.right" : elsewhere ? "square.on.square" : nil }
}

// MARK: - What the keys do

/// The rules, apart from the screen, so they can be checked.
struct SwitchBrain {
    enum Step: Equatable { case next, back, up, down, pick, cancel, close, minimize, hide, quit, sameApp, fullScreen, nextScreen, ignore }
    private(set) var all: [SwitchWindow] = []
    private(set) var sameApp = false
    private(set) var selection = 0

    var shown: [SwitchWindow] {
        guard sameApp, let pid = anchor else { return all }
        return all.filter { $0.pid == pid }
    }
    private var anchor: pid_t?
    var current: SwitchWindow? { shown.indices.contains(selection) ? shown[selection] : nil }

    /// `front`: the window in use is first in the list, so the first step goes to the one before it.
    mutating func open(_ l: [SwitchWindow], sameApp s: Bool, front: Bool, steps: Int) {
        all = l; sameApp = false; selection = 0; anchor = nil
        if s { anchor = l.first?.pid; sameApp = true }
        move(front || steps < 0 ? steps : steps - 1)
    }
    mutating func move(_ d: Int) { let n = shown.count; selection = n == 0 ? 0 : ((selection + d) % n + n) % n }
    mutating func select(_ i: Int) { if shown.indices.contains(i) { selection = i } }
    mutating func toggleSameApp() {
        guard let c = current else { return }
        sameApp.toggle(); anchor = sameApp ? c.pid : nil
        selection = shown.firstIndex { $0.id == c.id } ?? 0
    }
    /// The row above or below, whichever tile is closest.
    mutating func jump(_ d: Int, centres: [[(index: Int, x: CGFloat)]]) {
        guard centres.count > 1, let r = centres.firstIndex(where: { $0.contains { $0.index == selection } }), let x = centres[r].first(where: { $0.index == selection })?.x else { return }
        let to = centres[(r + d + centres.count) % centres.count]
        if let best = to.min(by: { abs($0.x - x) < abs($1.x - x) }) { selection = best.index }
    }
    mutating func remove(_ ids: Set<CGWindowID>) {
        let keep = current.map { ids.contains($0.id) ? nil : $0.id } ?? nil
        all.removeAll { ids.contains($0.id) }
        if sameApp, shown.isEmpty { sameApp = false; anchor = nil }
        if let keep, let i = shown.firstIndex(where: { $0.id == keep }) { selection = i } else { selection = min(selection, max(shown.count - 1, 0)) }
    }
    mutating func mark(_ ids: Set<CGWindowID>, _ change: (inout SwitchWindow) -> Void) { for i in all.indices where ids.contains(all[i].id) { change(&all[i]) } }

    static func step(key: Int64, shift: Bool) -> Step {
        switch key {
        case 48: return shift ? .back : .next                  // Tab
        case 50, 10: return .sameApp                           // the key above Tab
        case 124: return .next
        case 123: return .back
        case 126: return .up
        case 125: return .down
        case 53: return .cancel
        case 36, 76, 49: return .pick                          // Return, Enter, Space
        case 13: return .close                                 // W
        case 46: return .minimize                              // M
        case 4: return .hide                                   // H
        case 12: return .quit                                  // Q
        case 3: return .fullScreen                             // F
        case 2: return .nextScreen                             // D
        default: return .ignore
        }
    }

    /// Most recently used first. `z` is what is on screen, front to back; `recent` remembers the rest.
    static func order(_ l: [SwitchWindow], z: [CGWindowID], recent: [CGWindowID]) -> [SwitchWindow] {
        let seen = Dictionary(recent.enumerated().map { ($1, $0) }, uniquingKeysWith: min), depth = Dictionary(z.enumerated().map { ($1, $0) }, uniquingKeysWith: min)
        func key(_ w: SwitchWindow) -> (Int, Int) {
            if let r = seen[w.id] { return (0, r) }
            return (w.minimized || w.hidden ? 2 : 1, depth[w.id] ?? 9999)
        }
        return l.enumerated().sorted { a, b in let x = key(a.element), y = key(b.element); return x == y ? a.offset < b.offset : x < y }.map(\.element)
    }
}

// MARK: - Screens

/// All in Accessibility's coordinates: origin at the top left of the main screen.
enum SwitchScreens {
    /// The screen most of the window is on; one left behind by an unplugged monitor counts as on the nearest.
    static func index(_ f: CGRect, _ screens: [CGRect]) -> Int? {
        func area(_ r: CGRect) -> CGFloat { r.isNull ? 0 : r.width * r.height }
        guard let best = screens.indices.max(by: { area(screens[$0].intersection(f)) < area(screens[$1].intersection(f)) }) else { return nil }
        if area(screens[best].intersection(f)) > 0 { return best }
        func far(_ r: CGRect) -> CGFloat { hypot(r.midX - f.midX, r.midY - f.midY) }
        return screens.indices.min { far(screens[$0]) < far(screens[$1]) }
    }
    /// The same spot on another screen, no bigger than fits there.
    static func moved(_ f: CGRect, from a: CGRect, to b: CGRect) -> CGRect {
        let w = min(f.width, b.width), h = min(f.height, b.height)
        func along(_ v: CGFloat, _ lo: CGFloat, _ room: CGFloat, _ to: CGFloat, _ free: CGFloat) -> CGFloat { to + (room > 1 ? min(max((v - lo) / room, 0), 1) : 0.5) * free }
        return CGRect(x: along(f.minX, a.minX, a.width - f.width, b.minX, b.width - w), y: along(f.minY, a.minY, a.height - f.height, b.minY, b.height - h), width: w, height: h).integral
    }
}

// MARK: - Laying the tiles out

struct SwitchGrid: Equatable {
    var tile: [CGSize] = []
    var rows: [[Int]] = []
    var size = CGSize.zero
    static let gap: CGFloat = 8

    /// As big as fits; more windows make smaller tiles.
    static func make(_ aspects: [CGFloat], previews: Bool, within max: CGSize) -> SwitchGrid {
        var g = SwitchGrid()
        for scale in [1.0, 0.86, 0.74, 0.62, 0.52, 0.42] as [CGFloat] {
            let h = previews ? 190 * scale : Swift.max(136 * scale, 84)
            g.tile = aspects.map { a in previews ? CGSize(width: Swift.min(Swift.max((h - 50) * a, 130 * scale + 20), (h - 50) * 2.1) + 20, height: h) : CGSize(width: Swift.max(150 * scale, 92), height: h) }
            func wrap(_ width: CGFloat) -> (rows: [[Int]], widest: CGFloat) {
                var rows: [[Int]] = [], x: CGFloat = 0, widest: CGFloat = 0
                for (i, t) in g.tile.enumerated() {
                    if rows.isEmpty || x + gap + t.width > width { rows.append([i]); x = t.width } else { rows[rows.count - 1].append(i); x += gap + t.width }
                    widest = Swift.max(widest, x)
                }
                return (rows, widest)
            }
            var best = wrap(max.width)
            // As narrow as the same number of rows allows, so no row is left with one lonely window.
            while best.rows.count > 1 { let n = wrap(best.widest - 1); if n.rows.count > best.rows.count || n.widest >= best.widest { break }; best = n }
            g.rows = best.rows; let widest = best.widest
            g.size = CGSize(width: widest, height: CGFloat(g.rows.count) * (h + gap) - gap)
            if g.size.height <= max.height { break }
        }
        return g
    }
    var centres: [[(index: Int, x: CGFloat)]] {
        rows.map { r in
            var x = (size.width - r.reduce(-Self.gap) { $0 + tile[$1].width + Self.gap }) / 2
            return r.map { i in defer { x += tile[i].width + Self.gap }; return (i, x + tile[i].width / 2) }
        }
    }
}

// MARK: - Finding the windows

@_silgen_name("_AXUIElementGetWindow") private func axWindowID(_ e: AXUIElement, _ id: UnsafeMutablePointer<CGWindowID>) -> AXError

/// Window server calls macOS has no public name for. Each may be missing; then the feature that needs it does less.
private enum Server {
    private static let sky = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_LAZY)
    private static let services = dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices", RTLD_LAZY)
    private static func find<T>(_ lib: UnsafeMutableRawPointer?, _ name: String, _ type: T.Type) -> T? { dlsym(lib, name).map { unsafeBitCast($0, to: type) } }

    private static let connection = find(sky, "SLSMainConnectionID", (@convention(c) () -> Int32).self)
    private static let spacesOf = find(sky, "SLSCopySpacesForWindows", (@convention(c) (Int32, Int32, CFArray) -> Unmanaged<CFArray>?).self)
    private static let process = find(services, "GetProcessForPID", (@convention(c) (pid_t, UnsafeMutablePointer<ProcessSerialNumber>) -> OSStatus).self)
    private static let front = find(sky, "_SLPSSetFrontProcessWithOptions", (@convention(c) (UnsafeMutablePointer<ProcessSerialNumber>, UInt32, UInt32) -> Int32).self)
    private static let post = find(sky, "SLPSPostEventRecordTo", (@convention(c) (UnsafeMutablePointer<ProcessSerialNumber>, UnsafeMutablePointer<UInt8>) -> Int32).self)
    private static let remote = find(services, "_AXUIElementCreateWithRemoteToken", (@convention(c) (CFData) -> Unmanaged<AXUIElement>?).self)

    /// A window that belongs to no Space is one an app put away, not one to switch to.
    static func hasSpace(_ id: CGWindowID) -> Bool {
        guard let connection, let spacesOf else { return false }
        return ((spacesOf(connection(), 7, [NSNumber(value: id)] as CFArray)?.takeRetainedValue() as? [Any])?.count ?? 0) > 0
    }
    /// This one window comes forward, not all of the app's.
    static func bringForward(_ pid: pid_t, _ id: CGWindowID) -> Bool {
        guard let process, let front else { return false }
        var psn = ProcessSerialNumber()
        guard process(pid, &psn) == noErr, front(&psn, id, 0x200) == 0 else { return false }
        // The keyboard has to follow: an app with windows on two screens would keep typing into the other one.
        if let post {
            for down in [UInt8(1), 2] {
                var e = [UInt8](repeating: 0, count: 0x100)
                e[0x04] = 0xf8; e[0x08] = down; e[0x3a] = 0x10
                for i in 0x20..<0x30 { e[i] = 0xff }
                withUnsafeBytes(of: id) { for (i, b) in $0.enumerated() { e[0x3c + i] = b } }
                _ = post(&psn, &e)
            }
        }
        return true
    }
    static func element(_ pid: pid_t, _ n: UInt64) -> AXUIElement? {
        guard let remote else { return nil }
        var d = Data()
        withUnsafeBytes(of: Int32(pid)) { d.append(contentsOf: $0) }; withUnsafeBytes(of: Int32(0)) { d.append(contentsOf: $0) }
        withUnsafeBytes(of: Int32(0x636f_636f)) { d.append(contentsOf: $0) }; withUnsafeBytes(of: n) { d.append(contentsOf: $0) }
        return remote(d as CFData)?.takeRetainedValue()
    }
}

final class WindowFinder {
    static let shared = WindowFinder()
    private let queue = DispatchQueue(label: "tactile.windows", qos: .userInteractive)
    private let slow = DispatchQueue(label: "tactile.windows.far", qos: .utility)
    private let lock = NSLock()
    /// Accessibility only lists the windows of the Space that is showing; the others are remembered from when they were.
    private var known: [CGWindowID: AXUIElement] = [:]
    private var hopeless = Set<CGWindowID>()

    struct Raw { let id: CGWindowID, pid: pid_t, frame: CGRect, onScreen: Bool }
    static func raw() -> [Raw] {
        let l = CGWindowListCopyWindowInfo([.optionAll, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
        return l.compactMap { i in
            guard (i[kCGWindowLayer as String] as? Int) == 0, (i[kCGWindowAlpha as String] as? Double ?? 1) > 0.01, let id = i[kCGWindowNumber as String] as? CGWindowID, let pid = i[kCGWindowOwnerPID as String] as? pid_t,
                  let b = i[kCGWindowBounds as String] as? NSDictionary, let f = CGRect(dictionaryRepresentation: b), f.width >= 90, f.height >= 50 else { return nil }
            return Raw(id: id, pid: pid, frame: f, onScreen: i[kCGWindowIsOnscreen as String] as? Bool ?? false)
        }
    }

    /// Front to back. Only the list of what is on screen comes in that order.
    static func depth() -> [CGWindowID] {
        (CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []).filter { ($0[kCGWindowLayer as String] as? Int) == 0 }.compactMap { $0[kCGWindowNumber as String] as? CGWindowID }
    }

    struct Found { var windows: [SwitchWindow]; var z: [CGWindowID] }
    private struct App { let pid: pid_t, name: String, icon: NSImage?, hidden: Bool }

    /// Call on the main thread; answers on it. An app that has hung is left out rather than waited for.
    func find(_ done: @escaping (Found) -> Void) {
        let me = getpid()
        let apps = NSWorkspace.shared.runningApplications.filter { $0.activationPolicy != .prohibited && $0.processIdentifier != me }.map { App(pid: $0.processIdentifier, name: $0.localizedName ?? "", icon: $0.icon, hidden: $0.isHidden) }
        let mine = NSApp.windows.filter { ($0.isVisible || $0.isMiniaturized) && $0.styleMask.contains(.titled) && $0.level == .normal && $0.windowNumber > 0 }.map {
            SwitchWindow(id: CGWindowID($0.windowNumber), pid: me, title: $0.title, app: "Tactile", icon: NSApp.applicationIconImage, frame: AXWindow.toAX($0.frame), minimized: $0.isMiniaturized, fullScreen: $0.styleMask.contains(.fullScreen))
        }
        queue.async {
            let raw = Self.raw(), byPid = Dictionary(grouping: raw, by: \.pid), apps = apps.filter { byPid[$0.pid] != nil }
            var out = [[SwitchWindow]](repeating: [], count: apps.count)
            out.withUnsafeMutableBufferPointer { p in
                let p = UnsafeMutableBufferPointer(rebasing: p[...])
                DispatchQueue.concurrentPerform(iterations: apps.count) { i in p[i] = self.windows(of: apps[i], byPid[apps[i].pid]!) }
            }
            self.lock.lock(); let live = Set(raw.map(\.id)); self.known = self.known.filter { live.contains($0.key) }; self.hopeless.formIntersection(live); self.lock.unlock()
            let found = Found(windows: mine + out.flatMap { $0 }, z: Self.depth())
            DispatchQueue.main.async { done(found) }
        }
    }

    private func windows(of a: App, _ raw: [Raw]) -> [SwitchWindow] {
        let ax = AXUIElementCreateApplication(a.pid)
        AXUIElementSetMessagingTimeout(ax, 0.2)
        let list: [AXUIElement] = AXWindow.copy(ax, kAXWindowsAttribute) ?? []
        let frames = Dictionary(raw.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        var out: [SwitchWindow] = [], seen = Set<CGWindowID>()
        for e in list {
            AXUIElementSetMessagingTimeout(e, 0.2)
            guard let id = Self.id(e), let r = frames[id], !seen.contains(id) else { continue }
            seen.insert(id)
            guard Self.ordinary(e) else { continue }
            lock.lock(); known[id] = e; lock.unlock()
            out.append(make(a, e, r, elsewhere: false))
        }
        for r in raw where !r.onScreen && !seen.contains(r.id) {
            lock.lock(); let e = known[r.id]; lock.unlock()
            guard let e, Server.hasSpace(r.id) else { continue }
            guard Self.ordinary(e) else { lock.lock(); known[r.id] = nil; lock.unlock(); continue }      // closed, though the app kept it
            out.append(make(a, e, r, elsewhere: true))
        }
        return out
    }
    private func make(_ a: App, _ e: AXUIElement, _ r: Raw, elsewhere: Bool) -> SwitchWindow {
        let mini = AXWindow.copy(e, kAXMinimizedAttribute) ?? false
        return SwitchWindow(id: r.id, pid: a.pid, title: AXWindow.copy(e, kAXTitleAttribute) ?? "", app: a.name, icon: a.icon, frame: r.frame, minimized: mini, hidden: a.hidden, fullScreen: AXWindow.copy(e, "AXFullScreen") ?? false, elsewhere: elsewhere && !mini && !a.hidden, element: e)
    }
    static func id(_ e: AXUIElement) -> CGWindowID? { var id: CGWindowID = 0; return axWindowID(e, &id) == .success && id != 0 ? id : nil }
    private static func ordinary(_ e: AXUIElement) -> Bool {
        let s: String? = AXWindow.copy(e, kAXSubroleAttribute)
        return s == kAXStandardWindowSubrole || s == kAXDialogSubrole || (AXWindow.copy(e, "AXFullScreen") as Bool?) == true
    }

    /// Looks for windows on Spaces that haven't shown since Tactile started. Slow, so it runs ahead of time.
    func lookFurther() {
        let me = getpid(), pids = Set(NSWorkspace.shared.runningApplications.filter { $0.activationPolicy == .regular && $0.processIdentifier != me }.map(\.processIdentifier))
        slow.async {
            for (pid, l) in Dictionary(grouping: Self.raw().filter { !$0.onScreen && pids.contains($0.pid) }, by: \.pid) {
                self.lock.lock(); var want = Set(l.map(\.id)).subtracting(self.known.keys).subtracting(self.hopeless); self.lock.unlock()
                want = want.filter(Server.hasSpace)
                guard !want.isEmpty else { continue }
                let end = Date(timeIntervalSinceNow: 0.25); var n: UInt64 = 0
                while !want.isEmpty, n < 1500, Date() < end {
                    defer { n += 1 }
                    guard let e = Server.element(pid, n) else { break }
                    AXUIElementSetMessagingTimeout(e, 0.05)
                    guard let id = Self.id(e), want.contains(id), (AXWindow.copy(e, kAXRoleAttribute) as String?) == kAXWindowRole else { continue }
                    want.remove(id)
                    guard Self.ordinary(e) else { continue }
                    self.lock.lock(); self.known[id] = e; self.lock.unlock()
                }
                self.lock.lock(); self.hopeless.formUnion(want); self.lock.unlock()
            }
        }
    }

    // MARK: Doing things to one

    /// The window stays where the Mac has it; only its frame changes.
    static func place(_ w: SwitchWindow, _ f: CGRect) {
        if let e = w.element { DispatchQueue.global(qos: .userInteractive).async { AXWindow.setFrame(e, f) } } else { NSApp.window(withWindowNumber: Int(w.id))?.setFrame(AXWindow.toNS(f), display: true) }
    }
    /// Into full screen or out of it. The window is brought forward first, so macOS slides to the right Space.
    static func fullScreen(_ w: SwitchWindow, _ on: Bool) {
        focus(w)
        DispatchQueue.main.asyncAfter(deadline: .now() + (w.minimized || w.hidden || w.elsewhere || w.fullScreen ? 0.9 : 0.15)) {
            if let e = w.element { DispatchQueue.global(qos: .userInteractive).async { AXUIElementSetAttributeValue(e, "AXFullScreen" as CFString, on ? kCFBooleanTrue : kCFBooleanFalse) } } else if let n = NSApp.window(withWindowNumber: Int(w.id)), n.styleMask.contains(.fullScreen) != on { n.toggleFullScreen(nil) }
        }
    }

    static func focus(_ w: SwitchWindow) {
        guard let e = w.element else {
            guard let n = NSApp.window(withWindowNumber: Int(w.id)) else { return }
            if n.isMiniaturized { n.deminiaturize(nil) }
            NSApp.activate(ignoringOtherApps: true); n.makeKeyAndOrderFront(nil)
            return
        }
        DispatchQueue.global(qos: .userInteractive).async {
            let app = AXUIElementCreateApplication(w.pid)
            AXUIElementSetMessagingTimeout(app, 1); AXUIElementSetMessagingTimeout(e, 1)
            if w.hidden { AXUIElementSetAttributeValue(app, kAXHiddenAttribute as CFString, kCFBooleanFalse) }
            if w.minimized { AXUIElementSetAttributeValue(e, kAXMinimizedAttribute as CFString, kCFBooleanFalse) }
            if !Server.bringForward(w.pid, w.id) { AXUIElementSetAttributeValue(app, kAXFrontmostAttribute as CFString, kCFBooleanTrue) }
            AXUIElementSetAttributeValue(e, kAXMainAttribute as CFString, kCFBooleanTrue)
            AXUIElementPerformAction(e, kAXRaiseAction as CFString)
            guard w.minimized else { return }
            // It comes out of the Dock slowly, and only then can it go in front.
            for _ in 0..<12 {
                Thread.sleep(forTimeInterval: 0.08)
                if (AXWindow.copy(e, kAXMinimizedAttribute) as Bool?) == true { AXUIElementSetAttributeValue(e, kAXMinimizedAttribute as CFString, kCFBooleanFalse) } else if depth().contains(w.id) { break }
            }
            _ = Server.bringForward(w.pid, w.id)
            AXUIElementPerformAction(e, kAXRaiseAction as CFString)
        }
    }
    static func close(_ w: SwitchWindow) {
        guard let e = w.element else { NSApp.window(withWindowNumber: Int(w.id))?.performClose(nil); return }
        DispatchQueue.global(qos: .userInteractive).async { if let b: AXUIElement = AXWindow.copy(e, kAXCloseButtonAttribute) { AXUIElementPerformAction(b, kAXPressAction as CFString) } }
    }
    static func minimize(_ w: SwitchWindow, _ on: Bool) {
        guard let e = w.element else { let n = NSApp.window(withWindowNumber: Int(w.id)); on ? n?.miniaturize(nil) : n?.deminiaturize(nil); return }
        DispatchQueue.global(qos: .userInteractive).async { AXUIElementSetAttributeValue(e, kAXMinimizedAttribute as CFString, on ? kCFBooleanTrue : kCFBooleanFalse) }
    }
}

// MARK: - Pictures of the windows

/// Small pictures, taken when the switcher opens and kept in memory only.
/// Main thread only.
final class WindowPreviews: ObservableObject {
    static let shared = WindowPreviews()
    @Published private(set) var images: [CGWindowID: NSImage] = [:]
    private var busy = false
    static var allowed: Bool { ConfigStore.pretend || CGPreflightScreenCaptureAccess() }

    func demo(_ l: [CGWindowID: NSImage]) { images = l }
    func clear() { images = [:] }

    func take(_ ids: [CGWindowID], live: Set<CGWindowID>) {
        images = images.filter { live.contains($0.key) }
        guard !ConfigStore.pretend, !busy, Self.allowed, !ids.isEmpty else { return }
        busy = true
        Task { @MainActor in
            defer { busy = false }
            guard let content = try? await SCShareableContent.excludingDesktopWindows(true, onScreenWindowsOnly: false) else { return }
            let by = Dictionary(content.windows.map { ($0.windowID, $0) }, uniquingKeysWith: { a, _ in a })
            await withTaskGroup(of: (CGWindowID, CGImage?).self) { group in
                for id in ids.prefix(40) {
                    guard let w = by[id], w.frame.width > 1, w.frame.height > 1 else { continue }
                    let c = SCStreamConfiguration(), k = min(1, 560 / max(w.frame.width, w.frame.height * 1.6))
                    c.width = Int(w.frame.width * k); c.height = Int(w.frame.height * k); c.showsCursor = false; c.ignoreShadowsSingleWindow = true
                    group.addTask { (id, try? await SCScreenshotManager.captureImage(contentFilter: SCContentFilter(desktopIndependentWindow: w), configuration: c)) }
                }
                for await (id, i) in group { if let i { images[id] = NSImage(cgImage: i, size: NSSize(width: i.width, height: i.height)) } }
            }
        }
    }
}
