import AppKit
import AVFoundation
import Combine
import CoreImage.CIFilterBuiltins
import SwiftUI
import Vision

// MARK: - Booth

final class Booth: ObservableObject {
    static let shared = Booth()
    @Published private(set) var frame: CGImage?
    @Published private(set) var count = 0
    @Published private(set) var shots: [CGImage] = []
    @Published private(set) var strip: NSImage?
    @Published private(set) var flash = false
    @Published private(set) var busy = false
    private(set) var file: URL?
    private let ci = CIContext(), lock = NSLock()
    private var filter: BoothFilter = .none, users = 0, lit = false
    static var folder: URL { FileManager.default.urls(for: .picturesDirectory, in: .userDomainMask)[0].appendingPathComponent("Tactile Photo Booth") }

    static func dress(_ i: CIImage, _ f: BoothFilter) -> CIImage { guard let n = f.ci, let k = CIFilter(name: n) else { return i }; k.setValue(i, forKey: kCIInputImageKey); return k.outputImage ?? i }
    func open() {
        users += 1; guard users == 1, !ConfigStore.pretend else { return }
        shots = []; strip = nil
        CameraHub.shared.sharp("booth", true)
        CameraHub.shared.addAnalyzer("booth", fps: 24) { [weak self] px in
            guard let self else { return }
            let i = CIImage(cvPixelBuffer: px), m = Self.dress(i.transformed(by: CGAffineTransform(scaleX: -1, y: 1).translatedBy(x: -i.extent.width, y: 0)), ConfigStore.shared.config.booth.filter)
            if let g = self.ci.createCGImage(m, from: CGRect(origin: .zero, size: i.extent.size)) { DispatchQueue.main.async { self.frame = g } }
        }
    }
    func close() { users = max(0, users - 1); guard users == 0 else { return }; CameraHub.shared.removeAnalyzer("booth"); CameraHub.shared.sharp("booth", false); frame = nil; light(false); busy = false }
    private func light(_ on: Bool) { guard on != lit else { return }; lit = on; RingLight.shared.set(on) }

