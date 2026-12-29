import AppKit
import AVFoundation
import Combine
import LocalAuthentication
import QuartzCore

// MARK: - Motion hub (level, seismograph, lap/desk, carry detection)

final class MotionHub: ObservableObject {
    static let shared = MotionHub()

    enum Surface: String {
        case unknown, desk, lap, moving, carried
        var label: String {
            switch self {
            case .unknown: return "Measuring…"
            case .desk: return "On a desk"
            case .lap: return "On your lap"
            case .moving: return "Being moved"
            case .carried: return "Being carried"
            }
        }
        var symbol: String {
            switch self {
            case .unknown: return "ellipsis"
            case .desk: return "table.furniture"
            case .lap: return "figure.seated.side"
            case .moving: return "hand.raised.fingers.spread"
            case .carried: return "figure.walk"
            }
        }
    }

    @Published private(set) var pitch = 0.0
    @Published private(set) var roll = 0.0
    @Published private(set) var seismo: [Double] = Array(repeating: 0, count: 300)
    @Published private(set) var vibration = 0.0      // mg RMS
    @Published private(set) var rotation = 0.0       // °/s
    @Published private(set) var surface: Surface = .unknown
    @Published private(set) var steps = 0

    // Sensor-thread state (guarded by `lock` where shared).
    private let lock = NSLock()
    private var gravity = Vec3(z: -1)
    private var primed = false
    private var power = 0.0
    private var peak = 0.0
    private var stepTimes: [Double] = []
    private var lastStepAbove = false
    private var gyroPeak = 0.0

    private var uiUsers = 0
    private var uiTimer: Timer?
    private var classifyTimer: Timer?
    private var candidate: Surface = .unknown
    private var candidateSince = 0.0
    private var lastCarryLock = 0.0
    private var cancellables = Set<AnyCancellable>()

    private var config: MotionConfig { ConfigStore.shared.config.motion }

