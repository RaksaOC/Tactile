import AppKit
import AVFoundation
import CoreAudio
import EventKit
import Foundation
import SwiftUI

// MARK: - Now Playing (Music & Spotify via AppleScript; controls via media keys work for any player)

final class NowPlaying: ObservableObject {
    static let shared = NowPlaying()

    @Published private(set) var title = ""
    @Published private(set) var artist = ""
    @Published private(set) var album = ""
    @Published private(set) var artwork: NSImage?
    @Published private(set) var isPlaying = false
    @Published private(set) var duration: Double = 0
    @Published private(set) var source = ""          // "Music" / "Spotify"
    private(set) var position: Double = 0
    private(set) var positionDate = Date()

    var hasTrack: Bool { !title.isEmpty }
    var currentPosition: Double {
        min(duration, position + (isPlaying ? Date().timeIntervalSince(positionDate) : 0))
    }

    private let queue = DispatchQueue(label: "Tactile.nowplaying")
    private var timer: Timer?
    private var lastTrackKey = ""

    func start() {
        poll()
        timer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in self?.poll() }
    }

    /// Keeps the demo track (screenshots and renders), ignoring real players.
    private var demo = false

    func loadDemo(art: NSImage? = nil) {
        demo = true; timer?.invalidate(); timer = nil; artwork = art
        title = "Midnight City"; artist = "M83"; album = "Hurry Up, We're Dreaming"; isPlaying = true
        duration = 244; position = 81; positionDate = Date(); source = "Music"
    }

    /// For the pictures: the song stops.
    func quiet() { isPlaying = false }

    private func running(_ bundle: String) -> Bool {
        !NSRunningApplication.runningApplications(withBundleIdentifier: bundle).isEmpty
    }

    private func poll() {
        guard !demo else { return }
        let spotify = running("com.spotify.client"), music = running("com.apple.Music")
        guard spotify || music else {
            if hasTrack { clear() }
            return
        }
        queue.async { [weak self] in
            guard let self else { return }
            var result: (String, [String])?
            if spotify, let r = self.run(Self.spotifyScript), r.hasPrefix("playing") || (!music && !r.isEmpty) { result = ("Spotify", r.components(separatedBy: "||")) }
            if result == nil, music, let r = self.run(Self.musicScript), !r.isEmpty { result = ("Music", r.components(separatedBy: "||")) }
            if result == nil, spotify, let r = self.run(Self.spotifyScript), !r.isEmpty { result = ("Spotify", r.components(separatedBy: "||")) }
            DispatchQueue.main.async { self.apply(result) }
        }
    }

    private func apply(_ result: (String, [String])?) {
        guard let (src, f) = result, f.count >= 6, f[0] != "stopped" else { clear(); return }
        func num(_ s: String) -> Double { Double(s.replacingOccurrences(of: ",", with: ".")) ?? 0 }
        let playing = f[0] == "playing"
        let key = "\(src)|\(f[1])|\(f[2])|\(f[3])"
        withAnimation(.smooth) {
            source = src
            title = f[1]
            artist = f[2]
            album = f[3]
            duration = num(f[4])
            isPlaying = playing
        }
        position = num(f[5])
        positionDate = Date()
        if key != lastTrackKey {
            lastTrackKey = key
            loadArtwork(source: src, url: f.count > 6 ? f[6] : "")
        }
    }

    private func clear() {
        withAnimation(.smooth) {
            title = ""; artist = ""; album = ""; artwork = nil; isPlaying = false; duration = 0; source = ""
        }
        lastTrackKey = ""
    }

    private func loadArtwork(source: String, url: String) {
        if source == "Spotify", let u = URL(string: url) {
            URLSession.shared.dataTask(with: u) { [weak self] data, _, _ in
                guard let data, let img = NSImage(data: data) else { return }
                DispatchQueue.main.async { withAnimation(.smooth) { self?.artwork = img } }
            }.resume()
        } else if source == "Music" {
            queue.async { [weak self] in
                var err: NSDictionary?
                let script = NSAppleScript(source: "tell application \"Music\" to get raw data of artwork 1 of current track")
                let data = script?.executeAndReturnError(&err).data
                let img = data.flatMap { NSImage(data: $0) }
                DispatchQueue.main.async { withAnimation(.smooth) { self?.artwork = img } }
            }
        }
    }

    private func run(_ source: String) -> String? {
        var err: NSDictionary?
        guard let script = NSAppleScript(source: source) else { return nil }
        let out = script.executeAndReturnError(&err)
        return err == nil ? out.stringValue : nil
    }

    // MARK: Controls

    func togglePlay() { MediaKey.play.post(); isPlaying.toggle(); position = currentPosition; positionDate = Date() }
    func next() { MediaKey.next.post() }
    func previous() { MediaKey.previous.post() }

    func seek(to seconds: Double) {
        let app = source == "Spotify" ? "Spotify" : "Music"
        guard !source.isEmpty else { return }
        position = seconds
        positionDate = Date()
        queue.async { [weak self] in _ = self?.run("tell application \"\(app)\" to set player position to \(seconds)") }
    }

    private static let musicScript = """
    tell application "Music"
        if player state is stopped then return "stopped"
        set t to current track
        return (player state as string) & "||" & (name of t) & "||" & (artist of t) & "||" & (album of t) & "||" & (duration of t) & "||" & (player position)
    end tell
    """

    private static let spotifyScript = """
    tell application "Spotify"
        if player state is stopped then return "stopped"
        set t to current track
        return (player state as string) & "||" & (name of t) & "||" & (artist of t) & "||" & (album of t) & "||" & ((duration of t) / 1000) & "||" & (player position) & "||" & (artwork url of t)
    end tell
    """
}