    func go() {
        guard !busy, frame != nil else { return }
        busy = true; shots = []; strip = nil
        if ConfigStore.shared.config.booth.light, !RingLight.shared.on { light(true) }
        next(3)
    }
    private func next(_ n: Int) {
        guard busy, users > 0 else { return }
        count = n
        if n > 0 { SoundEngine.shared.tone(n == 1 ? 880 : 587, seconds: 0.07, volume: 0.25); DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) { self.next(n - 1) }; return }
        if let f = frame { shots.append(f) }
        flash = true; SoundEngine.shared.tone(1400, seconds: 0.04, volume: 0.3); DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { self.flash = false }
        if shots.count < 4 { DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) { self.next(3) } } else { finish() }
    }
    private func finish() { MainActor.assumeIsolated { develop() } }
    @MainActor private func develop() {
        light(false); busy = false
        let c = ConfigStore.shared.config.booth, r = ImageRenderer(content: StripView(shots: shots, caption: c.caption ? Date().formatted(date: .abbreviated, time: .omitted) : nil)); r.scale = 3
        guard let i = r.nsImage else { return }
        withAnimation(.spring(duration: 0.5, bounce: 0.3)) { strip = i }
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd HH.mm.ss"
        try? FileManager.default.createDirectory(at: Self.folder, withIntermediateDirectories: true)
        let u = Self.folder.appendingPathComponent("Strip \(f.string(from: Date())).png")
        if let t = i.tiffRepresentation, let d = NSBitmapImageRep(data: t)?.representation(using: .png, properties: [:]) { try? d.write(to: u); file = u }
        Tally.shared.add(.strips)
    }
    func again() { shots = []; strip = nil }
    func demo(_ f: CGImage, _ s: [CGImage], strip x: NSImage?, count n: Int) { frame = f; shots = s; strip = x; count = n; busy = n > 0 }
}
struct StripView: View {
    let shots: [CGImage], caption: String?
    var body: some View {
        VStack(spacing: 8) {
            ForEach(Array(shots.enumerated()), id: \.offset) { _, s in Image(decorative: s, scale: 1).resizable().scaledToFill().frame(width: 180, height: 135).clipped() }
            Text(caption ?? " ").font(.system(size: 13, weight: .bold, design: .rounded)).foregroundStyle(.black.opacity(0.7)).padding(.vertical, caption == nil ? 0 : 5).frame(height: caption == nil ? 4 : nil)
        }
        .padding(10).background(Color(red: 0.99, green: 0.98, blue: 0.95))
    }
}
struct BoothBlock: View {
    @ObservedObject private var b = Booth.shared
    @ObservedObject private var store = ConfigStore.shared
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous).fill(.white.opacity(0.08))
                if let f = b.frame { Color.clear.overlay { Image(decorative: f, scale: 1).resizable().scaledToFill() }.clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous)) } else { Image(systemName: "camera.fill").font(.system(size: 30)).foregroundStyle(.white.opacity(0.3)) }
                if b.count > 0 { Text("\(b.count)").font(.system(size: 100, weight: .black, design: .rounded)).foregroundStyle(.white).shadow(radius: 14).contentTransition(.numericText()).animation(.spring(duration: 0.2), value: b.count) }
                if b.flash { RoundedRectangle(cornerRadius: 18).fill(.white) }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            if let s = b.strip {
                Image(nsImage: s).resizable().scaledToFit().rotationEffect(.degrees(2)).shadow(radius: 8).transition(.move(edge: .top).combined(with: .opacity)).onDrag { b.file.map { NSItemProvider(contentsOf: $0) ?? NSItemProvider() } ?? NSItemProvider(object: s) }.help("Drag it anywhere")
            } else if !b.shots.isEmpty {
                VStack(spacing: 5) { ForEach(0..<4, id: \.self) { i in RoundedRectangle(cornerRadius: 6).fill(.white.opacity(0.1)).overlay { if b.shots.indices.contains(i) { Image(decorative: b.shots[i], scale: 1).resizable().scaledToFill() } }.frame(width: 62).clipShape(RoundedRectangle(cornerRadius: 6)) } }
            }
            VStack(spacing: 8) {
                Button { b.go() } label: { Circle().strokeBorder(.white, lineWidth: 4).frame(width: 58, height: 58).overlay(Circle().fill(b.busy ? Color.gray : Dawn.red).padding(8)) }.buttonStyle(PressableButtonStyle()).disabled(b.busy).accessibilityLabel("Take four pictures")
                Picker("", selection: $store.config.booth.filter) { ForEach(BoothFilter.allCases) { Text($0.label).tag($0) } }.labelsHidden().frame(width: 96)
                Button { store.config.booth.light.toggle() } label: { Label("Light", systemImage: store.config.booth.light ? "lightbulb.fill" : "lightbulb.slash").font(.system(size: 12, weight: .bold)).foregroundStyle(store.config.booth.light ? Dawn.amber : .white.opacity(0.6)) }.buttonStyle(.plain)
                if b.strip != nil { Button("Again") { b.again() }.controlSize(.small); Button("Show") { if let f = b.file { NSWorkspace.shared.activateFileViewerSelecting([f]) } }.controlSize(.small) }
            }
            .frame(width: 104)
        }
        .onAppear { b.open() }.onDisappear { b.close() }
    }
}

// MARK: - A picture a day

