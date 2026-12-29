import AppKit
import Carbon.HIToolbox
import Combine
import ScreenCaptureKit
import SwiftUI
import Vision

// MARK: - Pictures of the screen

enum ScreenShot {
    static var allowed: Bool { CGPreflightScreenCaptureAccess() }

    /// Every pixel of one screen, without Tactile's own overlays when asked.
    static func take(_ s: NSScreen, rect: NSRect? = nil, withoutTactile: Bool = false) async -> CGImage? {
        guard let id = s.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID,
              let content = try? await SCShareableContent.excludingDesktopWindows(false, onScreenWindowsOnly: true), let d = content.displays.first(where: { $0.displayID == id }) else { return nil }
        let mine = withoutTactile ? content.applications.filter { $0.processID == getpid() } : []
        let filter = SCContentFilter(display: d, excludingApplications: mine, exceptingWindows: [])
        let c = SCStreamConfiguration(), k = s.backingScaleFactor
        c.showsCursor = false; c.captureResolution = .best
        if let r = rect { // points, from the screen's top left
            c.sourceRect = CGRect(x: r.minX - s.frame.minX, y: s.frame.maxY - r.maxY, width: r.width, height: r.height)
            c.width = Int(r.width * k); c.height = Int(r.height * k)
        } else { c.width = Int(s.frame.width * k); c.height = Int(s.frame.height * k) }
        return try? await SCScreenshotManager.captureImage(contentFilter: filter, configuration: c)
    }
}

/// Reads the words in a picture, on this Mac.
enum TextReader {
    static func read(_ i: CGImage, fast: Bool = false) -> [(text: String, box: CGRect)] {
        let r = VNRecognizeTextRequest()
        r.recognitionLevel = fast ? .fast : .accurate; r.usesLanguageCorrection = !fast; r.automaticallyDetectsLanguage = true
        try? VNImageRequestHandler(cgImage: i).perform([r])
        return (r.results ?? []).compactMap { o in o.topCandidates(1).first.map { ($0.string, o.boundingBox) } }
    }
    /// Lines from top to bottom, words of one line together.
    static func text(_ l: [(text: String, box: CGRect)]) -> String {
        var rows: [[(text: String, box: CGRect)]] = []
        for w in l.sorted(by: { $0.box.midY > $1.box.midY }) {
            if let last = rows.last?.first, abs(last.box.midY - w.box.midY) < min(last.box.height, w.box.height) * 0.5 { rows[rows.count - 1].append(w) } else { rows.append([w]) }
        }
        return rows.map { $0.sorted { $0.box.minX < $1.box.minX }.map(\.text).joined(separator: " ") }.joined(separator: "\n")
    }
}

// MARK: - Long shots

/// Grey values, one row after another, enough to see how far a page moved.
struct RowMap {
    let rows: [[UInt8]]
    static let columns = 48
    init(rows: [[UInt8]]) { self.rows = rows }
    init?(_ i: CGImage) {
        let w = Self.columns, h = i.height
        var px = [UInt8](repeating: 0, count: w * h)
        let ok = px.withUnsafeMutableBytes { b -> Bool in
            guard let c = CGContext(data: b.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w, space: CGColorSpaceCreateDeviceGray(), bitmapInfo: 0) else { return false }
            c.interpolationQuality = .medium
            c.draw(i, in: CGRect(x: 0, y: 0, width: w, height: h)); return true
        }
        guard ok else { return nil }
        rows = (0..<h).map { Array(px[$0 * w..<($0 + 1) * w]) }
    }
}
enum Stitcher {
    private static func differ(_ a: [UInt8], _ b: [UInt8]) -> Int { var s = 0; for i in a.indices { s += abs(Int(a[i]) - Int(b[i])) }; return s }
    /// Rows at the top and bottom that never move: toolbars, sticky headers.
    static func still(_ a: RowMap, _ b: RowMap) -> (top: Int, bottom: Int) {
        let n = min(a.rows.count, b.rows.count), limit = RowMap.columns * 2
        var t = 0, u = 0
        while t < n / 2, differ(a.rows[t], b.rows[t]) <= limit { t += 1 }
        while u < n / 2, differ(a.rows[n - 1 - u], b.rows[n - 1 - u]) <= limit { u += 1 }
        return (t, u)
    }
    /// How many rows the page went up between two pictures; 0 when it stood still, nil when they have nothing in common.
    static func moved(_ a: RowMap, _ b: RowMap, top: Int, bottom: Int) -> Int? {
        let n = min(a.rows.count, b.rows.count), lo = top, hi = n - bottom, tall = hi - lo
        guard tall > 40 else { return 0 }
        let step = max(1, tall / 160)
        func cost(_ d: Int) -> Double {
            var s = 0, k = 0, y = lo
            while y + d < hi { s += differ(a.rows[y + d], b.rows[y]); k += 1; y += step }
            return k == 0 ? .infinity : Double(s) / Double(k * RowMap.columns)
        }
        let same = cost(0)
        if same < 0.4 { return 0 }
        var best = (0, same)
        for d in 1..<(tall - max(24, tall / 12)) { let c = cost(d); if c < best.1 - 0.05 { best = (d, c) } }
        return best.1 < 6 && best.1 < same * 0.6 ? best.0 : best.0 == 0 ? 0 : nil
    }
    /// The first picture whole, then only what each next one adds. Fixed bars are kept once.
    static func join(_ shots: [CGImage], moves: [Int], top: Int, bottom: Int) -> CGImage? {
        guard let f = shots.first else { return nil }
        let h = f.height + moves.reduce(0, +)
        guard let c = CGContext(data: nil, width: f.width, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: f.colorSpace ?? CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue) else { return nil }
        var y = 0
        func put(_ i: CGImage, _ from: Int, _ n: Int) {
            guard n > 0, let p = i.cropping(to: CGRect(x: 0, y: from, width: i.width, height: n)) else { return }
            c.draw(p, in: CGRect(x: 0, y: h - y - n, width: i.width, height: n)); y += n
        }
        put(f, 0, f.height - bottom)
        for (k, d) in moves.enumerated() { put(shots[k + 1], f.height - bottom - d, d) }
        put(shots.last!, f.height - bottom, bottom)
        return c.makeImage()
    }
}

