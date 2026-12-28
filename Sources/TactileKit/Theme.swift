import AppKit
import Observation
import SwiftUI

// MARK: - What the person picks

public struct Theme: Codable, Equatable {
    public enum Source: String, Codable, CaseIterable, Identifiable { case preset, system, wallpaper, custom; public var id: String { rawValue }
        public var label: String { switch self { case .preset: return "Tactile"; case .system: return "Mac accent"; case .wallpaper: return "Desktop picture"; case .custom: return "Custom" } } }
    public enum Surface: String, Codable, CaseIterable, Identifiable { case ink, glass, sharp; public var id: String { rawValue }
        public var label: String { rawValue.capitalized } }
    public enum Contrast: String, Codable, CaseIterable, Identifiable { case soft, normal, strong; public var id: String { rawValue }
        public var label: String { rawValue.capitalized } }
    public enum Mode: String, Codable, CaseIterable, Identifiable { case bright, dark, system; public var id: String { rawValue }
        public var label: String { self == .system ? "Like the Mac" : rawValue.capitalized } }
    public enum Ground: String, Codable, CaseIterable, Identifiable { case glow, flat, plain; public var id: String { rawValue }
        public var label: String { rawValue.capitalized } }
    public enum Lettering: String, Codable, CaseIterable, Identifiable { case wide, plain, round, slim, mono; public var id: String { rawValue }
        public var label: String { rawValue.capitalized } }

    public var source: Source = .preset
    public var preset = "dawn"
    public var custom = "#FF5A1F"
    public var surface: Surface = .ink
    /// 0 is square, 1 is how Tactile was drawn.
    public var corners = 1.0
    public var contrast: Contrast = .normal
    public var mode: Mode = .bright
    public var ground: Ground = .glow
    public var type: Lettering = .wide
    /// Every tool in the main colour instead of its own.
    public var oneColour = false
    public var compact = false
    public init() {}

    public static let presets: [(id: String, name: String, hex: String)] = [
        ("dawn", "Dawn", "#FF5A1F"), ("ember", "Ember", "#E0352B"), ("rose", "Rose", "#F23D7C"), ("grape", "Grape", "#7D4DF2"), ("cobalt", "Cobalt", "#2B62F5"),
        ("lagoon", "Lagoon", "#0896B4"), ("fern", "Fern", "#1E9E58"), ("citrus", "Citrus", "#F0B400"), ("cocoa", "Cocoa", "#9C5F40"), ("ash", "Ash", "#6C737C"),
    ]
}

// MARK: - Colour sums

/// A colour as numbers.
public struct Tone: Equatable {
    public var r, g, b: Double
    public init(_ r: Double, _ g: Double, _ b: Double) { self.r = r; self.g = g; self.b = b }
    public init(_ c: Color) { self.init(NSColor(c)) }
    public init(_ c: NSColor) { let n = c.usingColorSpace(.sRGB) ?? .orange; self.init(Double(n.redComponent), Double(n.greenComponent), Double(n.blueComponent)) }
    public init?(hex: String) {
        let h = hex.trimmingCharacters(in: CharacterSet(charactersIn: "# \n"))
        guard h.count == 6, h.allSatisfy(\.isHexDigit), let v = UInt32(h, radix: 16) else { return nil }
        self.init(Double(v >> 16 & 255) / 255, Double(v >> 8 & 255) / 255, Double(v & 255) / 255)
    }
    /// Hue in degrees, the rest 0…1.
    public init(h: Double, s: Double, v: Double) {
        let h = (h.truncatingRemainder(dividingBy: 360) + 360).truncatingRemainder(dividingBy: 360) / 60, s = min(max(s, 0), 1), v = min(max(v, 0), 1)
        let c = v * s, x = c * (1 - abs(h.truncatingRemainder(dividingBy: 2) - 1)), m = v - c
        let t: (Double, Double, Double) = h < 1 ? (c, x, 0) : h < 2 ? (x, c, 0) : h < 3 ? (0, c, x) : h < 4 ? (0, x, c) : h < 5 ? (x, 0, c) : (c, 0, x)
        self.init(t.0 + m, t.1 + m, t.2 + m)
    }
    public var hsv: (h: Double, s: Double, v: Double) {
        let hi = max(r, g, b), lo = min(r, g, b), d = hi - lo
        guard d > 0.0001 else { return (0, 0, hi) }
        let h = hi == r ? (g - b) / d : hi == g ? (b - r) / d + 2 : (r - g) / d + 4
        return ((h * 60 + 360).truncatingRemainder(dividingBy: 360), d / hi, hi)
    }
    public var hex: String { String(format: "#%02X%02X%02X", Int((min(max(r, 0), 1) * 255).rounded()), Int((min(max(g, 0), 1) * 255).rounded()), Int((min(max(b, 0), 1) * 255).rounded())) }
    /// How bright it looks, 0…1.
    public var light: Double {
        func l(_ c: Double) -> Double { c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
        return 0.2126 * l(r) + 0.7152 * l(g) + 0.0722 * l(b)
    }
    public func mix(_ o: Tone, _ k: Double) -> Tone { Tone(r + (o.r - r) * k, g + (o.g - g) * k, b + (o.b - b) * k) }
    public var color: Color { Color(red: r, green: g, blue: b) }
}

/// Everything that is worked out from one colour.
public struct Palette: Equatable {
    public var main, second, third, pale, deep, ink, slab, control: Color
    public var tone: Tone

