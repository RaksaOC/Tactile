import AppKit
import AVFoundation
import Combine
import Speech
import SwiftUI

/// Talk while a key is held; the words land where you were typing. Speech never leaves the Mac.
final class Dictation: ObservableObject {
    static let shared = Dictation()
    @Published private(set) var on = false
    @Published private(set) var words = ""
    @Published private(set) var level = 0.0
    @Published private(set) var note: String?
    private let engine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?, task: SFSpeechRecognitionTask?, reader: SFSpeechRecognizer?
    private var panel: NSPanel?, bag = Set<AnyCancellable>(), held = false, holding: DispatchWorkItem?, finishing = false, stopped: DispatchWorkItem?
    private var c: VoiceConfig { ConfigStore.shared.config.voice }

    static var languages: [Locale] { SFSpeechRecognizer.supportedLocales().filter { SFSpeechRecognizer(locale: $0)?.supportsOnDeviceRecognition == true }.sorted { name($0) < name($1) } }
    static func name(_ l: Locale) -> String { Locale.current.localizedString(forIdentifier: l.identifier) ?? l.identifier }

    func start() {
        ConfigStore.shared.$config.map(\.voice).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] v in
            KeyTap.shared.set("dictation", v.dictation ? { t, e in self?.key(t, e) ?? false } : nil)
        }.store(in: &bag)
    }
    /// The key has to be held alone for a moment, so its shortcuts still work.
    private func key(_ t: CGEventType, _ e: CGEvent) -> Bool {
        if t == .flagsChanged {
            let now = c.key.matches(e.flags)
            if now, !held { held = true; let w = DispatchWorkItem { [weak self] in if self?.held == true { self?.begin() } }; holding = w; DispatchQueue.main.asyncAfter(deadline: .now() + 0.28, execute: w) }
            else if !now, held { held = false; holding?.cancel(); if on { finish() } }
        } else if t == .keyDown { holding?.cancel(); if on, e.getIntegerValueField(.keyboardEventKeycode) == 53 { cancel(); return true } }
        return false
    }
    func toggle() { on ? finish() : begin() }

    func begin() {
        guard !on, !ConfigStore.pretend else { return }
        note = nil
        SFSpeechRecognizer.requestAuthorization { s in DispatchQueue.main.async {
            guard s == .authorized else { self.fail("Allow Speech Recognition for Tactile in System Settings"); return }
            AVCaptureDevice.requestAccess(for: .audio) { ok in DispatchQueue.main.async { ok ? self.listen() : self.fail("Allow the microphone for Tactile in System Settings") } }
        } }
    }
    private func fail(_ s: String) { note = s; toast("mic.slash.fill", s); cancel() }
    private func listen() {
        guard !on, let r = c.language.isEmpty ? SFSpeechRecognizer() : SFSpeechRecognizer(locale: Locale(identifier: c.language)) else { return }
        guard r.supportsOnDeviceRecognition else { fail("This language can't be understood on this Mac"); return }
        let q = SFSpeechAudioBufferRecognitionRequest(); q.requiresOnDeviceRecognition = true; q.shouldReportPartialResults = true; q.addsPunctuation = c.tidy; q.taskHint = .dictation
        let input = engine.inputNode, f = input.outputFormat(forBus: 0)
        guard f.sampleRate > 0, f.channelCount > 0 else { fail("No microphone"); return }
        input.installTap(onBus: 0, bufferSize: 1024, format: f) { [weak self] b, _ in
            q.append(b)
            guard let p = b.floatChannelData?[0] else { return }
            var s: Float = 0; for i in 0..<Int(b.frameLength) { s += p[i] * p[i] }
            let v = Double((s / Float(max(b.frameLength, 1))).squareRoot())
            DispatchQueue.main.async { self?.level = min(1, v * 9) }
        }
        do { try engine.start() } catch { input.removeTap(onBus: 0); fail("The microphone didn't start"); return }
        reader = r; request = q; words = ""; on = true; finishing = false
        Haptics.medium(); show()
        task = r.recognitionTask(with: q) { [weak self] result, error in DispatchQueue.main.async {
            guard let self, self.request === q else { return }
            if let t = result?.bestTranscription.formattedString, !t.isEmpty { self.words = t }
            if result?.isFinal == true || (error != nil && self.finishing) { self.write() }
        } }
    }
    private func quiet() { if engine.isRunning { engine.stop() }; engine.inputNode.removeTap(onBus: 0); level = 0 }
    func finish() {
        guard on, !finishing else { return }
        finishing = true; quiet(); request?.endAudio()
        let w = DispatchWorkItem { [weak self] in self?.write() }; stopped = w // the last words may never be called final
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2, execute: w)
    }
    private func write() { guard on else { return }; let t = words; cancel(); if !t.isEmpty { Self.type(t) } }
    func cancel() { stopped?.cancel(); quiet(); task?.cancel(); task = nil; request = nil; on = false; finishing = false; panel?.orderOut(nil); panel = nil }

    /// Pieces macOS takes as one key press each. No emoji is cut in half.
    static func pieces(_ s: String, most: Int = 18) -> [[UniChar]] {
        var out: [[UniChar]] = [], now: [UniChar] = []
        for c in s { let u = Array(String(c).utf16); if now.count + u.count > most, !now.isEmpty { out.append(now); now = [] }; now += u }
        return now.isEmpty ? out : out + [now]
    }
    static func type(_ s: String) {
        let src = CGEventSource(stateID: .privateState)
        for p in pieces(s) { for d in [true, false] {
            guard let e = CGEvent(keyboardEventSource: src, virtualKey: 0, keyDown: d) else { continue }
            e.flags = []; p.withUnsafeBufferPointer { e.keyboardSetUnicodeString(stringLength: p.count, unicodeString: $0.baseAddress) }
            e.setIntegerValueField(.eventSourceUserData, value: KeySender.magic); e.post(tap: .cghidEventTap); usleep(2000)
        } }
    }
    private func show() {
        guard let s = NSScreen.main else { return }
        let p = makeOverlayPanel(frame: NSRect(x: s.frame.midX - 330, y: s.visibleFrame.minY + 40, width: 660, height: 130), level: .popUpMenu); p.contentView = NSHostingView(rootView: DictationView(model: self)); p.orderFrontRegardless(); panel = p
    }
    func demo(_ w: String, _ l: Double) { words = w; level = l }
}
struct DictationView: View {
    @ObservedObject var model: Dictation
    var body: some View {
        HStack(spacing: 14) {
            HStack(spacing: 3) { ForEach(0..<5, id: \.self) { i in Capsule().fill(Dawn.tangerine).frame(width: 4, height: 8 + 26 * model.level * [0.5, 0.85, 1, 0.75, 0.45][i]) } }.frame(width: 36, height: 38).animation(.easeOut(duration: 0.1), value: model.level)
            Text(model.words.isEmpty ? "Listening" : model.words).font(.system(size: 17, weight: .semibold)).foregroundStyle(.white.opacity(model.words.isEmpty ? 0.55 : 1)).lineLimit(3).truncationMode(.head).multilineTextAlignment(.leading)
        }
        .padding(.horizontal, 22).padding(.vertical, 14).background(RoundedRectangle(cornerRadius: 26, style: .continuous).fill(Color(white: 0.08).opacity(0.96))).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
    }
}