// MARK: - Choosing a part of the screen

final class Capture: ObservableObject {
    static let shared = Capture()
    enum Kind { case area, text, scroll, code }
    private var panels: [KeyPanel] = []
    private var kind = Kind.area
    @Published fileprivate(set) var longRows = 0
    private var long: Task<Void, Never>?

    func begin(_ k: Kind) {
        guard panels.isEmpty, long == nil else { return }
        guard ConfigStore.pretend || ScreenShot.allowed else { CGRequestScreenCaptureAccess(); toast("lock.fill", "Allow Screen Recording for Tactile first"); MainWindow.shared.show(.permissions); return }
        kind = k
        Task { @MainActor in
            for s in NSScreen.screens {
                guard let i = await ScreenShot.take(s) else { continue }
                let p = KeyPanel.make(s.frame, level: .screenSaver)
                p.onEscape = { [weak self] in self?.end() }
                p.contentView = NSHostingView(rootView: PickArea(image: i, screen: s, kind: k, windows: Self.windows(on: s), done: { [weak self] r in self?.picked(r, i, s) }, cancel: { [weak self] in self?.end() }))
                p.orderFrontRegardless(); panels.append(p)
            }
            (panels.first { $0.frame.contains(NSEvent.mouseLocation) } ?? panels.first)?.makeKey()
            NSCursor.crosshair.push()
        }
    }
    private func end() { panels.forEach { $0.orderOut(nil) }; panels = []; NSCursor.pop() }

    /// Windows from front to back, in the screen's own points from its top left.
    static func windows(on s: NSScreen) -> [CGRect] {
        let l = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
        let o = AXWindow.toAX(s.frame)
        return l.compactMap { w in
            guard (w[kCGWindowLayer as String] as? Int) == 0, let b = w[kCGWindowBounds as String] as? NSDictionary, let r = CGRect(dictionaryRepresentation: b), r.width > 60, r.height > 40, r.intersects(o) else { return nil }
            return r.intersection(o).offsetBy(dx: -o.minX, dy: -o.minY)
        }
    }

