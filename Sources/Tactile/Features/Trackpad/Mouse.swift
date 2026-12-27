import AppKit
import Combine
import QuartzCore
import SwiftUI

// MARK: - Config

enum WheelMode: String, Codable, CaseIterable, Identifiable {
    case system, smooth, lines, pixels
    var id: String { rawValue }
    var label: String {
        switch self {
        case .system: return "macOS default"
        case .smooth: return "Smooth"
        case .lines: return "Linear, by lines"
        case .pixels: return "Linear, by pixels"
        }
    }
}

enum ScrollModifierAction: String, Codable, CaseIterable, Identifiable {
    case auto, sideways, slow, fast, zoom, block
    var id: String { rawValue }
    var label: String {
        switch self {
        case .auto: return "Default"
        case .sideways: return "Scroll sideways"
        case .slow: return "Slow (¼ speed)"
        case .fast: return "Fast (3× speed)"
        case .zoom: return "Zoom (⌘+ / ⌘−)"
        case .block: return "Don't scroll"
        }
    }
}

enum PointerMode: String, Codable, CaseIterable, Identifiable {
    case system, custom, linear
    var id: String { rawValue }
    var label: String {
        switch self {
        case .system: return "macOS default"
        case .custom: return "Custom acceleration"
        case .linear: return "No acceleration (linear)"
        }
    }
}

struct MouseConfig: Codable, Equatable {
    var enabled = true
    // Mouse wheel (discrete scrolling)
    var wheelReverseVertical = false
    var wheelReverseHorizontal = false
    var wheelMode: WheelMode = .system
    var wheelLines: Double = 3
    var wheelPixels: Double = 60
    var smoothDistance: Double = 90
    var smoothDuration: Double = 0.14
    // Trackpad & Magic Mouse (continuous scrolling)
    var trackpadReverseVertical = false
    var trackpadReverseHorizontal = false
    // Modifier keys while scrolling
    var modCommand: ScrollModifierAction = .auto
    var modShift: ScrollModifierAction = .auto
    var modOption: ScrollModifierAction = .auto
    var modControl: ScrollModifierAction = .auto
    var modifiersOnTrackpad = false
    // Pointer (mice only; the built-in trackpad is left alone)
    var pointerMode: PointerMode = .system
    var pointerAcceleration: Double = 0.6875
    var pointerSpeed: Double = 1
    // Buttons
    var universalBackForward = false
    var backForwardApps = "Safari, Finder, Music, App Store, System Settings, Podcasts, TV"
    var middleDragScroll = false
    var buttonActions: [String: PadAction] = [:]
    var debounceMs: Double = 0
    // Exceptions
    var excludedApps = ""
}

// MARK: - Pointer tuning (IOHIDEventSystemClient service properties)

/// Sets acceleration and speed on connected mice. Values are 16.16 fixed point;
/// an acceleration of -1 is what `com.apple.mouse.scaling -1` means: no acceleration.
final class PointerTuner {
    static let shared = PointerTuner()

    private typealias CreateFn = @convention(c) (CFAllocator?) -> Unmanaged<AnyObject>?
    private typealias SetMatchFn = @convention(c) (AnyObject, CFDictionary) -> Void
    private typealias CopySvcFn = @convention(c) (AnyObject) -> Unmanaged<CFArray>?
    private typealias CopyPropFn = @convention(c) (AnyObject, CFString) -> Unmanaged<AnyObject>?
    private typealias SetPropFn = @convention(c) (AnyObject, CFString, AnyObject) -> Bool

    private static let lib = dlopen("/System/Library/Frameworks/IOKit.framework/IOKit", RTLD_NOW)
    private static func sym<T>(_ name: String, _: T.Type) -> T? {
        guard let lib, let p = dlsym(lib, name) else { return nil }
        return unsafeBitCast(p, to: T.self)
    }
    private let copyServices = PointerTuner.sym("IOHIDEventSystemClientCopyServices", CopySvcFn.self)
    private let copyProp = PointerTuner.sym("IOHIDServiceClientCopyProperty", CopyPropFn.self)
    private let setProp = PointerTuner.sym("IOHIDServiceClientSetProperty", SetPropFn.self)
    private var client: AnyObject?

