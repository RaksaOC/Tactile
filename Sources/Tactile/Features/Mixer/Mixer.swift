import AppKit
import Combine
import CoreAudio
import CSound
import SwiftUI

// MARK: - Config

struct AppSound: Codable, Equatable {
    var volume = 1.0            // 1 is untouched, up to 1.5
    var muted = false
    /// nil: the same as the Mac. Otherwise its own preset; "flat" keeps the equaliser off this app.
    var eq: String?
    /// The device it plays on; nil follows the Mac.
    var device: String?
    var untouched: Bool { self == AppSound() }
}

struct MixerConfig: Codable, Equatable {
    var eqOn = false
    var gains = EQPreset.flat.gains
    /// By bundle identifier.
    var apps: [String: AppSound] = [:]

    var eqActive: Bool { eqOn && gains.contains { abs($0) > 0.05 } }
    func gains(for a: AppSound) -> [Double] {
        if let p = a.eq.flatMap(EQPreset.init) { return p.gains }
        return eqActive ? gains : EQPreset.flat.gains
    }
    func needsStrip(_ a: AppSound) -> Bool { !a.untouched && (a.volume != 1 || a.muted || a.device != nil || gains(for: a) != (eqActive ? gains : EQPreset.flat.gains)) }
}

// MARK: - CoreAudio in a few words

enum Sound {
    static func address(_ s: AudioObjectPropertySelector) -> AudioObjectPropertyAddress { AudioObjectPropertyAddress(mSelector: s, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain) }
    static let system = AudioObjectID(kAudioObjectSystemObject)

    static func list(_ o: AudioObjectID, _ s: AudioObjectPropertySelector, scope: AudioObjectPropertyScope = kAudioObjectPropertyScopeGlobal) -> [AudioObjectID] {
        var a = address(s), n: UInt32 = 0
        a.mScope = scope
        guard AudioObjectGetPropertyDataSize(o, &a, 0, nil, &n) == noErr, n > 0 else { return [] }
        var r = [AudioObjectID](repeating: 0, count: Int(n) / 4)
        guard AudioObjectGetPropertyData(o, &a, 0, nil, &n, &r) == noErr else { return [] }
        return Array(r.prefix(Int(n) / 4))
    }
    static func number<T: ExpressibleByIntegerLiteral & BitwiseCopyable>(_ o: AudioObjectID, _ s: AudioObjectPropertySelector, _: T.Type = UInt32.self) -> T? {
        var a = address(s), v: T = 0, n = UInt32(MemoryLayout<T>.size)
        return AudioObjectGetPropertyData(o, &a, 0, nil, &n, &v) == noErr ? v : nil
    }
    static func text(_ o: AudioObjectID, _ s: AudioObjectPropertySelector) -> String? {
        var a = address(s), v: Unmanaged<CFString>?, n = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
        guard AudioObjectGetPropertyData(o, &a, 0, nil, &n, &v) == noErr else { return nil }
        return v?.takeRetainedValue() as String?
    }

    struct Device: Identifiable, Equatable { let id: String; let name: String }
    static func outputs() -> [Device] {
        list(system, kAudioHardwarePropertyDevices).compactMap { d in
            guard !list(d, kAudioDevicePropertyStreams, scope: kAudioObjectPropertyScopeOutput).isEmpty, let id = text(d, kAudioDevicePropertyDeviceUID), let name = text(d, kAudioObjectPropertyName),
                  number(d, kAudioDevicePropertyTransportType, UInt32.self) != kAudioDeviceTransportTypeAggregate else { return nil }
            return Device(id: id, name: name)
        }
    }
    static func defaultOutput() -> String? { number(system, kAudioHardwarePropertyDefaultOutputDevice, UInt32.self).flatMap { $0 == 0 ? nil : text($0, kAudioDevicePropertyDeviceUID) } }

    // MARK: Permission. Without it macOS hands over silence, so nothing may be taken over before it is granted.