// MARK: - Voice changer

/// Your microphone, changed, into a microphone of Tactile's own that calls can pick.
final class VoiceChanger: ObservableObject {
    static let shared = VoiceChanger()
    @Published private(set) var running = false
    @Published private(set) var trying = false
    @Published private(set) var note: String?
    @Published private(set) var installed = VoiceMic.installed
    private var engine: AVAudioEngine?, bag = Set<AnyCancellable>()
    private var tryOut: AVAudioEngine?, take: AVAudioFile?, kept: URL?

    func start() {
        ConfigStore.shared.$config.map(\.voice).map { [$0.changer ? "1" : "0", $0.effect.rawValue, "\($0.amount)"] }.removeDuplicates().debounce(for: .milliseconds(150), scheduler: RunLoop.main).sink { [weak self] _ in self?.apply() }.store(in: &bag)
    }
    func apply() {
        guard !ConfigStore.pretend else { return }
        stop(); let c = ConfigStore.shared.config.voice; note = nil
        guard c.changer else { return }
        installed = VoiceMic.installed
        guard let out = VoiceMic.device else { note = installed ? "The Tactile microphone isn't ready yet" : "Install the Tactile microphone first"; return }
        AVCaptureDevice.requestAccess(for: .audio) { ok in DispatchQueue.main.async {
            guard ok, ConfigStore.shared.config.voice.changer else { return }
            let e = AVAudioEngine()
            guard Self.setDevice(e.outputNode, out) else { self.note = "The Tactile microphone didn't answer"; return }
            if let mic = AudioInput.current, mic != out { _ = Self.setDevice(e.inputNode, mic) }
            guard Self.wire(e, from: e.inputNode, format: e.inputNode.outputFormat(forBus: 0), c.effect, c.amount) else { self.note = "No microphone"; return }
            do { try e.start(); self.engine = e; self.running = true } catch { self.note = "The voice changer didn't start" }
        } }
    }
    func stop() { engine?.stop(); engine = nil; running = false }

