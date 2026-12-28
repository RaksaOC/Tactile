import CoreGraphics
import Foundation
import simd

/// The ways a panel can come and go, from quiet to showy.
enum AliveStyle: String, Codable, CaseIterable, Identifiable {
    case mist, fold, thread, ribbon, droplet, stardust, symbiote
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    /// Seconds from nothing to all of it, at normal speed.
    var length: Float { switch self { case .mist: return 0.42; case .fold: return 0.62; case .thread: return 0.72; case .ribbon: return 0.62; case .droplet: return 0.8; case .stardust: return 0.9; case .symbiote: return 1.3 } }
    /// The moment that says most about it, for a picture.
    var moment: Float { switch self { case .mist: return 0.46; case .fold: return 0.6; case .thread: return 0.6; case .ribbon: return 0.52; case .droplet: return 0.4; case .stardust: return 0.56; case .symbiote: return 0.5 } }
}

struct AliveConfig: Codable, Equatable {
    enum Strength: String, Codable, CaseIterable, Identifiable { case calm, normal, wild; var id: String { rawValue }; var amount: Double { self == .calm ? 0.7 : self == .normal ? 1 : 1.4 } }
    enum Speed: String, Codable, CaseIterable, Identifiable { case slow, normal, quick; var id: String { rawValue }; var factor: Double { self == .slow ? 1.6 : self == .normal ? 1 : 0.6 } }
    var enabled = false
    var style = AliveStyle.symbiote
    var strength: Strength = .normal
    var speed: Speed = .normal
}

/// Something that brings a panel in and takes it away again. It can be turned round at any moment.
protocol AliveActor: AnyObject {
    var size: P2 { get }
    var card: CGRect { get set }
    /// The panel's whole window, with the room around the card.
    var frame: CGRect { get set }
    var opening: Bool { get set }
    var pointer: P2? { get set }
    var pace: Float { get set }
    var shown: Bool { get }
    var gone: Bool { get }
    var settled: Bool { get }
    var isRing: Bool { get }
    /// Goes on moving a little while the panel is open.
    var breathes: Bool { get }
    var onShow: (() -> Void)? { get set }
    var onHide: (() -> Void)? { get set }
    func advance(_ dt: Float)
}
extension AliveActor {
    var near: Bool { pointer.map { abs(CGFloat($0.x) - card.midX) < card.width / 2 + 120 && abs(CGFloat($0.y) - card.midY) < card.height / 2 + 120 } ?? false }
}

/// Every effect but the symbiote is a picture of the panel at a place between nothing (0) and there (1), so turning round never jumps.
final class AliveBody: AliveActor {
    let style: AliveStyle, size: P2, notch: P2, radius: Float, amount: Float, seed: Float, isRing: Bool
    var card: CGRect, frame: CGRect, opening = true, pointer: P2?, pace: Float = 1
    /// How long the picture stays over the panel while that appears.
    var linger: Float = 0.09
    private(set) var p: Float = 0, veil: Float = 1, clock: Float = 0, shown = false, gone = false
    private var held: Float = 0, ticks = 0
    var onShow: (() -> Void)?, onHide: (() -> Void)?

    init(_ style: AliveStyle, size: CGSize, notch: CGSize, card: CGRect, frame: CGRect, radius: Double, ring: Bool = false, amount: Double = 1, seed: Double = 0) {
        self.style = ring ? .thread : style; self.size = P2(Float(size.width), Float(size.height)); self.notch = P2(Float(notch.width), Float(notch.height)); isRing = ring
        self.card = ring ? CGRect(origin: .zero, size: size).insetBy(dx: 9, dy: 9) : card; self.frame = ring ? CGRect(origin: .zero, size: size) : frame; self.radius = ring ? 16 : Float(radius); self.amount = Float(amount); self.seed = Float(seed)
    }
    var breathes: Bool { style == .thread && !isRing }
    var settled: Bool { opening && p == 1 && veil == 0 }
    /// Panels low on the screen come up from below where that is the natural way.
    var below: Bool { card.midY > CGFloat(size.y) * 0.62 }

    func advance(_ dt: Float) {
        guard !gone else { return }
        clock += dt; let t = dt / max(style.length * pace, 0.02)
        if opening {
            ticks = 0; p = min(p + t, 1)
            guard p == 1 else { veil = 1; return }
            if !shown { shown = true; held = 0; onShow?() }
            held += dt; if held > linger { veil = max(veil - dt / 0.12, 0) }
        } else {
            veil = 1; held = 0
            if shown { ticks += 1; if ticks > 2 { shown = false; onHide?() }; return } // the picture first, then the panel goes
            p = max(p - t * 1.35, 0); if p == 0 { gone = true }
        }
    }

    // MARK: The drop

    static func ease(_ t: Float) -> Float { let t = min(max(t, 0), 1); return t * t * (3 - 2 * t) }
    /// Past the end and back, and exactly 1 at 1.
    static func spring(_ s: Float, _ freq: Float, _ damp: Float) -> Float { let s = min(max(s, 0), 1); return simd_mix(1 - exp(-damp * s) * cos(freq * s), 1, ease((s - 0.75) / 0.25)) }

    /// The falling drop: middle and halves, then neck, softness, corner and wobble, then how much of the panel can be seen in it.
    var drop: (blob: SIMD4<Float>, neck: SIMD4<Float>, clear: Float) {
        let r: Float = 24 * (0.75 + 0.25 * amount), c = P2(Float(card.midX), Float(card.midY)), h = P2(max(Float(card.width) / 2, 4), max(Float(card.height) / 2, 4))
        let grow = Self.ease(p / 0.2), f = min(max((p - 0.13) / 0.35, 0), 1), s = min(max((p - 0.43) / 0.57, 0), 1), stretch = sin(f * .pi)
        let y = simd_mix(notch.y - r + grow * r * 1.35, c.y, pow(f, 1.8)), x = simd_mix(size.x / 2, c.x, Self.ease(f))
        let a = max(simd_mix(r * grow * (1 - 0.32 * stretch) + 2, h.x, Self.spring(s, 9, 5.5)), 3), b = max(simd_mix(r * grow * (1 + 0.8 * stretch) + 2, h.y, Self.spring((s - 0.05) / 0.95, 8, 4.6)), 3)
        return (SIMD4(x, y, a, b), SIMD4(11 * grow * (1 - Self.ease((p - 0.2) / 0.17)), 1 + 26 * (1 - Self.ease((p - 0.3) / 0.15)), min(simd_mix(min(a, b), radius, Self.ease(s * 1.6)), min(a, b)), 7 * amount * sin(min(s * 1.25, 1) * .pi) * exp(-s * 2)), Self.ease((s - 0.3) / 0.45))
    }
    /// The size of a grain, so that there are never too many.
    var grain: Float { max(4.5, sqrt(Float(frame.width * frame.height) / 15000)) }
}

extension SymbioteBody: AliveActor {
    var isRing: Bool { route == .ring }
    var breathes: Bool { route != .ring }
}