    enum Permission { case granted, denied, unasked }
    private static let tcc = dlopen("/System/Library/PrivateFrameworks/TCC.framework/TCC", RTLD_NOW)
    static var permission: Permission {
        guard let s = dlsym(tcc, "TCCAccessPreflight") else { return .denied }
        typealias F = @convention(c) (CFString, CFDictionary?) -> Int
        switch unsafeBitCast(s, to: F.self)("kTCCServiceAudioCapture" as CFString, nil) { case 0: return .granted; case 1: return .denied; default: return .unasked }
    }
    static func ask(_ done: @escaping (Bool) -> Void) {
        guard let s = dlsym(tcc, "TCCAccessRequest") else { return done(false) }
        typealias F = @convention(c) (CFString, CFDictionary?, @convention(block) (Bool) -> Void) -> Void
        unsafeBitCast(s, to: F.self)("kTCCServiceAudioCapture" as CFString, nil) { ok in DispatchQueue.main.async { done(ok) } }
    }
}

// MARK: - One strip: takes over some sound, changes it, plays it

@available(macOS 14.2, *)
final class SoundStrip {
    enum Source: Equatable { case only([AudioObjectID]), allBut([AudioObjectID]) }
    struct Failure: LocalizedError { let step: String; let code: OSStatus; var errorDescription: String? { "\(step) (\(code))" } }

    let source: Source, device: String, hush: Bool
    private let strip = ts_make()
    private var tap = AudioObjectID(kAudioObjectUnknown), box = AudioObjectID(kAudioObjectUnknown)
    private var io: AudioDeviceIOProcID?
    private var rate = 48_000.0

    /// `hush`: keep the app silent even before the strip runs, so a quiet app never starts with a bang.
    init(_ source: Source, device: String, hush: Bool) throws {
        self.source = source; self.device = device; self.hush = hush
        let d: CATapDescription
        switch source { case .only(let p): d = CATapDescription(stereoMixdownOfProcesses: p); case .allBut(let p): d = CATapDescription(stereoGlobalTapButExcludeProcesses: p) }
        d.name = "Tactile Mixer"; d.isPrivate = true
        d.muteBehavior = hush ? .muted : .mutedWhenTapped
        do {
            try check("Couldn't take over the sound", AudioHardwareCreateProcessTap(d, &tap))
            let parts: [String: Any] = [
                kAudioAggregateDeviceNameKey: "Tactile Mixer", kAudioAggregateDeviceUIDKey: UUID().uuidString, kAudioAggregateDeviceIsPrivateKey: true, kAudioAggregateDeviceIsStackedKey: false,
                kAudioAggregateDeviceMainSubDeviceKey: device, kAudioAggregateDeviceSubDeviceListKey: [[kAudioSubDeviceUIDKey: device]],
                kAudioAggregateDeviceTapListKey: [[kAudioSubTapUIDKey: d.uuid.uuidString, kAudioSubTapDriftCompensationKey: true]],
            ]
            try check("Couldn't open the output", AudioHardwareCreateAggregateDevice(parts as CFDictionary, &box))
            rate = Sound.number(box, kAudioDevicePropertyNominalSampleRate, Double.self) ?? 48_000
        } catch { close(); throw error }
    }
    deinit { close(); ts_free(strip) }

    private func check(_ step: String, _ code: OSStatus) throws { if code != noErr { throw Failure(step: step, code: code) } }

    func set(volume: Double, gains: [Double]) {
        let f = Equalizer.filters(gains, rate: rate)
        // Ears hear loudness roughly logarithmically; squaring makes the slider feel even.
        let loud = volume <= 1 ? volume * volume : 1 + (volume - 1) * 2
        ts_set(strip, Float(loud * Equalizer.headroom(f, rate: rate)), f, Int32(f.count))
    }
    private(set) var running = false
    /// Paused, a hushed app stays silent and the speakers may sleep.
    func run(_ on: Bool) throws {
        guard on != running else { return }
        if on {
            if io == nil { try check("Couldn't connect", AudioDeviceCreateIOProcID(box, ts_io, UnsafeMutableRawPointer(strip), &io)) }
            try check("Couldn't start", AudioDeviceStart(box, io))
        } else { AudioDeviceStop(box, io) }
        running = on
    }
    var peak: Double { Double(ts_peak(strip)) }
    var calls: UInt32 { ts_calls(strip) }

