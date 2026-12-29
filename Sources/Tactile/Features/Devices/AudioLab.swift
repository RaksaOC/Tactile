import Accelerate
import AVFoundation
import Combine
import CoreAudio
import QuartzCore

// MARK: - FFT helper

/// Power spectrum of a real signal (Hann-windowed), n = power of two.
final class PowerSpectrum {
    let n: Int
    private let fft: vDSP.FFT<DSPSplitComplex>
    private let window: [Float]
    private var real: [Float]
    private var imag: [Float]
    private var windowed: [Float]
    private(set) var power: [Float]

    init(log2n: Int) {
        n = 1 << log2n
        fft = vDSP.FFT(log2n: vDSP_Length(log2n), radix: .radix2, ofType: DSPSplitComplex.self)!
        window = vDSP.window(ofType: Float.self, usingSequence: .hanningDenormalized, count: n, isHalfWindow: false)
        real = [Float](repeating: 0, count: n / 2)
        imag = [Float](repeating: 0, count: n / 2)
        windowed = [Float](repeating: 0, count: n)
        power = [Float](repeating: 0, count: n / 2)
    }

    /// `samples` must hold at least n values.
    func compute(_ samples: UnsafePointer<Float>) {
        vDSP_vmul(samples, 1, window, 1, &windowed, 1, vDSP_Length(n))
        real.withUnsafeMutableBufferPointer { rp in
            imag.withUnsafeMutableBufferPointer { ip in
                var split = DSPSplitComplex(realp: rp.baseAddress!, imagp: ip.baseAddress!)
                windowed.withUnsafeBufferPointer { wp in
                    wp.baseAddress!.withMemoryRebound(to: DSPComplex.self, capacity: n / 2) {
                        vDSP_ctoz($0, 2, &split, 1, vDSP_Length(n / 2))
                    }
                }
                fft.forward(input: split, output: &split)
                power.withUnsafeMutableBufferPointer { pp in
                    vDSP_zvmags(&split, 1, pp.baseAddress!, 1, vDSP_Length(n / 2))
                }
            }
        }
    }
}

// MARK: - Microphone: level meter, claps, whistles

final class MicMonitor: ObservableObject {
    static let shared = MicMonitor()

    @Published private(set) var running = false
    @Published private(set) var level = -90.0        // dBFS
    @Published private(set) var peakLevel = -90.0
    @Published private(set) var pitch: Double?        // Hz of a detected whistle
    @Published private(set) var lastEvent = ""
    @Published private(set) var history: [Double] = Array(repeating: -90, count: 150)
    @Published private(set) var denied = false

    private let engine = AVAudioEngine()
    private var uiUsers = 0
    private let spectrum = PowerSpectrum(log2n: 11)
    private var ring = [Float](repeating: 0, count: 2048)
    private var ringFill = 0
    private var sampleRate = 48_000.0
    private var cancellables = Set<AnyCancellable>()

    // Clap state (audio thread)
    private var background: Float = 1e-6
    private var onsetEnergy: Float = 0
    private var onsetAge = -1
    private var clapTimes: [Double] = []
    private var lastClapAction = 0.0
    // Whistle state
    private var whistleStart: Double?
    private var whistlePitch: Double = 0
    private var lastWhistle = 0.0
    private var uiLevel = silence
    /// What a microphone that gives nothing at all measures.
    static let silence = -100.0
    /// A MacBook unplugs its own microphone when the lid is closed.
    static var cutOff: Bool { ClamshellSwitch.lidClosed && AVCaptureDevice.default(for: .audio)?.transportType == Int32(kAudioDeviceTransportTypeBuiltIn) }
    /// The needle jumps up with a sound and sinks again when it is gone.
    static func needle(_ was: Double, _ db: Double) -> Double { max(was - 1, db, silence) }
    private var uiPublish = 0.0

    private var config: AudioConfig { ConfigStore.shared.config.audio }

