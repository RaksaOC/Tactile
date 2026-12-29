import AppKit
import AVFoundation
import Combine
import CoreImage
import SwiftUI
import Vision

// MARK: - Colours

final class ColourPicker: ObservableObject {
    static let shared = ColourPicker()
    private var sampler: NSColorSampler?
    static func write(_ r: Double, _ g: Double, _ b: Double, _ f: ColourFormat) -> String {
        let i = [r, g, b].map { Int((min(max($0, 0), 1) * 255).rounded()) }
        switch f {
        case .hex: return String(format: "#%02X%02X%02X", i[0], i[1], i[2])
        case .rgb: return "rgb(\(i[0]), \(i[1]), \(i[2]))"
        case .swift: return String(format: "Color(red: %.3f, green: %.3f, blue: %.3f)", r, g, b)
        case .hsl:
            let hi = max(r, g, b), lo = min(r, g, b), l = (hi + lo) / 2, d = hi - lo
            guard d > 0.0001 else { return "hsl(0, 0%, \(Int((l * 100).rounded()))%)" }
            let s = d / (1 - abs(2 * l - 1)), h = hi == r ? ((g - b) / d).truncatingRemainder(dividingBy: 6) : hi == g ? (b - r) / d + 2 : (r - g) / d + 4
            return "hsl(\((Int((h * 60).rounded()) + 360) % 360), \(Int((s * 100).rounded()))%, \(Int((l * 100).rounded()))%)"
        }
    }
    func pick() {
        let s = NSColorSampler(); sampler = s
        s.show { [weak self] c in
            self?.sampler = nil
            guard let c = c?.usingColorSpace(.sRGB) else { return }
            let hex = Self.write(c.redComponent, c.greenComponent, c.blueComponent, .hex)
            let store = ConfigStore.shared; Tally.shared.add(.colours)
            store.config.capture.colours = Array(([hex] + store.config.capture.colours.filter { $0 != hex }).prefix(18))
            if let t = Tone(hex: hex) { self?.copy(t) }
        }
    }
    func copy(_ t: Tone) {
        guard let c = NSColor(t.color).usingColorSpace(.sRGB) else { return }
        let s = Self.write(c.redComponent, c.greenComponent, c.blueComponent, ConfigStore.shared.config.capture.colourFormat)
        NSPasteboard.general.clearContents(); NSPasteboard.general.setString(s, forType: .string); toast("eyedropper.halffull", s)
    }
}

// MARK: - Measuring