// MARK: - Calendar

final class CalendarService: ObservableObject {
    static let shared = CalendarService()

    @Published private(set) var events: [EKEvent] = []
    @Published private(set) var status = EKEventStore.authorizationStatus(for: .event)
    private let store = EKEventStore()
    private var requested = false

    func refresh() {
        status = EKEventStore.authorizationStatus(for: .event)
        switch status {
        case .fullAccess, .authorized:
            let start = Date()
            let end = Calendar.current.date(byAdding: .day, value: 2, to: Calendar.current.startOfDay(for: start))!
            let pred = store.predicateForEvents(withStart: start, end: end, calendars: nil)
            events = Array(store.events(matching: pred).filter { !$0.isAllDay || Calendar.current.isDateInToday($0.startDate) }.prefix(4))
        case .notDetermined:
            guard !requested else { return }
            requested = true
            store.requestFullAccessToEvents { [weak self] _, _ in DispatchQueue.main.async { self?.refresh() } }
        default:
            events = []
        }
    }
}

// MARK: - Shelf

final class ShelfModel: ObservableObject {
    static let shared = ShelfModel()

    @Published var items: [URL] {
        didSet { UserDefaults.standard.set(items.map(\.path), forKey: "shelf.items") }
    }

    private init() {
        items = (UserDefaults.standard.stringArray(forKey: "shelf.items") ?? [])
            .map { URL(fileURLWithPath: $0) }
            .filter { FileManager.default.fileExists(atPath: $0.path) }
    }

    func add(_ urls: [URL]) {
        for u in urls where !items.contains(u) { items.append(u) }
    }

    func airDrop(_ urls: [URL]) {
        NSSharingService(named: .sendViaAirDrop)?.perform(withItems: urls)
    }
}

// MARK: - Camera mirror

struct CameraPreview: NSViewRepresentable {
    let session: AVCaptureSession

    func makeNSView(context: Context) -> NSView {
        let v = NSView()
        v.wantsLayer = true
        let layer = AVCaptureVideoPreviewLayer(session: session)
        layer.videoGravity = .resizeAspectFill
        if let c = layer.connection, c.isVideoMirroringSupported {
            c.automaticallyAdjustsVideoMirroring = false
            c.isVideoMirrored = true
        }
        layer.frame = v.bounds
        layer.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
        v.layer?.addSublayer(layer)
        return v
    }

    func updateNSView(_ nsView: NSView, context: Context) {}
}

// MARK: - Timer

final class FocusTimer: ObservableObject {
    static let shared = FocusTimer()

    @Published private(set) var remaining: TimeInterval = 0
    @Published private(set) var total: TimeInterval = 0
    @Published private(set) var running = false
    private var end: Date?
    private var tick: Timer?
    private var lastBuzz = -1

    var progress: Double { total > 0 ? 1 - remaining / total : 0 }

    func start(minutes: Double) {
        total = minutes * 60
        remaining = total
        end = Date().addingTimeInterval(total)
        running = true
        tick?.invalidate()
        tick = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in self?.update() }
    }

    func cancel() {
        tick?.invalidate()
        running = false
        remaining = 0
    }

    private func update() {
        guard let end else { return }
        remaining = max(0, end.timeIntervalSinceNow)
        let whole = Int(remaining.rounded(.up))
        if ConfigStore.shared.config.effects.hapticTimer, remaining > 0, whole <= 300, whole % 60 == 0, whole != lastBuzz {
            lastBuzz = whole
            Haptics.strong()   // one firm tap per remaining minute in the last five
        }
        if remaining == 0 {
            cancel()
            if ConfigStore.shared.config.effects.hapticTimer {
                HapticMorse.shared.run([.strong, .gap(0.18), .strong, .gap(0.18), .strong], label: "Done")
            }
            NSSound(named: "Glass")?.play()
            SoundEngine.shared.say("Time's up!")
            ActivityBus.shared.post(.toast(symbol: "timer", text: "Time's up"))
        }
    }

    static func format(_ t: TimeInterval) -> String {
        let s = Int(t.rounded(.up))
        return String(format: "%d:%02d", s / 60, s % 60)
    }
}

