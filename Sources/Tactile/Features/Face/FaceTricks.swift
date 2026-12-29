import AppKit
import AVFoundation
import Combine
import CoreMotion
import SwiftUI
import Vision

/// What one camera picture says about the face nearest to the screen.
struct FacePose: Equatable {
    var others = 0            // faces besides the nearest
    var eyes = 0.0            // distance between the eyes, part of the picture's width
    var nose = CGPoint.zero   // where the nose points, in eye distances; right and up are positive for you
    var mouth = 0.0           // height of the open mouth by its width
}
enum FaceReader {
    static func read(_ px: CVPixelBuffer) -> FacePose? { read(VNImageRequestHandler(cvPixelBuffer: px, orientation: .up), CGSize(width: CVPixelBufferGetWidth(px), height: CVPixelBufferGetHeight(px))) }
    static func read(_ h: VNImageRequestHandler, _ s: CGSize) -> FacePose? {
        let r = VNDetectFaceLandmarksRequest(); try? h.perform([r])
        let l = (r.results ?? []).filter { $0.confidence > 0.5 }.sorted { $0.boundingBox.width > $1.boundingBox.width }
        guard let f = l.first, let m = f.landmarks, let a = m.leftPupil ?? m.leftEye, let b = m.rightPupil ?? m.rightEye, let n = m.noseCrest ?? m.nose, let lips = m.innerLips else { return nil }
        func mid(_ q: VNFaceLandmarkRegion2D) -> CGPoint { let p = q.pointsInImage(imageSize: s), k = CGFloat(max(p.count, 1)); return CGPoint(x: p.map(\.x).reduce(0, +) / k, y: p.map(\.y).reduce(0, +) / k) }
        let e1 = mid(a), e2 = mid(b), d = hypot(e1.x - e2.x, e1.y - e2.y); guard d > 1 else { return nil }
        let tip = n.pointsInImage(imageSize: s).min { $0.y < $1.y } ?? mid(n), c = CGPoint(x: (e1.x + e2.x) / 2, y: (e1.y + e2.y) / 2), p = lips.pointsInImage(imageSize: s)
        let w = (p.map(\.x).max() ?? 0) - (p.map(\.x).min() ?? 0), t = (p.map(\.y).max() ?? 0) - (p.map(\.y).min() ?? 0)
        // a turned head brings the eyes closer together in the picture
        let turn = max(cos(f.yaw?.doubleValue ?? 0), 0.6)
        return FacePose(others: l.dropFirst().filter { $0.boundingBox.width > 0.035 }.count, eyes: d / s.width / turn, nose: CGPoint(x: (c.x - tip.x) / d, y: (tip.y - c.y) / d), mouth: w > 0 ? t / w : 0)
    }
    /// Eyes are about 6.3 cm apart, so the picture tells how far away they are.
    static let usual = 6.0
    static var scale: Double { let v = UserDefaults.standard.double(forKey: "eyes.scale"); return v > 0 ? v : usual }
    static func distance(_ eyes: Double, scale: Double) -> Double { eyes > 0 ? scale / eyes : 0 }
}

// MARK: - Someone behind you, eyes too close

/// Something is so only when it stays so.
struct Steady {
    let up: Double, down: Double
    private(set) var on = false
    private var since: Double?
    init(up: Double, down: Double) { self.up = up; self.down = down }
    /// True when the answer changed.
    mutating func step(_ v: Bool, _ t: Double) -> Bool {
        if v == on { since = nil; return false }
        guard let s = since else { since = t; return false }
        guard t - s >= (on ? down : up) else { return false }
        on = v; since = nil; return true
    }
}

final class FaceWatch: ObservableObject {
    static let shared = FaceWatch()
    @Published private(set) var pose: FacePose?
    @Published private(set) var cm = 0.0
    @Published private(set) var someone = false
    private var bag = Set<AnyCancellable>(), behind = Steady(up: 0.7, down: 2), near = Steady(up: 6, down: 3), cover: [NSPanel] = [], ui = 0, told = -1000.0
    private var c: FaceConfig { ConfigStore.shared.config.face }