/// The pixels of a frozen screen.
struct PixelGrid {
    let w: Int, h: Int, px: [UInt8]
    init(w: Int, h: Int, px: [UInt8]) { self.w = w; self.h = h; self.px = px }
    init?(_ i: CGImage) {
        w = i.width; h = i.height
        var b = [UInt8](repeating: 0, count: w * h * 4)
        guard b.withUnsafeMutableBytes({ p -> Bool in
            guard let c = CGContext(data: p.baseAddress, width: i.width, height: i.height, bitsPerComponent: 8, bytesPerRow: i.width * 4, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else { return false }
            c.draw(i, in: CGRect(x: 0, y: 0, width: i.width, height: i.height)); return true
        }) else { return nil }
        px = b
    }
    private func far(_ a: Int, _ b: Int, _ t: Int) -> Bool { abs(Int(px[a]) - Int(px[b])) + abs(Int(px[a + 1]) - Int(px[b + 1])) + abs(Int(px[a + 2]) - Int(px[b + 2])) > t }
    /// The empty space round a point: how far it is to the next edge each way.
    func space(_ x: Int, _ y: Int, tolerance t: Int = 24) -> CGRect? {
        guard x >= 0, y >= 0, x < w, y < h else { return nil }
        let o = (y * w + x) * 4
        var l = x, r = x, u = y, d = y
        while l > 0, !far((y * w + l - 1) * 4, o, t) { l -= 1 }
        while r < w - 1, !far((y * w + r + 1) * 4, o, t) { r += 1 }
        while u > 0, !far(((u - 1) * w + x) * 4, o, t) { u -= 1 }
        while d < h - 1, !far(((d + 1) * w + x) * 4, o, t) { d += 1 }
        return CGRect(x: l, y: u, width: r - l + 1, height: d - u + 1)
    }
}

final class Measure {
    static let shared = Measure()
    private var panels: [KeyPanel] = []
    func begin() {
        guard panels.isEmpty else { end(); return }
        guard ScreenShot.allowed else { CGRequestScreenCaptureAccess(); toast("lock.fill", "Allow Screen Recording for Tactile first"); return }
        Task { @MainActor in
            for s in NSScreen.screens {
                guard let i = await ScreenShot.take(s), let g = PixelGrid(i) else { continue }
                let p = KeyPanel.make(s.frame, level: .screenSaver); p.onEscape = { [weak self] in self?.end() }
                p.contentView = NSHostingView(rootView: MeasureView(image: i, grid: g, scale: s.backingScaleFactor, close: { [weak self] in self?.end() })); p.orderFrontRegardless(); panels.append(p)
            }
            (panels.first { $0.frame.contains(NSEvent.mouseLocation) } ?? panels.first)?.makeKey()
        }
    }
    func end() { panels.forEach { $0.orderOut(nil) }; panels = [] }
}
struct MeasureView: View {
    let image: CGImage, grid: PixelGrid, scale: CGFloat
    var close: () -> Void = {}
    @State var at: CGPoint?
    @State var drag: CGRect?
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image(decorative: image, scale: 1).resizable()
            Canvas { c, size in
                if let d = drag {
                    c.fill(Path(d), with: .color(Dawn.tangerine.opacity(0.18))); c.stroke(Path(d), with: .color(Dawn.tangerine), lineWidth: 1.5)
                    tag(c, "\(Int(d.width * scale)) × \(Int(d.height * scale))", CGPoint(x: d.midX, y: d.maxY + 20))
                } else if let p = at, let s = grid.space(Int(p.x * scale), Int(p.y * scale)) {
                    let r = CGRect(x: s.minX / scale, y: s.minY / scale, width: s.width / scale, height: s.height / scale)
                    c.stroke(Path { $0.move(to: CGPoint(x: r.minX, y: p.y)); $0.addLine(to: CGPoint(x: r.maxX, y: p.y)); $0.move(to: CGPoint(x: p.x, y: r.minY)); $0.addLine(to: CGPoint(x: p.x, y: r.maxY)) }, with: .color(Dawn.tangerine), lineWidth: 1.5)
                    for e in [CGPoint(x: r.minX, y: p.y), CGPoint(x: r.maxX, y: p.y)] { c.stroke(Path { $0.move(to: CGPoint(x: e.x, y: e.y - 6)); $0.addLine(to: CGPoint(x: e.x, y: e.y + 6)) }, with: .color(Dawn.tangerine), lineWidth: 1.5) }
                    for e in [CGPoint(x: p.x, y: r.minY), CGPoint(x: p.x, y: r.maxY)] { c.stroke(Path { $0.move(to: CGPoint(x: e.x - 6, y: e.y)); $0.addLine(to: CGPoint(x: e.x + 6, y: e.y)) }, with: .color(Dawn.tangerine), lineWidth: 1.5) }
                    tag(c, "\(Int(s.width)) × \(Int(s.height))", CGPoint(x: min(p.x + 62, size.width - 60), y: min(p.y + 24, size.height - 20)))
                }
            }
        }
        .contentShape(Rectangle())
        .onContinuousHover { if case .active(let p) = $0 { at = p } }
        .gesture(DragGesture(minimumDistance: 3).onChanged { g in let a = g.startLocation, b = g.location; drag = CGRect(x: min(a.x, b.x), y: min(a.y, b.y), width: abs(a.x - b.x), height: abs(a.y - b.y)) })
        .simultaneousGesture(TapGesture().onEnded { if drag != nil { drag = nil } else { close() } })
        .ignoresSafeArea()
    }
    private func tag(_ c: GraphicsContext, _ s: String, _ p: CGPoint) {
        let t = c.resolve(Text(s).font(.system(size: 12, weight: .bold)).monospacedDigit().foregroundStyle(Dawn.mark)), z = t.measure(in: CGSize(width: 300, height: 40)), r = CGRect(x: p.x - z.width / 2 - 9, y: p.y - z.height / 2 - 4, width: z.width + 18, height: z.height + 8)
        c.fill(Path(roundedRect: r, cornerRadius: r.height / 2), with: .color(Dawn.tangerine)); c.draw(t, at: p)
    }
}