    /// `r` in points from the screen's top left.
    private func picked(_ r: CGRect, _ image: CGImage, _ s: NSScreen) {
        end()
        let k = CGFloat(image.width) / s.frame.width
        guard let cut = image.cropping(to: CGRect(x: r.minX * k, y: r.minY * k, width: r.width * k, height: r.height * k).integral) else { return }
        switch kind {
        case .area: Self.finish(cut, scale: k)
        case .text: Self.copyText(cut)
        case .code: CodeReader.shared.found(CodeReader.read(cut), from: "the screen")
        case .scroll: scroll(NSRect(x: s.frame.minX + r.minX, y: s.frame.maxY - r.maxY, width: r.width, height: r.height), s)
        }
    }
    static func copyText(_ i: CGImage) {
        // the very first time macOS prepares its reader, which can take most of a minute
        let slow = DispatchWorkItem { toast("text.viewfinder", "Getting ready to read…") }; DispatchQueue.main.asyncAfter(deadline: .now() + 1.5, execute: slow)
        DispatchQueue.global(qos: .userInitiated).async {
            let t = TextReader.text(TextReader.read(i))
            DispatchQueue.main.async {
                slow.cancel()
                guard !t.isEmpty else { toast("text.viewfinder", "No text there"); return }
                NSPasteboard.general.clearContents(); NSPasteboard.general.setString(t, forType: .string)
                Tally.shared.add(.texts); toast("text.viewfinder", "Copied \(t.split(whereSeparator: \.isWhitespace).count) words")
            }
        }
    }
    static func finish(_ i: CGImage, scale: CGFloat) {
        let c = ConfigStore.shared.config.capture; Tally.shared.add(.screenshots)
        if c.toClipboard { copy(i) }
        if c.toFolder { save(i) }
        StudioWindow.open(i, scale: scale)
    }
    static func copy(_ i: CGImage) {
        NSPasteboard.general.clearContents()
        if let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]) { NSPasteboard.general.setData(d, forType: .png) }
    }
    @discardableResult static func save(_ i: CGImage) -> URL? {
        let dir = FileManager.default.urls(for: .picturesDirectory, in: .userDomainMask)[0].appendingPathComponent("Tactile", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd 'at' HH.mm.ss"
        let u = dir.appendingPathComponent("Screenshot \(f.string(from: Date())).png")
        guard let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]), (try? d.write(to: u)) != nil else { return nil }
        toast("photo.fill", "Saved in Pictures › Tactile"); return u
    }

    // MARK: Long shots

    private var bar: KeyPanel?
    private func scroll(_ r: NSRect, _ s: NSScreen) {
        guard AXIsProcessTrusted() else { toast("lock.fill", "Allow Accessibility first"); return }
        let b = KeyPanel.make(NSRect(x: r.midX - 130, y: max(s.visibleFrame.minY + 8, r.minY - 54), width: 260, height: 44), level: .screenSaver)
        b.contentView = NSHostingView(rootView: LongBar(capture: self)); b.onEscape = { [weak self] in self?.long?.cancel() }
        b.orderFrontRegardless(); bar = b
        let back = CGEvent(source: nil)?.location ?? .zero
        CGWarpMouseCursorPosition(AXWindow.toAX(point: NSPoint(x: r.midX, y: r.midY)))
        long = Task { @MainActor in
            var shots: [CGImage] = [], moves: [Int] = [], last: RowMap?, fixed: (top: Int, bottom: Int)?
            defer { self.long = nil; self.bar?.orderOut(nil); self.bar = nil; self.longRows = 0; CGWarpMouseCursorPosition(back) }
            for n in 0..<60 {
                if Task.isCancelled { break }
                try? await Task.sleep(for: .milliseconds(n == 0 ? 120 : 420))
                guard let i = await ScreenShot.take(s, rect: r, withoutTactile: true), let m = RowMap(i) else { break }
                if let l = last {
                    if fixed == nil { let f = Stitcher.still(l, m); fixed = f.top + f.bottom < m.rows.count * 2 / 3 ? f : (0, 0) }
                    guard let d = Stitcher.moved(l, m, top: fixed!.top, bottom: fixed!.bottom), d > 0 else { break }
                    moves.append(d)
                }
                shots.append(i); last = m; longRows = (shots.first?.height ?? 0) + moves.reduce(0, +)
                if longRows > 30_000 { break }
                KeySender.scroll(dx: 0, dy: -Int32(min(r.height * 0.55, 600)))
            }
            if let i = Stitcher.join(shots, moves: moves, top: fixed?.top ?? 0, bottom: fixed?.bottom ?? 0) { Self.finish(i, scale: s.backingScaleFactor) }
        }
    }
    fileprivate func stopLong() { long?.cancel() }
}

private struct LongBar: View {
    @ObservedObject var capture: Capture
    var body: some View {
        HStack(spacing: 12) {
            ProgressView().controlSize(.small).colorScheme(.dark)
            Text("\(capture.longRows) px").font(.system(size: 13, weight: .bold)).monospacedDigit().contentTransition(.numericText())
            Button("Done") { capture.stopLong() }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark))
        }
        .foregroundStyle(.white).padding(.leading, 16).padding(.trailing, 4).frame(height: 44).background(Pill().fill(Color(white: 0.1)))
    }
}