    func start() {
        ConfigStore.shared.$config.map(\.motion).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            self?.updateSubscriptions()
        }.store(in: &cancellables)
        updateSubscriptions()
    }

    /// Live views call these so the sensors only run while someone is looking.
    /// `calm`: for a small card, which needs far fewer pictures a second than a whole page about motion.
    func retainUI(calm: Bool = false) { uiUsers += 1; if !calm { lively += 1 }; updateSubscriptions() }
    func releaseUI(calm: Bool = false) { uiUsers = max(0, uiUsers - 1); if !calm { lively = max(0, lively - 1) }; updateSubscriptions() }
    private var lively = 0, beats = 1

    private var backgroundNeeded: Bool { config.enabled && (config.lapToast || config.carryLock) }

    private func updateSubscriptions() {
        let needAccel = uiUsers > 0 || backgroundNeeded
        if needAccel {
            Accelerometer.shared.subscribe("motion") { [weak self] x, y, z, t in self?.process(Vec3(x: x, y: y, z: z), t) }
            if classifyTimer == nil {
                classifyTimer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { [weak self] _ in self?.classify() }
            }
        } else {
            Accelerometer.shared.unsubscribe("motion")
            classifyTimer?.invalidate(); classifyTimer = nil
            primed = false
            surface = .unknown
        }
        if uiUsers > 0 {
            SPUStream.gyroscope.subscribe("motion") { [weak self] x, y, z, _ in
                guard let self else { return }
                let r = (x * x + y * y + z * z).squareRoot()
                self.lock.lock(); self.gyroPeak = max(self.gyroPeak, r); self.lock.unlock()
            }
            let want = lively > 0 ? 1 : 4
            if uiTimer == nil || want != beats {
                beats = want; uiTimer?.invalidate(); let t = Timer(timeInterval: Double(want) / 30, repeats: true) { [weak self] _ in self?.publishUI() }
                RunLoop.main.add(t, forMode: .common)
                uiTimer = t
            }
        } else {
            SPUStream.gyroscope.unsubscribe("motion")
            uiTimer?.invalidate(); uiTimer = nil
        }
    }

    private func process(_ a: Vec3, _ t: Double) {
        let dt = 1 / SPUStream.rate
        if !primed { gravity = a; primed = true; return }
        let k = 1 - exp(-dt / 0.4)
        gravity = gravity + (a - gravity) * k
        let lin = a - gravity
        let mag = lin.length
        let kp = 1 - exp(-dt / 2.0)
        lock.lock()
        power += (mag * mag - power) * kp
        peak = max(peak, mag)
        lock.unlock()

        // Steps: peaks of acceleration along gravity, 0.3–1.0 s apart.
        let g = gravity.length
        guard g > 0.1 else { return }
        let vertical = lin.dot(gravity * (1 / g))
        let above = abs(vertical) > 0.09
        if above, !lastStepAbove {
            if let last = stepTimes.last, t - last < 0.3 {
                // Same step.
            } else {
                stepTimes.append(t)
            }
        }
        lastStepAbove = above
        stepTimes.removeAll { t - $0 > 4 }
    }

    private func publishUI() {
        lock.lock()
        let p = peak, gp = gyroPeak, pw = power, gr = gravity
        peak = 0; gyroPeak = 0
        lock.unlock()
        var s = seismo
        s.removeFirst(beats)
        s.append(contentsOf: repeatElement(p * 1000, count: beats))
        seismo = s
        rotation = gp
        vibration = pw.squareRoot() * 1000
        let (pi, ro) = Self.tilt(gr)
        if abs(pi - pitch) > 0.05 { pitch = pi }
        if abs(ro - roll) > 0.05 { roll = ro }
    }

    static func tilt(_ g: Vec3) -> (pitch: Double, roll: Double) {
        let pitch = atan2(g.y, -g.z) * 180 / .pi
        let roll = atan2(g.x, -g.z) * 180 / .pi
        return (pitch, roll)
    }

    private func classify() {
        lock.lock()
        let rms = power.squareRoot() * 1000
        let gr = gravity
        lock.unlock()
        let times = stepTimes
        var walking = false
        if times.count >= 4 {
            let gaps = zip(times.dropFirst(), times).map { $0 - $1 }
            walking = gaps.filter { (0.3...1.1).contains($0) }.count >= 3
        }
        steps = times.count
        if uiUsers == 0 { vibration = rms }
        let (p, r) = Self.tilt(gr)
        let tilted = max(abs(p), abs(r)) > 7
        let next: Surface
        if walking { next = .carried }
        else if rms > 40 { next = .moving }
        else if rms > 3.5 || (tilted && rms > 1.8) { next = .lap }
        else { next = .desk }

        let now = CACurrentMediaTime()
        if next != candidate { candidate = next; candidateSince = now }
        let dwell: Double = next == .carried || next == .moving ? 1 : 3
        guard candidate != surface, now - candidateSince >= dwell else { return }
        let old = surface
        surface = candidate
        if config.lapToast, old != .unknown, surface == .lap || surface == .desk {
            ActivityBus.shared.post(.toast(symbol: surface.symbol, text: surface.label))
        }
        if surface == .carried, config.carryLock, now - lastCarryLock > 60, (LidAngleSensor.shared.angle ?? 90) > 20 {
            lastCarryLock = now
            ActivityBus.shared.post(.toast(symbol: "lock.fill", text: "Carried — locking"))
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { ActionRunner.run(PadAction(.lockScreen)) }
        }
    }
}

// MARK: - Knock codes

/// Gentle knocks on the palm rest or chassis, grouped by pauses into patterns like "2 1".
final class KnockController: ObservableObject {
    static let shared = KnockController()

    @Published private(set) var live: [Int] = []      // groups so far
    @Published private(set) var lastPattern = ""
    @Published private(set) var lastMatched: String?

    private let detector = SlapDetector(thresholds: (amp: 0.05, jerk: 7, big: 0.35))
    private var knockTimes: [Double] = []
    private var finishWork: DispatchWorkItem?
    private var cancellables = Set<AnyCancellable>()
    /// While a live view is open, knocks are shown but codes still run.
    var listeners = 0

    private var config: KnockConfig { ConfigStore.shared.config.knock }