    func start() {
        ConfigStore.shared.$config.map(\.audio).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.update() }
        }.store(in: &cancellables)
        update()
    }

    func retainUI() { uiUsers += 1; update() }
    func releaseUI() { uiUsers = max(0, uiUsers - 1); update() }

    private var wanted: Bool { uiUsers > 0 || (config.micEnabled && (config.clapEnabled || config.whistleEnabled)) }

    private func update() {
        if wanted, !running { begin() } else if !wanted, running { end() }
    }

    private func begin() {
        switch AVCaptureDevice.authorizationStatus(for: .audio) {
        case .authorized: break
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .audio) { ok in DispatchQueue.main.async { self.denied = !ok; if ok { self.update() } } }
            return
        default: denied = true; return
        }
        let input = engine.inputNode
        let fmt = input.outputFormat(forBus: 0)
        guard fmt.sampleRate > 0 else { return }
        sampleRate = fmt.sampleRate; uiLevel = Self.silence
        input.removeTap(onBus: 0)
        input.installTap(onBus: 0, bufferSize: 1024, format: fmt) { [weak self] buf, _ in self?.process(buf) }
        do { try engine.start(); running = true } catch { NSLog("Tactile mic: \(error)"); input.removeTap(onBus: 0) }
    }

    private func end() {
        engine.inputNode.removeTap(onBus: 0)
        engine.stop()
        running = false
        level = -90
    }

    private func process(_ buf: AVAudioPCMBuffer) {
        guard let ch = buf.floatChannelData?[0] else { return }
        let n = Int(buf.frameLength)
        let now = CACurrentMediaTime()

        // Clap: 256-sample blocks, a sharp broadband onset that dies away within ~70 ms.
        var i = 0
        while i + 256 <= n {
            var e: Float = 0
            vDSP_measqv(ch + i, 1, &e, 256)
            var zc = 0
            for k in 1..<256 where (ch[i + k] >= 0) != (ch[i + k - 1] >= 0) { zc += 1 }
            if onsetAge >= 0 {
                onsetAge += 1
                if e < onsetEnergy * 0.08 { clap(now); onsetAge = -1 }
                else if onsetAge > 14 { onsetAge = -1 }   // too long: speech or music
            } else if e > background * 40, e > 2e-4, zc > 25 {
                onsetEnergy = e
                onsetAge = 0
            }
            if onsetAge < 0 { background += (max(e, 1e-7) - background) * 0.01 }
            i += 256
        }

        // Ring buffer for the whistle FFT.
        let take = min(n, ring.count)
        if ringFill + take > ring.count {
            let shift = ringFill + take - ring.count
            ring.removeFirst(shift)
            ring.append(contentsOf: [Float](repeating: 0, count: shift))
            ringFill -= shift
        }
        for k in 0..<take { ring[ringFill + k] = ch[n - take + k] }
        ringFill += take

        var rms: Float = 0
        vDSP_rmsqv(ch, 1, &rms, vDSP_Length(n))
        let db = 20 * log10(max(Double(rms), 1e-5))
        uiLevel = Self.needle(uiLevel, db)

        if ringFill == ring.count, config.whistleEnabled || uiUsers > 0 { detectWhistle(now, db) }

        if now - uiPublish > 1.0 / 20 {
            uiPublish = now
            let l = uiLevel
            DispatchQueue.main.async {
                self.level = l
                self.peakLevel = max(l, self.peakLevel - 0.6)
                var h = self.history
                h.removeFirst(); h.append(l)
                self.history = h
            }
        }
    }

    private func detectWhistle(_ now: Double, _ db: Double) {
        ring.withUnsafeBufferPointer { spectrum.compute($0.baseAddress!) }
        let p = spectrum.power
        let binHz = sampleRate / Double(spectrum.n)
        let lo = Int(900 / binHz), hi = min(Int(3800 / binHz), p.count - 2)
        var best = lo
        for b in lo...hi where p[b] > p[best] { best = b }
        let band = Array(p[Int(300 / binHz)..<min(Int(6000 / binHz), p.count)]).sorted()
        let median = band[band.count / 2]
        let tonal = median > 0 ? p[best] / median : 0
        if db > -48, tonal > 400 {
            let f = Double(best) * binHz
            DispatchQueue.main.async { self.pitch = f }
            if let s = whistleStart, abs(f - whistlePitch) / whistlePitch < 0.12 {
                if now - s > 0.35, now - lastWhistle > 2 {
                    lastWhistle = now
                    whistleStart = nil
                    DispatchQueue.main.async { self.fire(whistle: true) }
                }
            } else {
                whistleStart = now
                whistlePitch = f
            }
        } else {
            whistleStart = nil
            DispatchQueue.main.async { if self.pitch != nil { self.pitch = nil } }
        }
    }

    private func clap(_ now: Double) {
        clapTimes.append(now)
        clapTimes.removeAll { now - $0 > 0.8 }
        DispatchQueue.main.async { self.lastEvent = "Clap" }
        if clapTimes.count >= 2, let first = clapTimes.first, now - first >= 0.12, now - lastClapAction > 1.5 {
            lastClapAction = now
            clapTimes.removeAll()
            DispatchQueue.main.async { self.fire(whistle: false) }
        }
    }

    private func fire(whistle: Bool) {
        lastEvent = whistle ? "Whistle" : "Double clap"
        let c = config
        guard c.micEnabled else { return }
        let action = whistle ? c.whistleAction : c.clapAction
        guard (whistle ? c.whistleEnabled : c.clapEnabled), action.kind != .none else { return }
        ActivityBus.shared.post(.toast(symbol: whistle ? "music.note" : "hands.clap.fill", text: "\(lastEvent) → \(action.displayName)"))
        ActionRunner.run(action)
    }
}