struct PickArea: View {
    let image: CGImage, screen: NSScreen, kind: Capture.Kind, windows: [CGRect]
    let done: (CGRect) -> Void, cancel: () -> Void
    @State private var from: CGPoint?
    @State var to: CGPoint?
    @State private var hover: CGRect?
    var preset: CGRect?

    private var area: CGRect? {
        if let p = preset { return p }
        guard let a = from, let b = to else { return nil }
        return CGRect(x: min(a.x, b.x), y: min(a.y, b.y), width: abs(a.x - b.x), height: abs(a.y - b.y))
    }
    private var hint: String { switch kind { case .area: return "Drag, or click a window"; case .text: return "Drag over the text"; case .scroll: return "Drag over the part that scrolls"; case .code: return "Drag over the code" } }

    var body: some View {
        let lit = area.flatMap { $0.width > 3 && $0.height > 3 ? $0 : nil } ?? hover
        ZStack(alignment: .topLeading) {
            Image(decorative: image, scale: 1).resizable()
            Rectangle().fill(.black.opacity(0.45)).mask { Rectangle().overlay(alignment: .topLeading) { if let l = lit { Rectangle().frame(width: l.width, height: l.height).offset(x: l.minX, y: l.minY).blendMode(.destinationOut) } }.compositingGroup() }
            if let l = lit {
                Rectangle().strokeBorder(Dawn.tangerine, lineWidth: 2).frame(width: l.width, height: l.height).offset(x: l.minX, y: l.minY)
                Text("\(Int(l.width * screen.backingScaleFactor)) × \(Int(l.height * screen.backingScaleFactor))").font(.system(size: 12, weight: .bold)).monospacedDigit().foregroundStyle(Dawn.mark)
                    .padding(.horizontal, 9).padding(.vertical, 4).background(Pill().fill(Dawn.tangerine)).fixedSize().offset(x: l.minX, y: l.minY > 32 ? l.minY - 30 : l.minY + 8)
            }
            Text(hint).font(.system(size: 13, weight: .semibold)).foregroundStyle(.white).padding(.horizontal, 14).padding(.vertical, 8).background(Pill().fill(.black.opacity(0.75))).frame(maxWidth: .infinity).padding(.top, 60)
        }
        .contentShape(Rectangle())
        .gesture(DragGesture(minimumDistance: 0).onChanged { from = $0.startLocation; to = $0.location }.onEnded { g in
            if let a = area, a.width > 6, a.height > 6 { done(a) } else if let h = hover { done(h) } else { cancel() }
        })
        .onContinuousHover { p in if case .active(let at) = p { hover = windows.first { $0.contains(at) } } }
        .ignoresSafeArea()
    }
}

// MARK: - The studio

struct Mark: Identifiable, Equatable {
    enum Tool: String, CaseIterable, Identifiable {
        case arrow, line, box, oval, pen, highlight, text, number, blur, crop
        var id: String { rawValue }
        var symbol: String {
            switch self {
            case .arrow: return "arrow.up.right"; case .line: return "line.diagonal"; case .box: return "rectangle"; case .oval: return "oval"; case .pen: return "scribble.variable"
            case .highlight: return "highlighter"; case .text: return "textformat"; case .number: return "1.circle.fill"; case .blur: return "mosaic.fill"; case .crop: return "crop"
            }
        }
    }
    let id = UUID()
    var tool: Tool
    var a: CGPoint, b: CGPoint           // in the picture's points
    var path: [CGPoint] = []
    var text = ""
    var colour = Dawn.tangerine
    var width: CGFloat = 5
    var n = 1
    var rect: CGRect { CGRect(x: min(a.x, b.x), y: min(a.y, b.y), width: abs(a.x - b.x), height: abs(a.y - b.y)) }

    /// The head and shaft of an arrow that gets thicker towards its point.
    static func arrow(_ a: CGPoint, _ b: CGPoint, _ w: CGFloat) -> Path {
        let d = hypot(b.x - a.x, b.y - a.y); guard d > 1 else { return Path() }
        let u = CGPoint(x: (b.x - a.x) / d, y: (b.y - a.y) / d), n = CGPoint(x: -u.y, y: u.x), head = min(w * 4.2, d * 0.6)
        func p(_ along: CGFloat, _ side: CGFloat) -> CGPoint { CGPoint(x: a.x + u.x * along + n.x * side, y: a.y + u.y * along + n.y * side) }
        return Path { q in q.move(to: p(0, w * 0.25)); q.addLine(to: p(d - head * 0.85, w * 0.62)); q.addLine(to: p(d - head, w * 1.9)); q.addLine(to: b); q.addLine(to: p(d - head, -w * 1.9)); q.addLine(to: p(d - head * 0.85, -w * 0.62)); q.addLine(to: p(0, -w * 0.25)); q.closeSubpath() }
    }
}

