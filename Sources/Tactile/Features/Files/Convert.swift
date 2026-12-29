import AppKit
import AVFoundation
import ImageIO
import PDFKit
import SwiftUI
import UniformTypeIdentifiers

/// What a file can become.
enum Target: String, CaseIterable, Identifiable {
    case jpg, png, heic, tiff, pdf, webImage, mp4, small, gif, m4a, wav, txt, docx, rtf, html, pages
    var id: String { rawValue }
    var label: String { switch self { case .webImage: return "Smaller"; case .small: return "Smaller"; case .gif: return "GIF"; case .docx: return "Word"; case .pages: return "Pictures"; case .m4a: return "M4A"; case .txt: return "Text"; default: return rawValue.uppercased() } }
    var symbol: String {
        switch self {
        case .jpg, .png, .heic, .tiff: return "photo.fill"; case .pdf: return "doc.richtext.fill"; case .webImage, .small: return "arrow.down.right.and.arrow.up.left"; case .mp4: return "film.fill"; case .gif: return "play.square.stack.fill"
        case .m4a, .wav: return "waveform"; case .txt: return "text.alignleft"; case .docx, .rtf, .html: return "doc.text.fill"; case .pages: return "photo.on.rectangle.angled"
        }
    }
    var ext: String { switch self { case .webImage: return "jpg"; case .small: return "mp4"; case .pages: return "png"; default: return rawValue } }
}
enum Kind { case picture, film, sound, paper, pdf
    static func of(_ u: URL) -> Kind? {
        guard let t = UTType(filenameExtension: u.pathExtension.lowercased()) else { return nil }
        if t.conforms(to: .pdf) { return .pdf }; if t.conforms(to: .image) { return .picture }; if t.conforms(to: .audio) { return .sound }; if t.conforms(to: .audiovisualContent) { return .film }
        return ["docx", "doc", "rtf", "rtfd", "txt", "md", "html", "htm", "odt"].contains(u.pathExtension.lowercased()) ? .paper : nil
    }
    var targets: [Target] { switch self { case .picture: return [.jpg, .png, .heic, .pdf, .webImage, .tiff, .txt]; case .film: return [.mp4, .small, .gif, .m4a]; case .sound: return [.m4a, .wav]; case .paper: return [.pdf, .docx, .txt, .rtf, .html]; case .pdf: return [.pages, .txt, .docx] } }
}

