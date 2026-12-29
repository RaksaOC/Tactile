import AppKit
import SwiftUI

/// `--featuretest --desk-live [DIR]`: the desk as wallpaper and as screen saver on the real screens for some seconds, and what that costs. Only while nobody uses the Mac.
enum DeskLive {
    private static func used() -> Double { var r = rusage(); getrusage(RUSAGE_SELF, &r); return Double(r.ru_utime.tv_sec + r.ru_stime.tv_sec) + Double(r.ru_utime.tv_usec + r.ru_stime.tv_usec) / 1e6 }
    private static func memory() -> Double { var i = task_vm_info_data_t(), n = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / 4); _ = withUnsafeMutablePointer(to: &i) { $0.withMemoryRebound(to: integer_t.self, capacity: Int(n)) { task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &n) } }; return Double(i.phys_footprint) / 1e6 }
    private static func wait(_ t: Double) { RunLoop.main.run(until: Date(timeIntervalSinceNow: t)) }

    static func run() -> Int32 {
        guard ScreenSaver.idle > 60 else { print("somebody is here, not now"); return 2 }
        NSApplication.shared.setActivationPolicy(.accessory)
        var c = WallpaperConfig(); c.saverScene = .desk; ConfigStore.shared.config.desk.top = .walnut; ConfigStore.shared.config.desk.mat = .waves; ConfigStore.shared.config.desk.extras = [DeskExtra(.plant, x: -62, z: -22), DeskExtra(.lava, x: 60, z: -22), DeskExtra(.cat, x: -52, z: 6)]
        DeskBook.shared.start(); wait(1)
        let base = memory()
        let scene = CommandLine.arguments.last.flatMap(WallScene.init(rawValue:)) ?? .desk
        autoreleasepool {
            let all = NSScreen.screens.map { s -> (NSWindow, NSView) in let w = NSWindow(contentRect: s.frame, styleMask: .borderless, backing: .buffered, defer: false); w.isReleasedWhenClosed = false; w.level = .floating; w.ignoresMouseEvents = true; let v = WallArt.view(scene, again: nil, NSRect(origin: .zero, size: s.frame.size)); w.contentView = v; w.orderFrontRegardless(); WallArt.feed(v, scene, c, playing: true); return (w, v) }
            wait(5); let a = used(), t = Date(); wait(6); print(String(format: "%@ on %d screens: %.0f%% of a core, %.0f MB more", scene.rawValue, all.count, (used() - a) / -t.timeIntervalSinceNow * 100, memory() - base))
            if let i = CommandLine.arguments.firstIndex(of: "--grab") { for (k, (w, _)) in all.enumerated() { if let g = CGWindowListCreateImage(.null, .optionIncludingWindow, CGWindowID(w.windowNumber), [.boundsIgnoreFraming, .nominalResolution]) { try? NSBitmapImageRep(cgImage: g).representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: CommandLine.arguments[i + 1] + "/live-\(k).png")) } } }
            for (w, v) in all { WallArt.stop(v); w.orderOut(nil); w.contentView = nil }
        }
        wait(2); print(String(format: "  and after it: %.0f MB more", memory() - base))
        // the saver comes, and goes with the first key
        ConfigStore.shared.config.wallpaper.saverScene = .desk; ScreenSaver.shared.play(); wait(3); let on = NSApp.windows.filter { $0.level == .screenSaver && $0.isVisible }.count
        let e = NSEvent.keyEvent(with: .keyDown, location: .zero, modifierFlags: [], timestamp: 0, windowNumber: 0, context: nil, characters: "a", charactersIgnoringModifiers: "a", isARepeat: false, keyCode: 0)!; NSApp.postEvent(e, atStart: false)
        for _ in 0..<20 { if let e = NSApp.nextEvent(matching: .any, until: Date(timeIntervalSinceNow: 0.05), inMode: .default, dequeue: true) { NSApp.sendEvent(e) } }
        wait(1); let left = NSApp.windows.filter { $0.level == .screenSaver && $0.isVisible }.count; print("saver on \(on) of \(NSScreen.screens.count) screens, \(left) left after a key, showing \(ScreenSaver.shared.showing)")
        return on == NSScreen.screens.count && left == 0 ? 0 : 1
    }
}