final class Studio: ObservableObject {
    @Published var image: CGImage
    @Published var marks: [Mark] = []
    @Published var tool = Mark.Tool.arrow
    @Published var colour = Dawn.tangerine
    @Published var width: CGFloat = 5
    @Published var live: Mark?
    @Published var typing: UUID?
    @Published var words = ""
    private var undone: [([Mark], CGImage)] = []
    let scale: CGFloat
    private(set) var mosaic: CGImage
    init(_ i: CGImage, scale: CGFloat) { image = i; self.scale = max(scale, 1); mosaic = Self.pixelated(i) }
    var size: CGSize { CGSize(width: CGFloat(image.width) / scale, height: CGFloat(image.height) / scale) }

    static func pixelated(_ i: CGImage) -> CGImage {
        let w = max(i.width / 22, 1), h = max(i.height / 22, 1)
        guard let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return i }
        c.interpolationQuality = .high; c.draw(i, in: CGRect(x: 0, y: 0, width: w, height: h)); return c.makeImage() ?? i
    }
    private func remember() { undone.append((marks, image)); if undone.count > 40 { undone.removeFirst() } }
    func undo() { guard let l = undone.popLast() else { return }; marks = l.0; if l.1 !== image { image = l.1; mosaic = Self.pixelated(image) } }
    var canUndo: Bool { !undone.isEmpty }

    func drag(_ a: CGPoint, _ b: CGPoint) {
        guard tool != .text, tool != .number else { return }
        var m = live ?? Mark(tool: tool, a: a, b: b, colour: colour, width: width)
        m.a = a; m.b = b
        if tool == .pen || tool == .highlight { if m.path.isEmpty { m.path = [a] }; m.path.append(b) }
        live = m
    }
    func drop(_ a: CGPoint, _ b: CGPoint) {
        defer { live = nil }
        if tool == .number { remember(); marks.append(Mark(tool: .number, a: b, b: b, colour: colour, width: width, n: marks.filter { $0.tool == .number }.count + 1)); return }
        if tool == .text { remember(); let m = Mark(tool: .text, a: b, b: b, text: "Text", colour: colour, width: width); marks.append(m); typing = m.id; words = "Text"; return }
        guard let m = live, hypot(m.a.x - m.b.x, m.a.y - m.b.y) > 3 || m.path.count > 2 else { return }
        remember()
        if tool == .crop {
            let r = m.rect.intersection(CGRect(origin: .zero, size: size))
            guard r.width > 8, r.height > 8, let i = image.cropping(to: CGRect(x: r.minX * scale, y: r.minY * scale, width: r.width * scale, height: r.height * scale).integral) else { return }
            image = i; mosaic = Self.pixelated(i)
            marks = marks.map { var k = $0; let d = { (p: CGPoint) in CGPoint(x: p.x - r.minX, y: p.y - r.minY) }; k.a = d(k.a); k.b = d(k.b); k.path = k.path.map(d); return k }
        } else { marks.append(m) }
    }
    func typed() { guard let id = typing, let i = marks.firstIndex(where: { $0.id == id }) else { return }; if words.trimmingCharacters(in: .whitespaces).isEmpty { marks.remove(at: i) } else { marks[i].text = words }; typing = nil }

    @MainActor func flat() -> CGImage? {
        typed()
        let r = ImageRenderer(content: StudioPicture(studio: self).frame(width: size.width, height: size.height)); r.scale = scale
        return r.cgImage
    }
}