enum Converter {
    struct Failure: LocalizedError { let errorDescription: String? }
    /// Beside the original, and never over something.
    static func free(_ folder: URL, _ name: String, _ ext: String) -> URL { var u = folder.appendingPathComponent("\(name).\(ext)"), n = 2; while FileManager.default.fileExists(atPath: u.path) { u = folder.appendingPathComponent("\(name) \(n).\(ext)"); n += 1 }; return u }
    static func place(_ u: URL) -> URL { let d = u.deletingLastPathComponent(); return FileManager.default.isWritableFile(atPath: d.path) ? d : FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask)[0] }

    static func run(_ u: URL, to t: Target, folder: URL? = nil, quality q: Double, side: Double) async throws -> [URL] {
        guard let k = Kind.of(u), k.targets.contains(t) else { throw Failure(errorDescription: "\(u.lastPathComponent) can't become \(t.label)") }
        let dir = folder ?? place(u), name = u.deletingPathExtension().lastPathComponent + (t == .webImage || t == .small ? " small" : ""), out = free(dir, name, t.ext)
        switch k {
        case .picture: try picture(u, t, out, q, side)
        case .film: if t == .gif { try await gif(u, out, side) } else { try await film(u, t, out) }
        case .sound: if t == .wav { try wav(u, out) } else { try await film(u, t, out) }
        case .paper: try await MainActor.run { try paper(u, t, out) }
        case .pdf: if t == .pages { return try pages(u, dir, name) }; try await MainActor.run { try fromPDF(u, t, out) }
        }
        guard FileManager.default.fileExists(atPath: out.path) else { throw Failure(errorDescription: "\(u.lastPathComponent) didn't work") }
        return [out]
    }
    private static func picture(_ u: URL, _ t: Target, _ out: URL, _ q: Double, _ side: Double) throws {
        guard let s = CGImageSourceCreateWithURL(u as CFURL, nil), let p = CGImageSourceCopyPropertiesAtIndex(s, 0, nil) as? [CFString: Any] else { throw Failure(errorDescription: "\(u.lastPathComponent) isn't a picture I can read") }
        let w = p[kCGImagePropertyPixelWidth] as? Double ?? 0, h = p[kCGImagePropertyPixelHeight] as? Double ?? 0, limit = t == .webImage ? (side > 0 ? side : 1600) : side, big = max(w, h)
        guard let g = CGImageSourceCreateThumbnailAtIndex(s, 0, [kCGImageSourceCreateThumbnailFromImageAlways: true, kCGImageSourceCreateThumbnailWithTransform: true, kCGImageSourceThumbnailMaxPixelSize: limit > 0 ? min(limit, big) : big] as CFDictionary) else { throw Failure(errorDescription: "\(u.lastPathComponent) can't be read") }
        if t == .txt { let s = TextReader.text(TextReader.read(g)); guard !s.isEmpty else { throw Failure(errorDescription: "No text in \(u.lastPathComponent)") }; try s.write(to: out, atomically: true, encoding: .utf8); return }
        if t == .pdf { var r = CGRect(x: 0, y: 0, width: g.width, height: g.height); guard let c = CGContext(out as CFURL, mediaBox: &r, nil) else { throw Failure(errorDescription: "Can't write there") }; c.beginPDFPage(nil); c.draw(g, in: r); c.endPDFPage(); c.closePDF(); return }
        let type: UTType = t == .png ? .png : t == .heic ? .heic : t == .tiff ? .tiff : .jpeg
        guard let d = CGImageDestinationCreateWithURL(out as CFURL, type.identifier as CFString, 1, nil) else { throw Failure(errorDescription: "Can't write there") }
        // where the picture was taken stays out of the smaller one
        CGImageDestinationAddImage(d, flat(g, type == .jpeg), [kCGImageDestinationLossyCompressionQuality: t == .webImage ? min(q, 0.7) : q] as CFDictionary)
        guard CGImageDestinationFinalize(d) else { throw Failure(errorDescription: "Can't write there") }
    }
    /// JPEG knows no transparency: it would turn black.
    private static func flat(_ g: CGImage, _ need: Bool) -> CGImage {
        guard need, ![.none, .noneSkipLast, .noneSkipFirst].contains(g.alphaInfo), let c = CGContext(data: nil, width: g.width, height: g.height, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else { return g }
        let r = CGRect(x: 0, y: 0, width: g.width, height: g.height); c.setFillColor(.white); c.fill(r); c.draw(g, in: r); return c.makeImage() ?? g
    }
    private static func film(_ u: URL, _ t: Target, _ out: URL) async throws {
        let a = AVURLAsset(url: u), preset = t == .m4a ? AVAssetExportPresetAppleM4A : t == .small ? AVAssetExportPreset960x540 : AVAssetExportPresetHighestQuality
        guard let e = AVAssetExportSession(asset: a, presetName: preset) else { throw Failure(errorDescription: "\(u.lastPathComponent) can't be converted") }
        e.outputURL = out; e.outputFileType = t == .m4a ? .m4a : .mp4; e.shouldOptimizeForNetworkUse = true; await e.export()
        if e.status != .completed { try? FileManager.default.removeItem(at: out); throw Failure(errorDescription: e.error?.localizedDescription ?? "\(u.lastPathComponent) can't be converted") }
    }
    private static func gif(_ u: URL, _ out: URL, _ side: Double) async throws {
        let a = AVURLAsset(url: u), len = try await a.load(.duration).seconds, fps = 12.0, n = Int(min(len, 20) * fps)
        guard n > 0, let d = CGImageDestinationCreateWithURL(out as CFURL, UTType.gif.identifier as CFString, n, nil) else { throw Failure(errorDescription: "\(u.lastPathComponent) can't be converted") }
        let g = AVAssetImageGenerator(asset: a); g.appliesPreferredTrackTransform = true; let s = side > 0 ? min(side, 900) : 560; g.maximumSize = CGSize(width: s, height: s); g.requestedTimeToleranceBefore = CMTime(value: 1, timescale: 30); g.requestedTimeToleranceAfter = CMTime(value: 1, timescale: 30)
        CGImageDestinationSetProperties(d, [kCGImagePropertyGIFDictionary: [kCGImagePropertyGIFLoopCount: 0]] as CFDictionary)
        for i in 0..<n { let (f, _) = try await g.image(at: CMTime(seconds: Double(i) / fps, preferredTimescale: 600)); CGImageDestinationAddImage(d, f, [kCGImagePropertyGIFDictionary: [kCGImagePropertyGIFDelayTime: 1 / fps]] as CFDictionary) }
        guard CGImageDestinationFinalize(d) else { throw Failure(errorDescription: "Can't write there") }
    }
    private static func wav(_ u: URL, _ out: URL) throws {
        let f = try AVAudioFile(forReading: u), o = try AVAudioFile(forWriting: out, settings: [AVFormatIDKey: kAudioFormatLinearPCM, AVSampleRateKey: f.processingFormat.sampleRate, AVNumberOfChannelsKey: f.processingFormat.channelCount, AVLinearPCMBitDepthKey: 16, AVLinearPCMIsFloatKey: false, AVLinearPCMIsBigEndianKey: false])
        guard let b = AVAudioPCMBuffer(pcmFormat: f.processingFormat, frameCapacity: 65536) else { return }
        while f.framePosition < f.length { try f.read(into: b); if b.frameLength == 0 { break }; try o.write(from: b) }
    }
    private static func write(_ s: NSAttributedString, _ t: Target, _ out: URL) throws {
        if t == .pdf { try print(s, out); return }
        if t == .txt { try s.string.write(to: out, atomically: true, encoding: .utf8); return }
        let k: NSAttributedString.DocumentType = t == .docx ? .officeOpenXML : t == .html ? .html : .rtf
        try s.data(from: NSRange(location: 0, length: s.length), documentAttributes: [.documentType: k]).write(to: out)
    }
    private static func paper(_ u: URL, _ t: Target, _ out: URL) throws {
        let e = u.pathExtension.lowercased(), s: NSAttributedString
        if e == "txt" || e == "md" {
            let raw = try String(contentsOf: u, encoding: .utf8)
            s = NSAttributedString(string: raw, attributes: [.font: NSFont.systemFont(ofSize: 12)])
        } else if e == "html" || e == "htm" { // no pictures or scripts from the internet
            s = try NSAttributedString(data: Data(contentsOf: u), options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding: String.Encoding.utf8.rawValue, .timeout: 1.0, .webResourceLoadDelegate: NoWeb.shared], documentAttributes: nil)
        } else { s = try NSAttributedString(url: u, options: [:], documentAttributes: nil) }
        try write(s, t, out)
    }
    private final class NoWeb: NSObject { static let shared = NoWeb()
        @objc func webView(_ v: AnyObject, resource: AnyObject, willSendRequest r: NSURLRequest, redirectResponse: AnyObject?, fromDataSource: AnyObject) -> NSURLRequest? { r.url?.isFileURL == true || r.url?.scheme == "about" ? r : nil } }
    /// Lays the text out on A4 pages.
    static func print(_ s: NSAttributedString, _ out: URL) throws {
        var page = CGRect(x: 0, y: 0, width: 595, height: 842); let box = page.insetBy(dx: 57, dy: 62)
        guard let c = CGContext(out as CFURL, mediaBox: &page, nil) else { throw Failure(errorDescription: "Can't write there") }
        let m = NSMutableAttributedString(attributedString: s); m.enumerateAttribute(.foregroundColor, in: NSRange(location: 0, length: m.length)) { v, r, _ in if v == nil { m.addAttribute(.foregroundColor, value: NSColor.black, range: r) } }
        let st = NSTextStorage(attributedString: m), l = NSLayoutManager(); st.addLayoutManager(l); var done = 0
        repeat {
            let k = NSTextContainer(size: box.size); k.lineFragmentPadding = 0; l.addTextContainer(k); let r = l.glyphRange(for: k)
            c.beginPDFPage(nil); c.translateBy(x: 0, y: page.height); c.scaleBy(x: 1, y: -1)
            NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(cgContext: c, flipped: true); l.drawBackground(forGlyphRange: r, at: box.origin); l.drawGlyphs(forGlyphRange: r, at: box.origin); NSGraphicsContext.restoreGraphicsState(); c.endPDFPage()
            if r.length == 0 { break }; done = NSMaxRange(r)
        } while done < l.numberOfGlyphs
        c.closePDF()
    }
    private static func pages(_ u: URL, _ dir: URL, _ name: String) throws -> [URL] {
        guard let d = PDFDocument(url: u), !d.isLocked, d.pageCount > 0 else { throw Failure(errorDescription: "\(u.lastPathComponent) can't be opened") }
        let f = d.pageCount == 1 ? dir : { () -> URL in var x = dir.appendingPathComponent(name + " pages"), n = 2; while FileManager.default.fileExists(atPath: x.path) { x = dir.appendingPathComponent(name + " pages \(n)"); n += 1 }; return x }()
        try FileManager.default.createDirectory(at: f, withIntermediateDirectories: true); var out: [URL] = []
        for i in 0..<min(d.pageCount, 500) { guard let p = d.page(at: i) else { continue }; let b = p.bounds(for: .cropBox), k = min(2.5, 6000 / max(b.width, b.height)), t = p.thumbnail(of: NSSize(width: b.width * k, height: b.height * k), for: .cropBox)
            if let r = t.tiffRepresentation.flatMap(NSBitmapImageRep.init(data:))?.representation(using: .png, properties: [:]) { let o = free(f, d.pageCount == 1 ? name : String(format: "%@ %02d", name, i + 1), "png"); try r.write(to: o); out.append(o) } }
        return d.pageCount == 1 ? out : [f]
    }
    private static func fromPDF(_ u: URL, _ t: Target, _ out: URL) throws {
        guard let d = PDFDocument(url: u), !d.isLocked else { throw Failure(errorDescription: "\(u.lastPathComponent) can't be opened") }
        let s = NSMutableAttributedString(); for i in 0..<d.pageCount { if let a = d.page(at: i)?.attributedString { s.append(a); s.append(NSAttributedString(string: "\n\n")) } }
        guard s.string.contains(where: { !$0.isWhitespace }) else { throw Failure(errorDescription: "\(u.lastPathComponent) has only pictures of text") }
        try write(s, t, out)
    }
}

