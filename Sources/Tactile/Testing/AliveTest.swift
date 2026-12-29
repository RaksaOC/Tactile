import AppKit
import MetalKit
import SwiftUI

/// The effects without a screen: every moment as a picture, and the promises they keep.
enum AliveTest {
    static let size = CGSize(width: 1512, height: 982), notch = CGSize(width: 190, height: 33)
    static let cards = [("launcher", CGRect(x: 446, y: 220, width: 620, height: 372)), ("pad", CGRect(x: 496, y: 590, width: 520, height: 312)), ("clipboard", CGRect(x: 90, y: 330, width: 420, height: 380))]
    static let styles = AliveStyle.allCases.filter { $0 != .symbiote }
    static func body(_ s: AliveStyle, _ n: Int = 0, ring: Bool = false, seed: Double = 4, wild: Bool = false) -> AliveBody {
        let c = cards[n].1, y = AliveBody(s, size: size, notch: notch, card: c, frame: c.insetBy(dx: -24, dy: -24), radius: 28, ring: ring, amount: wild ? 1.4 : 1, seed: seed); y.pace = wild ? 0.6 : 1; return y
    }
    /// The panel with room around it, as its window has.
    @MainActor static func picture(_ n: Int) -> CGImage? {
        let c = cards[n].1, r = ImageRenderer(content: AliveSample(k: 2).frame(width: c.width, height: c.height).background(Color(red: 0.115, green: 0.115, blue: 0.13)).clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous)).overlay(RoundedRectangle(cornerRadius: 28, style: .continuous).strokeBorder(.white.opacity(0.14))).padding(24)); r.scale = 2; return r.cgImage
    }
    @MainActor static func desktop() -> CGImage? {
        let tone = LookBook.shared.palette
        let r = ImageRenderer(content: ZStack {
            LinearGradient(colors: [Color(red: 0.13, green: 0.14, blue: 0.19), Color(red: 0.3, green: 0.2, blue: 0.2), Color(red: 0.17, green: 0.13, blue: 0.16)], startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(RadialGradient(colors: [tone.tone.color.opacity(0.35), .clear], center: .center, startRadius: 0, endRadius: 700)).frame(width: 1400).offset(x: 500, y: 420)
            VStack(alignment: .leading, spacing: 24) { ForEach(0..<13) { i in Capsule().fill(Color.white.opacity(0.13)).frame(width: 480 + CGFloat((i * 137) % 420), height: 13) } }.padding(44).frame(width: 1080, height: 720, alignment: .topLeading).background(Color(white: 0.17)).clipShape(RoundedRectangle(cornerRadius: 16)).offset(x: -40, y: 30)
        }.frame(width: size.width, height: size.height)); r.scale = 1; return r.cgImage
    }

    /// `--alivetest DIR [strip]`: twenty moments of every effect, there and back; with `strip` four of them, for a page.
    @MainActor static func sheets(_ dir: URL, strip: Bool) {
        let p = AlivePainter.shared; guard p.ready else { print(p.problem ?? "not ready"); return }
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let desk = desktop(), space = CGColorSpace(name: CGColorSpace.sRGB)!, only = CommandLine.arguments.firstIndex(of: "--style").map { CommandLine.arguments[$0 + 1] }
        func scene(_ c: CGContext, _ r: CGRect, _ panel: CGImage?, _ card: CGRect, shown: Bool, _ over: CGImage?) {
            let k = r.width / size.width; c.saveGState(); c.clip(to: r); c.interpolationQuality = .high; if let desk { c.draw(desk, in: r) }
            func at(_ q: CGRect) -> CGRect { CGRect(x: r.minX + q.minX * k, y: r.maxY - q.maxY * k, width: q.width * k, height: q.height * k) }
            if shown, let panel { c.draw(panel, in: at(card.insetBy(dx: -24, dy: -24))) }; if let over { c.draw(over, in: r) }
            c.addPath(CGPath(roundedRect: at(CGRect(x: 661, y: -20, width: 190, height: 53)), cornerWidth: 9 * k, cornerHeight: 9 * k, transform: nil)); c.setFillColor(.black); c.fillPath(); c.restoreGState()
        }
        func write(_ c: CGContext, _ name: String) { if let i = c.makeImage(), let d = NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:]) { try? d.write(to: dir.appendingPathComponent(name + ".png")) } }
        if strip {
            for s in AliveStyle.allCases where only == nil || only == s.rawValue {
                let W = 900, H = 585, gap = 18, c = CGContext(data: nil, width: W * 4 + gap * 3, height: H, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!, n = 0, panel = picture(n), t = panel.flatMap(p.texture)
                let moments: [Float] = [.mist: [0.3, 0.5, 0.72, 1], .fold: [0.2, 0.42, 0.62, 1], .thread: [0.22, 0.46, 0.68, 1], .ribbon: [0.24, 0.44, 0.62, 1], .droplet: [0.2, 0.36, 0.56, 1], .stardust: [0.28, 0.48, 0.68, 1], .symbiote: [0.14, 0.26, 0.78, 2.6]][s]!
                for (i, m) in moments.enumerated() {
                    let r = CGRect(x: i * (W + gap), y: 0, width: W, height: H)
                    c.saveGState(); c.addPath(CGPath(roundedRect: r, cornerWidth: 20, cornerHeight: 20, transform: nil)); c.clip()
                    if s == .symbiote { let y = SymbioteBody(size: size, notch: notch, card: cards[n].1, radius: 28, route: .drop, seed: 4); for _ in 0..<Int(m * 60) { y.advance(1 / 60) }; scene(c, r, panel, cards[n].1, shown: y.shown, SymbiotePainter.shared.still(y, Alive.colours(), scale: 2)?.image) }
                    else { let y = body(s, n); while y.p < m { y.advance(1 / 240) }; if m == 1 { for _ in 0..<400 { y.advance(1 / 240) } }; scene(c, r, panel, cards[n].1, shown: y.shown, p.still(y, t, Alive.colours(), scale: 2)?.image) }
                    c.restoreGState()
                }
                write(c, "effect-" + s.rawValue)
            }
            return
        }
        var slow = 0.0
        for s in styles where only == nil || only == s.rawValue { for n in [0, 1] {
            let y = body(s, n, wild: CommandLine.arguments.contains("--wild")), panel = picture(n), t = panel.flatMap(p.texture), W = 600, H = 390, c = CGContext(data: nil, width: W * 4, height: H * 4, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!; let step = s.length * y.pace / 12
            for i in 0..<16 { if i == 15 { y.opening = false; for _ in 0..<5 { y.advance(1 / 240) }; while y.p > 0.5 { y.advance(1 / 240) } } else { for _ in 0..<8 { y.advance(step / 8) } }
                let o = p.still(y, t, Alive.colours(), scale: 2); slow = max(slow, o?.seconds ?? 0); scene(c, CGRect(x: i % 4 * W, y: (3 - i / 4) * H, width: W, height: H).insetBy(dx: 2, dy: 2), panel, cards[n].1, shown: y.shown, o?.image) }
            write(c, "\(s.rawValue)-\(n)")
        } }
        print(String(format: "a full screen takes at most %.1f ms to draw", slow * 1000))
    }

    static func run(_ check: (String, Bool, Any) -> Void) {
        MainActor.assumeIsolated { effects(check) }
        let all = Page.sections.flatMap(\.1), named = Dictionary(uniqueKeysWithValues: Page.sections.filter { !$0.0.isEmpty }.map { ($0.0, $0.1) })
        check("every page is in the sidebar once", all.count == Page.allCases.count && Set(all).count == all.count, all.count)
        check("the app's own pages together at the end", named["Settings"] == [.general, .permissions, .info, .look, .menuBar, .widgets], named["Settings"] as Any); check("alive is found on the look page", PageSearch.find("alive").first == .init(page: .look, setting: "Alive") && PageSearch.find("symbiote").first?.page == .look, PageSearch.find("alive"))
        let f = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-alive-\(UUID().uuidString).json"); defer { try? FileManager.default.removeItem(at: f) }
        func load(_ j: String) -> AliveConfig? { try? Data(j.utf8).write(to: f); return ConfigStore.load(f)?.alive }
        let old = load(#"{"symbiote":{"enabled":true,"strength":"wild","speed":"quick"}}"#); check("the old symbiote settings live on", old?.enabled == true && old?.style == .symbiote && old?.strength == .wild && old?.speed == .quick, old as Any)
        check("off stays off", load(#"{"symbiote":{"enabled":false,"strength":"calm","speed":"slow"}}"#)?.enabled == false && load("{}") == AliveConfig(), "")
        check("the new ones win", load(#"{"symbiote":{"enabled":true},"alive":{"enabled":true,"style":"mist","strength":"calm"}}"#).map { $0.style == .mist && $0.strength == .calm && $0.enabled } == true, "")
        check("nothing while pretending", !Alive.shared.on, "")
    }

    @MainActor private static func effects(_ check: (String, Bool, Any) -> Void) {
        let p = AlivePainter.shared; check("effects draw", p.ready, p.problem ?? ""); guard p.ready else { return }
        let texture = [0, 1, 2].map { picture($0).flatMap(p.texture) }, W = Int(size.width), H = Int(size.height)
        func filled(_ d: [UInt8], _ c: CGRect) -> Bool { lit(d, c.insetBy(dx: 30, dy: 5)) == 1 && lit(d, c.insetBy(dx: 5, dy: 30)) == 1 }
        func alpha(_ y: AliveBody, _ n: Int = 0) -> [UInt8] { p.still(y, texture[n])?.data ?? [] }
        func lit(_ d: [UInt8], _ r: CGRect? = nil) -> Double { let q = (r ?? CGRect(origin: .zero, size: size)).intersection(CGRect(origin: .zero, size: size)); var a = 0, b = 0; for y in stride(from: Int(q.minY), to: Int(q.maxY), by: 3) { for x in stride(from: Int(q.minX), to: Int(q.maxX), by: 3) { b += 1; if d[(y * W + x) * 4 + 3] > 10 { a += 1 } } }; return Double(a) / Double(max(b, 1)) }
        for s in styles { for n in 0..<3 {
            let name = "\(s.rawValue) \(cards[n].0)", y = body(s, n, seed: Double(n) * 17, wild: n == 2), c = cards[n].1; var shows = 0, hides = 0, t: Float = 0, at: Float = 0; y.onShow = { shows += 1; at = t }; y.onHide = { hides += 1 }
            check("\(name) starts with nothing", lit(alpha(y, n)) == 0, "")
            var middle = 0.0; while t < 2 { t += 1 / 60; y.advance(1 / 60); if middle == 0, y.p > 0.45 { middle = lit(alpha(y, n)) } }
            check("\(name) opens once", shows == 1 && y.shown && y.settled && abs(at - s.length * y.pace) < 0.06, (shows, at)); check("\(name) can be seen on the way", middle > 0.002, middle)
            let rest = lit(alpha(y, n), c.insetBy(dx: 40, dy: 40)); check("\(name) leaves the panel free", rest == 0 && (s == .thread || lit(alpha(y, n)) == 0), rest); check("\(name) rests", y.breathes == (s == .thread), "")
            // the last picture before the panel appears is the panel
            let z = body(s, n); while z.p < 1 { z.advance(1 / 60) }; let d = alpha(z, n); check("\(name) ends as the panel", filled(d, c), "")
            y.opening = false; y.advance(1 / 60); check("\(name) covers before it hides", y.shown && hides == 0 && filled(alpha(y, n), c), hides)
            t = 0; while !y.gone, t < 3 { t += 1 / 60; y.advance(1 / 60) }; check("\(name) goes home", y.gone && hides == 1 && !y.shown && t < s.length * y.pace + 0.1 && lit(alpha(y, n)) == 0, (hides, t))
        } }
        let r = body(.thread, ring: true); while r.p < 0.5 { r.advance(1 / 60) }; let half = p.still(r, nil)?.data ?? []; check("light runs round the screen", lit(half, CGRect(x: 0, y: 200, width: 24, height: 100)) > 0.3 && lit(half, CGRect(x: 200, y: 200, width: 1000, height: 500)) == 0, ""); for _ in 0..<120 { r.advance(1 / 60) }; check("and is gone", r.settled && !r.breathes && lit(p.still(r, nil)?.data ?? [255, 255, 255, 255]) == 0, "")
        // sent off and called back at any moment, in small and in large steps
        var stuck = 0, twice = 0, jumps = 0, wrong = 0, g = SystemRandomNumberGenerator()
        for n in 0..<240 { let y = body(styles[n % styles.count], n % 3, ring: n % 11 == 0, seed: Double(n), wild: n % 3 == 0); var up = false; y.onShow = { if up { twice += 1 }; up = true }; y.onHide = { if !up { twice += 1 }; up = false }
            for _ in 0..<5 { y.opening.toggle(); for _ in 0..<Int.random(in: 1...40, using: &g) { let was = y.p, dt = Float.random(in: 0.002...0.05, using: &g); y.advance(dt); if abs(y.p - was) > dt / (y.style.length * y.pace) * 1.36 + 0.001 { jumps += 1 }; let b = y.drop.blob, k = y.drop.neck; if !(b.x + b.y + b.z + b.w + k.x + k.y + k.z + k.w).isFinite || b.z < 0 || b.w < 0 { wrong += 1 } }; if y.gone { break } }
            y.opening = true; for _ in 0..<240 { y.advance(1 / 60) }; if !y.gone, !(up && y.settled) { stuck += 1 }; y.opening = false; for _ in 0..<240 { y.advance(1 / 60) }; if !y.gone || up { stuck += 1 } }
        check("effects never get stuck", stuck == 0 && twice == 0, (stuck, twice)); check("turning round never jumps", jumps == 0 && wrong == 0, (jumps, wrong))
        let q = body(.thread); for _ in 0..<120 { q.advance(1 / 60) }; q.pointer = nil; let calm = alpha(q), at = (390 * W + 1066) * 4; q.pointer = P2(1066, 390); let warm = alpha(q); check("the thread notices the pointer", Int(warm[at + 3]) > Int(calm[at + 3]) + 20, (calm[at + 3], warm[at + 3]))
        check("never too many grains", (0..<3).allSatisfy { let y = body(.stardust, $0), f = y.frame; return Double(f.width * f.height) / Double(y.grain * y.grain) < 16000 } && { let y = AliveBody(.stardust, size: size, notch: notch, card: CGRect(origin: .zero, size: size), frame: CGRect(origin: .zero, size: size), radius: 0); return Double(y.frame.width * y.frame.height) / Double(y.grain * y.grain) < 16000 }(), "")
        check("small pictures for every effect", AliveStyle.allCases.allSatisfy { AliveStage.still($0) != nil } && AliveStage.panel(AliveStage.card.size) != nil, ""); check("a real screen's height", H == 982, "")
    }
}
