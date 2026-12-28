import AppKit
import ApplicationServices

/// Knows when Mission Control or an app's windows are spread out. The Dock says so to anyone with Accessibility.
final class MissionControl {
    static let shared = MissionControl()
    private(set) var open = false { didSet { if open != oldValue { onChange?(open) } } }
    var onChange: ((Bool) -> Void)?
    private var observer: AXObserver?
    private var dock: pid_t = 0
    private var timer: Timer?

    static func state(after note: String, was: Bool) -> Bool {
        switch note {
        case "AXExposeShowAllWindows", "AXExposeShowFrontWindows": return true
        case "AXExposeExit", "AXExposeShowDesktop": return false
        default: return was
        }
    }

    func start() {
        guard timer == nil else { return }
        listen()
        // the Dock can restart, and Accessibility can be allowed later
        timer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in self?.listen() }
        timer?.tolerance = 2
    }

    private func listen() {
        guard AXIsProcessTrusted(), let pid = NSRunningApplication.runningApplications(withBundleIdentifier: "com.apple.dock").first?.processIdentifier, pid != dock else { return }
        if let o = observer { CFRunLoopRemoveSource(CFRunLoopGetMain(), AXObserverGetRunLoopSource(o), .commonModes) }
        observer = nil; dock = 0; open = false
        var o: AXObserver?
        let heard: AXObserverCallback = { _, _, note, _ in
            let m = MissionControl.shared
            m.open = MissionControl.state(after: note as String, was: m.open)
        }
        guard AXObserverCreate(pid, heard, &o) == .success, let o else { return }
        let app = AXUIElementCreateApplication(pid)
        var ok = true
        for n in ["AXExposeShowAllWindows", "AXExposeShowFrontWindows", "AXExposeShowDesktop", "AXExposeExit"] { ok = AXObserverAddNotification(o, app, n as CFString, nil) == .success && ok }
        guard ok else { return } // half a story could leave the notch asleep for good
        CFRunLoopAddSource(CFRunLoopGetMain(), AXObserverGetRunLoopSource(o), .commonModes)
        observer = o; dock = pid
    }
    var listening: Bool { observer != nil }
}