final class ConvertModel: ObservableObject {
    static let shared = ConvertModel()
    @Published private(set) var files: [URL] = []
    @Published private(set) var busy: Target?
    @Published private(set) var part = 0.0
    @Published private(set) var made: [URL] = []
    @Published private(set) var note: String?
    var targets: [Target] {
        let k = files.compactMap(Kind.of); guard let f = k.first else { return [] }
        return f.targets.filter { t in k.allSatisfy { $0.targets.contains(t) } }
    }
    func take(_ l: [URL]) { let ok = l.filter { Kind.of($0) != nil }; made = []; note = ok.isEmpty && !l.isEmpty ? "I don't know that kind of file" : nil; if !ok.isEmpty { files = ok } }
    func clear() { files = []; made = []; note = nil }
    func run(_ t: Target) {
        guard busy == nil else { return }
        busy = t; part = 0; made = []; note = nil; let l = files, c = ConfigStore.shared.config.tools
        Task {
            var out: [URL] = [], bad: String?
            for (i, u) in l.enumerated() { do { out += try await Converter.run(u, to: t, quality: c.convertQuality, side: c.convertMaxSide) } catch { bad = error.localizedDescription }; let p = Double(i + 1) / Double(l.count); await MainActor.run { withAnimation { self.part = p } } }
            let o = out, b = bad; await MainActor.run { self.busy = nil; self.made = o; self.note = b; if !o.isEmpty { Haptics.medium(); Tally.shared.add(.converted, o.count) } }
        }
    }
    func demo(_ l: [URL], made m: [URL] = []) { files = l; made = m }
}
func dropFiles(_ p: [NSItemProvider], _ done: @escaping ([URL]) -> Void) -> Bool {
    let g = DispatchGroup(), lock = NSLock(); var l: [(Int, URL)] = []
    for (i, x) in p.enumerated() where x.canLoadObject(ofClass: URL.self) { g.enter(); _ = x.loadObject(ofClass: URL.self) { u, _ in if let u, u.isFileURL { lock.lock(); l.append((i, u)); lock.unlock() }; g.leave() } }
    g.notify(queue: .main) { done(l.sorted { $0.0 < $1.0 }.map(\.1)) }; return true
}
struct ConvertBlock: View {
    @ObservedObject private var m = ConvertModel.shared
    var ink = Color.white
    @State private var over = false
    var body: some View {
        VStack(spacing: 10) {
            if m.files.isEmpty {
                VStack(spacing: 8) { Image(systemName: "arrow.triangle.2.circlepath").font(.system(size: 28, weight: .bold)); Text(m.note ?? "Drop a file to convert it").font(.system(size: 13, weight: .bold)) }.opacity(over ? 1 : 0.65).frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [7, 6])).opacity(over ? 0.9 : 0.3))
            } else {
                HStack(spacing: 10) {
                    ForEach(m.files.prefix(3), id: \.self) { u in Image(nsImage: NSWorkspace.shared.icon(forFile: u.path)).resizable().frame(width: 34, height: 34) }
                    Text(m.files.count == 1 ? m.files[0].lastPathComponent : "\(m.files.count) files").font(.system(size: 13, weight: .bold)).lineLimit(1).truncationMode(.middle); Spacer(minLength: 4)
                    Button { m.clear() } label: { Image(systemName: "xmark").font(.system(size: 11, weight: .black)).frame(width: 24, height: 24).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel("Clear")
                }
                if !m.made.isEmpty {
                    HStack(spacing: 10) {
                        ForEach(m.made.prefix(3), id: \.self) { u in Image(nsImage: NSWorkspace.shared.icon(forFile: u.path)).resizable().frame(width: 44, height: 44).onDrag { NSItemProvider(contentsOf: u) ?? NSItemProvider() } }
                        VStack(alignment: .leading) { Text("Done").font(.system(size: 14, weight: .heavy)); Text(m.made.count == 1 ? m.made[0].lastPathComponent : "\(m.made.count) new files").font(.system(size: 12)).lineLimit(1).truncationMode(.middle).opacity(0.7) }
                        Spacer(minLength: 4); Button("Show") { NSWorkspace.shared.activateFileViewerSelecting(m.made) }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark))
                    }
                }
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 74), spacing: 7)], spacing: 7) {
                    ForEach(m.targets) { t in
                        Button { m.run(t) } label: { VStack(spacing: 4) { if m.busy == t { ProgressView(value: m.part).progressViewStyle(.circular).controlSize(.small) } else { Image(systemName: t.symbol).font(.system(size: 14, weight: .bold)) }; Text(t.label).font(.system(size: 11, weight: .bold)) }.frame(maxWidth: .infinity).frame(height: 46).background(RoundedRectangle(cornerRadius: 11, style: .continuous).fill(ink.opacity(0.1))).contentShape(Rectangle()) }.buttonStyle(PressableButtonStyle()).disabled(m.busy != nil)
                    }
                }
                if let n = m.note { Text(n).font(.system(size: 12, weight: .medium)).foregroundStyle(Dawn.red).lineLimit(2) }
                Spacer(minLength: 0)
            }
        }
        .foregroundStyle(ink).contentShape(Rectangle()).onDrop(of: [.fileURL], isTargeted: $over) { dropFiles($0) { m.take($0) } }
    }
}
struct ConvertPage: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        PageForm(heroHeight: 230) { ConvertBlock().padding(6) } content: {
            Section {
                HStack { Text("Choose files instead of dropping them"); Spacer(); Button("Choose…") { let p = NSOpenPanel(); p.allowsMultipleSelection = true; if p.runModal() == .OK { ConvertModel.shared.take(p.urls) } } }
                SliderRow(title: "Quality", value: $store.config.tools.convertQuality, range: 0.3...1) { "\(Int($0 * 100))%" }
                Picker("Longest side of pictures", selection: $store.config.tools.convertMaxSide) { Text("As it is").tag(0.0); ForEach([800.0, 1200, 1600, 2400, 4000], id: \.self) { Text("\(Int($0)) px").tag($0) } }
            }
        }
    }
}
