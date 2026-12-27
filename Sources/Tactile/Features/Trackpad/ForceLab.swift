import AppKit
import AVFoundation
import AudioToolbox
import SwiftUI

/// The trackpad as an instrument: a scale, a pressure-sensitive sketch / signature pad, drum pads and a piano.
final class ForceLab: ObservableObject {
    static let shared = ForceLab()

    enum Mode: String, CaseIterable, Identifiable {
        case scale, sketch, signature, drums, piano
        var id: String { rawValue }
        var label: String {
            switch self {
            case .scale: return "Scale"
            case .sketch: return "Sketch"
            case .signature: return "Signature"
            case .drums: return "Drums"
            case .piano: return "Piano"
            }
        }
        var symbol: String {
            switch self {
            case .scale: return "scalemass.fill"
            case .sketch: return "paintbrush.pointed.fill"
            case .signature: return "signature"
            case .drums: return "music.note"
            case .piano: return "pianokeys"
            }
        }
    }

    struct StrokePoint { let p: CGPoint; let w: CGFloat }
    struct Stroke: Identifiable { let id = UUID(); var points: [StrokePoint]; var color: Color }

    @Published var mode: Mode = .scale { didSet { releaseAllNotes() } }
    @Published private(set) var capturing = false
    @Published private(set) var touches: [PadTouch] = []
    @Published private(set) var rawPressure = 0.0
    @Published private(set) var tare = 0.0
    @Published private(set) var stable = false
    @Published private(set) var held: Double?
    @Published var strokes: [Stroke] = []
    @Published var inkColor: Color = Dawn.sky
    @Published private(set) var litPads: [Int: Double] = [:]
    @Published private(set) var litKeys: Set<Int> = []
    @Published var aspect: CGFloat = 1.6

    var grams: Double { max(0, rawPressure - tare) }

    private var recent: [Double] = []
    private var drawingID: Int?
    private var notesByTouch: [Int: UInt8] = [:]
    private var seenTouches = Set<Int>()
    private var maxPressure = 120.0
    private var idleTimer: Timer?
    private var lastTouch = CACurrentMediaTime()

    // Instruments
    private let engine = AVAudioEngine()
    private let piano = AVAudioUnitSampler()
    private let drums = AVAudioUnitSampler()
    private var instrumentsLoaded = false

    static let drumPads: [(name: String, note: UInt8, color: Color)] = [
        ("Crash", 49, .yellow), ("Open hat", 46, .mint), ("Tom", 48, .orange), ("Clap", 39, Dawn.tangerine),
        ("Kick", 36, .red), ("Snare", 38, Dawn.sky), ("Hi-hat", 42, .green), ("Low tom", 45, Dawn.amber),
    ]

    // MARK: Capture