final class Ruler {
    static let shared = Ruler()
    private var panel: KeyPanel?
    private var tall = false
    func toggle() { if let p = panel { p.orderOut(nil); panel = nil } else { show() } }
    private func show() {
        let s = NSScreen.main?.visibleFrame ?? .zero, old = panel?.frame
        let size = tall ? NSSize(width: 62, height: min(760, s.height * 0.8)) : NSSize(width: min(900, s.width * 0.7), height: 62)
        panel?.orderOut(nil)
        let p = KeyPanel.make(NSRect(origin: NSPoint(x: old?.minX ?? s.midX - size.width / 2, y: old.map { $0.maxY - size.height } ?? s.midY), size: size), level: .floating)
        p.isMovableByWindowBackground = true; p.hasShadow = true; p.onEscape = { [weak self] in self?.toggle() }
        p.contentView = NSHostingView(rootView: RulerView(tall: tall, turn: { [weak self] in self?.tall.toggle(); self?.show() }, close: { [weak self] in self?.toggle() }))
        p.orderFrontRegardless(); panel = p
    }
}
struct RulerView: View {
    let tall: Bool
    var turn: () -> Void = {}, close: () -> Void = {}
    var body: some View {
        Canvas { c, s in
            let n = tall ? s.height : s.width
            for x in stride(from: CGFloat(0), to: n, by: 5) {
                let big = Int(x) % 100 == 0, l: CGFloat = big ? 24 : Int(x) % 50 == 0 ? 17 : Int(x) % 10 == 0 ? 11 : 6
                c.fill(Path(tall ? CGRect(x: 0, y: x, width: l, height: 1) : CGRect(x: x, y: 0, width: 1, height: l)), with: .color(Dawn.mark.opacity(big ? 0.9 : 0.5)))
                if big, x > 0 { c.draw(Text("\(Int(x))").font(.system(size: 10, weight: .bold)).foregroundStyle(Dawn.mark), at: tall ? CGPoint(x: 38, y: x) : CGPoint(x: x, y: 33)) }
            }
        }
        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Dawn.amber.gradient)).clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(alignment: tall ? .bottom : .bottomTrailing) {
            HStack(spacing: 2) { b("rotate.right", "Turn", turn); b("xmark", "Close", close) }.padding(4)
        }
    }
    private func b(_ s: String, _ n: String, _ r: @escaping () -> Void) -> some View { Button(action: r) { Image(systemName: s).font(.system(size: 10, weight: .black)).foregroundStyle(Dawn.mark).frame(width: 22, height: 20).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel(n) }
}

// MARK: - QR codes

struct FoundCode: Identifiable, Equatable {
    let id = UUID()
    let text: String, kind: String
    static func == (a: Self, b: Self) -> Bool { a.text == b.text }
    /// What it is, in words, and where it goes.
    var story: (title: String, detail: String, symbol: String, link: URL?) {
        if text.uppercased().hasPrefix("WIFI:") {
            let f = Self.wifi(text); return ("Wi‑Fi: \(f["S"] ?? "")", f["P"].map { "Password: \($0)" } ?? "No password", "wifi", nil)
        }
        if let u = URL(string: text), let s = u.scheme?.lowercased() {
            if s == "http" || s == "https" { return (u.host ?? text, text, "link", u) }
            if s == "mailto" { return ("Email", String(text.dropFirst(7)), "envelope.fill", u) }
            if s == "tel" { return ("Phone", String(text.dropFirst(4)), "phone.fill", u) }
        }
        if text.uppercased().hasPrefix("BEGIN:VCARD") { return ("Contact card", text.components(separatedBy: .newlines).first { $0.uppercased().hasPrefix("FN") }.map { String($0.split(separator: ":", maxSplits: 1).last ?? "") } ?? "", "person.crop.circle.fill", nil) }
        return (kind == "QR" ? "Text" : "Barcode", text, kind == "QR" ? "text.alignleft" : "barcode", nil)
    }
    /// `WIFI:T:WPA;S:name;P:pass\;word;;`
    static func wifi(_ s: String) -> [String: String] {
        var out: [String: String] = [:], part = "", parts: [String] = [], esc = false
        for c in s.dropFirst(5) { if esc { part.append(c); esc = false } else if c == "\\" { esc = true } else if c == ";" { parts.append(part); part = "" } else { part.append(c) } }
        for p in parts { if let i = p.firstIndex(of: ":") { out[String(p[..<i]).uppercased()] = String(p[p.index(after: i)...]) } }
        return out
    }
}
final class CodeReader: ObservableObject {
    static let shared = CodeReader()
    @Published var codes: [FoundCode] = []
    @Published var from = ""
    @Published private(set) var watching = false