    func start() { ConfigStore.shared.$config.map(\.face).map { [$0.behind, $0.distance] }.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &bag) }
    func look(_ on: Bool) { ui += on ? 1 : -1; apply() }
    private func apply() {
        guard !ConfigStore.pretend else { return }
        guard c.behind || c.distance || ui > 0 else { CameraHub.shared.removeAnalyzer("facewatch"); hide(); pose = nil; return }
        CameraHub.shared.addAnalyzer("facewatch", fps: ui > 0 ? 8 : 2.5) { [weak self] px in let p = FaceReader.read(px); DispatchQueue.main.async { self?.saw(p) } }
    }
    private func saw(_ p: FacePose?) {
        pose = p; let t = CACurrentMediaTime()
        if let p { let d = FaceReader.distance(p.eyes, scale: FaceReader.scale); cm = cm == 0 ? d : cm * 0.7 + d * 0.3 } else { cm = 0 }
        if behind.step((p?.others ?? 0) > 0, t) {
            someone = behind.on
            if c.behind { if behind.on { toast("person.2.fill", "Someone's behind you"); Haptics.medium(); if c.behindBlur { show() } } else { hide() } }
        }
        if near.step(cm > 0 && cm < c.nearest, t), near.on, c.distance, t - told > 120 { told = t; toast("eyes", "Sit back a little: \(Int(cm)) cm") }
    }
    func calibrate(_ real: Double) { if let p = pose, p.eyes > 0 { UserDefaults.standard.set(real * p.eyes, forKey: "eyes.scale"); cm = real } }
    private func show() {
        guard cover.isEmpty else { return }
        cover = NSScreen.screens.map { s in
            let p = makeOverlayPanel(frame: s.frame, level: .screenSaver), v = NSVisualEffectView(); v.material = .fullScreenUI; v.blendingMode = .behindWindow; v.state = .active; p.contentView = v; p.alphaValue = 0; p.orderFrontRegardless()
            NSAnimationContext.runAnimationGroup { $0.duration = 0.2; p.animator().alphaValue = 1 }; return p
        }
        KeyTap.shared.set("cover") { [weak self] t, e in guard t == .keyDown, e.getIntegerValueField(.keyboardEventKeycode) == 53 else { return false }; self?.hide(); return true }
    }
    private func hide() { guard !cover.isEmpty else { return }; cover.forEach { $0.orderOut(nil) }; cover = []; KeyTap.shared.set("cover", nil) }
    func demo(_ d: Double, _ others: Int) { cm = d; pose = FacePose(others: others, eyes: 0.12, nose: .zero, mouth: 0); someone = others > 0 }
}

// MARK: - Head pointer