// MARK: - System stats

final class SystemStats: ObservableObject {
    static let shared = SystemStats()

    @Published private(set) var cpu = 0.0
    @Published private(set) var memoryUsed = 0.0     // GB
    @Published private(set) var memoryTotal = Double(ProcessInfo.processInfo.physicalMemory) / 1_073_741_824
    private var previous: [UInt32] = []
    private var timer: Timer?
    private var users = 0

    func retain() {
        users += 1
        if timer == nil {
            sample()
            timer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in self?.sample() }
        }
    }

    func release() {
        users = max(0, users - 1)
        if users == 0 { timer?.invalidate(); timer = nil }
    }

    private func sample() {
        var count: mach_msg_type_number_t = 0
        var info: processor_info_array_t?
        var cpus: natural_t = 0
        if host_processor_info(mach_host_self(), PROCESSOR_CPU_LOAD_INFO, &cpus, &info, &count) == KERN_SUCCESS, let info {
            let ticks = (0..<Int(count)).map { UInt32(bitPattern: info[$0]) }
            if previous.count == ticks.count {
                var busy = 0.0, all = 0.0
                for c in 0..<Int(cpus) {
                    let b = c * Int(CPU_STATE_MAX)
                    let d = (0..<Int(CPU_STATE_MAX)).map { Double(ticks[b + $0] &- previous[b + $0]) }
                    busy += d[Int(CPU_STATE_USER)] + d[Int(CPU_STATE_SYSTEM)] + d[Int(CPU_STATE_NICE)]
                    all += d.reduce(0, +)
                }
                if all > 0 { cpu = busy / all }
            }
            previous = ticks
            vm_deallocate(mach_task_self_, vm_address_t(bitPattern: info), vm_size_t(Int(count) * MemoryLayout<integer_t>.stride))
        }
        var stats = vm_statistics64()
        var size = mach_msg_type_number_t(MemoryLayout<vm_statistics64>.size / MemoryLayout<integer_t>.size)
        let r = withUnsafeMutablePointer(to: &stats) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(size)) { host_statistics64(mach_host_self(), HOST_VM_INFO64, $0, &size) }
        }
        if r == KERN_SUCCESS {
            let page = Double(vm_kernel_page_size)
            let used = Double(stats.active_count + stats.wire_count + stats.compressor_page_count) * page
            memoryUsed = used / 1_073_741_824
        }
    }
}

// MARK: - HUD feed (volume / brightness / keyboard light changes)

final class HUDFeed {
    static let shared = HUDFeed()

    var onChange: ((_ kind: EdgeFunction, _ value: Double, _ muted: Bool) -> Void)?
    /// Set while keyboard light effects drive the backlight, so they don't pop the HUD.
    var ignoreKeyboard = false
    private var lastVolume: Double?
    private var lastBrightness: Double?
    private var lastKeyboard: Double?
    private var device: AudioDeviceID = 0
    private var timer: Timer?

    func start() {
        lastVolume = SystemVolume.get()
        lastBrightness = DisplayBrightness.get()
        lastKeyboard = KeyboardBacklight.get()
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in self?.poll() }
    }

    private func poll() {
        if let v = SystemVolume.get() {
            if let l = lastVolume, abs(v - l) > 0.004 { Haptics.play(.volume); onChange?(.volume, v, v < 0.001) }
            lastVolume = v
        }
        if let b = DisplayBrightness.get() {
            if let l = lastBrightness, abs(b - l) > 0.004 { if abs(b - l) > 0.03 { Haptics.play(.volume) }; onChange?(.brightness, b, false) }
            lastBrightness = b
        }
        if let k = KeyboardBacklight.get() {
            if let l = lastKeyboard, abs(k - l) > 0.004, !ignoreKeyboard { onChange?(.keyboardLight, k, false) }
            lastKeyboard = k
        }
    }

    /// Show the HUD for a change made by Tactile itself.
    func report(_ kind: EdgeFunction, _ value: Double) {
        if kind == .keyboardLight { lastKeyboard = value }
        onChange?(kind, value, false)
    }
}