    static func read(_ i: CGImage) -> [FoundCode] { let r = VNDetectBarcodesRequest(); try? VNImageRequestHandler(cgImage: i).perform([r]); return pick(r) }
    private static func pick(_ r: VNDetectBarcodesRequest) -> [FoundCode] {
        var seen = Set<String>()
        return (r.results ?? []).compactMap { o in guard let t = o.payloadStringValue, seen.insert(t).inserted else { return nil }; return FoundCode(text: t, kind: o.symbology == .qr ? "QR" : "Bar") }
    }
    func found(_ l: [FoundCode], from f: String) {
        guard !l.isEmpty else { toast("qrcode", "No code found"); return }
        codes = l; from = f; toast("qrcode", l[0].story.title); MainWindow.shared.show(.scanner)
    }
    func open(_ urls: [URL]) {
        for u in urls { let l = Scanner.pictures(u).flatMap(Self.read); if !l.isEmpty { codes = l; from = u.lastPathComponent; return } }
        toast("qrcode", "No code found")
    }
    func watch(_ on: Bool) {
        guard on != watching else { return }
        watching = on
        guard on else { CameraHub.shared.removeAnalyzer("codes"); return }
        CameraHub.shared.addAnalyzer("codes", fps: 5) { [weak self] px in
            let r = VNDetectBarcodesRequest(); try? VNImageRequestHandler(cvPixelBuffer: px).perform([r]); let l = Self.pick(r)
            guard !l.isEmpty else { return }
            DispatchQueue.main.async { guard let self, self.watching else { return }; self.codes = l; self.from = "the camera"; Haptics.medium(); self.watch(false) }
        }
    }
}

// MARK: - Documents

final class Scanner: ObservableObject {
    static let shared = Scanner()
    enum Ink: String, CaseIterable, Identifiable { case colour, grey, blackAndWhite; var id: String { rawValue }; var label: String { self == .blackAndWhite ? "Black & white" : self == .grey ? "Grey" : "Colour" } }
    struct Sheet: Identifiable { let id = UUID(); var raw: CGImage; var ink = Ink.colour; var turn = 0 }
    @Published var pages: [Sheet] = []
    @Published var ink = Ink.colour { didSet { for i in pages.indices { pages[i].ink = ink } } }
    @Published private(set) var live = false
    /// Corners of the paper in the camera's picture: top left, top right, bottom right, bottom left.
    @Published var corners: [CGPoint]?
    private var steady = 0, last: [CGPoint]?, wantShot = false
    @Published var auto = true
    private static let ci = CIContext()

    static func pictures(_ u: URL) -> [CGImage] {
        if u.pathExtension.lowercased() == "pdf", let d = CGPDFDocument(u as CFURL) {
            return (1...max(d.numberOfPages, 1)).prefix(60).compactMap { n in d.page(at: n).flatMap { draw($0, 200) } }
        }
        guard let s = CGImageSourceCreateWithURL(u as CFURL, nil) else { return [] }
        let o = [kCGImageSourceCreateThumbnailFromImageAlways: true, kCGImageSourceCreateThumbnailWithTransform: true, kCGImageSourceThumbnailMaxPixelSize: 4000] as CFDictionary
        return CGImageSourceCreateThumbnailAtIndex(s, 0, o).map { [$0] } ?? []
    }
    static func draw(_ p: CGPDFPage, _ dpi: CGFloat) -> CGImage? {
        let b = p.getBoxRect(.cropBox), turned = p.rotationAngle % 180 != 0, k = dpi / 72, w = Int((turned ? b.height : b.width) * k), h = Int((turned ? b.width : b.height) * k)
        guard w > 0, h > 0, w * h < 120_000_000, let c = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else { return nil }
        c.setFillColor(.white); c.fill(CGRect(x: 0, y: 0, width: w, height: h)); c.scaleBy(x: k, y: k)
        c.concatenate(p.getDrawingTransform(.cropBox, rect: CGRect(x: 0, y: 0, width: CGFloat(w) / k, height: CGFloat(h) / k), rotate: 0, preserveAspectRatio: true)); c.drawPDFPage(p); return c.makeImage()
    }