    func start() {
        ConfigStore.shared.$config.map(\.knock.enabled).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            self?.setRunning(on)
        }.store(in: &cancellables)
    }

    private func setRunning(_ on: Bool) {
        if on {
            Accelerometer.shared.subscribe("knock") { [weak self] x, y, z, _ in
                guard let self, let amp = self.detector.process(x, y, z) else { return }
                DispatchQueue.main.async { self.knock(amp) }
            }
        } else {
            Accelerometer.shared.unsubscribe("knock")
        }
    }

    private func knock(_ amp: Double) {
        // Hard hits are slaps; typing, clicks and our own haptics shake the chassis too.
        guard amp < SlapController.shared.slapThreshold, !InputActivity.recentlyBusy(key: 0.6, click: 0.4) else { return }
        let now = CACurrentMediaTime()
        if let last = knockTimes.last, now - last > 1.4 { knockTimes.removeAll() }
        knockTimes.append(now)
        live = Self.groups(knockTimes)
        finishWork?.cancel()
        let w = DispatchWorkItem { [weak self] in self?.finish() }
        finishWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.3, execute: w)
    }

    static func groups(_ times: [Double]) -> [Int] {
        var out: [Int] = []
        var prev: Double?
        for t in times {
            if let p = prev, t - p < 0.42 { out[out.count - 1] += 1 } else { out.append(1) }
            prev = t
        }
        return out
    }

    private func finish() {
        let groups = Self.groups(knockTimes)
        knockTimes.removeAll()
        live = []
        guard groups.reduce(0, +) >= 2 else { return }
        let pattern = groups.map(String.init).joined(separator: " ")
        lastPattern = pattern
        if let code = config.codes.first(where: { Self.normalize($0.pattern) == pattern }), code.action.kind != .none {
            lastMatched = code.action.displayName
            Haptics.strong()
            ActivityBus.shared.post(.toast(symbol: "hand.tap.fill", text: "Knock \(pattern.replacingOccurrences(of: " ", with: "·")) → \(code.action.displayName)"))
            ActionRunner.run(code.action)
        } else {
            lastMatched = nil
        }
    }

    static func normalize(_ p: String) -> String {
        p.split(whereSeparator: { !$0.isNumber }).compactMap { Int($0) }.filter { $0 > 0 }.map(String.init).joined(separator: " ")
    }
}

// MARK: - Sensor key: tilt to scroll, lid as a dial

final class SensorKey: ObservableObject {
    static let shared = SensorKey()

    @Published private(set) var active = false
    @Published private(set) var tilt = (pitch: 0.0, roll: 0.0)

    private var held = false
    private var pending: DispatchWorkItem?
    private var gravity: Vec3?
    private var base: (pitch: Double, roll: Double)?
    private var baseAngle: Double?
    private var baseValue: Double?
    private var stepAccumulator = 0.0
    private var scrollTimer: Timer?
    private var carry = (x: 0.0, y: 0.0)
    private let lock = NSLock()

    private var config: Config { ConfigStore.shared.config }

    func start() {
        LidAngleSensor.shared.observe("dial") { [weak self] a in self?.lidMoved(a) }
    }

    func flags(_ f: CGEventFlags) {
        let c = config
        let down = c.motion.enabled && (c.motion.tiltScroll || c.motion.lidDial)
            && !(c.enabled && c.trigger == c.motion.sensorKey) && c.motion.sensorKey.matches(f)
        if down, !held {
            held = true
            pending?.cancel()
            let w = DispatchWorkItem { [weak self] in self?.activate() }
            pending = w
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: w)
        } else if !down, held {
            held = false
            deactivate()
        }
    }

    /// Typing while holding means the key is a normal modifier.
    func keyDown() {
        pending?.cancel()
        pending = nil
        if active { deactivate() }
    }

    private func activate() {
        guard held, !active else { return }
        active = true
        let c = config.motion
        if c.tiltScroll {
            lock.lock(); gravity = nil; base = nil; lock.unlock()
            Accelerometer.shared.subscribe("tilt") { [weak self] x, y, z, _ in self?.sample(Vec3(x: x, y: y, z: z)) }
            let t = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] _ in self?.scrollTick() }
            RunLoop.main.add(t, forMode: .common)
            scrollTimer = t
        }
        if c.lidDial {
            baseAngle = LidAngleSensor.shared.angle
            baseValue = SystemValue.get(c.lidDialFunction)
            stepAccumulator = 0
            LidAngleSensor.shared.forceFast = true
        }
    }

    private func deactivate() {
        pending?.cancel()
        pending = nil
        guard active else { return }
        active = false
        Accelerometer.shared.unsubscribe("tilt")
        scrollTimer?.invalidate(); scrollTimer = nil
        LidAngleSensor.shared.forceFast = false
        baseAngle = nil
        carry = (0, 0)
    }

    private func sample(_ a: Vec3) {
        lock.lock(); defer { lock.unlock() }
        if let g = gravity { gravity = g + (a - g) * 0.06 } else { gravity = a }
    }

    private func scrollTick() {
        lock.lock()
        let g = gravity
        lock.unlock()
        guard let g else { return }
        let now = MotionHub.tilt(g)
        tilt = now
        guard let b = base else { base = now; return }
        let k = config.motion.tiltSensitivity
        func speed(_ d: Double) -> Double {
            let dead = 2.5
            guard abs(d) > dead else { return 0 }
            return (d > 0 ? 1 : -1) * pow(abs(d) - dead, 1.35) * 0.9 * k
        }
        carry.y += speed(now.pitch - b.pitch)
        carry.x += speed(now.roll - b.roll)
        let dy = Int32(carry.y), dx = Int32(carry.x)
        carry.y -= Double(dy); carry.x -= Double(dx)
        if dx != 0 || dy != 0 { KeySender.scroll(dx: -dx, dy: -dy) }
    }

    private func lidMoved(_ angle: Double) {
        guard active, config.motion.lidDial, let a0 = baseAngle else { return }
        let fn = config.motion.lidDialFunction
        let delta = angle - a0
        if fn.isContinuous {
            guard let v0 = baseValue else { return }
            let v = min(max(v0 + delta * 0.012, 0), 1)
            SystemValue.set(fn, v)
            if fn == .keyboardLight { HUDFeed.shared.report(.keyboardLight, v) }
        } else {
            let stepDeg = 6.0
            let target = (delta / stepDeg).rounded(.towardZero)
            while stepAccumulator < target { stepAccumulator += 1; EdgeStep.perform(fn, up: true) }
            while stepAccumulator > target { stepAccumulator -= 1; EdgeStep.perform(fn, up: false) }
        }
    }
}

