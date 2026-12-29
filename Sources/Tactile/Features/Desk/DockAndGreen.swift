import AppKit
import ApplicationServices
import Combine
import SwiftUI

// MARK: - Windows of an app, over its Dock icon

final class DockPreviews: ObservableObject {
    static let shared = DockPreviews()
    @Published private(set) var windows: [SwitchWindow] = []
    @Published private(set) var app = ""
    private var panel: NSPanel?
    private var timer: Timer?
    private var bag = Set<AnyCancellable>()
    private var over: (pid: pid_t, icon: CGRect)?, since = 0.0, shown: pid_t?, left = 0.0

    func start() {
        ConfigStore.shared.$config.map(\.tools.dockPreviews).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            self?.timer?.invalidate(); self?.timer = nil; if !on { self?.hide() }
            guard on, !ConfigStore.pretend else { return }
            let t = Timer(timeInterval: 0.09, repeats: true) { [weak self] _ in self?.look() }; t.tolerance = 0.03
            RunLoop.main.add(t, forMode: .common); self?.timer = t
        }.store(in: &bag)
    }
    /// Near enough to an edge to be over the Dock.
    static func nearDock(_ p: NSPoint, _ screen: NSRect, _ free: NSRect, side: String, tile: CGFloat) -> Bool {
        // a Dock that hides leaves no room free, so its size counts too
        switch side {
        case "left": return p.x - screen.minX <= max(free.minX - screen.minX, tile)
        case "right": return screen.maxX - p.x <= max(screen.maxX - free.maxX, tile)
        default: return p.y - screen.minY <= max(free.minY - screen.minY, tile)
        }
    }
    /// Where the Dock is and how far it reaches into the screen.
    private static var place: (side: String, tile: CGFloat) {
        func v(_ k: String) -> Any? { CFPreferencesCopyAppValue(k as CFString, "com.apple.dock" as CFString) }
        let big = v("magnification") as? Bool == true ? (v("largesize") as? Double ?? 64) : 0
        return (v("orientation") as? String ?? "bottom", max(v("tilesize") as? Double ?? 64, big) + 28)
    }
    private func look() {
        let p = NSEvent.mouseLocation, now = CACurrentMediaTime()
        if let f = panel?.frame, f.insetBy(dx: -12, dy: -24).contains(p) { left = now; return }
        guard let s = NSScreen.screens.first(where: { NSMouseInRect(p, $0.frame, false) }), case let at = Self.place, Self.nearDock(p, s.frame, s.visibleFrame, side: at.side, tile: at.tile), NSEvent.pressedMouseButtons == 0, let d = Self.icon(at: AXWindow.toAX(point: p)) else {
            over = nil; if shown != nil, now - left > 0.25 { hide() }; return
        }
        left = now
        if over?.pid != d.pid { over = d; since = now }
        if shown != d.pid, now - since > (shown == nil ? ConfigStore.shared.config.tools.dockDelay : 0.08) { show(d.pid, d.icon, s) }
    }
    private static let system = AXUIElementCreateSystemWide()
    static func icon(at p: CGPoint) -> (pid: pid_t, icon: CGRect)? {
        var e: AXUIElement?
        AXUIElementSetMessagingTimeout(system, 0.1)
        guard AXUIElementCopyElementAtPosition(system, Float(p.x), Float(p.y), &e) == .success, let e, (AXWindow.copy(e, kAXSubroleAttribute) as String?) == "AXApplicationDockItem",
              let u: NSURL = AXWindow.copy(e, kAXURLAttribute), let f = AXWindow.frame(e) else { return nil }
        let path = (u as URL).standardizedFileURL.path
        return NSWorkspace.shared.runningApplications.first { $0.bundleURL?.standardizedFileURL.path == path }.map { ($0.processIdentifier, f) }
    }
    private func show(_ pid: pid_t, _ icon: CGRect, _ s: NSScreen) {
        shown = pid
        WindowFinder.shared.find { [weak self] f in
            guard let self, self.shown == pid else { return }
            let l = f.windows.filter { $0.pid == pid }
            guard !l.isEmpty else { self.hide(keep: true); return }
            self.windows = Array(l.prefix(8)); self.app = l[0].app
            WindowPreviews.shared.take(self.windows.map(\.id), live: Set(f.windows.map(\.id)))
            self.place(icon, s)
        }
    }
    private func place(_ icon: CGRect, _ s: NSScreen) {
        let v = NSHostingView(rootView: DockPreviewView(model: self)), size = v.fittingSize, i = AXWindow.toNS(icon)
        let p = panel ?? KeyPanel.make(.zero, level: .popUpMenu); panel = p
        p.contentView = v
        var o = NSPoint(x: i.midX - size.width / 2, y: i.maxY + 10)
        if i.midX - s.frame.minX < 100, i.midY - s.frame.minY > 100 { o = NSPoint(x: i.maxX + 10, y: i.midY - size.height / 2) } else if s.frame.maxX - i.midX < 100, i.midY - s.frame.minY > 100 { o = NSPoint(x: i.minX - 10 - size.width, y: i.midY - size.height / 2) }
        o.x = min(max(o.x, s.frame.minX + 8), s.frame.maxX - size.width - 8); o.y = min(max(o.y, s.frame.minY + 8), s.frame.maxY - size.height - 8)
        p.setFrame(NSRect(origin: o, size: size), display: true); p.orderFrontRegardless()
    }
    func hide(keep: Bool = false) { panel?.orderOut(nil); if !keep { shown = nil }; windows = [] }
    var isUp: Bool { panel?.isVisible == true && !windows.isEmpty }
    func demo(_ l: [SwitchWindow]) { windows = l; app = l.first?.app ?? "" }
    func open(_ w: SwitchWindow) { WindowFinder.focus(w); hide() }
    func close(_ w: SwitchWindow) { WindowFinder.close(w); windows.removeAll { $0.id == w.id }; if windows.isEmpty { hide() } }
}
struct DockPreviewView: View {
    @ObservedObject var model: DockPreviews
    @ObservedObject private var pictures = WindowPreviews.shared
    @State private var over: CGWindowID?
    var body: some View {
        HStack(spacing: 10) {
            ForEach(model.windows) { w in
                VStack(spacing: 7) {
                    ZStack {
                        if let i = pictures.images[w.id] { Image(nsImage: i).resizable().aspectRatio(contentMode: .fit).clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous)) }
                        else { RoundedRectangle(cornerRadius: 7, style: .continuous).fill(.white.opacity(0.08)); if let i = w.icon { Image(nsImage: i).resizable().frame(width: 44, height: 44) } }
                    }
                    .frame(width: 190, height: 118)
                    .overlay(alignment: .topTrailing) {
                        if over == w.id { Button { model.close(w) } label: { Image(systemName: "xmark").font(.system(size: 10, weight: .black)).frame(width: 22, height: 22).background(Circle().fill(.black.opacity(0.75))) }.buttonStyle(.plain).padding(5).accessibilityLabel("Close window") }
                    }
                    Text(w.name).font(.system(size: 11.5, weight: .semibold)).lineLimit(1).frame(maxWidth: 180)
                }
                .foregroundStyle(.white).padding(8).background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(.white.opacity(over == w.id ? 0.16 : 0)))
                .contentShape(Rectangle()).onHover { over = $0 ? w.id : over == w.id ? nil : over }.onTapGesture { model.open(w) }
            }
        }
        .padding(8).background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(Color(white: 0.11).opacity(0.97))).overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).strokeBorder(.white.opacity(0.12))).fixedSize()
    }
}