// MARK: - System audio spectrum (CoreAudio process tap)

/// Listens to what the Mac is playing (with permission) and turns it into equalizer bands.
final class AudioSpectrum: ObservableObject {
    static let shared = AudioSpectrum()

    @Published private(set) var bands: [Float] = Array(repeating: 0, count: 8)
    @Published private(set) var running = false
    @Published private(set) var status = "Off"
    private(set) var level = 0.0

    private var keys = Set<String>()
    private var tapID = AudioObjectID(kAudioObjectUnknown)
    private var aggregateID = AudioObjectID(kAudioObjectUnknown)
    private var procID: AudioDeviceIOProcID?
    private let queue = DispatchQueue(label: "Tactile.audiotap", qos: .userInteractive)
    private let spectrum = PowerSpectrum(log2n: 10)
    private var mono = [Float](repeating: 0, count: 1024)
    private var fill = 0
    private var smooth = [Float](repeating: 0, count: 8)
    private var channels = 2
    private var interleaved = true
    private var sampleRate = 48_000.0
    private var lastPublish = 0.0
    private var cancellables = Set<AnyCancellable>()

    func start() {
        Publishers.CombineLatest(ConfigStore.shared.$config.map(\.audio.realVisualizer).removeDuplicates(),
                                 NowPlaying.shared.$isPlaying.removeDuplicates())
            .receive(on: RunLoop.main)
            .sink { [weak self] on, playing in
                if on && playing { self?.retain(key: "notch") } else { self?.release(key: "notch") }
            }.store(in: &cancellables)
    }

    func retain(key: String) {
        guard !keys.contains(key) else { return }
        keys.insert(key)
        if !running { begin() }
    }

    func release(key: String) {
        guard keys.remove(key) != nil else { return }
        if keys.isEmpty, running { end() }
    }

    private func begin() {
        guard #available(macOS 14.2, *) else { status = "Needs macOS 14.2"; return }
        do {
            try startTap()
            running = true
            status = "Listening"
        } catch {
            status = "Unavailable (\(error.localizedDescription))"
            end()
        }
    }

    private struct TapError: LocalizedError {
        let code: OSStatus
        let step: String
        var errorDescription: String? { "\(step) failed: \(code)" }
    }

