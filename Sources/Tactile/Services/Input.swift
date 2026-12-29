import AppKit
import CMultitouch
import Foundation
import QuartzCore

struct PadTouch: Identifiable {
    let id: Int        // unique per device+finger
    let state: Int32
    let x: CGFloat     // 0 = left
    let y: CGFloat     // 0 = edge nearest the user
    var pressure: Double = 0
    var size: Double = 0
    var isDown: Bool { state == 3 || state == 4 }
}

// MARK: - Multitouch (private MultitouchSupport framework)

final class MultitouchMonitor {
    static let shared = MultitouchMonitor()

    /// Called on the main thread with each frame while `listening` is true.
    var onFrame: (([PadTouch]) -> Void)?
    /// Frames for the trackpad force lab (scale, sketch pad, instruments).
    var onLabFrame: (([PadTouch]) -> Void)?
    /// Read from the multitouch thread; a plain flag is fine for this purpose.
    var listening = false
    var labListening = false
    /// Frames for gesture haptics.
    var onGestureFrame: (([PadTouch]) -> Void)?
    var gestureListening = false
    var builtInOnly = false
    /// Any number of other listeners, by name.
    private var extra: [String: ([PadTouch]) -> Void] = [:]
    private var extraListening = false
    func listen(_ name: String, _ f: (([PadTouch]) -> Void)?) { extra[name] = f; extraListening = !extra.isEmpty }
    private(set) var deviceCount: Int32 = 0
    private(set) var aspect: CGFloat = 1.6

    @discardableResult
    func start() -> Int32 {
        deviceCount = hp_mt_start { touches, count, _, deviceIndex, builtIn in
            MultitouchMonitor.shared.receive(touches, count, deviceIndex, builtIn)
        }
        var w: Int32 = 0, h: Int32 = 0
        if hp_mt_surface_size(&w, &h), h > 0 { aspect = CGFloat(w) / CGFloat(h) }
        return deviceCount
    }

    func stop() { hp_mt_stop() }

    private func receive(_ ptr: UnsafePointer<HPTouch>?, _ count: Int32, _ device: Int32, _ builtIn: Bool) {
        guard listening || labListening || gestureListening || extraListening, !(builtInOnly && !builtIn) else { return }
        var out: [PadTouch] = []
        if let ptr, count > 0 {
            out.reserveCapacity(Int(count))
            for i in 0..<Int(count) {
                let t = ptr[i]
                out.append(PadTouch(id: Int(device) * 1000 + Int(t.identifier), state: t.state,
                                    x: CGFloat(t.x), y: CGFloat(t.y), pressure: Double(t.pressure), size: Double(t.size)))
            }
        }
        let dev = Int(device)
        DispatchQueue.main.async { [weak self] in self?.deliver(out, device: dev) }
    }

    // Merge frames from several devices so one device's frame doesn't "lift" another's fingers.
    private var perDevice: [Int: [PadTouch]] = [:]

    private func deliver(_ touches: [PadTouch], device: Int) {
        perDevice[device] = touches
        let all = perDevice.values.flatMap { $0 }
        if listening { onFrame?(all) }
        if labListening { onLabFrame?(all) }
        if gestureListening { onGestureFrame?(all) }
        if extraListening { extra.values.forEach { $0(all) } }
    }

    func resetFrames() { perDevice.removeAll() }
}

// MARK: - Global event tap (trigger key + pointer suppression)

final class InputTap {
    var onFlags: ((CGEventFlags) -> Void)?
    /// Return true to swallow the key.
    var onKeyDown: ((Int64) -> Bool)?
    /// Whether pointer events (clicks, scrolls, moves, gestures) should be swallowed right now.
    var suppressPointer: () -> Bool = { false }
    var suppressMoves: () -> Bool = { false }

    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    private var swallowedDowns = Set<UInt32>()

    var isRunning: Bool { tap.map { CGEvent.tapIsEnabled(tap: $0) } ?? false }

    private static let downToUp: [UInt32: UInt32] = [
        CGEventType.leftMouseDown.rawValue: CGEventType.leftMouseUp.rawValue,
        CGEventType.rightMouseDown.rawValue: CGEventType.rightMouseUp.rawValue,
        CGEventType.otherMouseDown.rawValue: CGEventType.otherMouseUp.rawValue,
    ]
    private static let dragTypes: Set<UInt32> = [
        CGEventType.leftMouseDragged.rawValue, CGEventType.rightMouseDragged.rawValue, CGEventType.otherMouseDragged.rawValue,
    ]
    // scrollWheel + NSEvent gesture types: rotate 18, begin 19, end 20, gesture 29, magnify 30, swipe 31, smartMagnify 32, pressure 34
    private static let gestureTypes: Set<UInt32> = [CGEventType.scrollWheel.rawValue, 18, 19, 20, 29, 30, 31, 32, 34]

    func start() -> Bool {
        if tap != nil { return true }
        var mask: CGEventMask = 0
        let types: [CGEventType] = [.flagsChanged, .keyDown, .mouseMoved,
                                    .leftMouseDown, .leftMouseUp, .rightMouseDown, .rightMouseUp,
                                    .otherMouseDown, .otherMouseUp, .leftMouseDragged, .rightMouseDragged,
                                    .otherMouseDragged, .scrollWheel]
        for t in types { mask |= CGEventMask(1) << CGEventMask(t.rawValue) }
        for raw in Self.gestureTypes { mask |= CGEventMask(1) << CGEventMask(raw) }

        let callback: CGEventTapCallBack = { _, type, event, refcon in
            guard let refcon else { return Unmanaged.passUnretained(event) }
            let me = Unmanaged<InputTap>.fromOpaque(refcon).takeUnretainedValue()
            return me.handle(type: type, event: event)
        }
        guard let tap = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                                          eventsOfInterest: mask, callback: callback,
                                          userInfo: Unmanaged.passUnretained(self).toOpaque()) else {
            return false
        }
        self.tap = tap
        source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)
        return true
    }

    private func handle(type: CGEventType, event: CGEvent) -> Unmanaged<CGEvent>? {
        let raw = type.rawValue
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
            return Unmanaged.passUnretained(event)
        }
        if type == .flagsChanged {
            onFlags?(event.flags)
            return Unmanaged.passUnretained(event)
        }
        if event.getIntegerValueField(.eventSourceUserData) == KeySender.magic {
            return Unmanaged.passUnretained(event)
        }
        if type == .keyDown {
            InputActivity.lastKeyTime = CACurrentMediaTime()
            if onKeyDown?(event.getIntegerValueField(.keyboardEventKeycode)) == true { return nil }
            return Unmanaged.passUnretained(event)
        }

        // Pointer events
        if Self.downToUp[raw] != nil {
            InputActivity.lastClickTime = CACurrentMediaTime()
            if suppressPointer() { swallowedDowns.insert(raw); return nil }
            return Unmanaged.passUnretained(event)
        }
        if let down = Self.downToUp.first(where: { $0.value == raw })?.key {
            if swallowedDowns.remove(down) != nil { return nil }
            return Unmanaged.passUnretained(event)
        }
        if Self.dragTypes.contains(raw) || Self.gestureTypes.contains(raw) {
            return suppressPointer() ? nil : Unmanaged.passUnretained(event)
        }
        if type == .mouseMoved {
            return suppressMoves() ? nil : Unmanaged.passUnretained(event)
        }
        return Unmanaged.passUnretained(event)
    }
}
