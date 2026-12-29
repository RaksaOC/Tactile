import AppKit
import AVFoundation
import Combine
import CoreImage
import QuartzCore
import Vision

// MARK: - Shared camera

/// One capture session shared by the notch mirror, presence/gesture/posture detection and alarm photos.
final class CameraHub: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    static let shared = CameraHub()

    let session = AVCaptureSession()
    @Published private(set) var denied = false
    @Published private(set) var active = false
    /// The notch mirror was asked for since the notch opened.
    @Published var wanted = false

    private var users = Set<String>()
    private var configured = false
    private let output = AVCaptureVideoDataOutput()
    private let queue = DispatchQueue(label: "Tactile.camera", qos: .userInitiated)
    private struct Analyzer { var interval: Double; var last: Double; var handler: (CVPixelBuffer) -> Void }
    private var analyzers: [String: Analyzer] = [:]
    private var snapshotWaiters: [(NSImage?) -> Void] = []
    private var snapshotAfter = 0.0
    private let lock = NSLock()
    private let ciContext = CIContext()

    // Notch mirror compatibility.
    func start() { acquire("mirror") }
    func stop() { relinquish("mirror") }

    func acquire(_ key: String) {
        users.insert(key)
        authorize { ok in
            guard ok, !self.users.isEmpty else { return }
            self.configure()
            self.active = true
            self.queue.async { if !self.session.isRunning { self.session.startRunning() } }
        }
    }

    func relinquish(_ key: String) {
        users.remove(key)
        guard users.isEmpty else { return }
        active = false
        queue.async { if self.session.isRunning { self.session.stopRunning() } }
    }

    private func authorize(_ done: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized: denied = false; done(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { ok in DispatchQueue.main.async { self.denied = !ok; done(ok) } }
        default: denied = true; done(false)
        }
    }

    private func configure() {
        guard !configured else { return }
        configured = true
        session.beginConfiguration()
        session.sessionPreset = .medium
        if let dev = AVCaptureDevice.default(for: .video), let input = try? AVCaptureDeviceInput(device: dev), session.canAddInput(input) {
            session.addInput(input)
        }
        output.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]
        output.alwaysDiscardsLateVideoFrames = true
        output.setSampleBufferDelegate(self, queue: queue)
        if session.canAddOutput(output) { session.addOutput(output) }
        session.commitConfiguration()
    }

    private var sharpFor = Set<String>()
    /// Bigger pictures while someone needs them; the small ones are enough for everything else.
    func sharp(_ key: String, _ on: Bool) {
        let was = sharpFor.isEmpty
        if on { sharpFor.insert(key) } else { sharpFor.remove(key) }
        guard was != sharpFor.isEmpty else { return }
        let want: AVCaptureSession.Preset = on ? .hd1280x720 : .medium
        authorize { ok in guard ok else { return }; self.configure(); self.queue.async { if self.session.canSetSessionPreset(want) { self.session.beginConfiguration(); self.session.sessionPreset = want; self.session.commitConfiguration() } } }
    }

    /// Run `handler` on camera frames at most `fps` times a second while the key is acquired.
    func addAnalyzer(_ key: String, fps: Double, _ handler: @escaping (CVPixelBuffer) -> Void) {
        lock.lock(); analyzers[key] = Analyzer(interval: 1 / fps, last: 0, handler: handler); lock.unlock()
        acquire("analyzer.\(key)")
    }

    func removeAnalyzer(_ key: String) {
        lock.lock(); analyzers[key] = nil; lock.unlock()
        relinquish("analyzer.\(key)")
    }

    /// Grabs one frame (giving auto-exposure a moment to settle).
    func snapshot(_ done: @escaping (NSImage?) -> Void) {
        lock.lock()
        snapshotWaiters.append(done)
        snapshotAfter = CACurrentMediaTime() + (active ? 0.1 : 1.2)
        lock.unlock()
        acquire("snapshot")
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.lock.lock()
            let waiting = self.snapshotWaiters
            self.snapshotWaiters.removeAll()
            self.lock.unlock()
            waiting.forEach { $0(nil) }
            self.relinquish("snapshot")
        }
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let px = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let now = CACurrentMediaTime()
        lock.lock()
        var due: [(CVPixelBuffer) -> Void] = []
        for (k, var a) in analyzers where now - a.last >= a.interval {
            a.last = now
            analyzers[k] = a
            due.append(a.handler)
        }
        var waiters: [(NSImage?) -> Void] = []
        if !snapshotWaiters.isEmpty, now >= snapshotAfter { waiters = snapshotWaiters; snapshotWaiters.removeAll() }
        lock.unlock()
        due.forEach { $0(px) }
        if !waiters.isEmpty {
            let ci = CIImage(cvPixelBuffer: px)
            var image: NSImage?
            if let cg = ciContext.createCGImage(ci, from: ci.extent) { image = NSImage(cgImage: cg, size: ci.extent.size) }
            DispatchQueue.main.async {
                waiters.forEach { $0(image) }
                self.relinquish("snapshot")
            }
        }
    }
}