    static func find(_ h: VNImageRequestHandler) -> [CGPoint]? {
        let r = VNDetectDocumentSegmentationRequest(); try? h.perform([r])
        guard let o = r.results?.first, o.confidence > 0.6 else { return nil }
        let l = [o.topLeft, o.topRight, o.bottomRight, o.bottomLeft]
        return area(l) > 0.08 ? l : nil
    }
    static func area(_ p: [CGPoint]) -> CGFloat { var s: CGFloat = 0; for i in p.indices { let a = p[i], b = p[(i + 1) % p.count]; s += a.x * b.y - b.x * a.y }; return abs(s) / 2 }
    /// Cuts the paper out and stands it up straight.
    static func flatten(_ i: CIImage, _ p: [CGPoint]) -> CGImage? {
        let e = i.extent; func v(_ q: CGPoint) -> CIVector { CIVector(x: e.minX + q.x * e.width, y: e.minY + q.y * e.height) }
        let o = i.applyingFilter("CIPerspectiveCorrection", parameters: ["inputTopLeft": v(p[0]), "inputTopRight": v(p[1]), "inputBottomRight": v(p[2]), "inputBottomLeft": v(p[3])])
        return ci.createCGImage(o, from: o.extent)
    }
    static func clean(_ s: Sheet) -> CGImage {
        var i = CIImage(cgImage: s.raw)
        if s.turn % 4 != 0 { i = i.transformed(by: CGAffineTransform(rotationAngle: -.pi / 2 * CGFloat(s.turn % 4))); i = i.transformed(by: CGAffineTransform(translationX: -i.extent.minX, y: -i.extent.minY)) }
        switch s.ink {
        case .colour: i = i.applyingFilter("CIDocumentEnhancer", parameters: ["inputAmount": 0.6])
        case .grey: i = i.applyingFilter("CIDocumentEnhancer", parameters: ["inputAmount": 0.8]).applyingFilter("CIPhotoEffectMono")
        case .blackAndWhite: i = i.applyingFilter("CIDocumentEnhancer", parameters: ["inputAmount": 1.0]).applyingFilter("CIColorControls", parameters: ["inputSaturation": 0, "inputContrast": 2.2, "inputBrightness": 0.12])
        }
        return ci.createCGImage(i, from: i.extent) ?? s.raw
    }
    func add(_ urls: [URL]) {
        DispatchQueue.global(qos: .userInitiated).async {
            let new = urls.flatMap { u in Self.pictures(u).map { i -> CGImage in
                if u.pathExtension.lowercased() == "pdf" { return i }
                return Self.find(VNImageRequestHandler(cgImage: i)).flatMap { Self.flatten(CIImage(cgImage: i), $0) } ?? i
            } }
            DispatchQueue.main.async { self.pages += new.map { Sheet(raw: $0, ink: self.ink) }; if new.isEmpty { toast("doc.viewfinder.fill", "Nothing to scan in there") } }
        }
    }
    func camera(_ on: Bool) {
        guard on != live else { return }
        live = on; corners = nil; steady = 0; last = nil
        CameraHub.shared.sharp("scan", on)
        guard on else { CameraHub.shared.removeAnalyzer("scan"); return }
        CameraHub.shared.addAnalyzer("scan", fps: 6) { [weak self] px in
            guard let self else { return }
            let l = Self.find(VNImageRequestHandler(cvPixelBuffer: px))
            if let l, let o = self.last, zip(l, o).allSatisfy({ hypot($0.x - $1.x, $0.y - $1.y) < 0.02 }) { self.steady += 1 } else { self.steady = 0 }
            self.last = l
            let shoot = self.wantShot || (self.auto && self.steady == 8)
            if shoot { self.wantShot = false; let ci = CIImage(cvPixelBuffer: px), cut = l.flatMap { Self.flatten(ci, $0) } ?? Self.ci.createCGImage(ci, from: ci.extent)
                if let cut { DispatchQueue.main.async { self.pages.append(Sheet(raw: cut, ink: self.ink)); Haptics.strong(); NSSound(named: "Pop")?.play() } } }
            DispatchQueue.main.async { if self.live { self.corners = l } }
        }
    }
    func shoot() { wantShot = true }

    /// One PDF, A4 wide, with words that can be searched.
    static func pdf(_ sheets: [Sheet], words: Bool = true) -> Data? {
        let d = NSMutableData()
        guard let k = CGDataConsumer(data: d), let c = CGContext(consumer: k, mediaBox: nil, nil) else { return nil }
        for s in sheets {
            let i = clean(s), w: CGFloat = 595, h = w * CGFloat(i.height) / CGFloat(i.width); var box = CGRect(x: 0, y: 0, width: w, height: h)
            c.beginPage(mediaBox: &box)
            if let j = NSBitmapImageRep(cgImage: i).representation(using: .jpeg, properties: [.compressionFactor: 0.75]), let p = CGDataProvider(data: j as CFData), let q = CGImage(jpegDataProviderSource: p, decode: nil, shouldInterpolate: true, intent: .defaultIntent) { c.draw(q, in: box) } else { c.draw(i, in: box) }
            if words {
                c.setTextDrawingMode(.invisible)
                for t in TextReader.read(i) {
                    let f = CTFontCreateWithName("Helvetica" as CFString, max(t.box.height * h * 0.8, 1), nil), l = CTLineCreateWithAttributedString(NSAttributedString(string: t.text, attributes: [.font: f]))
                    let wide = CTLineGetTypographicBounds(l, nil, nil, nil); guard wide > 0 else { continue }
                    c.saveGState(); c.translateBy(x: t.box.minX * w, y: t.box.minY * h + t.box.height * h * 0.2); c.scaleBy(x: t.box.width * w / wide, y: 1); c.textPosition = .zero; CTLineDraw(l, c); c.restoreGState()
                }
            }
            c.endPage()
        }
        c.closePDF(); return d as Data
    }
    func save() {
        let p = NSSavePanel(); p.allowedContentTypes = [.pdf]; p.nameFieldStringValue = "Scan.pdf"
        guard p.runModal() == .OK, let u = p.url else { return }
        let l = pages
        DispatchQueue.global(qos: .userInitiated).async { let ok = Self.pdf(l).map { (try? $0.write(to: u)) != nil } ?? false; DispatchQueue.main.async { toast(ok ? "checkmark.circle.fill" : "xmark.circle.fill", ok ? "Saved \(u.lastPathComponent)" : "Couldn't save it") } }
    }
}