    static func setDevice(_ n: AVAudioIONode, _ d: AudioDeviceID) -> Bool { guard let u = n.audioUnit else { return false }; var id = d; return AudioUnitSetProperty(u, kAudioOutputUnitProperty_CurrentDevice, kAudioUnitScope_Global, 0, &id, UInt32(MemoryLayout<AudioDeviceID>.size)) == noErr }

    /// The chain of an effect, from any node to the engine's output.
    @discardableResult static func wire(_ e: AVAudioEngine, from: AVAudioNode, format f: AVAudioFormat, _ x: VoiceEffect, _ k: Double) -> Bool {
        guard f.sampleRate > 0, f.channelCount > 0 else { return false }
        var chain: [AVAudioNode] = []
        func pitch(_ cents: Double) -> AVAudioUnitTimePitch { let p = AVAudioUnitTimePitch(); p.pitch = Float(cents); return p }
        func bend(_ p: AVAudioUnitDistortionPreset, _ mix: Double, _ gain: Float = -6) -> AVAudioUnitDistortion { let d = AVAudioUnitDistortion(); d.loadFactoryPreset(p); d.wetDryMix = Float(mix); d.preGain = gain; return d }
        func room(_ p: AVAudioUnitReverbPreset, _ mix: Double) -> AVAudioUnitReverb { let r = AVAudioUnitReverb(); r.loadFactoryPreset(p); r.wetDryMix = Float(mix); return r }
        func band(_ lo: Float, _ hi: Float) -> AVAudioUnitEQ { let q = AVAudioUnitEQ(numberOfBands: 2); q.bands[0].filterType = .highPass; q.bands[0].frequency = lo; q.bands[0].bypass = false; q.bands[1].filterType = .lowPass; q.bands[1].frequency = hi; q.bands[1].bypass = false; return q }
        switch x {
        case .deep: chain = [pitch(-200 - 500 * k)]
        case .high: chain = [pitch(250 + 750 * k)]
        case .robot: chain = [pitch(-120), bend(.speechWaves, 35 + 45 * k)]
        case .radio: chain = [band(420, 2900), bend(.speechRadioTower, 12 + 45 * k)]
        case .cave: chain = [room(.cathedral, 22 + 45 * k)]
        case .monster: chain = [pitch(-700 - 500 * k), bend(.multiDistortedCubed, 6 + 14 * k, -12), room(.mediumHall, 16)]
        case .alien: chain = [pitch(420 + 300 * k), bend(.speechCosmicInterference, 20 + 40 * k), room(.plate, 18)]
        }
        // effects take stereo, microphones have anything from one channel to nine
        guard let two = AVAudioFormat(standardFormatWithSampleRate: f.sampleRate, channels: 2) else { return false }
        let mix = AVAudioMixerNode(); e.attach(mix); e.connect(from, to: mix, format: f); chain.forEach(e.attach)
        var last: AVAudioNode = mix
        for n in chain { e.connect(last, to: n, format: two); last = n }
        e.connect(last, to: e.mainMixerNode, format: two); return true
    }

    /// Records three seconds, then says it back changed.
    func tryIt() {
        guard !trying, !ConfigStore.pretend else { return }
        AVCaptureDevice.requestAccess(for: .audio) { ok in DispatchQueue.main.async {
            guard ok else { self.note = "Allow the microphone for Tactile in System Settings"; return }
            let e = AVAudioEngine(), f = e.inputNode.outputFormat(forBus: 0), u = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-voice.caf")
            guard f.sampleRate > 0, let file = try? AVAudioFile(forWriting: u, settings: f.settings) else { self.note = "No microphone"; return }
            e.inputNode.installTap(onBus: 0, bufferSize: 4096, format: f) { b, _ in try? file.write(from: b) }
            guard (try? e.start()) != nil else { return }
            self.trying = true; self.take = file
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                e.inputNode.removeTap(onBus: 0); e.stop(); self.take = nil
                guard let r = try? AVAudioFile(forReading: u) else { self.trying = false; return }
                let o = AVAudioEngine(), p = AVAudioPlayerNode(), c = ConfigStore.shared.config.voice
                o.attach(p); Self.wire(o, from: p, format: r.processingFormat, c.effect, c.amount)
                guard (try? o.start()) != nil else { self.trying = false; return }
                self.tryOut = o; p.scheduleFile(r, at: nil); p.play()
                DispatchQueue.main.asyncAfter(deadline: .now() + 4.4) { o.stop(); self.tryOut = nil; self.trying = false; try? FileManager.default.removeItem(at: u) }
            }
        } }
    }
    func install() { note = VoiceMic.install(); DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { self.installed = VoiceMic.installed; self.apply() } }
    func uninstall() { ConfigStore.shared.config.voice.changer = false; note = VoiceMic.uninstall(); installed = VoiceMic.installed }
}