    static let defaultResolution = 400 * 65536
    private let savedKey = "pointer.originalAcceleration"

    struct Device: Identifiable, Equatable {
        let id: String
        let name: String
        let transport: String
        let builtIn: Bool
        let acceleration: Double?
    }

    init() {
        if let create = Self.sym("IOHIDEventSystemClientCreate", CreateFn.self),
           let setMatch = Self.sym("IOHIDEventSystemClientSetMatching", SetMatchFn.self),
           let c = create(kCFAllocatorDefault)?.takeRetainedValue() {
            setMatch(c, ["DeviceUsagePage": 1, "DeviceUsage": 2] as CFDictionary)
            client = c
        }
    }

    private var services: [AnyObject] {
        guard let client, let copyServices else { return [] }
        return copyServices(client)?.takeRetainedValue() as? [AnyObject] ?? []
    }

    private func prop(_ s: AnyObject, _ key: String) -> Any? { copyProp?(s, key as CFString)?.takeRetainedValue() }

    /// Mice and other external pointing devices (not the built-in trackpad).
    private var mice: [AnyObject] {
        services.filter { s in
            (prop(s, "Built-In") as? Bool) != true && (prop(s, "Built-In") as? Int) != 1 && prop(s, "HIDMouseAcceleration") != nil
        }
    }

    func devices() -> [Device] {
        services.map { s in
            let name = (prop(s, "Product") as? String)?.trimmingCharacters(in: .whitespaces) ?? "Pointing device"
            let builtIn = (prop(s, "Built-In") as? Bool) == true || (prop(s, "Built-In") as? Int) == 1
            let id = (prop(s, "RegistryID") as? NSNumber)?.stringValue ?? name
            let accel = (prop(s, "HIDMouseAcceleration") as? NSNumber).map { $0.doubleValue / 65536 }
            return Device(id: id, name: name, transport: prop(s, "Transport") as? String ?? "", builtIn: builtIn, acceleration: accel)
        }
    }

    /// Applies the config if it differs from what the devices report. Cheap; called every few seconds
    /// so it also covers mice that reconnect and System Settings writing its own values.
    func apply(_ c: MouseConfig) {
        guard let setProp else { return }
        let active = c.enabled && c.pointerMode != .system
        for s in mice {
            guard let cur = (prop(s, "HIDMouseAcceleration") as? NSNumber)?.intValue else { continue }
            if active, UserDefaults.standard.object(forKey: savedKey) == nil, cur >= 0 {
                UserDefaults.standard.set(cur, forKey: savedKey)
            }
            let accel: Int
            let resolution: Int
            switch (active, c.pointerMode) {
            case (true, .linear):
                accel = -65536
                resolution = Int(Double(Self.defaultResolution) / max(c.pointerSpeed, 0.1))
            case (true, .custom):
                accel = Int(c.pointerAcceleration * 65536)
                resolution = Self.defaultResolution
            default:
                guard let saved = UserDefaults.standard.object(forKey: savedKey) as? Int else { continue }
                accel = saved
                resolution = Self.defaultResolution
            }
            if cur != accel { _ = setProp(s, "HIDMouseAcceleration" as CFString, accel as NSNumber) }
            let curRes = (prop(s, "HIDPointerResolution") as? NSNumber)?.intValue ?? Self.defaultResolution
            if curRes != resolution { _ = setProp(s, "HIDPointerResolution" as CFString, resolution as NSNumber) }
        }
        if !active, UserDefaults.standard.object(forKey: savedKey) != nil, mice.allSatisfy({ (prop($0, "HIDMouseAcceleration") as? NSNumber)?.intValue ?? 0 >= 0 }) {
            UserDefaults.standard.removeObject(forKey: savedKey)
        }
    }
}