enum EdgeStep {
    static func perform(_ fn: EdgeFunction, up: Bool) {
        switch fn {
        case .seek: KeySender.press(up ? 124 : 123)
        case .track: (up ? MediaKey.next : MediaKey.previous).post()
        case .zoom: KeySender.press(up ? 24 : 27, flags: .maskCommand)
        case .undoRedo: KeySender.press(6, flags: up ? [.maskCommand, .maskShift] : .maskCommand)
        case .tabs: KeySender.press(48, flags: up ? .maskControl : [.maskControl, .maskShift])
        case .spaces: KeySender.press(up ? 124 : 123, flags: .maskControl)
        case .scroll: KeySender.scroll(dx: 0, dy: up ? 60 : -60)
        default: break
        }
        Haptics.tick()
    }
}

// MARK: - Theft alarm

final class TheftAlarm: ObservableObject {
    static let shared = TheftAlarm()

    enum State: Equatable { case disarmed, arming(Int), armed, triggered }
    @Published private(set) var state: State = .disarmed
    @Published private(set) var lastReason = ""
    @Published private(set) var photos: [URL] = []

    private var countdown: Timer?
    private var baseline: Vec3?
    private var gravity: Vec3?
    private var motionScore = 0.0
    private var savedVolume: Double?
    private var armedExternal = false
    private var armedAngle: Double?
    private var flashTimer: Timer?
    private let lock = NSLock()
    private var cancellables = Set<AnyCancellable>()

    private var config: MotionConfig { ConfigStore.shared.config.motion }

    static var photoFolder: URL {
        FileManager.default.urls(for: .picturesDirectory, in: .userDomainMask)[0].appendingPathComponent("Tactile Alarm", isDirectory: true)
    }