typealias CameraMirror = CameraHub

// MARK: - Vision: presence, hand gestures, posture

final class VisionLab: ObservableObject {
    static let shared = VisionLab()

    @Published private(set) var face: CGRect?          // normalized, origin bottom-left (mirrored for display)
    @Published private(set) var hand: [CGPoint] = []
    @Published private(set) var gesture: String?
    @Published private(set) var present = true
    @Published private(set) var away = false
    @Published private(set) var postureNote = "Not calibrated"
    @Published private(set) var postureBad = false
    @Published private(set) var calibrated = UserDefaults.standard.object(forKey: "posture.y") != nil

    private var uiUsers = 0
    private var running = false
    private var lastSeen = CACurrentMediaTime()
    private var savedBrightness: Double?
    private var pausedMedia = false
    private var gestureCandidate: String?
    private var gestureFrames = 0
    private var lastGestureAction = 0.0
    private var badSince: Double?
    private var lastPostureAlert = 0.0
    private var cancellables = Set<AnyCancellable>()
    private let faceRequest = VNDetectFaceRectanglesRequest()
    private let handRequest: VNDetectHumanHandPoseRequest = {
        let r = VNDetectHumanHandPoseRequest()
        r.maximumHandCount = 1
        return r
    }()

    private var config: CameraConfig { ConfigStore.shared.config.camera }

