import AppKit
import AVFoundation
import CoreMotion
import IOKit
import LocalAuthentication
import Speech
import SwiftUI
import Vision

/// The newer features on this Mac's real hardware. Puts everything back, keeps no picture and writes down only numbers.
enum ExtrasLive {
    static func plainWindow() -> Never {
        let app = NSApplication.shared; app.setActivationPolicy(.accessory)
        let w = NSWindow(contentRect: NSRect(x: 300, y: 300, width: 500, height: 320), styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
        w.title = "Test window"; w.orderFrontRegardless(); DispatchQueue.main.asyncAfter(deadline: .now() + 14) { exit(0) }; app.run(); exit(0)
    }
    static func run(_ out: URL) -> Never {
        let app = NSApplication.shared; app.setActivationPolicy(.accessory)
        var lines: [String] = []
        func say(_ s: String) { lines.append(s); try? lines.joined(separator: "\n").write(to: out, atomically: true, encoding: .utf8) }
        func wait(_ t: Double) { RunLoop.main.run(until: Date().addingTimeInterval(t)) }
        func until(_ t: Double, _ f: () -> Bool) { let end = Date().addingTimeInterval(t); while !f(), Date() < end { wait(0.05) } }
        let part = CommandLine.arguments.last ?? "", store = ConfigStore.shared
        func cpu() -> Double { var u = rusage(); getrusage(RUSAGE_SELF, &u); return Double(u.ru_utime.tv_sec + u.ru_stime.tv_sec) + Double(u.ru_utime.tv_usec + u.ru_stime.tv_usec) / 1e6 }
        // a timer, not the main queue: that one has to stay free for the answers
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: false) { _ in
            if part != "b", part != "c" {
                say("allowed: keys \(AXIsProcessTrusted()) · screen \(CGPreflightScreenCaptureAccess()) · camera \(AVCaptureDevice.authorizationStatus(for: .video) == .authorized) · microphone \(AVCaptureDevice.authorizationStatus(for: .audio) == .authorized) · speech \(SFSpeechRecognizer.authorizationStatus().rawValue) · headphone motion \(CMHeadphoneMotionManager.authorizationStatus().rawValue)")
                say("touch id \(AppLock.hasTouchID) · dictation without internet \(SFSpeechRecognizer()?.supportsOnDeviceRecognition ?? false) · headphone motion possible \(CMHeadphoneMotionManager().isDeviceMotionAvailable)")
                // monitors: the same value goes back in
                let m = Monitors.shared; m.find(); until(8) { !m.looking }
                for x in m.all { say("monitor builtin \(x.builtIn) answers \(!x.software) brightness \(Int(x.brightness * 100)) volume \(x.volume.map { "\(Int($0 * 100))" } ?? "none")") }
                let was = m.all; for x in was where !x.software { m.set(x.id, brightness: x.brightness); if let v = x.volume { m.set(x.id, volume: v) } }
                wait(1.2); m.find(); wait(0.1); until(8) { !m.looking }; say("same after writing \(zip(was, m.all).allSatisfy { abs($0.brightness - $1.brightness) < 0.02 && abs(($0.volume ?? 0) - ($1.volume ?? 0)) < 0.02 })")
                // extra bright
                let lamp = DisplayBrightness.get() ?? 0.5; if lamp < 0.3 { DisplayBrightness.set(0.4); wait(1) }; defer { if lamp < 0.3 { DisplayBrightness.set(lamp) } }
                if let s = ExtraBright.screen {
                    let a = s.maximumExtendedDynamicRangeColorComponentValue; store.config.monitors.brightOnBattery = true; store.config.monitors.bright = true; ExtraBright.shared.apply(); wait(2.5)
                    let b = s.maximumExtendedDynamicRangeColorComponentValue; say(String(format: "extra bright: on %@, room %.2f -> %.2f, possible %.1f", "\(ExtraBright.shared.on)", a, b, s.maximumPotentialExtendedDynamicRangeColorComponentValue))
                    store.config.monitors.bright = false; ExtraBright.shared.stop(); say("extra bright off \(!ExtraBright.shared.on)")
                } else { say("extra bright: no screen for it") }
                // key lights
                let l0 = KeyboardBacklight.get() ?? -1; KeyLights.shared.run(true); var seen: [Double] = []; for _ in 0..<12 { KeyLights.shared.key(); wait(0.09); seen.append(KeyboardBacklight.get() ?? -1) }; KeyLights.shared.run(false); wait(0.5)
                say(String(format: "key lights: %.2f, moved between %.2f and %.2f, back at %.2f", l0, seen.min() ?? 0, seen.max() ?? 0, KeyboardBacklight.get() ?? -1)); if l0 >= 0, l0 < 0.05 { KeyboardBacklight.set(l0) }
                // typing sounds, very quiet
                KeySounds.shared.warm(.creamy); wait(1.2); let t0 = CACurrentMediaTime(); KeySounds.shared.play(0, down: true, pack: .creamy, volume: 0.02); let t1 = CACurrentMediaTime(); KeySounds.shared.play(1, down: true, pack: .creamy, volume: 0.02); say(String(format: "typing sound: first %.0f ms, then %.2f ms", (t1 - t0) * 1000, (CACurrentMediaTime() - t1) * 1000))
                // the pulse and the bumps
                if SPUStream.accelerometer.available {
                    BodyLab.shared.read(true); wait(14); say(String(format: "motion: %.0f a second, pulse %@, sureness %.2f", SPUStream.rate, BodyLab.shared.bpm.map { "\(Int($0))" } ?? "none", BodyLab.shared.sure)); BodyLab.shared.read(false)
                } else { say("no motion sensor") }
                store.config.body.bumpy = true; store.config.body.drops = false; BodyLab.shared.start(); wait(3); say(String(format: "shake now %.1f mg, bumpy %@", BodyLab.shared.shake, "\(BodyLab.shared.bumpy)")); store.config.body.bumpy = false; wait(0.3)
            }
            if part != "a" {
                if part != "c" {
                // camera: found or not, never what
                var frames = 0, light = 0.0, poses = 0, others = 0, eyes: [Double] = [], cost: [Double] = [], hands = 0; let lock = NSLock()
                CameraHub.shared.addAnalyzer("live", fps: 10) { px in
                    let t = CACurrentMediaTime(), p = FaceReader.read(px), c = CACurrentMediaTime() - t
                    CVPixelBufferLockBaseAddress(px, .readOnly); var sum = 0; let planar = CVPixelBufferIsPlanar(px)
                    if let b = planar ? CVPixelBufferGetBaseAddressOfPlane(px, 0) : CVPixelBufferGetBaseAddress(px) { let n = (planar ? CVPixelBufferGetBytesPerRowOfPlane(px, 0) : CVPixelBufferGetBytesPerRow(px)) * CVPixelBufferGetHeight(px), q = b.assumingMemoryBound(to: UInt8.self); for k in stride(from: 0, to: n, by: 997) { sum += Int(q[k]) }; sum /= max(n / 997, 1) }
                    CVPixelBufferUnlockBaseAddress(px, .readOnly)
                    let h = VNDetectHumanHandPoseRequest(); try? VNImageRequestHandler(cvPixelBuffer: px).perform([h])
                    lock.lock(); frames += 1; light += Double(sum); cost.append(c); if let p { poses += 1; others += p.others; eyes.append(FaceReader.distance(p.eyes, scale: FaceReader.scale)) }; if h.results?.isEmpty == false { hands += 1 }; lock.unlock()
                }
                wait(8); CameraHub.shared.removeAnalyzer("live"); lock.lock()
                say(String(format: "camera: %d frames, light %.0f of 255, a face in %d, more than one in %d, a hand in %d, %.0f ms each, distance %@", frames, light / Double(max(frames, 1)), poses, others, hands, cost.reduce(0, +) / Double(max(cost.count, 1)) * 1000, eyes.isEmpty ? "none" : String(format: "%.0f cm", eyes.sorted()[eyes.count / 2]))); lock.unlock()
                // drives
                let h = DriveHealth.read(); say("drive health: \(h.map { "\($0.word), \($0.left)% left, \($0.heat) degrees" } ?? "no answer")"); if let s = Drives.measure(FileManager.default.temporaryDirectory, megabytes: 128) { say("drive speed: writes \(Bytes.text(s.write))/s, reads \(Bytes.text(s.read))/s") }
                Drives.shared.look(); if let d = Drives.shared.list.first(where: { $0.name == "Tactile Test Disk" }) { var done: String?; Drives.shared.eject(d) { done = $0 == nil ? "gone" : "failed" }; until(12) { done != nil }; say("test disk: \(done ?? "no answer"), still there \(FileManager.default.fileExists(atPath: d.url.path))") } else { say("no test disk") }
                // network, counted
                let n = HomeNetwork.shared; n.scan(); wait(0.1); until(15) { !n.busy }; say("wi-fi: \(n.people.count) devices, \(n.people.filter { !$0.name.isEmpty }.count) with a name, note \(n.note ?? "-")")
                AppTraffic.shared.retain(); until(12) { !AppTraffic.shared.apps.isEmpty }; for a in AppTraffic.shared.apps.prefix(6) where AppTraffic.shared.places.isEmpty { AppTraffic.shared.pick(a.id); until(4.5) { !AppTraffic.shared.places.isEmpty } }; say("traffic: \(AppTraffic.shared.apps.count) apps, \(AppTraffic.shared.places.count) places for one of them"); AppTraffic.shared.release()
                PodFinder.shared.sound = false; PodFinder.shared.begin(); wait(6); say("airpods nearby: \(PodFinder.shared.list.count), note \(PodFinder.shared.note ?? "-")"); PodFinder.shared.stop()
                say("privacy lists readable: \(PrivacyCheck.rows(FileManager.default.homeDirectoryForCurrentUser.path + "/Library/Application Support/com.apple.TCC/TCC.db") != nil)")
                }
                // drawn people and hands stand in for real ones
                for i in 0..<2 { let p = ExtrasShots.person(i); say("drawn face \(i): \(FaceReader.read(VNImageRequestHandler(cgImage: p), CGSize(width: p.width, height: p.height)).map { String(format: "eyes %.2f, others %d", $0.eyes, $0.others) } ?? "not taken for a face")") }
                for (n, e) in [("paper", "✋"), ("scissors", "✌️"), ("rock", "✊")] {
                    let v = ZStack { Color(red: 0.85, green: 0.9, blue: 0.95); Text(e).font(.system(size: 330)) }.frame(width: 640, height: 480), i = MainActor.assumeIsolated { ImageRenderer(content: v).cgImage! }
                    let r = VNDetectHumanHandPoseRequest(); try? VNImageRequestHandler(cgImage: i).perform([r]); say("drawn \(n): \(r.results?.first.flatMap { Hand.read($0) }.map { "\($0)" } ?? (r.results?.isEmpty == false ? "a hand, unsure" : "no hand"))")
                }
                if ScreenShot.allowed {
                    var pic: CGImage?, done = false; Task { @MainActor in pic = await ScreenShot.take(NSScreen.screens[0]); done = true }; until(6) { done }
                    if let pic { var t = CACurrentMediaTime(); _ = PixelGrid(pic); say(String(format: "  grid %.2f s", CACurrentMediaTime() - t)); t = CACurrentMediaTime(); let rows = TextReader.read(pic); say(String(format: "  first read %.1f s", CACurrentMediaTime() - t)); t = CACurrentMediaTime(); _ = TextReader.read(pic); say(String(format: "  second read %.1f s", CACurrentMediaTime() - t)); t = CACurrentMediaTime(); let w = TextReader.text(rows).split(whereSeparator: \.isWhitespace).count; say(String(format: "screenshot %dx%d, %d words read in %.1f s, measured a gap %@", pic.width, pic.height, w, CACurrentMediaTime() - t, "\(PixelGrid(pic)?.space(pic.width / 2, pic.height / 2) != nil)")) } else { say("screenshot failed") }
                } else { say("no screen permission here") }
                // the Dock, with the pointer, only while nobody is at the Mac
                let quiet = [CGEventType.mouseMoved, .keyDown, .leftMouseDown, .scrollWheel].map { CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: $0) }.min() ?? 0
                if quiet > 45, let s = NSScreen.screens.first {
                    let home = CGEvent(source: nil)?.location ?? .zero
                    func go(_ p: CGPoint) { CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: p, mouseButton: .left)?.post(tap: .cghidEventTap) }
                    let low = s.frame.height - 1; go(CGPoint(x: s.frame.midX, y: low - 40)); wait(0.2); go(CGPoint(x: s.frame.midX, y: low)); wait(0.3); go(CGPoint(x: s.frame.midX + 1, y: low)); wait(1.4)
                    var spots: [pid_t: CGRect] = [:]; for x in stride(from: s.frame.minX + 20, to: s.frame.maxX, by: 24) { if let d = DockPreviews.icon(at: CGPoint(x: x, y: low - 28)) { spots[d.pid] = d.icon } }
                    say("dock: \(spots.count) running apps on it"); store.config.tools.dockPreviews = true; DockPreviews.shared.start(); var up = 0, most = 0
                    var all: [pid_t: Int]?; WindowFinder.shared.find { f in all = Dictionary(grouping: f.windows, by: \.pid).mapValues(\.count) }; until(3) { all != nil }
                    let have = spots.keys.filter { (all?[$0] ?? 0) > 0 }; say("  \(all?.values.reduce(0, +) ?? -1) windows, \(have.count) of the Dock's apps have some")
                    var met = Set<pid_t>() // a growing Dock moves its icons, so walk along it like a hand does
                    for x in stride(from: (spots.values.map(\.minX).min() ?? 0) - 40, to: (spots.values.map(\.maxX).max() ?? 0) + 40, by: 12) {
                        go(CGPoint(x: x, y: low - 30)); wait(0.05); guard let d = DockPreviews.icon(at: CGPoint(x: x, y: low - 30)), have.contains(d.pid), met.insert(d.pid).inserted else { continue }
                        wait(0.9); if DockPreviews.shared.isUp { up += 1; most = max(most, DockPreviews.shared.windows.count) }
                    }
                    go(CGPoint(x: s.frame.midX, y: s.frame.midY)); wait(1); say("dock previews: opened for \(up) of \(met.count), up to \(most) windows, gone after \(!DockPreviews.shared.isUp)"); store.config.tools.dockPreviews = false; go(home)
                } else { say("dock: someone is at the Mac, left alone") }
                // another process's window for the green button
                let other = Process(); other.executableURL = Bundle.main.executableURL; other.arguments = ["--plainwindow"]; try? other.run(); wait(2)
                func frame() -> CGRect? { (CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]])?.first { $0[kCGWindowOwnerPID as String] as? pid_t == other.processIdentifier && $0[kCGWindowLayer as String] as? Int == 0 }.flatMap { ($0[kCGWindowBounds as String] as? NSDictionary).flatMap { CGRect(dictionaryRepresentation: $0) } } }
                func green() -> Bool { guard let f = frame() else { return false }; for x in stride(from: 40.0, to: 100, by: 4) { if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: CGPoint(x: f.minX + x, y: f.minY + 16), mouseButton: .left), GreenButton.shared.press(e) { return true } }; return false }
                let f0 = frame(); let hit = green(); wait(1); let f1 = frame(); let again = green(); wait(1); let f2 = frame()
                say("green button: pressed \(hit), \(f0.map { "\(Int($0.width))x\(Int($0.height))" } ?? "-") -> \(f1.map { "\(Int($0.width))x\(Int($0.height))" } ?? "-"), again \(again) -> \(f2.map { "\(Int($0.width))x\(Int($0.height))" } ?? "-")")
                other.terminate()
                // hold to quit keeps the key; nobody holds it, so nothing quits
                if let e = CGEvent(keyboardEventSource: nil, virtualKey: 12, keyDown: true) { e.flags = .maskCommand; let kept = HoldQuit.shared.key(.keyDown, e); wait(0.3); say("hold to quit: kept \(kept), let go again \(HoldQuit.shared.part < 0.4)") }
                // weather over the real windows
                store.config.fun.sky = .snow; store.config.fun.weather = true; let c0 = cpu(); Sky.shared.start(); wait(0.5); let p0 = cpu(); wait(4)
                let views = NSApp.windows.compactMap { $0.contentView as? SkyView }; say(String(format: "weather: %d screens, clicks pass %@, processor %.0f%%, start cost %.2f s", views.count, "\(NSApp.windows.filter { $0.contentView is SkyView }.allSatisfy(\.ignoresMouseEvents))", (cpu() - p0) / 4 * 100, p0 - c0))
                store.config.fun.weather = false; wait(0.4); say("weather gone \(!NSApp.windows.contains { $0.contentView is SkyView && $0.isVisible })")
            }
            say("done"); exit(0)
        }
        app.run(); exit(0)
    }
}