    /// Gives the sound back. AudioDeviceStop returns after the last call, so the strip may go afterwards.
    func close() {
        if let io { AudioDeviceStop(box, io); AudioDeviceDestroyIOProcID(box, io) }
        io = nil; running = false
        if box != kAudioObjectUnknown { AudioHardwareDestroyAggregateDevice(box); box = AudioObjectID(kAudioObjectUnknown) }
        if tap != kAudioObjectUnknown { AudioHardwareDestroyProcessTap(tap); tap = AudioObjectID(kAudioObjectUnknown) }
    }
}

// MARK: - Controller

final class MixerController: ObservableObject {
    static let shared = MixerController()

    struct App: Identifiable, Equatable {
        let id: String              // bundle identifier
        let name: String
        let path: String?
        var processes: [AudioObjectID]
        var playing: Bool
    }

    @Published private(set) var apps: [App] = []
    @Published private(set) var devices: [Sound.Device] = []
    @Published private(set) var permission = Sound.Permission.unasked
    @Published private(set) var problem: String?
    @Published private(set) var levels: [String: Double] = [:]

    static let everything = "*"
    private var strips: [String: AnyObject] = [:]
    /// All CoreAudio work happens here; starting a device can take a while.
    private let queue = DispatchQueue(label: "tactile.mixer", qos: .userInitiated)
    private var heard: [String: Date] = [:]
    private var watched = Set<AudioObjectID>()
    private var pending: DispatchWorkItem?
    private var idle: Timer?
    private var meter: Timer?
    private var viewers = 0
    private var failures = 0
    private var started = false
    private let demo = CommandLine.arguments.contains("--screenshots")
    private var cancellables = Set<AnyCancellable>()
    private var store: ConfigStore { .shared }
    private var config: MixerConfig { store.config.mixer }