// MARK: - Smooth scrolling

/// Turns wheel notches into an eased stream of pixel scroll events.
final class SmoothScroller {
    private var remaining = CGPoint.zero   // pixels still to scroll (x = horizontal, y = vertical)
    private var carry = CGPoint.zero
    private var timer: DispatchSourceTimer?
    private var last = CACurrentMediaTime()
    var duration: Double = 0.14

    func add(dx: Double, dy: Double) {
        // Reversing direction cancels the rest of the previous glide.
        if dy != 0, (dy > 0) != (remaining.y > 0), remaining.y != 0 { remaining.y = 0 }
        if dx != 0, (dx > 0) != (remaining.x > 0), remaining.x != 0 { remaining.x = 0 }
        remaining.x += dx
        remaining.y += dy
        if timer == nil {
            last = CACurrentMediaTime()
            let t = DispatchSource.makeTimerSource(queue: .main)
            t.schedule(deadline: .now(), repeating: .milliseconds(8))
            t.setEventHandler { [weak self] in self?.frame() }
            t.resume()
            timer = t
        }
    }

    func stop() {
        timer?.cancel()
        timer = nil
        remaining = .zero
        carry = .zero
    }

    private func frame() {
        let now = CACurrentMediaTime()
        let dt = min(now - last, 0.05)
        last = now
        let k = 1 - exp(-dt / max(duration / 3, 0.01))
        var step = CGPoint(x: remaining.x * k, y: remaining.y * k)
        remaining.x -= step.x
        remaining.y -= step.y
        step.x += carry.x
        step.y += carry.y
        let ix = Int32(step.x.rounded(.towardZero)), iy = Int32(step.y.rounded(.towardZero))
        carry = CGPoint(x: step.x - Double(ix), y: step.y - Double(iy))
        if ix != 0 || iy != 0 { MouseController.postPixelScroll(dx: ix, dy: iy) }
        if abs(remaining.x) < 0.5, abs(remaining.y) < 0.5 { stop() }
    }
}

// MARK: - Controller

final class MouseController: ObservableObject {
    static let shared = MouseController()

    @Published private(set) var devices: [PointerTuner.Device] = []
    @Published private(set) var tapRunning = false
    @Published private(set) var lastScroll = ""

    private var config: MouseConfig { ConfigStore.shared.config.mouse }
    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    private var cancellables = Set<AnyCancellable>()
    private var timer: Timer?
    private let smooth = SmoothScroller()
    private var frontApp = ""
    private var zoomCarry = 0.0
    private var swallowedUps = Set<Int64>()
    private var lastUp: [Int64: CFTimeInterval] = [:]
    private var debouncedUps = Set<Int64>()
    private var middleDrag: (moved: Double, active: Bool) = (0, false)
    private var lastReadout = 0.0