    func startCapture() {
        guard !capturing else { return }
        capturing = true
        aspect = MultitouchMonitor.shared.aspect
        CGAssociateMouseAndMouseCursorPosition(0)
        MultitouchMonitor.shared.resetFrames()
        MultitouchMonitor.shared.onLabFrame = { [weak self] t in self?.frame(t) }
        MultitouchMonitor.shared.labListening = true
        SlapController.shared.suppressed = true
        lastTouch = CACurrentMediaTime()
        idleTimer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            guard let self, CACurrentMediaTime() - self.lastTouch > 90 else { return }
            self.stopCapture()
        }
        if mode == .drums || mode == .piano { loadInstruments() }
    }

    func stopCapture() {
        guard capturing else { return }
        capturing = false
        MultitouchMonitor.shared.labListening = false
        MultitouchMonitor.shared.onLabFrame = nil
        CGAssociateMouseAndMouseCursorPosition(1)
        SlapController.shared.suppressed = false
        idleTimer?.invalidate(); idleTimer = nil
        touches = []
        releaseAllNotes()
        drawingID = nil
    }

    // MARK: Frames

    private func frame(_ all: [PadTouch]) {
        let down = all.filter(\.isDown)
        touches = down
        if !down.isEmpty { lastTouch = CACurrentMediaTime() }
        if let m = down.map(\.pressure).max(), m > maxPressure { maxPressure = m }
        switch mode {
        case .scale: weigh(down)
        case .sketch, .signature: draw(down)
        case .drums: drum(down)
        case .piano: play(down)
        }
        seenTouches = Set(down.map(\.id))
    }

    private func weigh(_ down: [PadTouch]) {
        guard let t = down.first else { rawPressure = 0; recent.removeAll(); stable = false; return }
        rawPressure = t.pressure
        recent.append(grams)
        if recent.count > 40 { recent.removeFirst() }
        let spread = (recent.max() ?? 0) - (recent.min() ?? 0)
        stable = recent.count >= 30 && spread < 2
    }

    func zero() { tare = rawPressure; recent.removeAll() }
    func hold() { held = held == nil ? grams : nil }

    private func draw(_ down: [PadTouch]) {
        guard let t = down.first(where: { $0.id == drawingID }) ?? down.first else { drawingID = nil; return }
        let p = CGPoint(x: t.x, y: 1 - t.y)
        let norm = min(1, t.pressure / max(maxPressure, 1))
        let w: CGFloat = mode == .signature ? CGFloat(1.6 + norm * 3.2) : CGFloat(2 + norm * 18)
        if t.id != drawingID {
            drawingID = t.id
            strokes.append(Stroke(points: [StrokePoint(p: p, w: w)], color: mode == .signature ? .primary : inkColor))
        } else if var s = strokes.last, let lastP = s.points.last?.p, hypot(lastP.x - p.x, lastP.y - p.y) > 0.002 {
            s.points.append(StrokePoint(p: p, w: w))
            strokes[strokes.count - 1] = s
        }
    }

    func clearDrawing() { strokes.removeAll(); drawingID = nil }

    private func velocity(_ t: PadTouch) -> UInt8 {
        let norm = min(1, max(t.pressure, t.size * 40) / max(maxPressure * 0.6, 1))
        return UInt8(min(127, 45 + norm * 82))
    }

    static func pad(at x: CGFloat, _ y: CGFloat) -> Int {
        let col = min(3, Int(x * 4)), row = y > 0.5 ? 0 : 1
        return row * 4 + col
    }

    private func drum(_ down: [PadTouch]) {
        for t in down where !seenTouches.contains(t.id) {
            let i = Self.pad(at: t.x, t.y)
            let v = velocity(t)
            drums.startNote(Self.drumPads[i].note, withVelocity: v, onChannel: 9)
            litPads[i] = Double(v) / 127
            Haptics.weak()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { [weak self] in self?.litPads[i] = nil }
        }
    }

    /// Two octaves from C4. The half of the trackpad away from you holds the black keys.
    static func pianoNote(x: CGFloat, y: CGFloat) -> Int {
        let whiteCount = 14
        let pos = x * CGFloat(whiteCount)
        let white = min(whiteCount - 1, max(0, Int(pos)))
        let offsets = [0, 2, 4, 5, 7, 9, 11]
        var note = 60 + (white / 7) * 12 + offsets[white % 7]
        if y > 0.55 {
            let frac = pos - CGFloat(white)
            let hasBlackRight = [0, 1, 3, 4, 5].contains(white % 7)
            let hasBlackLeft = [1, 2, 4, 5, 6].contains(white % 7)
            if frac > 0.62, hasBlackRight, white < whiteCount - 1 { note += 1 }
            else if frac < 0.38, hasBlackLeft, white > 0 { note -= 1 }
        }
        return note
    }

    private func play(_ down: [PadTouch]) {
        let ids = Set(down.map(\.id))
        for (id, n) in notesByTouch where !ids.contains(id) {
            piano.stopNote(n, onChannel: 0)
            notesByTouch[id] = nil
        }
        for t in down where notesByTouch[t.id] == nil {
            let n = UInt8(Self.pianoNote(x: t.x, y: t.y))
            piano.startNote(n, withVelocity: velocity(t), onChannel: 0)
            notesByTouch[t.id] = n
        }
        litKeys = Set(notesByTouch.values.map(Int.init))
    }

    private func releaseAllNotes() {
        for (_, n) in notesByTouch { piano.stopNote(n, onChannel: 0) }
        notesByTouch.removeAll()
        litKeys.removeAll()
        if capturing, mode == .drums || mode == .piano { loadInstruments() }
    }

    func loadInstruments() {
        guard !instrumentsLoaded else { return }
        instrumentsLoaded = true
        engine.attach(piano)
        engine.attach(drums)
        engine.connect(piano, to: engine.mainMixerNode, format: nil)
        engine.connect(drums, to: engine.mainMixerNode, format: nil)
        try? engine.start()
        let dls = URL(fileURLWithPath: "/System/Library/Components/CoreAudio.component/Contents/Resources/gs_instruments.dls")
        try? piano.loadSoundBankInstrument(at: dls, program: 0, bankMSB: UInt8(kAUSampler_DefaultMelodicBankMSB), bankLSB: UInt8(kAUSampler_DefaultBankLSB))
        try? drums.loadSoundBankInstrument(at: dls, program: 0, bankMSB: UInt8(kAUSampler_DefaultPercussionBankMSB), bankLSB: UInt8(kAUSampler_DefaultBankLSB))
    }

    // MARK: Export

    @MainActor
    func exportDrawing() {
        let transparent = mode == .signature
        let size = CGSize(width: 1200, height: 1200 / max(aspect, 1))
        let view = StrokeCanvas(strokes: strokes, signature: transparent)
            .frame(width: size.width, height: size.height)
            .background(transparent ? Color.clear : Color.black)
            .environment(\.colorScheme, transparent ? .light : .dark)
        let r = ImageRenderer(content: view)
        r.scale = 2
        guard let img = r.nsImage, let tiff = img.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
              let png = rep.representation(using: .png, properties: [:]) else { return }
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.png]
        panel.nameFieldStringValue = transparent ? "Signature.png" : "Sketch.png"
        NSApp.activate(ignoringOtherApps: true)
        if panel.runModal() == .OK, let url = panel.url { try? png.write(to: url) }
    }
}

/// Draws strokes in normalized coordinates (0…1, origin top-left).
struct StrokeCanvas: View {
    let strokes: [ForceLab.Stroke]
    let signature: Bool

    var body: some View {
        Canvas { ctx, size in
            for s in strokes {
                let pts = s.points
                guard let first = pts.first else { continue }
                if pts.count == 1 {
                    let p = CGPoint(x: first.p.x * size.width, y: first.p.y * size.height)
                    ctx.fill(Path(ellipseIn: CGRect(x: p.x - first.w / 2, y: p.y - first.w / 2, width: first.w, height: first.w)), with: .color(signature ? .black : s.color))
                    continue
                }
                for i in 1..<pts.count {
                    var path = Path()
                    path.move(to: CGPoint(x: pts[i - 1].p.x * size.width, y: pts[i - 1].p.y * size.height))
                    path.addLine(to: CGPoint(x: pts[i].p.x * size.width, y: pts[i].p.y * size.height))
                    ctx.stroke(path, with: .color(signature ? .black : s.color),
                               style: StrokeStyle(lineWidth: (pts[i - 1].w + pts[i].w) / 2, lineCap: .round, lineJoin: .round))
                }
            }
        }
    }
}