// MARK: - The green button fills the screen

final class GreenButton {
    static let shared = GreenButton()
    private var tap: CFMachPort?, source: CFRunLoopSource?, caught = false
    private var bag = Set<AnyCancellable>()
    func start() { ConfigStore.shared.$config.map(\.tools.greenButton).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] in self?.listen($0) }.store(in: &bag) }

    private func listen(_ on: Bool) {
        if !on { if let tap { CGEvent.tapEnable(tap: tap, enable: false); CFMachPortInvalidate(tap) }; if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }; tap = nil; source = nil; return }
        guard tap == nil, !ConfigStore.pretend, AXIsProcessTrusted() else { return }
        let mask = CGEventMask(1 << CGEventType.leftMouseDown.rawValue | 1 << CGEventType.leftMouseUp.rawValue)
        guard let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap, eventsOfInterest: mask, callback: { _, type, e, me in
            guard let me else { return Unmanaged.passUnretained(e) }
            let g = Unmanaged<GreenButton>.fromOpaque(me).takeUnretainedValue()
            if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput { if let t = g.tap { CGEvent.tapEnable(tap: t, enable: true) }; return Unmanaged.passUnretained(e) }
            if type == .leftMouseUp { defer { g.caught = false }; return g.caught ? nil : Unmanaged.passUnretained(e) }
            g.caught = g.press(e); return g.caught ? nil : Unmanaged.passUnretained(e)
        }, userInfo: Unmanaged.passUnretained(self).toOpaque()) else { return }
        tap = t; source = CFMachPortCreateRunLoopSource(nil, t, 0); CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes); CGEvent.tapEnable(tap: t, enable: true)
    }
    /// The three buttons sit in a window's top left corner, so nothing else has to be looked at.
    static func inCorner(_ p: CGPoint, _ w: CGRect) -> Bool { CGRect(x: w.minX + 36, y: w.minY, width: 76, height: 56).contains(p) }
    func press(_ e: CGEvent) -> Bool {
        let p = e.location, f = e.flags
        guard !f.contains(.maskAlternate), !f.contains(.maskControl), !f.contains(.maskCommand) else { return false }
        let top = (CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []).first {
            ($0[kCGWindowLayer as String] as? Int) == 0 && ($0[kCGWindowBounds as String] as? NSDictionary).flatMap { CGRect(dictionaryRepresentation: $0) }?.contains(p) == true
        }
        guard let b = top?[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b), Self.inCorner(p, r), (top?[kCGWindowOwnerPID as String] as? pid_t) != getpid() else { return false }
        let sys = AXUIElementCreateSystemWide(); AXUIElementSetMessagingTimeout(sys, 0.15)
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(sys, Float(p.x), Float(p.y), &el) == .success, let el, let sub: String = AXWindow.copy(el, kAXSubroleAttribute), sub == "AXFullScreenButton" || sub == "AXZoomButton",
              let w: AXUIElement = AXWindow.copy(el, kAXWindowAttribute), (AXWindow.copy(w, "AXFullScreen") as Bool?) != true else { return false }
        DispatchQueue.main.async { Self.fill(w) }
        return true
    }
    /// Fills the free part of the screen; a second press gives the old size back.
    static func fill(_ w: AXUIElement) {
        guard let now = AXWindow.frame(w), let s = AXWindow.screen(for: now) else { return }
        let full = AXWindow.toAX(s.visibleFrame), m = WindowManager.shared
        AXWindow.raise(w)
        if now.isClose(to: full, tolerance: 12) { m.snap(w, to: Self.smaller(m.originalSize(of: w, current: now), in: full)) ; m.forget(w) } else { m.snap(w, to: full, from: now) }
    }
    static func smaller(_ old: CGSize?, in full: CGRect) -> CGRect {
        let z = old.map { CGSize(width: min($0.width, full.width), height: min($0.height, full.height)) } ?? CGSize(width: full.width * 0.7, height: full.height * 0.75)
        return CGRect(x: full.midX - z.width / 2, y: full.midY - z.height / 2, width: z.width, height: z.height)
    }
}

struct DockAndGreenSections: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        Section("Dock previews") {
            Toggle("Show an app's windows over its Dock icon", isOn: $store.config.tools.dockPreviews)
            SliderRow(title: "After", value: $store.config.tools.dockDelay, range: 0.1...1.2) { String(format: "%.1f s", $0) }.disabled(!store.config.tools.dockPreviews)
            if store.config.tools.dockPreviews, !WindowPreviews.allowed { Button("Allow Screen Recording to see pictures") { CGRequestScreenCaptureAccess() } }
        }
        Section {
            Toggle("The green button fills the screen", isOn: $store.config.tools.greenButton)
        } header: { Text("Green button") }
    }
}