    func start() {
        frontApp = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { [weak self] n in
            self?.frontApp = (n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication)?.localizedName ?? ""
        }
        ConfigStore.shared.$config.map(\.mouse).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.reconcile(c)
        }.store(in: &cancellables)
        timer = Timer.scheduledTimer(withTimeInterval: 3, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.reconcile(self.config)
            self.devices = PointerTuner.shared.devices()
        }
        devices = PointerTuner.shared.devices()
    }

    func shutdown() {
        var c = config
        c.pointerMode = .system
        PointerTuner.shared.apply(c)
        stopTap()
    }

    private func reconcile(_ c: MouseConfig) {
        PointerTuner.shared.apply(c)
        smooth.duration = c.smoothDuration
        if needsTap(c) { startTap() } else { stopTap() }
    }

    private func needsTap(_ c: MouseConfig) -> Bool {
        guard c.enabled else { return false }
        return c.wheelReverseVertical || c.wheelReverseHorizontal || c.wheelMode != .system
            || c.trackpadReverseVertical || c.trackpadReverseHorizontal
            || [c.modCommand, c.modShift, c.modOption, c.modControl].contains { $0 != .auto }
            || c.universalBackForward || c.middleDragScroll || !c.buttonActions.isEmpty || c.debounceMs > 0
    }

    // MARK: Tap

    private func startTap() {
        if let tap {
            if !CGEvent.tapIsEnabled(tap: tap) { CGEvent.tapEnable(tap: tap, enable: true) }
            return
        }
        let types: [CGEventType] = [.scrollWheel, .leftMouseDown, .leftMouseUp, .rightMouseDown, .rightMouseUp,
                                    .otherMouseDown, .otherMouseUp, .otherMouseDragged]
        var mask: CGEventMask = 0
        for t in types { mask |= CGEventMask(1) << CGEventMask(t.rawValue) }
        let callback: CGEventTapCallBack = { _, type, event, refcon in
            guard let refcon else { return Unmanaged.passUnretained(event) }
            return Unmanaged<MouseController>.fromOpaque(refcon).takeUnretainedValue().handle(type, event)
        }
        guard let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                                        eventsOfInterest: mask, callback: callback,
                                        userInfo: Unmanaged.passUnretained(self).toOpaque()) else {
            tapRunning = false
            return   // no Accessibility permission yet; the 3 s timer retries
        }
        tap = t
        source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, t, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: t, enable: true)
        tapRunning = true
    }

    private func stopTap() {
        smooth.stop()
        if middleDrag.active { endMiddleDrag(click: false) }
        guard let tap else { return }
        CGEvent.tapEnable(tap: tap, enable: false)
        if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }
        self.tap = nil
        source = nil
        tapRunning = false
    }

    private func handle(_ type: CGEventType, _ e: CGEvent) -> Unmanaged<CGEvent>? {
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
            return Unmanaged.passUnretained(e)
        }
        if e.getIntegerValueField(.eventSourceUserData) == KeySender.magic { return Unmanaged.passUnretained(e) }
        let c = config
        if Self.listContains(c.excludedApps, frontApp) { return Unmanaged.passUnretained(e) }
        switch type {
        case .scrollWheel: return scroll(e, c)
        case .leftMouseDown, .rightMouseDown, .otherMouseDown: return buttonDown(e, c)
        case .leftMouseUp, .rightMouseUp, .otherMouseUp: return buttonUp(e, c)
        case .otherMouseDragged: return middleDrag.active ? dragScroll(e) : Unmanaged.passUnretained(e)
        default: return Unmanaged.passUnretained(e)
        }
    }

    // MARK: Scrolling

    func scroll(_ e: CGEvent, _ c: MouseConfig) -> Unmanaged<CGEvent>? {
        let continuous = e.getIntegerValueField(.scrollWheelEventIsContinuous) != 0
        let rawY = e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis1)
        var v = ScrollValues(e)

        // Modifier keys
        if !continuous || c.modifiersOnTrackpad {
            let f = e.flags
            let held: [(CGEventFlags, ScrollModifierAction)] = [(.maskCommand, c.modCommand), (.maskShift, c.modShift),
                                                               (.maskAlternate, c.modOption), (.maskControl, c.modControl)]
            if let (flag, action) = held.first(where: { f.contains($0.0) && $0.1 != .auto }) {
                switch action {
                case .auto: break
                case .block: return nil
                case .slow: v.scale(0.25)
                case .fast: v.scale(3)
                case .sideways:
                    v.swapAxes()
                    var nf = f; nf.remove(flag); e.flags = nf
                case .zoom:
                    zoom(by: continuous ? v.pointY : (v.lineY == 0 ? 0 : (v.lineY > 0 ? 40 : -40)))
                    return nil
                }
            }
        }

        // Reverse, per kind of device
        if continuous {
            if c.trackpadReverseVertical { v.flipY() }
            if c.trackpadReverseHorizontal { v.flipX() }
        } else {
            if c.wheelReverseVertical { v.flipY() }
            if c.wheelReverseHorizontal { v.flipX() }
        }

        // Wheel distance
        if !continuous {
            switch c.wheelMode {
            case .system: break
            case .smooth:
                smooth.duration = c.smoothDuration
                smooth.add(dx: Self.sign(v.lineX) * c.smoothDistance, dy: Self.sign(v.lineY) * c.smoothDistance)
                readout("Wheel \(Self.arrow(rawY)) → smooth \(Int(c.smoothDistance)) px")
                return nil
            case .lines:
                v.setLinear(lines: c.wheelLines, points: c.wheelLines * 10)
            case .pixels:
                v.setLinear(lines: max(1, (c.wheelPixels / 10).rounded()), points: c.wheelPixels)
            }
        }
        v.write(to: e)
        readout("\(continuous ? "Trackpad" : "Wheel") \(Self.arrow(rawY)) → \(Int(v.pointY)) px")
        return Unmanaged.passUnretained(e)
    }

    private func zoom(by points: Double) {
        zoomCarry += points
        while abs(zoomCarry) >= 40 {
            let zoomIn = zoomCarry > 0
            KeySender.press(zoomIn ? 24 : 27, flags: .maskCommand)   // ⌘= / ⌘-
            zoomCarry += zoomIn ? -40 : 40
        }
    }

    static func postPixelScroll(dx: Int32, dy: Int32) {
        guard let e = CGEvent(scrollWheelEvent2Source: nil, units: .pixel, wheelCount: 2, wheel1: dy, wheel2: dx, wheel3: 0) else { return }
        e.setIntegerValueField(.scrollWheelEventIsContinuous, value: 1)
        e.setIntegerValueField(.eventSourceUserData, value: KeySender.magic)
        e.post(tap: .cgSessionEventTap)
    }

    // MARK: Buttons

    private func buttonDown(_ e: CGEvent, _ c: MouseConfig) -> Unmanaged<CGEvent>? {
        let button = e.getIntegerValueField(.mouseEventButtonNumber)
        let now = CACurrentMediaTime()

        // Debounce: a press arriving right after a release is switch chatter.
        if c.debounceMs > 0, let up = lastUp[button], now - up < c.debounceMs / 1000 {
            debouncedUps.insert(button)
            return nil
        }
        guard button >= 2 else { return Unmanaged.passUnretained(e) }

        if let action = c.buttonActions[String(button)] {
            ActionRunner.run(action)
            swallowedUps.insert(button)
            return nil
        }
        if c.universalBackForward, button == 3 || button == 4, Self.listContains(c.backForwardApps, frontApp) {
            KeySender.press(button == 3 ? 33 : 30, flags: .maskCommand)   // ⌘[ / ⌘]
            swallowedUps.insert(button)
            return nil
        }
        if c.middleDragScroll, button == 2 {
            middleDrag = (0, true)
            smooth.stop()
            CGAssociateMouseAndMouseCursorPosition(0)
            swallowedUps.insert(button)
            return nil
        }
        return Unmanaged.passUnretained(e)
    }

    private func buttonUp(_ e: CGEvent, _ c: MouseConfig) -> Unmanaged<CGEvent>? {
        let button = e.getIntegerValueField(.mouseEventButtonNumber)
        if debouncedUps.remove(button) != nil { return nil }
        lastUp[button] = CACurrentMediaTime()
        if swallowedUps.remove(button) != nil {
            if button == 2, middleDrag.active { endMiddleDrag(click: middleDrag.moved < 4) }
            return nil
        }
        return Unmanaged.passUnretained(e)
    }

    private func dragScroll(_ e: CGEvent) -> Unmanaged<CGEvent>? {
        let dx = e.getDoubleValueField(.mouseEventDeltaX), dy = e.getDoubleValueField(.mouseEventDeltaY)
        middleDrag.moved += abs(dx) + abs(dy)
        // Content follows the hand, like dragging a page.
        Self.postPixelScroll(dx: Int32((dx * 2).rounded()), dy: Int32((dy * 2).rounded()))
        return nil
    }

    private func endMiddleDrag(click: Bool) {
        middleDrag = (0, false)
        CGAssociateMouseAndMouseCursorPosition(1)
        guard click else { return }
        let loc = CGEvent(source: nil)?.location ?? .zero
        for type in [CGEventType.otherMouseDown, .otherMouseUp] {
            guard let ev = CGEvent(mouseEventSource: nil, mouseType: type, mouseCursorPosition: loc, mouseButton: .center) else { continue }
            ev.setIntegerValueField(.eventSourceUserData, value: KeySender.magic)
            ev.post(tap: .cghidEventTap)
        }
    }

    // MARK: Helpers

    private func readout(_ s: String) {
        let now = CACurrentMediaTime()
        guard now - lastReadout > 0.1 else { return }
        lastReadout = now
        DispatchQueue.main.async { self.lastScroll = s }
    }

    static func listContains(_ list: String, _ name: String) -> Bool {
        guard !name.isEmpty else { return false }
        let n = name.lowercased()
        return list.split(separator: ",").contains { $0.trimmingCharacters(in: .whitespaces).lowercased() == n }
    }

    private static func sign(_ v: Double) -> Double { v == 0 ? 0 : (v > 0 ? 1 : -1) }
    private static func arrow(_ v: Double) -> String { v > 0 ? "↑" : (v < 0 ? "↓" : "↔") }
}