final class DailyPhoto: ObservableObject {
    static let shared = DailyPhoto()
    @Published private(set) var days: [URL] = []
    @Published private(set) var making = false
    private var timer: Timer?, bag = Set<AnyCancellable>(), asked = "", taking = false
    static var folder: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("Faces") }
    static func name(_ d: Date) -> String { let f = DateFormatter(); f.locale = Locale(identifier: "en_US_POSIX"); f.dateFormat = "yyyy-MM-dd"; return f.string(from: d) }
    static func due(_ now: Date, hour: Double, has: Set<String>, asked: String, calendar: Calendar = .current) -> Bool { let c = calendar.dateComponents([.hour, .minute], from: now), n = name(now); return Double(c.hour ?? 0) + Double(c.minute ?? 0) / 60 >= hour && !has.contains(n) && asked != n }

    func start() {
        load()
        ConfigStore.shared.$config.map(\.booth.daily).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            self?.timer?.invalidate(); self?.timer = on && !ConfigStore.pretend ? Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in self?.check() } : nil
        }.store(in: &bag)
    }
    func load() { guard !ConfigStore.pretend else { return }; days = ((try? FileManager.default.contentsOfDirectory(at: Self.folder, includingPropertiesForKeys: nil)) ?? []).filter { $0.pathExtension == "jpg" }.sorted { $0.lastPathComponent < $1.lastPathComponent } }
    private func check() {
        guard InputActivity.recentlyBusy(key: 5, click: 5), Self.due(Date(), hour: ConfigStore.shared.config.booth.dailyHour, has: Set(days.map { $0.deletingPathExtension().lastPathComponent }), asked: asked) else { return }
        asked = Self.name(Date()); toast("camera.fill", "Your picture of the day: look up"); DispatchQueue.main.asyncAfter(deadline: .now() + 3) { self.take(quiet: true) }
    }
    func take(quiet: Bool = false) {
        guard !taking, !ConfigStore.pretend else { return }
        taking = true; CameraHub.shared.sharp("daily", true)
        CameraHub.shared.snapshot { i in
            self.taking = false; CameraHub.shared.sharp("daily", false)
            guard let i, let g = i.cgImage(forProposedRect: nil, context: nil, hints: nil), let a = Self.aligned(g) else { if !quiet { toast("face.dashed", "No face found. Is it too dark?") } else { self.asked = "" }; return }
            try? FileManager.default.createDirectory(at: Self.folder, withIntermediateDirectories: true, attributes: [.posixPermissions: 0o700])
            if let d = NSBitmapImageRep(cgImage: a).representation(using: .jpeg, properties: [.compressionFactor: 0.88]) { try? d.write(to: Self.folder.appendingPathComponent(Self.name(Date()) + ".jpg"), options: .atomic) }
            self.load(); toast("checkmark", "Day \(self.days.count) saved"); Tally.shared.add(.faces)
        }
    }
    /// Turns, scales and moves a picture so the eyes are always in the same place.
    static func fit(_ a: CGPoint, _ b: CGPoint, side: CGFloat) -> CGAffineTransform {
        let w = CGPoint(x: side * 0.38, y: side * 0.58), v = CGPoint(x: side * 0.62, y: side * 0.58), s = (v.x - w.x) / max(hypot(b.x - a.x, b.y - a.y), 1), r = -atan2(b.y - a.y, b.x - a.x)
        return CGAffineTransform(translationX: -a.x, y: -a.y).concatenating(CGAffineTransform(rotationAngle: r)).concatenating(CGAffineTransform(scaleX: s, y: s)).concatenating(CGAffineTransform(translationX: w.x, y: w.y))
    }
    static func aligned(_ g: CGImage, side: CGFloat = 720) -> CGImage? {
        let r = VNDetectFaceLandmarksRequest(); try? VNImageRequestHandler(cgImage: g).perform([r]); let s = CGSize(width: g.width, height: g.height)
        guard let m = r.results?.max(by: { $0.boundingBox.width < $1.boundingBox.width })?.landmarks, let l = m.leftPupil?.pointsInImage(imageSize: s).first, let q = m.rightPupil?.pointsInImage(imageSize: s).first else { return nil }
        let (a, b) = l.x < q.x ? (l, q) : (q, l), i = CIImage(cgImage: g).clampedToExtent().transformed(by: fit(a, b, side: side))
        return CIContext().createCGImage(i, from: CGRect(x: 0, y: 0, width: side, height: side))
    }
    func remove(_ u: URL) { try? FileManager.default.trashItem(at: u, resultingItemURL: nil); load() }

    /// A film with a short fade from day to day.
    func film() {
        guard days.count > 1, !making else { return }
        making = true; let l = days, out = FileManager.default.urls(for: .moviesDirectory, in: .userDomainMask)[0].appendingPathComponent("My face, \(l.count) days.mp4")
        DispatchQueue.global(qos: .userInitiated).async {
            let ok = Self.write(l.compactMap { CGImage.load($0) }, to: out)
            DispatchQueue.main.async { self.making = false; if ok { NSWorkspace.shared.activateFileViewerSelecting([out]) } else { toast("exclamationmark.triangle.fill", "The film couldn't be made") } }
        }
    }
    static func write(_ pics: [CGImage], to u: URL, hold: Int = 4, fade: Int = 2, fps: Int32 = 24) -> Bool {
        guard let f = pics.first else { return false }
        try? FileManager.default.removeItem(at: u); let w = f.width / 2 * 2, h = f.height / 2 * 2
        guard let a = try? AVAssetWriter(outputURL: u, fileType: .mp4) else { return false }
        let i = AVAssetWriterInput(mediaType: .video, outputSettings: [AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: w, AVVideoHeightKey: h]); i.expectsMediaDataInRealTime = false
        let p = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: i, sourcePixelBufferAttributes: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32ARGB, kCVPixelBufferWidthKey as String: w, kCVPixelBufferHeightKey as String: h])
        a.add(i); guard a.startWriting() else { return false }; a.startSession(atSourceTime: .zero)
        var n: Int64 = 0
        func put(_ x: CGImage, _ y: CGImage?, _ k: CGFloat) {
            while !i.isReadyForMoreMediaData { usleep(3000) }
            guard let pool = p.pixelBufferPool else { return }; var b: CVPixelBuffer?; CVPixelBufferPoolCreatePixelBuffer(nil, pool, &b); guard let b else { return }
            CVPixelBufferLockBaseAddress(b, [])
            if let c = CGContext(data: CVPixelBufferGetBaseAddress(b), width: w, height: h, bitsPerComponent: 8, bytesPerRow: CVPixelBufferGetBytesPerRow(b), space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue) { let r = CGRect(x: 0, y: 0, width: w, height: h); c.draw(x, in: r); if let y { c.setAlpha(k); c.draw(y, in: r) } }
            CVPixelBufferUnlockBaseAddress(b, []); p.append(b, withPresentationTime: CMTime(value: n, timescale: fps)); n += 1
        }
        for (k, x) in pics.enumerated() { for _ in 0..<hold { put(x, nil, 0) }; if k + 1 < pics.count { for q in 1...max(fade, 1) { put(x, pics[k + 1], CGFloat(q) / CGFloat(fade + 1)) } } }
        i.markAsFinished(); let s = DispatchSemaphore(value: 0); a.finishWriting { s.signal() }; s.wait(); return a.status == .completed
    }
    func demo(_ l: [URL]) { days = l }
}
extension CGImage { static func load(_ u: URL) -> CGImage? { CGImageSourceCreateWithURL(u as CFURL, nil).flatMap { CGImageSourceCreateImageAtIndex($0, 0, nil) } } }