    var available: Bool { if #available(macOS 14.2, *) { return true }; return false }

    func start() {
        guard available, !started else { return }
        started = true
        if demo { loadDemo(); return }
        for s in [kAudioHardwarePropertyProcessObjectList, kAudioHardwarePropertyDefaultOutputDevice, kAudioHardwarePropertyDevices] {
            var a = Sound.address(s)
            AudioObjectAddPropertyListenerBlock(Sound.system, &a, .main) { [weak self] _, _ in self?.failures = 0; self?.refreshSoon() }
        }
        store.$config.map(\.mixer).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.failures = 0; self?.refresh() } }.store(in: &cancellables)
        // CoreAudio forgets its devices over sleep often enough to start afresh.
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { [weak self] _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { self?.letGo(); self?.refresh() }
        }
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in self?.letGo() }
    }

    func shutdown() { letGo(); queue.sync {} }

    func askPermission() {
        if permission == .denied { if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AudioCapture") { NSWorkspace.shared.open(u) }; return }
        Sound.ask { [weak self] _ in self?.refresh() }
    }

    /// The page and the menu show live levels.
    func retainUI() {
        viewers += 1
        refresh()
        guard meter == nil, !demo else { return }
        meter = Timer.scheduledTimer(withTimeInterval: 1.0 / 15, repeats: true) { [weak self] _ in self?.readLevels() }
        RunLoop.main.add(meter!, forMode: .common)
    }
    func releaseUI() {
        viewers = max(viewers - 1, 0)
        if viewers == 0 { meter?.invalidate(); meter = nil; if !levels.isEmpty, !demo { levels = [:] } }
    }

    func sound(_ id: String) -> Binding<AppSound> {
        Binding(get: { self.config.apps[id] ?? AppSound() }, set: { s in self.store.config.mixer.apps[id] = s.untouched ? nil : s })
    }
    func toggleMute(_ id: String) { var s = config.apps[id] ?? AppSound(); s.muted.toggle(); store.config.mixer.apps[id] = s.untouched ? nil : s }

    // MARK: Who is making sound

    private func refreshSoon() {
        pending?.cancel()
        let w = DispatchWorkItem { [weak self] in self?.refresh() }
        pending = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05, execute: w)
    }

    private static let owner: (pid_t) -> pid_t = {
        guard let s = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "responsibility_get_pid_responsible_for_pid") else { return { $0 } }
        let f = unsafeBitCast(s, to: (@convention(c) (pid_t) -> pid_t).self)
        return { let p = f($0); return p > 0 ? p : $0 }
    }()

    private func refresh() {
        guard started, !demo else { return }
        let p = Sound.permission
        if p != permission { permission = p }
        let objects = Sound.list(Sound.system, kAudioHardwarePropertyProcessObjectList)
        watched.formIntersection(objects)
        var found: [String: App] = [:]
        let now = Date()
        for o in objects {
            if watched.insert(o).inserted {
                var a = Sound.address(kAudioProcessPropertyIsRunningOutput)
                AudioObjectAddPropertyListenerBlock(o, &a, .main) { [weak self] _, _ in self?.refreshSoon() }
            }
            guard let pid = Sound.number(o, kAudioProcessPropertyPID, Int32.self), pid != getpid() else { continue }
            // A browser's sound comes from a helper; show the browser.
            guard let app = NSRunningApplication(processIdentifier: Self.owner(pid)) ?? NSRunningApplication(processIdentifier: pid), app.processIdentifier != getpid(),
                  app.activationPolicy != .prohibited, let id = app.bundleIdentifier, app.bundleURL?.pathExtension == "app" else { continue }
            let playing = (Sound.number(o, kAudioProcessPropertyIsRunningOutput, UInt32.self) ?? 0) != 0
            if playing { heard[id] = now }
            var e = found[id] ?? App(id: id, name: app.localizedName ?? id, path: app.bundleURL?.path, processes: [], playing: false)
            e.processes.append(o); e.playing = e.playing || playing
            found[id] = e
        }
        let list = found.values.filter { $0.playing || heard[$0.id] != nil || config.apps[$0.id] != nil }
            .sorted { ($0.playing ? 0 : 1, $0.name.lowercased()) < ($1.playing ? 0 : 1, $1.name.lowercased()) }
            .map { a -> App in var a = a; a.processes.sort(); return a }
        if list != apps { apps = list }
        let outs = Sound.outputs()
        if outs != devices { devices = outs }
        arrange(objects)
    }

    // MARK: Strips

    private struct Wish { let source: [AudioObjectID]; let rest: Bool; let device: String; let volume: Double; let gains: [Double]; let hush: Bool; let run: Bool }

    private func arrange(_ objects: [AudioObjectID]) {
        guard #available(macOS 14.2, *), permission == .granted, failures < 3, let main = Sound.defaultOutput() else { if permission != .granted { letGo() }; return }
        let c = config, now = Date()
        var wishes: [String: Wish] = [:]
        var apart: [AudioObjectID] = objects.filter { Sound.number($0, kAudioProcessPropertyPID, Int32.self) == getpid() }
        for a in apps {
            guard let s = c.apps[a.id], c.needsStrip(s) else { continue }
            apart += a.processes
            // An open strip keeps the speakers awake (and the Mac with them), so it only lives while there is sound.
            let run = a.playing || now.timeIntervalSince(heard[a.id] ?? .distantPast) < 15, hush = s.muted || s.volume < 1
            guard run || hush else { continue }
            let device = s.device.flatMap { d in devices.contains { $0.id == d } ? d : nil } ?? main
            wishes[a.id] = Wish(source: a.processes, rest: false, device: device, volume: s.muted ? 0 : s.volume, gains: c.gains(for: s), hush: hush, run: run)
        }
        let others = objects.contains { o in !apart.contains(o) && (Sound.number(o, kAudioProcessPropertyIsRunningOutput, UInt32.self) ?? 0) != 0 }
        if others { heard[Self.everything] = now }
        if c.eqActive, others || now.timeIntervalSince(heard[Self.everything] ?? .distantPast) < 15 {
            wishes[Self.everything] = Wish(source: apart.sorted(), rest: true, device: main, volume: 1, gains: c.gains, hush: false, run: true)
        }
        // Look again when a strip may have become idle.
        idle?.invalidate(); idle = nil
        if wishes.values.contains(where: \.run) { idle = Timer.scheduledTimer(withTimeInterval: 16, repeats: false) { [weak self] _ in self?.refresh() } }

        queue.async { [weak self] in
            guard let self else { return }
            var trouble: String?
            for (id, s) in self.strips where wishes[id] == nil { (s as? SoundStrip)?.close(); self.strips[id] = nil }
            for (id, w) in wishes {
                let source: SoundStrip.Source = w.rest ? .allBut(w.source) : .only(w.source)
                if let s = self.strips[id] as? SoundStrip, s.source == source, s.device == w.device, s.hush == w.hush || w.run {
                    s.set(volume: w.volume, gains: w.gains)
                    do { try s.run(w.run); continue } catch { trouble = error.localizedDescription }
                }
                (self.strips[id] as? SoundStrip)?.close(); self.strips[id] = nil
                do {
                    let s = try SoundStrip(source, device: w.device, hush: w.hush)
                    s.set(volume: w.volume, gains: w.gains)
                    try s.run(w.run)
                    self.strips[id] = s
                    if w.run { self.watch(id, s) }
                } catch { trouble = error.localizedDescription }
            }
            DispatchQueue.main.async {
                // Three strikes and everything plays normally until something changes.
                if trouble != nil { self.failures += 1; if self.failures < 3 { DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { self.refresh() } } } else if !wishes.isEmpty { self.failures = 0 }
                if self.problem != trouble { self.problem = trouble }
            }
        }
    }

    /// A strip that never gets called would leave its app silent. Better its normal sound than none.
    @available(macOS 14.2, *)
    private func watch(_ id: String, _ s: SoundStrip) {
        queue.asyncAfter(deadline: .now() + 4) { [weak self, weak s] in
            guard let self, let s, s.running, self.strips[id] === s, s.calls == 0 else { return }
            s.close(); self.strips[id] = nil
            DispatchQueue.main.async { self.failures = 3; self.problem = "The sound didn't start, so apps play normally. Change any slider to try again." }
        }
    }

    /// Every app plays by itself again.
    private func letGo() {
        idle?.invalidate(); idle = nil
        queue.async { [weak self] in
            guard let self, #available(macOS 14.2, *) else { return }
            self.strips.values.forEach { ($0 as? SoundStrip)?.close() }
            self.strips = [:]
        }
    }

    private func readLevels() {
        queue.async { [weak self] in
            guard let self, #available(macOS 14.2, *) else { return }
            let v = self.strips.compactMapValues { ($0 as? SoundStrip)?.peak }
            DispatchQueue.main.async {
                let next = v.reduce(into: [String: Double]()) { $0[$1.key] = max($1.value, (self.levels[$1.key] ?? 0) * 0.8) }
                if next != self.levels { self.levels = next }
            }
        }
    }

    private func loadDemo() {
        permission = .granted
        devices = [.init(id: "speakers", name: "MacBook Pro Speakers"), .init(id: "pods", name: "AirPods Pro")]
        apps = [("com.apple.Music", "Music", "/System/Applications/Music.app"), ("com.apple.Safari", "Safari", "/Applications/Safari.app"), ("com.apple.FaceTime", "FaceTime", "/System/Applications/FaceTime.app"), ("com.apple.podcasts", "Podcasts", "/System/Applications/Podcasts.app")]
            .enumerated().map { App(id: $1.0, name: $1.1, path: $1.2, processes: [], playing: $0 < 3) }
        levels = ["com.apple.Music": 0.6, "com.apple.Safari": 0.3]
    }
    static func demoConfig(_ c: inout MixerConfig) {
        c.eqOn = true; c.gains = EQPreset.laptop.gains
        c.apps = ["com.apple.Music": AppSound(volume: 0.65), "com.apple.Safari": AppSound(volume: 1.2, eq: "voice"), "com.apple.podcasts": AppSound(volume: 0.8, muted: true)]
    }
}