/// The microphone calls can choose: a small sound driver that hands on what Tactile plays into it.
enum VoiceMic {
    static let uid = "TactileMicrophone", folder = "/Library/Audio/Plug-Ins/HAL/TactileMic.driver"
    static var bundled: URL { Bundle.main.bundleURL.appendingPathComponent("Contents/Resources/TactileMic.driver") }
    static var installed: Bool { FileManager.default.fileExists(atPath: folder) }
    static var device: AudioDeviceID? {
        var a = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyTranslateUIDToDevice, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain), u = uid as CFString, d = AudioDeviceID(0), z = UInt32(MemoryLayout<AudioDeviceID>.size)
        let ok = withUnsafeMutablePointer(to: &u) { AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &a, UInt32(MemoryLayout<CFString>.size), $0, &z, &d) }
        return ok == noErr && d != 0 ? d : nil
    }
    static func script(_ from: String) -> String {
        let q = "'" + from.replacingOccurrences(of: "'", with: "'\\''") + "'"
        return "/bin/mkdir -p /Library/Audio/Plug-Ins/HAL && /bin/rm -rf \(folder) && /bin/cp -R \(q) \(folder) && /usr/sbin/chown -R root:wheel \(folder) && /bin/chmod -R go-w \(folder) && /usr/bin/killall coreaudiod"
    }
    static func install() -> String? {
        guard FileManager.default.fileExists(atPath: bundled.path) else { return "The microphone is missing from this copy of Tactile." }
        return AwakeHelper.runAsAdmin(script(bundled.path), prompt: "Tactile wants to add its microphone. Sound stops for a second.")
    }
    static func uninstall() -> String? { AwakeHelper.runAsAdmin("/bin/rm -rf \(folder) && /usr/bin/killall coreaudiod", prompt: "Tactile wants to remove its microphone.") }
}

struct VoicePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var d = Dictation.shared
    @ObservedObject private var v = VoiceChanger.shared
    @State private var languages: [Locale] = []
    var body: some View {
        PageForm(heroHeight: 130) {
            HeroLine(title: d.on ? (d.words.isEmpty ? "Listening" : d.words) : "Hold \(store.config.voice.key.glyph) and talk", line: "Nothing leaves this Mac.") {
                HeroButton(title: d.on ? "Done" : "Try it", symbol: d.on ? "checkmark" : "mic.fill", main: true) { d.toggle() }
            }
        } content: {
            Section("Dictation") {
                Toggle("Dictate while a key is held", isOn: $store.config.voice.dictation)
                Picker("Key", selection: $store.config.voice.key) { ForEach(TriggerKey.allCases) { Text($0.label).tag($0) } }
                Picker("Language", selection: $store.config.voice.language) { Text("Same as the Mac").tag(""); ForEach(languages, id: \.identifier) { Text(Dictation.name($0)).tag($0.identifier) } }
                Toggle("Add punctuation", isOn: $store.config.voice.tidy)
                if let n = d.note { Label(n, systemImage: "exclamationmark.triangle.fill").foregroundStyle(Dawn.red) }
            }
            Section {
                PickGrid(items: VoiceEffect.allCases, pick: $store.config.voice.effect, title: \.label, symbol: \.symbol, key: \.voice.effect)
                SliderRow(title: "How much", value: $store.config.voice.amount, range: 0...1) { "\(Int($0 * 100))%" }
                Button(v.trying ? "Say something…" : "Try it: 3 seconds, then listen") { v.tryIt() }.disabled(v.trying)
                Toggle("Change my voice in calls", isOn: $store.config.voice.changer).disabled(!v.installed)
                LabeledContent("Tactile microphone") { if v.installed { HStack { Text(v.running ? "Working" : "Installed"); Button("Remove") { v.uninstall() } } } else { Button("Install…") { v.install() } } }
                if let n = v.note { Label(n, systemImage: "exclamationmark.triangle.fill").foregroundStyle(Dawn.red) }
            } header: { Text("Voice changer") } footer: { Footnote("Choose “Tactile Microphone” in your call.") }
        }
        .task { languages = await Task.detached { Dictation.languages }.value }
    }
}