struct ScannerPage: View {
    @ObservedObject private var scan = Scanner.shared
    @ObservedObject private var codes = CodeReader.shared
    @State private var over = false
    var body: some View {
        PageForm(heroHeight: scan.live || codes.watching ? 330 : 190, wide: 680) {
            if scan.live || codes.watching {
                HStack(spacing: 18) {
                    CameraPreview(session: CameraHub.shared.session).aspectRatio(4 / 3, contentMode: .fit)
                        .overlay { GeometryReader { g in if let c = scan.corners { Path { p in p.addLines(c.map { CGPoint(x: (1 - $0.x) * g.size.width, y: (1 - $0.y) * g.size.height) }); p.closeSubpath() }.fill(Dawn.tangerine.opacity(0.25)).overlay(Path { p in p.addLines(c.map { CGPoint(x: (1 - $0.x) * g.size.width, y: (1 - $0.y) * g.size.height) }); p.closeSubpath() }.stroke(Dawn.tangerine, lineWidth: 3)) } } }
                        .clipShape(RoundedRectangle(cornerRadius: corner(16), style: .continuous))
                    VStack(alignment: .leading, spacing: 10) {
                        Text(codes.watching ? "Show it a code" : scan.corners == nil ? "Hold up the paper" : "Hold still").font(.giant(26))
                        if scan.live { HeroButton(title: "Take it", symbol: "camera.fill", main: true) { scan.shoot() }; Toggle("Take it by itself", isOn: $scan.auto).toggleStyle(.switch).controlSize(.small).font(.system(size: 12, weight: .medium)) }
                        HeroButton(title: "Stop the camera", symbol: "stop.fill") { scan.camera(false); codes.watch(false) }
                    }
                    .frame(width: 200)
                }
            } else {
                HeroLine(title: over ? "Drop them here" : "Drop pictures or PDFs", line: "") {
                    VStack(alignment: .trailing, spacing: 8) {
                        HStack(spacing: 8) { HeroButton(title: "Scan paper", symbol: "doc.viewfinder.fill", main: true) { scan.camera(true) }; HeroButton(title: "Upload", symbol: "square.and.arrow.up") { choose { scan.add($0) } } }.fixedSize()
                        HStack(spacing: 8) { HeroButton(title: "Read a code", symbol: "qrcode.viewfinder") { codes.watch(true) }; HeroButton(title: "Upload", symbol: "square.and.arrow.up") { choose { codes.open($0) } } }.fixedSize()
                        HeroButton(title: "Code on the screen", symbol: "display") { ActionRunner.run(PadAction(.scanCode)) }.fixedSize()
                    }
                }
            }
        } content: {
            if !codes.codes.isEmpty {
                Section("Codes from \(codes.from)") {
                    ForEach(codes.codes) { c in
                        let s = c.story
                        HStack(spacing: 12) {
                            Image(systemName: s.symbol).font(.system(size: 17, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 28)
                            VStack(alignment: .leading, spacing: 2) { Text(s.title).font(.system(size: 14, weight: .bold)); Text(s.detail).font(.system(size: 12)).foregroundStyle(.secondary).lineLimit(2).textSelection(.enabled) }
                            Spacer()
                            Button("Copy") { NSPasteboard.general.clearContents(); NSPasteboard.general.setString(FoundCode.wifi(c.text)["P"] ?? c.text, forType: .string); toast("doc.on.doc.fill", "Copied") }
                            if let l = s.link { Button("Open") { NSWorkspace.shared.open(l) } }
                        }
                    }
                }
            }
            Section(scan.pages.isEmpty ? "Pages" : "\(scan.pages.count) \(scan.pages.count == 1 ? "page" : "pages")") {
                Picker("Ink", selection: $scan.ink) { ForEach(Scanner.Ink.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                if scan.pages.isEmpty { Text("Nothing scanned yet").foregroundStyle(.secondary) } else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) { ForEach(scan.pages) { p in SheetView(sheet: p, turn: { if let i = scan.pages.firstIndex(where: { $0.id == p.id }) { scan.pages[i].turn += 1 } }, drop: { scan.pages.removeAll { $0.id == p.id } }) } }.padding(.vertical, 8)
                    }
                    HStack { Button("Save as PDF…") { scan.save() }; Button("Copy the text") { let l = scan.pages.map(Scanner.clean); DispatchQueue.global().async { let t = l.map { TextReader.text(TextReader.read($0)) }.joined(separator: "\n\n"); DispatchQueue.main.async { NSPasteboard.general.clearContents(); NSPasteboard.general.setString(t, forType: .string); toast("text.viewfinder", "Copied") } } }; Spacer(); Button("Start over") { scan.pages = [] } }
                }
            }
        }
        .dropDestination(for: URL.self) { u, _ in
            var rest: [URL] = []
            for x in u { let l = Scanner.pictures(x).prefix(3).flatMap(CodeReader.read); if l.isEmpty { rest.append(x) } else { codes.codes = l; codes.from = x.lastPathComponent } }
            if !rest.isEmpty { scan.add(rest) }
            return true
        } isTargeted: { over = $0 }
        .onDisappear { scan.camera(false); codes.watch(false) }
    }
    private func choose(_ f: @escaping ([URL]) -> Void) {
        let p = NSOpenPanel(); p.allowedContentTypes = [.image, .pdf]; p.allowsMultipleSelection = true
        if p.runModal() == .OK { f(p.urls) }
    }
}
private struct SheetView: View {
    let sheet: Scanner.Sheet
    let turn: () -> Void, drop: () -> Void
    @State private var image: CGImage?
    var body: some View {
        VStack(spacing: 6) {
            Group { if let i = image { Image(decorative: i, scale: 1).resizable().aspectRatio(contentMode: .fit) } else { Color.white } }.frame(width: 130, height: 172)
                .background(.white).clipShape(RoundedRectangle(cornerRadius: 6)).shadow(color: .black.opacity(0.2), radius: 6, y: 3)
            HStack(spacing: 12) { Button(action: turn) { Image(systemName: "rotate.right") }.accessibilityLabel("Turn"); Button(action: drop) { Image(systemName: "trash") }.accessibilityLabel("Remove") }.buttonStyle(.plain).foregroundStyle(.secondary)
        }
        .task(id: "\(sheet.ink)\(sheet.turn)") { let s = sheet; image = await Task.detached { Scanner.clean(s) }.value }
    }
}