    func start() {
        ConfigStore.shared.$config.map(\.camera).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.update() }
        }.store(in: &cancellables)
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in self?.checkAway() }
    }

    func retainUI() { uiUsers += 1; update() }
    func releaseUI() { uiUsers = max(0, uiUsers - 1); update() }

    private func update() {
        let c = config
        let want = uiUsers > 0 || c.presence || c.gestures || c.posture
        let fps: Double = (c.gestures || uiUsers > 0) ? 8 : 2
        if want {
            CameraHub.shared.addAnalyzer("vision", fps: fps) { [weak self] px in self?.analyze(px) }
            running = true
            lastSeen = CACurrentMediaTime()
        } else if running {
            CameraHub.shared.removeAnalyzer("vision")
            running = false
            if away { comeBack() }
        }
    }

    private func analyze(_ px: CVPixelBuffer) {
        let wantHands = config.gestures || uiUsers > 0
        let handler = VNImageRequestHandler(cvPixelBuffer: px, orientation: .up)
        var requests: [VNRequest] = [faceRequest]
        if wantHands { requests.append(handRequest) }
        try? handler.perform(requests)
        let faceObs = (faceRequest.results ?? []).max { $0.boundingBox.width < $1.boundingBox.width }
        var points: [CGPoint] = []
        var detected: String?
        if wantHands, let h = handRequest.results?.first {
            (points, detected) = Self.classify(h)
        }
        DispatchQueue.main.async { self.apply(face: faceObs?.boundingBox, hand: points, gesture: detected) }
    }

    private func apply(face f: CGRect?, hand: [CGPoint], gesture g: String?) {
        face = f
        self.hand = hand
        let now = CACurrentMediaTime()
        if f != nil {
            lastSeen = now
            present = true
            if away { comeBack() }
            if config.posture || uiUsers > 0, let f { evaluatePosture(f, now) }
        }
        // Gestures: hold the pose for about half a second.
        if g == gestureCandidate, g != nil { gestureFrames += 1 } else { gestureCandidate = g; gestureFrames = g == nil ? 0 : 1 }
        gesture = g
        if config.gestures, let g, gestureFrames == 4, now - lastGestureAction > 2.5 {
            lastGestureAction = now
            let action = g == "palm" ? config.palmAction : config.peaceAction
            if action.kind != .none {
                ActivityBus.shared.post(.toast(symbol: g == "palm" ? "hand.raised.fill" : "hand.point.up.left.and.text.fill", text: "\(g == "palm" ? "Open palm" : "Peace sign") → \(action.displayName)"))
                ActionRunner.run(action)
            }
        }
    }

    private func checkAway() {
        guard running, config.presence, !away else { return }
        let gone = CACurrentMediaTime() - lastSeen
        if gone > 2 { present = false }
        guard gone > config.awayDelay else { return }
        away = true
        switch config.awayAction {
        case .dim:
            savedBrightness = DisplayBrightness.get()
            DisplayBrightness.set(0.02)
        case .lock:
            ActionRunner.run(PadAction(.lockScreen))
        case .pauseMedia:
            if NowPlaying.shared.isPlaying { pausedMedia = true; MediaKey.play.post() }
        }
    }

    private func comeBack() {
        away = false
        if let b = savedBrightness { DisplayBrightness.set(b); savedBrightness = nil }
        if pausedMedia { pausedMedia = false; MediaKey.play.post() }
    }

    func calibratePosture() {
        guard let f = face else { return }
        UserDefaults.standard.set(Double(f.midY), forKey: "posture.y")
        UserDefaults.standard.set(Double(f.height), forKey: "posture.h")
        calibrated = true
        postureNote = "Calibrated — sit like this"
    }

    private func evaluatePosture(_ f: CGRect, _ now: Double) {
        guard calibrated else { postureNote = "Sit up straight, then press Calibrate"; return }
        let y0 = UserDefaults.standard.double(forKey: "posture.y"), h0 = UserDefaults.standard.double(forKey: "posture.h")
        let drop = y0 - Double(f.midY)
        let lean = h0 > 0 ? Double(f.height) / h0 : 1
        let bad = drop > 0.08 || lean > 1.3
        postureBad = bad
        postureNote = bad ? (lean > 1.3 ? "Leaning in close" : "Slouching") : "Good posture"
        if bad { badSince = badSince ?? now } else { badSince = nil }
        if config.posture, let s = badSince, now - s > 20, now - lastPostureAlert > 600 {
            lastPostureAlert = now
            ActivityBus.shared.post(.toast(symbol: "figure.stand", text: "Sit up straight"))
            SoundEngine.shared.say("Sit up straight.", pitch: 1, rate: 0.5, volume: 0.6)
        }
    }

    /// Returns hand landmarks (for display) and "palm" / "peace" when recognized.
    static func classify(_ h: VNHumanHandPoseObservation) -> ([CGPoint], String?) {
        guard let pts = try? h.recognizedPoints(.all) else { return ([], nil) }
        let good = pts.filter { $0.value.confidence > 0.4 }
        let display = good.values.map { CGPoint(x: $0.location.x, y: $0.location.y) }
        guard let wrist = good[.wrist]?.location else { return (display, nil) }
        func d(_ a: CGPoint, _ b: CGPoint) -> CGFloat { hypot(a.x - b.x, a.y - b.y) }
        func extended(_ tip: VNHumanHandPoseObservation.JointName, _ pip: VNHumanHandPoseObservation.JointName) -> Bool? {
            guard let t = good[tip]?.location, let p = good[pip]?.location else { return nil }
            return d(t, wrist) > d(p, wrist) * 1.15
        }
        guard let index = extended(.indexTip, .indexPIP), let middle = extended(.middleTip, .middlePIP),
              let ring = extended(.ringTip, .ringPIP), let little = extended(.littleTip, .littlePIP) else { return (display, nil) }
        var thumb = false
        if let tt = good[.thumbTip]?.location, let ti = good[.thumbIP]?.location, let im = good[.indexMCP]?.location {
            thumb = d(tt, im) > d(ti, im) * 1.1
        }
        if index, middle, ring, little, thumb { return (display, "palm") }
        if index, middle, !ring, !little { return (display, "peace") }
        return (display, nil)
    }
}