struct BoothPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var d = DailyPhoto.shared
    @State private var at = 1.0
    var body: some View {
        PageForm(heroHeight: 130, wide: 680) {
            HeroLine(title: "Four pictures, one strip", line: "The camera opens in the notch.") { HeroButton(title: "Open the booth", symbol: "camera.fill", main: true) { Stage.show(.booth) }; HeroButton(title: "My strips", symbol: "folder.fill") { try? FileManager.default.createDirectory(at: Booth.folder, withIntermediateDirectories: true); NSWorkspace.shared.open(Booth.folder) } }
        } content: {
            Section("Photo booth") {
                ChipPicker("Look", BoothFilter.allCases, \.booth.filter, store, name: \.label)
                Toggle("Turn the ring light on", isOn: $store.config.booth.light)
                Toggle("Print the date", isOn: $store.config.booth.caption)
            }
            Section {
                Toggle("Take a picture of my face every day", isOn: $store.config.booth.daily)
                SliderRow(title: "Not before", value: $store.config.booth.dailyHour, range: 5...23) { String(format: "%02d:%02d", Int($0), Int(($0 - $0.rounded(.down)) * 60)) }
                HStack(alignment: .top, spacing: 18) {
                    if !d.days.isEmpty {
                        let i = min(Int((at * Double(d.days.count - 1)).rounded()), d.days.count - 1)
                        VStack { if let g = NSImage(contentsOf: d.days[i]) { Image(nsImage: g).resizable().scaledToFit().frame(width: 190, height: 190).clipShape(RoundedRectangle(cornerRadius: corner(18), style: .continuous)) }; Text(d.days[i].deletingPathExtension().lastPathComponent).font(.caption.monospacedDigit()) }
                        VStack(alignment: .leading, spacing: 12) {
                            Text("\(d.days.count) days").font(.giant(26)); if d.days.count > 1 { Slider(value: $at, in: 0...1) }
                            HStack { Button("Take today's") { d.take() }; Button(d.making ? "Making the film…" : "Make the film") { d.film() }.disabled(d.days.count < 2 || d.making); Button("Remove this one") { d.remove(d.days[i]) } }
                        }
                    } else { Button("Take the first one now") { d.take() } }
                }
            } header: { Text("Face time-lapse") }
        }
        .onAppear { d.load() }
    }
}

// MARK: - Rock paper scissors