// MARK: - Views

struct MixerRow: View {
    let app: MixerController.App
    var small = false
    @ObservedObject private var mixer = MixerController.shared
    @ObservedObject private var store = ConfigStore.shared

    var body: some View {
        let s = mixer.sound(app.id), v = s.wrappedValue
        HStack(spacing: small ? 8 : 14) {
            Image(nsImage: app.path.map(LaunchIcon.image) ?? NSImage(systemSymbolName: "app.fill", accessibilityDescription: nil)!).resizable().frame(width: small ? 24 : 34, height: small ? 24 : 34)
                .opacity(app.playing ? 1 : 0.5)
            if !small {
                VStack(alignment: .leading, spacing: 1) {
                    Text(app.name).font(.system(size: 13, weight: .semibold)).lineLimit(1)
                    Text(app.playing ? "Playing" : "Quiet").font(.caption).foregroundStyle(.secondary)
                }
                .frame(width: 92, alignment: .leading)
            }
            Button { mixer.toggleMute(app.id) } label: { Image(systemName: v.muted ? "speaker.slash.fill" : v.volume < 0.01 ? "speaker.fill" : "speaker.wave.2.fill").frame(width: 22).foregroundStyle(v.muted ? Dawn.red : Color.primary) }
                .buttonStyle(.plain).help(v.muted ? "Unmute \(app.name)" : "Mute \(app.name)").accessibilityLabel(v.muted ? "Unmute \(app.name)" : "Mute \(app.name)")
            VolumeBar(value: s.volume, level: mixer.levels[app.id] ?? 0, muted: v.muted, name: app.name)
            Text("\(Int((v.volume * 100).rounded()))%").font(.system(size: small ? 11 : 12, weight: .semibold)).monospacedDigit().frame(width: 42, alignment: .trailing).foregroundStyle(v.muted ? .secondary : .primary)
            if !small {
                Menu {
                    Picker("Equaliser", selection: s.eq) {
                        Text("Same as the Mac").tag(String?.none)
                        ForEach(EQPreset.allCases) { Text($0 == .flat ? "No equaliser" : $0.label).tag(Optional($0.rawValue)) }
                    }.pickerStyle(.inline)
                    Picker("Plays on", selection: s.device) {
                        Text("Same as the Mac").tag(String?.none)
                        ForEach(mixer.devices) { Text($0.name).tag(Optional($0.id)) }
                        if let d = v.device, !mixer.devices.contains(where: { $0.id == d }) { Text("Not connected").tag(Optional(d)) }
                    }.pickerStyle(.inline)
                    if !v.untouched { Divider(); Button("Reset") { s.wrappedValue = AppSound() } }
                } label: { Text(extra(v)).lineLimit(1) }
                .menuStyle(.borderlessButton).frame(width: 112).help("Equaliser and output for \(app.name)")
            }
        }
        .padding(.vertical, small ? 0 : 3)
    }