    public init(_ t: Tone, contrast: Theme.Contrast = .normal, dark: Bool = false) {
        tone = t
        let own = t.hex == "#FF5A1F", (h, s, v) = t.hsv, grey = s < 0.12
        var ink = Tone(0.043, 0.047, 0.051)
        if own { // Dawn is drawn by hand
            main = Color(red: 1, green: 0.353, blue: 0.122); second = Color(red: 1, green: 0.69, blue: 0.125)
            third = Color(red: 0.16, green: 0.6, blue: 0.94); pale = Color(red: 1, green: 0.906, blue: 0.769); deep = Color(red: 0.91, green: 0.2, blue: 0.11)
        } else {
            main = t.color
            second = grey ? Tone(h: h, s: s, v: 0.8).color : Tone(h: h + 26, s: s * 0.82, v: max(v, 0.96)).color
            third = grey ? Tone(h: h, s: s, v: 0.45).color : Tone(h: h + 188, s: min(s, 0.8), v: 0.88).color
            pale = Tone(h: h + 14, s: grey ? 0.02 : 0.2, v: 1).color
            deep = Tone(h: h - 10, s: min(s * 1.08, 1), v: v * 0.82).color
            if !grey { ink = Tone(h: h, s: 0.3, v: 0.062) }
        }
        self.ink = ink.color
        let lift = dark ? 0.085 : 0.0
        slab = (contrast == .strong ? Tone(0, 0, 0) : ink.mix(Tone(1, 1, 1), lift + (contrast == .soft ? 0.1 : 0))).color
        var c = t; var n = 0
        while c.light > 0.42, n < 20 { c = c.mix(Tone(0, 0, 0), 0.06); n += 1 }
        control = own ? main : c.color
    }
}

// MARK: - The live look

/// Holds the look. It is observable, so views that read a colour redraw when it changes.
@Observable public final class LookBook {
    public static let shared = LookBook()
    public private(set) var theme = Theme()
    public private(set) var palette = Palette(Tone(hex: "#FF5A1F")!)
    public private(set) var dark = false

    public func apply(_ t: Theme, tone: Tone, dark d: Bool) {
        if t != theme { theme = t }
        if d != dark { dark = d }
        let p = Palette(tone, contrast: t.contrast, dark: d)
        if p != palette { palette = p }
    }
    public func apply(hex: String) { if let t = Tone(hex: hex) { apply(theme, tone: t, dark: dark) } }
}

/// A corner, as round as the look wants it.
public func corner(_ r: CGFloat) -> CGFloat { r * CGFloat(LookBook.shared.theme.corners) }

/// A capsule that turns square with the look.
public struct Pill: InsettableShape {
    var inset: CGFloat = 0
    public init() {}
    public func path(in rect: CGRect) -> Path {
        let r = rect.insetBy(dx: inset, dy: inset)
        guard r.width > 0, r.height > 0 else { return Path() }
        return Path(roundedRect: r, cornerRadius: min(r.width, r.height) / 2 * min(corner(1), 1), style: .continuous)
    }
    public func inset(by a: CGFloat) -> Pill { var p = self; p.inset += a; return p }
}

public extension Color {
    /// See-through white that listens to the contrast setting.
    func faint(_ o: Double) -> Color {
        switch LookBook.shared.theme.contrast { case .soft: return opacity(o * 0.9); case .normal: return opacity(o); case .strong: return opacity(min(1, o + 0.25)) }
    }
}