/// The three parallel delta fields of a scroll event, per axis (1 = vertical, 2 = horizontal).
private struct ScrollValues {
    var lineY: Double, lineX: Double
    var fixedY: Double, fixedX: Double
    var pointY: Double, pointX: Double

    init(_ e: CGEvent) {
        lineY = Double(e.getIntegerValueField(.scrollWheelEventDeltaAxis1))
        lineX = Double(e.getIntegerValueField(.scrollWheelEventDeltaAxis2))
        fixedY = e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis1)
        fixedX = e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis2)
        pointY = Double(e.getIntegerValueField(.scrollWheelEventPointDeltaAxis1))
        pointX = Double(e.getIntegerValueField(.scrollWheelEventPointDeltaAxis2))
    }

    mutating func flipY() { lineY = -lineY; fixedY = -fixedY; pointY = -pointY }
    mutating func flipX() { lineX = -lineX; fixedX = -fixedX; pointX = -pointX }
    mutating func swapAxes() { swap(&lineY, &lineX); swap(&fixedY, &fixedX); swap(&pointY, &pointX) }
    mutating func scale(_ k: Double) {
        lineY *= k; lineX *= k; fixedY *= k; fixedX *= k; pointY *= k; pointX *= k
    }
    mutating func setLinear(lines: Double, points: Double) {
        func s(_ v: Double) -> Double { v == 0 ? 0 : (v > 0 ? 1 : -1) }
        let sy = s(fixedY != 0 ? fixedY : lineY), sx = s(fixedX != 0 ? fixedX : lineX)
        lineY = sy * lines; fixedY = sy * lines; pointY = sy * points
        lineX = sx * lines; fixedX = sx * lines; pointX = sx * points
    }

    func write(to e: CGEvent) {
        e.setIntegerValueField(.scrollWheelEventDeltaAxis1, value: Int64(lineY.rounded(.towardZero)))
        e.setIntegerValueField(.scrollWheelEventDeltaAxis2, value: Int64(lineX.rounded(.towardZero)))
        e.setDoubleValueField(.scrollWheelEventFixedPtDeltaAxis1, value: fixedY)
        e.setDoubleValueField(.scrollWheelEventFixedPtDeltaAxis2, value: fixedX)
        e.setIntegerValueField(.scrollWheelEventPointDeltaAxis1, value: Int64(pointY.rounded()))
        e.setIntegerValueField(.scrollWheelEventPointDeltaAxis2, value: Int64(pointX.rounded()))
    }
}