    func start() {
        let dnc = DistributedNotificationCenter.default()
        dnc.addObserver(forName: NSNotification.Name("com.apple.screenIsLocked"), object: nil, queue: .main) { [weak self] _ in
            guard let self, self.config.alarmEnabled, self.config.alarmAutoArmOnLock, self.state == .disarmed else { return }
            self.arm(grace: 8)
        }
        dnc.addObserver(forName: NSNotification.Name("com.apple.screenIsUnlocked"), object: nil, queue: .main) { [weak self] _ in
            self?.disarm()
        }
        PortMonitor.shared.$battery.map(\.external).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] ext in
            guard let self, self.state == .armed, self.config.alarmOnUnplug, self.armedExternal, !ext else { return }
            self.trigger("Charger unplugged")
        }.store(in: &cancellables)
        LidAngleSensor.shared.observe("alarm") { [weak self] a in
            guard let self, self.state == .armed, let a0 = self.armedAngle, abs(a - a0) > 15 else { return }
            self.trigger("Lid moved")
        }
        refreshPhotos()
    }

    func arm(grace: Int = 5) {
        guard state == .disarmed else { return }
        state = .arming(grace)
        ActivityBus.shared.post(.toast(symbol: "lock.shield.fill", text: "Alarm arming in \(grace) s"))
        var left = grace
        countdown?.invalidate()
        countdown = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] t in
            guard let self else { t.invalidate(); return }
            left -= 1
            if left <= 0 { t.invalidate(); self.becomeArmed() } else { self.state = .arming(left) }
        }
    }

    private func becomeArmed() {
        lock.lock(); baseline = nil; gravity = nil; motionScore = 0; lock.unlock()
        armedExternal = PortMonitor.shared.battery.external
        armedAngle = LidAngleSensor.shared.angle
        state = .armed
        Haptics.strong()
        Accelerometer.shared.subscribe("alarm") { [weak self] x, y, z, _ in self?.sample(Vec3(x: x, y: y, z: z)) }
        SPUStream.gyroscope.subscribe("alarm") { [weak self] x, y, z, _ in
            guard let self, (x * x + y * y + z * z).squareRoot() > 35 else { return }
            DispatchQueue.main.async { if self.state == .armed { self.trigger("Picked up") } }
        }
    }

    private func sample(_ a: Vec3) {
        lock.lock()
        if let g = gravity { gravity = g + (a - g) * 0.02 } else { gravity = a }
        if baseline == nil, let g = gravity { baseline = g }
        let lin = (a - (gravity ?? a)).length
        motionScore = motionScore * 0.98 + (lin > 0.06 ? 1 : 0)
        var tiltChange = 0.0
        if let b = baseline, let g = gravity, b.length > 0, g.length > 0 {
            tiltChange = acos(min(1, max(-1, b.dot(g) / (b.length * g.length)))) * 180 / .pi
        }
        let score = motionScore
        lock.unlock()
        if score > 12 || tiltChange > 10 {
            DispatchQueue.main.async { if self.state == .armed { self.trigger(tiltChange > 10 ? "Tilted" : "Moved") } }
        }
    }

    private func trigger(_ reason: String) {
        guard state == .armed else { return }
        state = .triggered
        lastReason = reason
        savedVolume = SystemVolume.get()
        SystemVolume.set(1)
        SoundEngine.shared.siren(true)
        ActivityBus.shared.post(.toast(symbol: "light.beacon.max.fill", text: "ALARM — \(reason)"))
        flashTimer = Timer.scheduledTimer(withTimeInterval: 0.6, repeats: true) { _ in ScreenFlash.flash(intensity: 0.8) }
        KeyboardFX.shared.alarm(true)
        if config.alarmPhoto { takePhoto() }
    }

    /// Disarm (the unlock notification calls this; the app button asks for Touch ID first).
    func disarm() {
        countdown?.invalidate()
        flashTimer?.invalidate(); flashTimer = nil
        Accelerometer.shared.unsubscribe("alarm")
        SPUStream.gyroscope.unsubscribe("alarm")
        if state == .triggered {
            SoundEngine.shared.siren(false)
            KeyboardFX.shared.alarm(false)
            if let v = savedVolume { SystemVolume.set(v) }
        }
        if state != .disarmed { ActivityBus.shared.post(.toast(symbol: "lock.open.fill", text: "Alarm off")) }
        state = .disarmed
    }

    func disarmWithAuth() {
        let ctx = LAContext()
        ctx.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "turn off the Tactile alarm") { ok, _ in
            DispatchQueue.main.async { if ok { self.disarm() } }
        }
    }

    private func takePhoto() {
        CameraHub.shared.snapshot { [weak self] image in
            guard let image, let tiff = image.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
                  let jpg = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.85]) else { return }
            let dir = Self.photoFolder
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
            let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd 'at' HH.mm.ss"
            try? jpg.write(to: dir.appendingPathComponent("Alarm \(f.string(from: Date())).jpg"))
            DispatchQueue.main.async { self?.refreshPhotos() }
        }
    }

    func refreshPhotos() {
        let files = (try? FileManager.default.contentsOfDirectory(at: Self.photoFolder, includingPropertiesForKeys: [.creationDateKey])) ?? []
        photos = files.filter { $0.pathExtension == "jpg" }.sorted { $0.lastPathComponent > $1.lastPathComponent }
    }
}