/// The picture with everything drawn on it.
struct StudioPicture: View {
    @ObservedObject var studio: Studio
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image(decorative: studio.image, scale: studio.scale).resizable()
            Canvas { c, size in
                for m in studio.marks + [studio.live].compactMap({ $0 }) {
                    let round = StrokeStyle(lineWidth: m.width, lineCap: .round, lineJoin: .round)
                    switch m.tool {
                    case .arrow: c.fill(Mark.arrow(m.a, m.b, m.width), with: .color(m.colour))
                    case .line: c.stroke(Path { $0.move(to: m.a); $0.addLine(to: m.b) }, with: .color(m.colour), style: round)
                    case .box: c.stroke(Path(roundedRect: m.rect, cornerRadius: 6), with: .color(m.colour), style: round)
                    case .oval: c.stroke(Path(ellipseIn: m.rect), with: .color(m.colour), style: round)
                    case .pen: c.stroke(Path { $0.addLines(m.path) }, with: .color(m.colour), style: round)
                    case .highlight: var k = c; k.blendMode = .multiply; k.stroke(Path { $0.addLines(m.path) }, with: .color(m.colour.opacity(0.45)), style: StrokeStyle(lineWidth: m.width * 4, lineCap: .square, lineJoin: .round))
                    case .blur: var k = c; k.clip(to: Path(m.rect)); k.draw(Image(decorative: studio.mosaic, scale: 1).interpolation(.none), in: CGRect(origin: .zero, size: size))
                    case .crop: c.fill(Path { $0.addRect(CGRect(origin: .zero, size: size)); $0.addRect(m.rect) }, with: .color(.black.opacity(0.5)), style: FillStyle(eoFill: true)); c.stroke(Path(m.rect), with: .color(.white), lineWidth: 1.5)
                    case .number:
                        let r = 9 + m.width * 1.4; c.fill(Path(ellipseIn: CGRect(x: m.a.x - r, y: m.a.y - r, width: 2 * r, height: 2 * r)), with: .color(m.colour))
                        c.draw(Text("\(m.n)").font(.system(size: r * 1.15, weight: .heavy)).foregroundStyle(Dawn.on(m.colour)), at: m.a)
                    case .text: if m.id != studio.typing { c.draw(Text(m.text).font(.system(size: 10 + m.width * 2.6, weight: .heavy)).foregroundStyle(m.colour), at: m.a, anchor: .leading) }
                    }
                }
            }
        }
    }
}

struct StudioView: View {
    @ObservedObject var studio: Studio
    var pin: () -> Void = {}, close: () -> Void = {}
    @FocusState private var writing: Bool
    static let colours: [Color] = [Dawn.tangerine, Color(red: 0.93, green: 0.2, blue: 0.22), Dawn.amber, Color(red: 0.2, green: 0.72, blue: 0.4), Dawn.sky, Color(red: 0.55, green: 0.35, blue: 0.95), .black, .white]

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                ForEach(Mark.Tool.allCases) { t in
                    Button { studio.tool = t } label: {
                        Image(systemName: t.symbol).font(.system(size: 14, weight: .semibold)).frame(width: 32, height: 30).foregroundStyle(studio.tool == t ? Dawn.mark : .white)
                            .background(RoundedRectangle(cornerRadius: 9, style: .continuous).fill(studio.tool == t ? Dawn.tangerine : .clear)).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain).help(t.rawValue.capitalized).accessibilityLabel(t.rawValue.capitalized)
                }
                Rectangle().fill(.white.opacity(0.15)).frame(width: 1, height: 20).padding(.horizontal, 6)
                ForEach(Self.colours.indices, id: \.self) { i in
                    let c = Self.colours[i]
                    Button { studio.colour = c } label: { Circle().fill(c).frame(width: 16, height: 16).padding(3).overlay(Circle().strokeBorder(.white, lineWidth: studio.colour == c ? 2 : 0)).overlay(Circle().inset(by: 3).strokeBorder(.white.opacity(0.25))) }.buttonStyle(.plain).accessibilityLabel("Colour \(i + 1)")
                }
                Slider(value: $studio.width, in: 2...16).controlSize(.mini).frame(width: 70).tint(Dawn.tangerine).padding(.horizontal, 6).accessibilityLabel("Thickness")
                Spacer(minLength: 4)
                tool("arrow.uturn.backward", "Undo") { studio.undo() }.disabled(!studio.canUndo).keyboardShortcut("z")
                tool("text.viewfinder", "Copy the text") { Capture.copyText(studio.image) }
                tool("pin.fill", "Pin to the screen", pin)
                tool("square.and.arrow.down", "Save") { if let i = studio.flat() { Capture.save(i) } }.keyboardShortcut("s")
                Button("Copy") { if let i = studio.flat() { Capture.copy(i); toast("doc.on.doc.fill", "Copied"); close() } }.fixedSize().buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark)).keyboardShortcut("c").padding(.leading, 6)
            }
            .foregroundStyle(.white).padding(.leading, 84).padding(.trailing, 10).frame(height: 52).background(Color(white: 0.09))
            GeometryReader { g in
                let s = studio.size, k = min(1, (g.size.width - 48) / s.width, (g.size.height - 48) / s.height), long = s.height > s.width * 2.2 && (g.size.width - 48) / s.width > 0.4
                let z = long ? min(1, (g.size.width - 48) / s.width) : k
                ScrollView(long ? .vertical : []) {
                    ZStack(alignment: .topLeading) {
                        StudioPicture(studio: studio).frame(width: s.width, height: s.height)
                        if let id = studio.typing, let m = studio.marks.first(where: { $0.id == id }) {
                            TextField("", text: $studio.words).textFieldStyle(.plain).font(.system(size: 10 + m.width * 2.6, weight: .heavy)).foregroundStyle(m.colour).fixedSize().focused($writing).onSubmit { studio.typed() }
                                .offset(x: m.a.x, y: m.a.y - (10 + m.width * 2.6) * 0.62).onAppear { writing = true }
                        }
                    }
                    .contentShape(Rectangle())
                    .gesture(DragGesture(minimumDistance: 0).onChanged { studio.typed(); studio.drag($0.startLocation, $0.location) }.onEnded { studio.drop($0.startLocation, $0.location) })
                    .scaleEffect(z, anchor: .topLeading).frame(width: s.width * z, height: s.height * z, alignment: .topLeading)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous)).shadow(color: .black.opacity(0.4), radius: 18, y: 8)
                    .frame(minWidth: g.size.width, minHeight: g.size.height)
                }
                .scrollDisabled(!long)
            }
            .background(Color(white: 0.16))
        }
        .environment(\.colorScheme, .dark).ignoresSafeArea()
    }
    private func tool(_ s: String, _ name: String, _ run: @escaping () -> Void) -> some View {
        Button(action: run) { Image(systemName: s).font(.system(size: 14, weight: .semibold)).frame(width: 32, height: 30).contentShape(Rectangle()) }.buttonStyle(.plain).help(name).accessibilityLabel(name)
    }
}