/// How far the head is turned → how fast the pointer goes.
struct HeadStick {
    private var zero: CGPoint?, smooth = CGPoint.zero, warm = 0
    /// Speed in points a second.
    mutating func step(_ nose: CGPoint, speed: Double) -> CGPoint {
        warm += 1
        guard let z = zero else { smooth = warm == 1 ? nose : CGPoint(x: smooth.x * 0.8 + nose.x * 0.2, y: smooth.y * 0.8 + nose.y * 0.2); if warm > 12 { zero = smooth }; return .zero }
        smooth = CGPoint(x: smooth.x * 0.55 + nose.x * 0.45, y: smooth.y * 0.55 + nose.y * 0.45)
        func one(_ v: CGFloat, _ dead: CGFloat, _ full: CGFloat) -> CGFloat { let a = abs(v); return a < dead ? 0 : (v < 0 ? -1 : 1) * pow(min((a - dead) / full, 1), 1.5) * 1500 * speed }
        let d = CGPoint(x: smooth.x - z.x, y: smooth.y - z.y)
        if abs(d.x) < 0.05, abs(d.y) < 0.05 { zero = CGPoint(x: z.x + d.x * 0.02, y: z.y + d.y * 0.02) } // follows how you sit
        return CGPoint(x: one(d.x, 0.06, 0.42), y: -one(d.y, 0.05, 0.3))
    }
    var ready: Bool { zero != nil }
}
final class HeadPointer: ObservableObject {
    static let shared = HeadPointer()
    @Published private(set) var on = false
    private var stick = HeadStick(), v = CGPoint.zero, at = CGPoint.zero, timer: Timer?, open = false, openFrames = 0, still = 0.0, clicked = false, seen = 0.0
    func toggle() { on ? stop() : begin() }
    func begin() {
        guard !on, !ConfigStore.pretend else { return }
        guard AXIsProcessTrusted() else { toast("hand.raised.fill", "Allow Accessibility for Tactile first"); return }
        on = true; stick = HeadStick(); v = .zero; toast("face.smiling", "Look at the middle and hold still. Esc stops.")
        CameraHub.shared.addAnalyzer("headpointer", fps: 24) { [weak self] px in let p = FaceReader.read(px); DispatchQueue.main.async { self?.saw(p) } }
        KeyTap.shared.set("headpointer") { [weak self] t, e in guard t == .keyDown, e.getIntegerValueField(.keyboardEventKeycode) == 53 else { return false }; self?.stop(); return true }
        let t = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] _ in self?.move() }; RunLoop.main.add(t, forMode: .common); timer = t
    }
    func stop() { guard on else { return }; on = false; CameraHub.shared.removeAnalyzer("headpointer"); KeyTap.shared.set("headpointer", nil); timer?.invalidate(); timer = nil; toast("face.smiling", "Head pointer off") }
    private func saw(_ p: FacePose?) {
        guard let p else { v = .zero; return }
        let c = ConfigStore.shared.config.face, was = stick.ready; seen = CACurrentMediaTime()
        let s = stick.step(p.nose, speed: c.pointerSpeed); if !was, stick.ready { Haptics.medium() }
        // the mouth moves the nose a little, so the pointer waits
        openFrames = p.mouth > 0.45 ? openFrames + 1 : 0
        if openFrames == 2, !open { open = true; if c.pointerClick == .mouth { click() } } else if p.mouth < 0.3 { open = false }
        v = open || openFrames > 0 ? .zero : s
    }
    private func move() {
        let now = CACurrentMediaTime(); if now - seen > 0.5 { v = .zero }
        if v == .zero {
            still += 1.0 / 60
            if still > 1.1, !clicked, ConfigStore.shared.config.face.pointerClick == .dwell, stick.ready { clicked = true; click() }
            return
        }
        still = 0; clicked = false
        let p = CGEvent(source: nil)?.location ?? .zero, all = NSScreen.screens.map { AXWindow.toAX($0.frame) }
        var q = CGPoint(x: p.x + v.x / 60, y: p.y + v.y / 60)
        if !all.contains(where: { $0.contains(q) }), let s = all.first(where: { $0.contains(p) }) ?? all.first { q = CGPoint(x: min(max(q.x, s.minX), s.maxX - 1), y: min(max(q.y, s.minY), s.maxY - 1)) }
        CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: q, mouseButton: .left)?.post(tap: .cghidEventTap)
    }
    private func click() {
        let p = CGEvent(source: nil)?.location ?? .zero; Haptics.strong()
        for t in [CGEventType.leftMouseDown, .leftMouseUp] { CGEvent(mouseEventSource: nil, mouseType: t, mouseCursorPosition: p, mouseButton: .left)?.post(tap: .cghidEventTap) }
    }
}

// MARK: - Head control with headphones