// MARK: - Page

struct MousePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var mouse = MouseController.shared

    private static let buttons: [(Int, String)] = [(2, "Middle button"), (3, "Back button (4)"), (4, "Forward button (5)"), (5, "Button 6"), (6, "Button 7")]

    var body: some View {
        PageForm(heroHeight: 120) {
            hero
        } content: {
            Section {
                Toggle("Reverse vertical scrolling", isOn: $store.config.mouse.wheelReverseVertical)
                Toggle("Reverse horizontal scrolling", isOn: $store.config.mouse.wheelReverseHorizontal)
                Picker("Scrolling", selection: $store.config.mouse.wheelMode) {
                    ForEach(WheelMode.allCases) { Text($0.label).tag($0) }
                }
                switch store.config.mouse.wheelMode {
                case .system: EmptyView()
                case .smooth:
                    SliderRow(title: "Distance per notch", value: $store.config.mouse.smoothDistance, range: 20...300) { "\(Int($0)) px" }
                    SliderRow(title: "Glide", value: $store.config.mouse.smoothDuration, range: 0.05...0.4) { "\(Int($0 * 1000)) ms" }
                case .lines:
                    SliderRow(title: "Lines per notch", value: $store.config.mouse.wheelLines, range: 1...12) { "\(Int($0))" }
                case .pixels:
                    SliderRow(title: "Pixels per notch", value: $store.config.mouse.wheelPixels, range: 4...240) { "\(Int($0)) px" }
                }
            } header: { Text("Mouse wheel") } footer: {
                Footnote("Linear turns off macOS's wheel acceleration, so every notch moves the same distance. Smooth glides instead of jumping.")
            }

            Section {
                Toggle("Reverse vertical scrolling", isOn: $store.config.mouse.trackpadReverseVertical)
                Toggle("Reverse horizontal scrolling", isOn: $store.config.mouse.trackpadReverseHorizontal)
            } header: { Text("Trackpad & Magic Mouse") } footer: {
                Footnote("macOS's Natural Scrolling setting applies to every device. Reverse just the mouse wheel above to keep natural scrolling on the trackpad, or the other way round. Magic Mouse scrolls smoothly like a trackpad, so it counts as one here.")
            }

            Section {
                modifierPicker("⌘ Command", $store.config.mouse.modCommand)
                modifierPicker("⇧ Shift", $store.config.mouse.modShift)
                modifierPicker("⌥ Option", $store.config.mouse.modOption)
                modifierPicker("⌃ Control", $store.config.mouse.modControl)
                Toggle("Also apply to trackpad scrolling", isOn: $store.config.mouse.modifiersOnTrackpad)
            } header: { Text("Holding a key while scrolling") } footer: {
                Footnote("Default leaves the key to macOS and the app. ⌃ Control scrolling is also macOS's screen zoom when that's turned on in Accessibility.")
            }

            Section {
                Picker("Acceleration", selection: $store.config.mouse.pointerMode) {
                    ForEach(PointerMode.allCases) { Text($0.label).tag($0) }
                }
                switch store.config.mouse.pointerMode {
                case .system: EmptyView()
                case .custom:
                    SliderRow(title: "Acceleration", value: $store.config.mouse.pointerAcceleration, range: 0...3) { String(format: "%.2f", $0) }
                case .linear:
                    SliderRow(title: "Speed", value: $store.config.mouse.pointerSpeed, range: 0.25...4) { String(format: "%.2f×", $0) }
                }
            } header: { Text("Pointer (mice)") } footer: {
                Footnote("No acceleration means the pointer moves exactly as far as the mouse does, whatever the speed: steadier for design work and games. The built-in trackpad isn't changed. Turning this back to macOS default restores your previous setting.")
            }

            Section {
                Toggle("Back and forward buttons work everywhere", isOn: $store.config.mouse.universalBackForward)
                if store.config.mouse.universalBackForward {
                    LabeledContent("In these apps") {
                        TextField("", text: $store.config.mouse.backForwardApps).textFieldStyle(.roundedBorder).frame(maxWidth: 360)
                    }
                }
                Toggle("Hold the middle button and move to scroll", isOn: $store.config.mouse.middleDragScroll)
                ForEach(Self.buttons, id: \.0) { b in buttonRow(b.0, b.1) }
                SliderRow(title: "Ignore double clicks faster than", value: $store.config.mouse.debounceMs, range: 0...150) { $0 < 1 ? "Off" : "\(Int($0)) ms" }
            } header: { Text("Buttons") } footer: {
                Footnote("Back and forward send ⌘[ and ⌘] in the listed apps, which ignore mouse side buttons on their own (browsers like Chrome already handle them). A quick middle click without moving still clicks. The double-click filter fixes a worn switch that clicks twice.")
            }

            Section {
                LabeledContent("Leave these apps alone") {
                    TextField("", text: $store.config.mouse.excludedApps, prompt: Text("e.g. a game")).textFieldStyle(.roundedBorder).frame(maxWidth: 360)
                }
                Toggle("Mouse & scroll tweaks", isOn: $store.config.mouse.enabled)
            } header: { Text("Exceptions") } footer: {
                Footnote("Scrolling and button changes are skipped while a listed app is in front. App names as shown in the menu bar, separated by commas.")
            }
        }
    }

    private var hero: some View {
        HStack(alignment: .top, spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Devices").font(.caption).foregroundStyle(.white.opacity(0.55))
                ForEach(mouse.devices.filter { $0.builtIn || $0.name.range(of: "(?i)keyboard|\\bkb\\b", options: .regularExpression) == nil }) { d in
                    HStack(spacing: 8) {
                        Image(systemName: d.builtIn ? "rectangle.and.hand.point.up.left" : "computermouse").frame(width: 22)
                        Text(d.builtIn ? "Built-in trackpad" : d.name).foregroundStyle(.white)
                        if !d.transport.isEmpty, !d.builtIn { Text(d.transport).foregroundStyle(.white.opacity(0.45)) }
                    }
                    .font(.system(size: 13, weight: .medium))
                }
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 8) {
                Text("Last scroll").font(.caption).foregroundStyle(.white.opacity(0.55))
                Text(mouse.lastScroll.isEmpty ? (mouse.tapRunning ? "Scroll to see it here" : "No changes active") : mouse.lastScroll)
                    .font(.system(size: 20, weight: .semibold, design: .rounded)).foregroundStyle(.white).monospacedDigit()
                Label(mouse.tapRunning ? "Active" : "Idle", systemImage: mouse.tapRunning ? "checkmark.circle.fill" : "pause.circle")
                    .font(.caption).foregroundStyle(mouse.tapRunning ? .green : .white.opacity(0.5))
            }
        }
        .padding(.horizontal, 8)
    }

    private func modifierPicker(_ title: String, _ binding: Binding<ScrollModifierAction>) -> some View {
        Picker(title, selection: binding) {
            ForEach(ScrollModifierAction.allCases) { Text($0.label).tag($0) }
        }
    }

    @ViewBuilder
    private func buttonRow(_ number: Int, _ title: String) -> some View {
        let key = String(number)
        let custom = Binding<Bool>(
            get: { store.config.mouse.buttonActions[key] != nil },
            set: { on in store.config.mouse.buttonActions[key] = on ? PadAction(.missionControl) : nil })
        Toggle("\(title): custom action", isOn: custom)
        if store.config.mouse.buttonActions[key] != nil {
            ActionEditor(title: "\(title) does", action: Binding(
                get: { store.config.mouse.buttonActions[key] ?? PadAction() },
                set: { store.config.mouse.buttonActions[key] = $0 }))
        }
    }
}