    @available(macOS 14.2, *)
    private func startTap() throws {
        let desc = CATapDescription(stereoGlobalTapButExcludeProcesses: [])
        desc.uuid = UUID()
        desc.isPrivate = true
        desc.muteBehavior = .unmuted
        var tap = AudioObjectID(kAudioObjectUnknown)
        var err = AudioHardwareCreateProcessTap(desc, &tap)
        guard err == noErr else { throw TapError(code: err, step: "Tap") }
        tapID = tap

        var fmt = AudioStreamBasicDescription()
        var size = UInt32(MemoryLayout<AudioStreamBasicDescription>.size)
        var addr = AudioObjectPropertyAddress(mSelector: kAudioTapPropertyFormat, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
        if AudioObjectGetPropertyData(tap, &addr, 0, nil, &size, &fmt) == noErr {
            channels = max(Int(fmt.mChannelsPerFrame), 1)
            interleaved = fmt.mFormatFlags & kAudioFormatFlagIsNonInterleaved == 0
            sampleRate = fmt.mSampleRate > 0 ? fmt.mSampleRate : 48_000
        }

        var dict: [String: Any] = [
            kAudioAggregateDeviceNameKey: "Tactile Visualizer",
            kAudioAggregateDeviceUIDKey: UUID().uuidString,
            kAudioAggregateDeviceIsPrivateKey: true,
            kAudioAggregateDeviceIsStackedKey: false,
            kAudioAggregateDeviceTapAutoStartKey: true,
            kAudioAggregateDeviceTapListKey: [[kAudioSubTapDriftCompensationKey: true, kAudioSubTapUIDKey: desc.uuid.uuidString]],
        ]
        if let out = Self.defaultOutputUID() {
            dict[kAudioAggregateDeviceMainSubDeviceKey] = out
            dict[kAudioAggregateDeviceSubDeviceListKey] = [[kAudioSubDeviceUIDKey: out]]
        }
        var agg = AudioObjectID(kAudioObjectUnknown)
        err = AudioHardwareCreateAggregateDevice(dict as CFDictionary, &agg)
        guard err == noErr else { throw TapError(code: err, step: "Aggregate device") }
        aggregateID = agg

        var proc: AudioDeviceIOProcID?
        err = AudioDeviceCreateIOProcIDWithBlock(&proc, agg, queue) { [weak self] _, input, _, _, _ in
            self?.consume(input)
        }
        guard err == noErr, let proc else { throw TapError(code: err, step: "IO proc") }
        procID = proc
        err = AudioDeviceStart(agg, proc)
        guard err == noErr else { throw TapError(code: err, step: "Start") }
    }

    private func end() {
        if let p = procID, aggregateID != kAudioObjectUnknown {
            AudioDeviceStop(aggregateID, p)
            AudioDeviceDestroyIOProcID(aggregateID, p)
        }
        procID = nil
        if aggregateID != kAudioObjectUnknown { AudioHardwareDestroyAggregateDevice(aggregateID) }
        aggregateID = kAudioObjectUnknown
        if #available(macOS 14.2, *), tapID != kAudioObjectUnknown { AudioHardwareDestroyProcessTap(tapID) }
        tapID = kAudioObjectUnknown
        running = false
        status = "Off"
        bands = Array(repeating: 0, count: 8)
        level = 0
    }

    private func consume(_ input: UnsafePointer<AudioBufferList>) {
        let abl = UnsafeMutableAudioBufferListPointer(UnsafeMutablePointer(mutating: input))
        guard let first = abl.first, let data = first.mData else { return }
        let floats = data.assumingMemoryBound(to: Float.self)
        let stride = interleaved ? channels : 1
        let frames = Int(first.mDataByteSize) / MemoryLayout<Float>.size / stride
        var f = 0, at = fill; let n = mono.count
        while f < frames {
            let k = min(frames - f, n - at)
            mono.withUnsafeMutableBufferPointer { m in for i in 0..<k { m[at + i] = floats[(f + i) * stride] } }
            f += k; at += k
            if at == n { at = 0; analyze() }
        }
        fill = at
    }

    private func analyze() {
        mono.withUnsafeBufferPointer { spectrum.compute($0.baseAddress!) }
        let p = spectrum.power
        let binHz = sampleRate / Double(spectrum.n)
        let edges: [Double] = [50, 110, 220, 440, 880, 1760, 3520, 7040, 14000]
        var total: Float = 0
        for b in 0..<8 {
            let lo = max(1, Int(edges[b] / binHz)), hi = max(lo + 1, min(Int(edges[b + 1] / binHz), p.count))
            var sum: Float = 0
            for k in lo..<hi { sum += p[k] }
            let db = 10 * log10(max(sum / Float(hi - lo), 1e-12))
            let v = min(max((db + 20) / 60, 0), 1)      // map roughly −20…40 dB to 0…1
            smooth[b] = v > smooth[b] ? v : smooth[b] * 0.82 + v * 0.18
            total += smooth[b]
        }
        level = Double(total / 8)
        let now = CACurrentMediaTime()
        guard now - lastPublish > 1.0 / 20 else { return }
        lastPublish = now
        let out = smooth
        DispatchQueue.main.async { self.bands = out }
    }

    private static func defaultOutputUID() -> String? {
        var dev = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var addr = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDefaultSystemOutputDevice, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &dev) == noErr else { return nil }
        var uid: Unmanaged<CFString>?
        size = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
        addr.mSelector = kAudioDevicePropertyDeviceUID
        guard AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, &uid) == noErr, let u = uid?.takeRetainedValue() else { return nil }
        return u as String
    }
}