/// Finds a nod or a shake in the angles of a head.
struct NodBrain {
    enum Sign: Equatable { case nod, shake }
    private var log: [(t: Double, p: Double, y: Double)] = [], quiet = -10.0
    /// Angles in radians. A yes goes down and up, twice or once firmly; a no goes left and right.
    mutating func step(pitch: Double, yaw: Double, t: Double) -> Sign? {
        log.append((t, pitch, yaw)); log.removeAll { t - $0.t > 1.1 }
        guard t - quiet > 1.4, log.count > 8 else { return nil }
        func turns(_ v: [Double], _ need: Double) -> (Int, Double) { // how often it goes back by at least `need`
            var n = 0, ext = v[0], dir = 0.0
            for x in v { if dir == 0 { if abs(x - ext) > need { dir = x > ext ? 1 : -1; ext = x } } else if (x - ext) * dir > 0 { ext = x } else if abs(x - ext) > need { n += 1; dir = -dir; ext = x } }
            return (n, (v.max() ?? 0) - (v.min() ?? 0))
        }
        let p = turns(log.map(\.p), 0.13), y = turns(log.map(\.y), 0.16)
        if y.0 >= 2, y.1 > p.1 * 1.3 { quiet = t; log = []; return .shake }
        if p.0 >= 2, p.1 > y.1 * 1.3 { quiet = t; log = []; return .nod }
        return nil
    }
}
final class HeadControl: NSObject, ObservableObject, CMHeadphoneMotionManagerDelegate {
    static let shared = HeadControl()
    @Published private(set) var connected = false
    @Published private(set) var angles = Vec3()
    @Published private(set) var last = ""
    private var manager: CMHeadphoneMotionManager?, brain = NodBrain(), bag = Set<AnyCancellable>(), roll0: Double?, rest = 0.0
    func start() { ConfigStore.shared.$config.map(\.face.headphones).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in self?.run(on) }.store(in: &bag) }
    private func run(_ on: Bool) {
        guard on, !ConfigStore.pretend else { manager?.stopDeviceMotionUpdates(); manager = nil; connected = false; return }
        let m = CMHeadphoneMotionManager(); m.delegate = self; manager = m
        guard m.isDeviceMotionAvailable else { last = "This Mac can't read headphone motion"; return }
        m.startDeviceMotionUpdates(to: .main) { [weak self] d, _ in if let d { self?.saw(d) } }
    }
    func headphoneMotionManagerDidConnect(_ m: CMHeadphoneMotionManager) { DispatchQueue.main.async { self.connected = true; self.roll0 = nil } }
    func headphoneMotionManagerDidDisconnect(_ m: CMHeadphoneMotionManager) { DispatchQueue.main.async { self.connected = false } }
    private func saw(_ d: CMDeviceMotion) {
        connected = true; let a = d.attitude, c = ConfigStore.shared.config.face
        angles = Vec3(x: a.pitch, y: a.yaw, z: a.roll)
        if let s = brain.step(pitch: a.pitch, yaw: a.yaw, t: d.timestamp) {
            last = s == .nod ? "Nod" : "Shake"; Haptics.medium(); let k = s == .nod ? c.nod : c.shake
            if k.kind != .none { toast(s == .nod ? "checkmark" : "xmark", last); ActionRunner.run(k) }
        }
        guard c.headScroll else { return }
        let z = roll0 ?? a.roll; roll0 = z * 0.999 + a.roll * 0.001
        let off = a.roll - z; if abs(off) > 0.22 { rest += (abs(off) - 0.22) * (off > 0 ? -60 : 60); if abs(rest) >= 1 { KeySender.scroll(dx: 0, dy: Int32(rest)); rest -= rest.rounded(.towardZero) } }
    }
    func demo() { connected = true; angles = Vec3(x: 0.22, y: -0.1, z: 0.05); last = "Nod" }
}

// MARK: - Air drawing