    private func extra(_ s: AppSound) -> String {
        let d = s.device.map { id in mixer.devices.first { $0.id == id }?.name ?? "Not connected" }
        let e = s.eq.flatMap(EQPreset.init).map { $0 == .flat ? "No equaliser" : $0.label }
        return d ?? e ?? "Same as the Mac"
    }
}

/// A volume slider with the sound moving inside it. 100% is marked, because past it is a boost.
struct VolumeBar: View {
    @Binding var value: Double
    let level: Double
    let muted: Bool
    let name: String
    static let top = 1.5

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height, x = h / 2 + (w - h) * value / Self.top, full = h / 2 + (w - h) / Self.top
            ZStack(alignment: .leading) {
                Pill().fill(Dawn.text.opacity(0.1))
                Pill().fill(muted ? AnyShapeStyle(Dawn.steel.opacity(0.5)) : AnyShapeStyle(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .leading, endPoint: .trailing))).frame(width: x + h / 2)
                if !muted, level > 0.001 { Pill().fill(.white.opacity(0.35)).frame(width: max((x - h / 2 - 5) * min(pow(level, 0.6), 1), 0), height: h - 10).offset(x: 5) }
                Rectangle().fill(Dawn.text.opacity(0.35)).frame(width: 1.5, height: h * 0.45).offset(x: full - 0.75)
                Circle().fill(.white).shadow(color: .black.opacity(0.2), radius: 2, y: 1).frame(width: h - 4, height: h - 4).offset(x: x - h / 2 + 2)
            }
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { d in
                var v = min(max(Double((d.location.x - h / 2) / (w - h)) * Self.top, 0), Self.top)
                if abs(v - 1) < 0.03 { v = 1 }
                v = (v * 100).rounded() / 100
                if v != value { if v == 1 { Haptics.tick() }; value = v }
            })
        }
        .frame(height: 22)
        .accessibilityElement().accessibilityLabel("Volume of \(name)").accessibilityValue("\(Int(value * 100)) percent")
        .accessibilityAdjustableAction { d in value = min(max(value + (d == .increment ? 0.1 : -0.1), 0), Self.top) }
    }
}