// MARK: - Teleprompter

final class Prompter: ObservableObject {
    static let shared = Prompter()
    @Published private(set) var on = false
    @Published var playing = false { didSet { playing ? tick() : timer?.invalidate() } }
    @Published var offset = 0.0
    @Published var tall = 1.0
    private var panel: KeyPanel?
    private var timer: Timer?
    private var c: PrompterConfig { ConfigStore.shared.config.prompter }

    func toggle() { on ? hide() : show() }
    func show() {
        guard let s = builtInScreen ?? NSScreen.main else { return }
        let size = NSSize(width: c.width, height: c.height), top = s.safeAreaInsets.top > 0 ? s.safeAreaInsets.top : 0
        let p = KeyPanel.make(NSRect(x: s.frame.midX - size.width / 2, y: s.frame.maxY - top - size.height, width: size.width, height: size.height), level: .statusBar)
        p.sharingType = c.hidden ? .none : .readOnly
        p.isMovableByWindowBackground = true; p.onEscape = { [weak self] in self?.hide() }
        p.contentView = NSHostingView(rootView: PrompterView(store: .shared)); p.orderFrontRegardless(); p.makeKey(); panel = p
        offset = 0; on = true
        if c.voice { MicMonitor.shared.retainUI(); listening = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { if self.on { self.playing = true } }
    }
    private var listening = false
    func hide() { playing = false; on = false; panel?.orderOut(nil); panel = nil; if listening { listening = false; MicMonitor.shared.releaseUI() } }
    private var spoke = 0.0
    private func tick() {
        timer?.invalidate()
        let t = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] _ in
            guard let self else { return }
            let now = CACurrentMediaTime()
            if self.c.voice { if MicMonitor.shared.level > -42 { self.spoke = now }; guard now - self.spoke < 0.6 else { return } }
            self.offset += self.c.speed / 60
            if self.offset > self.tall { self.playing = false }
        }
        RunLoop.main.add(t, forMode: .common); timer = t
    }
    func nudge(_ d: Double) { offset = min(max(0, offset + d), tall) }
}
struct PrompterView: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var p = Prompter.shared
    @State var over = false
    var body: some View {
        let c = store.config.prompter
        GeometryReader { g in
            Text(c.text).font(.system(size: c.size, weight: .bold)).lineSpacing(c.size * 0.3).foregroundStyle(.white).multilineTextAlignment(.center).frame(width: g.size.width - 56).fixedSize(horizontal: false, vertical: true)
                .background(GeometryReader { t in Color.clear.onAppear { p.tall = t.size.height }.onChange(of: t.size.height) { p.tall = $1 } })
                .frame(maxWidth: .infinity).offset(y: g.size.height * 0.32 - p.offset)
        }
        .clipped()
        .mask(LinearGradient(stops: [.init(color: .clear, location: 0), .init(color: .black, location: 0.2), .init(color: .black, location: 0.72), .init(color: .clear, location: 1)], startPoint: .top, endPoint: .bottom))
        .scaleEffect(x: c.mirrored ? -1 : 1)
        .background(UnevenRoundedRectangle(bottomLeadingRadius: 26, bottomTrailingRadius: 26, style: .continuous).fill(.black))
        .overlay(alignment: .bottom) {
            if over || !p.playing {
                HStack(spacing: 14) {
                    b("backward.fill", "Back") { p.nudge(-120) }; b(p.playing ? "pause.fill" : "play.fill", p.playing ? "Pause" : "Play") { p.playing.toggle() }; b("forward.fill", "Forward") { p.nudge(120) }
                    b("tortoise.fill", "Slower") { store.config.prompter.speed = max(8, c.speed - 5) }; b("hare.fill", "Faster") { store.config.prompter.speed = min(160, c.speed + 5) }; b("xmark", "Close") { p.hide() }
                }
                .padding(.horizontal, 14).padding(.vertical, 6).background(Pill().fill(Color(white: 0.2))).padding(.bottom, 10)
            }
        }
        .onHover { over = $0 }.onTapGesture { p.playing.toggle() }
        .background(ScrollCatcher { p.nudge(-$0) })
    }
    private func b(_ s: String, _ n: String, _ r: @escaping () -> Void) -> some View { Button(action: r) { Image(systemName: s).font(.system(size: 12, weight: .bold)).foregroundStyle(.white).frame(width: 24, height: 22).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel(n) }
}
/// Tells how far two fingers scrolled.
struct ScrollCatcher: NSViewRepresentable {
    let run: (Double) -> Void
    final class V: NSView {
        var run: ((Double) -> Void)?; private var m: Any?
        override func viewDidMoveToWindow() { if let m { NSEvent.removeMonitor(m); self.m = nil }; guard window != nil else { return }; m = NSEvent.addLocalMonitorForEvents(matching: .scrollWheel) { [weak self] e in if let s = self, e.window === s.window, s.bounds.contains(s.convert(e.locationInWindow, from: nil)) { s.run?(e.scrollingDeltaY) }; return e } }
        deinit { if let m { NSEvent.removeMonitor(m) } }
    }
    func makeNSView(context: Context) -> V { let v = V(); v.run = run; return v }
    func updateNSView(_ v: V, context: Context) { v.run = run }
}