/// Pinch to draw, let go to move, a flat hand wipes.
final class AirDraw: ObservableObject {
    static let shared = AirDraw()
    @Published private(set) var on = false
    @Published private(set) var lines: [[CGPoint]] = []   // 0…1, y down
    @Published private(set) var tip: CGPoint?
    @Published private(set) var pen = false
    private var panel: NSPanel?, wipe = Steady(up: 0.9, down: 0.2), smooth: CGPoint?
    private let request: VNDetectHumanHandPoseRequest = { let r = VNDetectHumanHandPoseRequest(); r.maximumHandCount = 1; return r }()
    func toggle() { on ? stop() : begin() }
    func begin() {
        guard !on, !ConfigStore.pretend, let s = NSScreen.main else { return }
        on = true; lines = []; tip = nil
        let p = makeOverlayPanel(frame: s.frame, level: .screenSaver); p.contentView = NSHostingView(rootView: AirDrawView(model: self)); p.orderFrontRegardless(); panel = p
        CameraHub.shared.addAnalyzer("airdraw", fps: 30) { [weak self] px in
            guard let self else { return }
            try? VNImageRequestHandler(cvPixelBuffer: px, orientation: .up).perform([self.request]); let h = self.request.results?.first
            let q = h.flatMap { try? $0.recognizedPoints(.all) }, i = q?[.indexTip].flatMap { $0.confidence > 0.35 ? $0.location : nil }, t = q?[.thumbTip].flatMap { $0.confidence > 0.35 ? $0.location : nil }
            var size = 0.0; if let w = q?[.wrist]?.location, let m = q?[.middleMCP]?.location { size = hypot(w.x - m.x, w.y - m.y) }
            let palm = h.map { VisionLab.classify($0).1 == "palm" } ?? false
            DispatchQueue.main.async { self.saw(i, t, size, palm) }
        }
        KeyTap.shared.set("airdraw") { [weak self] t, e in
            guard t == .keyDown, let self else { return false }
            switch e.getIntegerValueField(.keyboardEventKeycode) { case 53: self.stop(); return true; case 51: self.lines = []; return true; case 36: self.keep(); return true; default: return false }
        }
    }
    func stop() { guard on else { return }; on = false; CameraHub.shared.removeAnalyzer("airdraw"); KeyTap.shared.set("airdraw", nil); panel?.orderOut(nil); panel = nil }
    private func saw(_ i: CGPoint?, _ t: CGPoint?, _ size: Double, _ palm: Bool) {
        if wipe.step(palm, CACurrentMediaTime()), wipe.on, !lines.isEmpty { lines = []; Haptics.strong() }
        guard let i else { tip = nil; smooth = nil; pen = false; return }
        let q = Self.place(i), s = smooth.map { CGPoint(x: $0.x * 0.5 + q.x * 0.5, y: $0.y * 0.5 + q.y * 0.5) } ?? q; smooth = s; tip = s
        let gap = t.map { hypot($0.x - i.x, $0.y - i.y) } ?? 1, down = size > 0 && gap < size * (pen ? 0.5 : 0.34)
        if down, !pen { lines.append([s]); Haptics.weak() } else if down, !lines.isEmpty { lines[lines.count - 1].append(s) }
        pen = down
    }
    /// Camera → screen: mirrored, and the middle of the picture reaches the edges, so the hand can stay in view.
    static func place(_ p: CGPoint) -> CGPoint { func k(_ v: CGFloat) -> CGFloat { min(1, max(0, (v - 0.5) / 0.7 + 0.5)) }; return CGPoint(x: k(1 - p.x), y: k(1 - p.y)) }
    private func keep() { MainActor.assumeIsolated { copy() } }
    @MainActor private func copy() {
        let c = ConfigStore.shared.config.face, s = NSScreen.main?.frame.size ?? CGSize(width: 1440, height: 900)
        let v = AirInk(lines: lines, colour: (Tone(hex: c.inkColour)?.color ?? Dawn.tangerine), width: c.inkWidth).frame(width: s.width, height: s.height)
        let r = ImageRenderer(content: v); r.scale = 2; if let i = r.nsImage { NSPasteboard.general.clearContents(); NSPasteboard.general.writeObjects([i]); toast("doc.on.clipboard.fill", "Drawing copied") }
    }
    func demo(_ l: [[CGPoint]], _ t: CGPoint) { lines = l; tip = t; pen = true }
}
struct AirInk: View {
    let lines: [[CGPoint]], colour: Color, width: Double
    var body: some View {
        Canvas { c, s in for l in lines where l.count > 0 {
            let q = l.map { CGPoint(x: $0.x * s.width, y: $0.y * s.height) }; var p = Path(); p.move(to: q[0])
            for i in 1..<max(q.count, 1) { let m = CGPoint(x: (q[i - 1].x + q[i].x) / 2, y: (q[i - 1].y + q[i].y) / 2); p.addQuadCurve(to: m, control: q[i - 1]) }; p.addLine(to: q[q.count - 1])
            c.stroke(p, with: .color(colour), style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
        } }
    }
}
struct AirDrawView: View {
    @ObservedObject var model: AirDraw
    @ObservedObject var store = ConfigStore.shared
    var body: some View {
        let c = store.config.face, ink = (Tone(hex: c.inkColour)?.color ?? Dawn.tangerine)
        GeometryReader { g in
            AirInk(lines: model.lines, colour: ink, width: c.inkWidth).shadow(color: ink.opacity(0.5), radius: c.inkWidth)
            if let t = model.tip { Circle().fill(model.pen ? ink : .clear).overlay(Circle().strokeBorder(.white, lineWidth: 2)).frame(width: model.pen ? 16 : 28, height: model.pen ? 16 : 28).shadow(radius: 3).position(x: t.x * g.size.width, y: t.y * g.size.height) }
            HStack(spacing: 16) { Label("Pinch to draw", systemImage: "hand.pinch.fill"); Label("Flat hand wipes", systemImage: "hand.raised.fill"); Text("↩ copy"); Text("esc stop") }
                .font(.system(size: 13, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 20).frame(height: 42).background(Capsule().fill(.black.opacity(0.75))).position(x: g.size.width / 2, y: g.size.height - 70)
        }
    }
}

// MARK: - Page

struct FacePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var w = FaceWatch.shared
    @ObservedObject private var h = HeadControl.shared
    @ObservedObject private var p = HeadPointer.shared
    @ObservedObject private var a = AirDraw.shared
    @State private var looking = false
    var body: some View {
        PageForm(heroHeight: 170) {
            HStack(spacing: 28) {
                BigValue(value: w.cm > 0 ? "\(Int(w.cm.rounded()))" : "--", unit: "cm", caption: w.cm == 0 ? "from your eyes" : w.cm < store.config.face.nearest ? "too close" : "good distance").frame(width: 170, alignment: .leading)
                GeometryReader { g in // the eye, the screen, and the way between them
                    let far = min(w.cm / 100, 1) * g.size.width * 0.82, limit = store.config.face.nearest / 100 * g.size.width * 0.82, y = g.size.height * 0.5
                    RoundedRectangle(cornerRadius: 3).fill(.white).frame(width: 7, height: g.size.height * 0.8).position(x: 10, y: y)
                    Rectangle().fill(Dawn.red.opacity(0.35)).frame(width: limit, height: g.size.height * 0.5).position(x: 16 + limit / 2, y: y)
                    if w.cm > 0 { Capsule().fill(w.cm < store.config.face.nearest ? Dawn.red : Dawn.amber).frame(width: max(far, 6), height: 6).position(x: 16 + far / 2, y: y); Image(systemName: "eye.fill").font(.system(size: 28)).foregroundStyle(.white).position(x: 34 + far, y: y) }
                }
                VStack(spacing: 8) {
                    HeroButton(title: looking ? "Stop" : "Measure", symbol: looking ? "stop.fill" : "eye.fill", main: true) { looking.toggle(); w.look(looking) }
                    if looking { HeroButton(title: "I'm at 50 cm", symbol: "ruler.fill") { w.calibrate(50) } }
                }
            }
            .padding(.horizontal, 8)
        } content: {
            Section("Eye distance") {
                Toggle("Tell me when I sit too close", isOn: $store.config.face.distance)
                SliderRow(title: "Closest", value: $store.config.face.nearest, range: 30...80) { "\(Int($0)) cm" }
            }
            Section("Someone's behind you") {
                Toggle("Warn me when a second face looks at the screen", isOn: $store.config.face.behind)
                Toggle("Blur the screen until they're gone", isOn: $store.config.face.behindBlur)
                if w.someone { Label("Someone's there", systemImage: "person.2.fill").foregroundStyle(Dawn.red) }
            }
            Section("Head pointer") {
                Button(p.on ? "Stop" : "Move the pointer with my head") { p.toggle() }
                Picker("Click", selection: $store.config.face.pointerClick) { ForEach(PointerClick.allCases) { Text($0.label).tag($0) } }
                SliderRow(title: "Speed", value: $store.config.face.pointerSpeed, range: 0.3...2.5) { String(format: "%.1f×", $0) }
            }
            Section("Air drawing") {
                Button(a.on ? "Stop" : "Draw in the air") { a.toggle() }
                ColorPicker("Ink", selection: Binding(get: { (Tone(hex: store.config.face.inkColour)?.color ?? Dawn.tangerine) }, set: { store.config.face.inkColour = Tone($0).hex }), supportsOpacity: false)
                SliderRow(title: "Width", value: $store.config.face.inkWidth, range: 2...30) { "\(Int($0)) pt" }
            }
            Section {
                Toggle("Read my head through my headphones", isOn: $store.config.face.headphones)
                ActionEditor(title: "Nod", action: $store.config.face.nod)
                ActionEditor(title: "Shake", action: $store.config.face.shake)
                Toggle("Tilt my head to scroll", isOn: $store.config.face.headScroll)
                LabeledContent("Headphones") { HStack(spacing: 10) { Image(systemName: "airpods.pro").font(.system(size: 22)).rotationEffect(.radians(h.angles.z)); Text(h.connected ? (h.last.isEmpty ? "Connected" : h.last) : "Not connected").foregroundStyle(.secondary) } }
            } header: { Text("Head control") }
            
        }
        .onDisappear { if looking { looking = false; w.look(false) } }
    }
}
