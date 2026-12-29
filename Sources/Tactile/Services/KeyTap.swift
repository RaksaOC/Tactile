import AppKit

/// Sees a key before macOS does, for the shortcuts macOS keeps for itself (⌘Space, ⌘Tab). Nothing in System Settings
/// changes, so quitting Tactile gives them back. It runs only while something needs it.
final class KeyTap {
    static let shared = KeyTap()
    /// Answers true to keep the key from everything else.
    typealias Handler = (CGEventType, CGEvent) -> Bool

    private var handlers: [(name: String, run: Handler)] = []
    private var watchers: [String: (CGEventType, CGEvent) -> Void] = [:]
    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    private var retry: Timer?
    private var held = Set<Int64>()

    var isRunning: Bool { tap.map { CGEvent.tapIsEnabled(tap: $0) } ?? false }

    func set(_ name: String, _ handler: Handler?) {
        handlers.removeAll { $0.name == name }
        if let handler { handlers.append((name, handler)) }
        if handlers.isEmpty, watchers.isEmpty { stop() } else { start() }
    }
    /// Sees every key go down and up, and keeps none.
    func watch(_ name: String, _ f: ((CGEventType, CGEvent) -> Void)?) {
        watchers[name] = f
        if handlers.isEmpty, watchers.isEmpty { stop() } else { start() }
    }

    private func start() {
        guard tap == nil, !ConfigStore.pretend else { return }
        if AXIsProcessTrusted(), make() { retry?.invalidate(); retry = nil; return }
        if retry == nil { retry = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.start() } }
    }

    private func make() -> Bool {
        let mask = [CGEventType.keyDown, .keyUp, .flagsChanged].reduce(CGEventMask(0)) { $0 | CGEventMask(1) << CGEventMask($1.rawValue) }
        guard let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap, eventsOfInterest: mask, callback: { _, type, event, me in
            guard let me else { return Unmanaged.passUnretained(event) }
            return Unmanaged<KeyTap>.fromOpaque(me).takeUnretainedValue().handle(type, event) ? nil : Unmanaged.passUnretained(event)
        }, userInfo: Unmanaged.passUnretained(self).toOpaque()) else { return false }
        tap = t
        source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, t, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: t, enable: true)
        return true
    }

    private func stop() {
        retry?.invalidate(); retry = nil
        if let tap { CGEvent.tapEnable(tap: tap, enable: false); CFMachPortInvalidate(tap) }
        if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }
        tap = nil; source = nil; held = []
    }

    func handle(_ type: CGEventType, _ event: CGEvent) -> Bool {
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
            return false
        }
        if event.getIntegerValueField(.eventSourceUserData) == KeySender.magic { return false }
        watchers.values.forEach { $0(type, event) }
        let key = event.getIntegerValueField(.keyboardEventKeycode)
        if type == .keyUp { return held.remove(key) != nil }        // the app never saw it go down
        let taken = handlers.contains { $0.run(type, event) }
        if type == .keyDown { if taken { held.insert(key) } else { held.remove(key) } }
        return type == .keyDown && taken
    }
}