enum Hand: String, CaseIterable {
    case rock, paper, scissors
    var sign: String { self == .rock ? "✊" : self == .paper ? "✋" : "✌️" }
    func beats(_ o: Hand) -> Bool { (self == .rock && o == .scissors) || (self == .paper && o == .rock) || (self == .scissors && o == .paper) }
    /// From how many fingers are stretched.
    static func of(index: Bool, middle: Bool, ring: Bool, little: Bool) -> Hand? {
        let n = [index, middle, ring, little].filter { $0 }.count
        if n >= 4 || (n == 3 && ring) { return .paper }; if index, middle, !ring { return .scissors }; if n == 0 { return .rock }; return nil
    }
    static func read(_ h: VNHumanHandPoseObservation) -> Hand? {
        guard let p = try? h.recognizedPoints(.all), let w = p[.wrist], w.confidence > 0.3 else { return nil }
        func out(_ t: VNHumanHandPoseObservation.JointName, _ k: VNHumanHandPoseObservation.JointName) -> Bool? { guard let a = p[t], let b = p[k], a.confidence > 0.25, b.confidence > 0.25 else { return nil }; return hypot(a.x - w.x, a.y - w.y) > hypot(b.x - w.x, b.y - w.y) * 1.12 }
        guard let i = out(.indexTip, .indexPIP), let m = out(.middleTip, .middlePIP) else { return nil }
        return of(index: i, middle: m, ring: out(.ringTip, .ringPIP) ?? false, little: out(.littleTip, .littlePIP) ?? false)
    }
}
final class HandsGame: ObservableObject {
    static let shared = HandsGame()
    @Published private(set) var word = "Ready?"
    @Published private(set) var yours: Hand?
    @Published private(set) var mine: Hand?
    @Published private(set) var score = (you: 0, notch: 0)
    @Published private(set) var seen: Hand?
    @Published private(set) var busy = false
    private var last: (Hand, Double)?, users = 0
    private let request: VNDetectHumanHandPoseRequest = { let r = VNDetectHumanHandPoseRequest(); r.maximumHandCount = 1; return r }()
    func open() {
        users += 1; guard users == 1, !ConfigStore.pretend else { return }
        score = (0, 0); word = "Ready?"; yours = nil; mine = nil
        CameraHub.shared.addAnalyzer("hands", fps: 15) { [weak self] px in guard let self else { return }
            try? VNImageRequestHandler(cvPixelBuffer: px, orientation: .up).perform([self.request]); let h = self.request.results?.first.flatMap(Hand.read)
            DispatchQueue.main.async { self.seen = h; if let h { self.last = (h, CACurrentMediaTime()) } } }
    }
    func close() { users = max(0, users - 1); if users == 0 { CameraHub.shared.removeAnalyzer("hands"); busy = false } }
    func play() {
        guard !busy else { return }; busy = true; yours = nil; mine = nil
        let pick = Hand.allCases.randomElement()! // chosen before your hand is read
        for (i, w) in ["Rock", "Paper", "Scissors", "Shoot!"].enumerated() { DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.55) { guard self.users > 0 else { return }; withAnimation(.spring(duration: 0.2, bounce: 0.5)) { self.word = w }; SoundEngine.shared.tone(i == 3 ? 880 : 440, seconds: 0.08, volume: 0.25); Haptics.weak() } }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.15) {
            self.busy = false; guard self.users > 0 else { return }
            withAnimation(.spring(duration: 0.35, bounce: 0.4)) {
                self.mine = pick
                guard let l = self.last, CACurrentMediaTime() - l.1 < 0.8 else { self.word = "I didn't see your hand"; return }
                self.yours = l.0
                if l.0 == pick { self.word = "Same!" } else if l.0.beats(pick) { self.word = "You win"; self.score.you += 1; Haptics.play(.tada); Tally.shared.add(.wins) } else { self.word = "The notch wins"; self.score.notch += 1; Haptics.strong() }
            }
        }
    }
    func demo() { yours = .paper; mine = .rock; word = "You win"; score = (3, 2) }
}
struct HandsBlock: View {
    @ObservedObject private var g = HandsGame.shared
    var body: some View {
        HStack(spacing: 10) {
            side("You", g.yours?.sign ?? (g.busy ? "✊" : g.seen?.sign ?? "?"), g.score.you)
            VStack(spacing: 14) {
                Text(g.word).font(.system(size: 24, weight: .black, design: .rounded)).multilineTextAlignment(.center).frame(height: 62)
                Button(g.busy ? "…" : "Play") { g.play() }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark)).disabled(g.busy)
            }
            .frame(width: 190)
            side("Notch", g.mine?.sign ?? (g.busy ? "✊" : "?"), g.score.notch)
        }
        .foregroundStyle(.white).frame(maxWidth: .infinity, maxHeight: .infinity).onAppear { g.open() }.onDisappear { g.close() }
    }
    private func side(_ n: String, _ s: String, _ p: Int) -> some View {
        VStack(spacing: 6) { Text(s).font(.system(size: 84)).foregroundStyle(.white.opacity(0.3)).frame(height: 104).offset(y: g.busy ? -6 : 0).animation(g.busy ? .easeInOut(duration: 0.275).repeatForever() : .default, value: g.busy); Text(n).font(.system(size: 13, weight: .bold)).opacity(0.7); Text("\(p)").font(.system(size: 26, weight: .black, design: .rounded)).monospacedDigit() }.frame(maxWidth: .infinity)
    }
}