private struct PermissionRow: View {
    @ObservedObject var mixer = MixerController.shared
    var body: some View {
        LabeledContent {
            Button(mixer.permission == .denied ? "Open Settings" : "Allow…") { mixer.askPermission() }.buttonStyle(.borderedProminent)
        } label: {
            Text("Let Tactile change the sound")
            Text("macOS calls this recording system audio. Nothing is recorded.")
        }
    }
}

struct PresetChips: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        HStack(spacing: 6) {
            ForEach(EQPreset.allCases) { p in
                let on = store.config.mixer.gains == p.gains
                Button { store.config.mixer.gains = p.gains; store.config.mixer.eqOn = true } label: {
                    Text(p.label).font(.system(size: 11.5, weight: .bold)).foregroundStyle(on ? Dawn.ink : .white).lineLimit(1).fixedSize().padding(.horizontal, 11).frame(height: 26).background(Pill().fill(on ? Dawn.cream : .white.opacity(0.12)))
                }
                .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
            }
        }
    }
}

struct MixerPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var mixer = MixerController.shared

    var body: some View {
        PageForm(heroHeight: 270) {
            VStack(spacing: 14) {
                HStack {
                    Text("Equaliser").font(.system(size: 17, weight: .bold))
                    Spacer()
                    Toggle("Equaliser", isOn: $store.config.mixer.eqOn).toggleStyle(.switch).controlSize(.large).labelsHidden()
                }
                EQCurve(gains: Binding(get: { store.config.mixer.gains }, set: { store.config.mixer.gains = $0; store.config.mixer.eqOn = true }), on: store.config.mixer.eqOn)
                PresetChips(store: store)
            }
            .padding(.horizontal, 8)
        } content: {
            if mixer.permission != .granted { Section { PermissionRow() } }
            Section {
                if mixer.apps.isEmpty { Text("Play something and the app shows up here.").foregroundStyle(.secondary) }
                ForEach(mixer.apps) { MixerRow(app: $0) }
            } header: { Text("Apps") } footer: {
                if let p = mixer.problem { Text(p).font(.caption).foregroundStyle(Dawn.red) }
            }
            .disabled(mixer.permission != .granted)
        }
        .live({ mixer.retainUI() }, { mixer.releaseUI() })
    }
}

struct MixerMenu: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var mixer = MixerController.shared
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if store.config.ambience.on { LabeledContent { Slider(value: $store.config.ambience.volume, in: 0...1) } label: { Label("Focus Sounds", systemImage: "cloud.rain.fill") } }
            if mixer.permission != .granted {
                PermissionRow()
            } else {
                if mixer.apps.isEmpty { Text("Nothing is playing").font(.caption).foregroundStyle(.secondary) }
                ForEach(mixer.apps.prefix(8)) { MixerRow(app: $0, small: true) }
                Divider()
                HStack {
                    Toggle("Equaliser", isOn: $store.config.mixer.eqOn)
                    Spacer()
                    Picker("Preset", selection: Binding(get: { EQPreset.allCases.first { $0.gains == store.config.mixer.gains } }, set: { if let p = $0 { store.config.mixer.gains = p.gains } })) {
                        if !EQPreset.allCases.contains(where: { $0.gains == store.config.mixer.gains }) { Text("Your own").tag(EQPreset?.none) }
                        ForEach(EQPreset.allCases) { Text($0.label).tag(Optional($0)) }
                    }
                    .labelsHidden().fixedSize().disabled(!store.config.mixer.eqOn)
                }
            }
        }
        .live({ mixer.retainUI() }, { mixer.releaseUI() })
    }
}