enum StudioWindow {
    static var open: [NSWindow] = []
    @discardableResult static func open(_ i: CGImage, scale: CGFloat, marks: [Mark] = []) -> NSWindow {
        let s = Studio(i, scale: scale), room = NSScreen.main?.visibleFrame.size ?? CGSize(width: 1400, height: 900); s.marks = marks
        let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: min(max(s.size.width + 60, 1010), room.width * 0.86), height: min(max(s.size.height + 110, 480), room.height * 0.86)), styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView], backing: .buffered, defer: false)
        w.title = "Screenshot"; w.titleVisibility = .hidden; w.titlebarAppearsTransparent = true; w.isReleasedWhenClosed = false; w.appearance = NSAppearance(named: .darkAqua); w.minSize = NSSize(width: 1000, height: 360)
        let bar = NSToolbar(identifier: "Studio"); bar.showsBaselineSeparator = false; w.toolbar = bar; w.toolbarStyle = .unified
        w.contentView = NSHostingView(rootView: StudioView(studio: s, pin: { [weak w] in MainActor.assumeIsolated { if let f = s.flat() { Pins.add(f, scale: s.scale) } }; w?.close() }, close: { [weak w] in w?.close() }))
        open.removeAll { !$0.isVisible }; open.append(w)
        w.center(); NSApp.activate(ignoringOtherApps: true); w.makeKeyAndOrderFront(nil)
        return w
    }
}

// MARK: - Pinned pictures

enum Pins {
    static var all: [NSPanel] = []
    @discardableResult static func add(_ i: CGImage, scale: CGFloat) -> NSPanel {
        let k = min(1, 420 / (CGFloat(i.width) / scale), 420 / (CGFloat(i.height) / scale)), size = CGSize(width: CGFloat(i.width) / scale * k, height: CGFloat(i.height) / scale * k)
        let s = NSScreen.main?.visibleFrame ?? .zero, step = CGFloat(all.count % 6) * 26
        let p = PinPanel(contentRect: NSRect(x: s.maxX - size.width - 30 - step, y: s.maxY - size.height - 30 - step, width: size.width, height: size.height), styleMask: [.borderless, .nonactivatingPanel, .resizable], backing: .buffered, defer: false)
        p.level = .floating; p.isMovableByWindowBackground = true; p.hidesOnDeactivate = false; p.isReleasedWhenClosed = false; p.contentAspectRatio = size; p.backgroundColor = .clear; p.isOpaque = false; p.hasShadow = true
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        p.contentView = NSHostingView(rootView: PinView(image: i, copy: { Capture.copy(i) }, close: { [weak p] in p?.orderOut(nil); all.removeAll { $0 === p } }))
        p.orderFrontRegardless(); all.append(p); return p
    }
}
private final class PinPanel: NSPanel {
    /// Two fingers make it more or less see-through.
    override func scrollWheel(with e: NSEvent) { alphaValue = min(1, max(0.2, alphaValue + e.scrollingDeltaY * 0.006)) }
}
struct PinView: View {
    let image: CGImage
    var copy: () -> Void = {}, close: () -> Void = {}
    @State var over = false
    var body: some View {
        Image(decorative: image, scale: 1).resizable().aspectRatio(contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous)).overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(.white.opacity(0.35)))
            .overlay(alignment: .topTrailing) {
                if over { HStack(spacing: 4) { small("doc.on.doc", "Copy", copy); small("xmark", "Close", close) }.padding(7) }
            }
            .onHover { over = $0 }
    }
    private func small(_ s: String, _ n: String, _ r: @escaping () -> Void) -> some View {
        Button(action: r) { Image(systemName: s).font(.system(size: 11, weight: .bold)).foregroundStyle(.white).frame(width: 26, height: 26).background(Circle().fill(.black.opacity(0.7))) }.buttonStyle(.plain).accessibilityLabel(n)
    }
}