struct PrompterPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var p = Prompter.shared
    var body: some View {
        PageForm(heroHeight: 210, wide: 680) {
            HStack(spacing: 24) {
                PrompterView(store: store).frame(width: 380, height: 160).allowsHitTesting(false)
                VStack(alignment: .leading, spacing: 10) { Text("Read without looking away").font(.giant(24)).lineLimit(2).minimumScaleFactor(0.6); HeroButton(title: p.on ? "Hide" : "Start", symbol: p.on ? "stop.fill" : "play.fill", main: true) { p.toggle() } }
            }
        } content: {
            Section("Script") {
                TextEditor(text: $store.config.prompter.text).font(.system(size: 14)).frame(minHeight: 150).scrollContentBackground(.hidden)
                LabeledContent("Length") { Text("\(words) words, about \(max(1, Int((Double(words) / 140).rounded()))) min") }
            }
            Section("Roll") {
                SliderRow(title: "Speed", value: $store.config.prompter.speed, range: 8...160)
                Toggle("Only while I speak", isOn: $store.config.prompter.voice)
                SliderRow(title: "Letters", value: $store.config.prompter.size, range: 16...56)
                SliderRow(title: "Width", value: $store.config.prompter.width, range: 320...1000)
                SliderRow(title: "Height", value: $store.config.prompter.height, range: 120...420)
            }
            Section {
                Toggle("Hide it from screen sharing and recordings", isOn: $store.config.prompter.hidden)
                Toggle("Mirrored, for a glass prompter", isOn: $store.config.prompter.mirrored)
            }
        }
    }
    private var words: Int { store.config.prompter.text.split(whereSeparator: \.isWhitespace).count }
}