// MARK: - Shortcuts

final class CaptureShortcuts {
    static let shared = CaptureShortcuts()
    static let list: [(key: Int, keys: String, action: ActionKind)] = [(kVK_ANSI_1, "⇧⌘1", .capture), (kVK_ANSI_2, "⇧⌘2", .captureText), (kVK_ANSI_6, "⇧⌘6", .captureScroll), (kVK_ANSI_7, "⇧⌘7", .pickColour), (kVK_ANSI_8, "⇧⌘8", .measure)]
    private var keys: [HotKey] = []
    private var bag = Set<AnyCancellable>()
    func start() {
        ConfigStore.shared.$config.map(\.capture.shortcuts).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            self?.keys = []
            guard on, !ConfigStore.pretend else { return }
            self?.keys = Self.list.enumerated().compactMap { n, s in HotKey(keyCode: UInt32(s.key), modifiers: UInt32(cmdKey | shiftKey), id: UInt32(300 + n)) { ActionRunner.run(PadAction(s.action)) } }
        }.store(in: &bag)
    }
}

// MARK: - Page

struct CapturePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var picker = ColourPicker.shared
    var body: some View {
        PageForm(heroHeight: 150) {
            HStack(spacing: 10) {
                big("Take a shot", "camera.viewfinder", .capture, true); big("Long shot", "arrow.down.doc.fill", .captureScroll); big("Copy text", "text.viewfinder", .captureText)
                big("Colour", "eyedropper.halffull", .pickColour); big("Measure", "ruler.fill", .measure); big("QR code", "qrcode.viewfinder", .scanCode)
            }
            .padding(4)
        } content: {
            Section("Screenshots") {
                Toggle("Copy every screenshot", isOn: $store.config.capture.toClipboard)
                Toggle("Save Tactile's in Pictures › Tactile", isOn: $store.config.capture.toFolder)
            }
            Section("Colours") {
                Picker("Copy colours as", selection: $store.config.capture.colourFormat) { ForEach(ColourFormat.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                if !store.config.capture.colours.isEmpty {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: 8)], spacing: 8) {
                        ForEach(store.config.capture.colours, id: \.self) { h in
                            let t = Tone(hex: h) ?? Tone(1, 1, 1)
                            Button { picker.copy(t) } label: {
                                Text(h).font(.system(size: 11, weight: .bold, design: .monospaced)).foregroundStyle(Dawn.on(t.color)).frame(maxWidth: .infinity).frame(height: 44).background(RoundedRectangle(cornerRadius: corner(10), style: .continuous).fill(t.color))
                            }
                            .buttonStyle(PressableButtonStyle())
                        }
                    }
                    .padding(.vertical, 4)
                    Button("Clear") { store.config.capture.colours = [] }
                }
            }
            Section("Ruler") { Button("Show the ruler") { Ruler.shared.toggle() } }
            Section("Shortcuts") {
                Toggle("Use these shortcuts everywhere", isOn: $store.config.capture.shortcuts)
                ForEach(CaptureShortcuts.list, id: \.keys) { s in LabeledContent(s.action.label) { Text(s.keys).font(.system(size: 13, weight: .semibold)).monospaced() } }
            }
        }
    }
    private func big(_ t: String, _ s: String, _ k: ActionKind, _ main: Bool = false) -> some View {
        Button { ActionRunner.run(PadAction(k)) } label: {
            VStack(spacing: 9) { Image(systemName: s).font(.system(size: 26, weight: .bold)); Text(t).font(.system(size: 13, weight: .bold)).lineLimit(1).minimumScaleFactor(0.7) }
                .foregroundStyle(main ? Dawn.mark : .white).frame(maxWidth: .infinity, maxHeight: .infinity).background(RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(main ? Dawn.tangerine : .white.opacity(0.12)))
        }
        .buttonStyle(PressableButtonStyle())
    }
}
