import SwiftUI

/// The same look as the website: tangerine, amber, cream and sky, ink type, clear glass.
/// The colours of Tactile. They come from the look the person picked, so any view that reads one follows it.
public enum Dawn {
    private static var p: Palette { LookBook.shared.palette }
    public static var ink: Color { p.ink }
    public static var tangerine: Color { p.main }
    public static var amber: Color { p.second }
    public static var cream: Color { p.pale }
    public static var sky: Color { p.third }
    /// Goes with the main colour. `red` always means danger.
    public static var deep: Color { p.deep }
    public static let red = Color(red: 0.91, green: 0.2, blue: 0.11)
    public static let steel = Color(red: 0.45, green: 0.49, blue: 0.53)

    /// Words that stand on the floor.
    public static var text: Color { LookBook.shared.dark ? Color(white: 0.96) : p.ink }
    /// Rows and cards that let the floor through.
    public static var row: Color {
        let t = LookBook.shared.theme
        if LookBook.shared.dark { return .white.opacity(t.contrast == .strong ? 0.04 : t.contrast == .soft ? 0.1 : 0.075) }
        return .white.opacity(t.contrast == .strong ? 0.92 : t.contrast == .soft ? 0.42 : 0.55)
    }
    /// The dark cards.
    public static var slab: Color { p.slab }
    /// The main colour, dark enough for white words on a button.
    public static var control: Color { p.control }
    /// Words on the main colour. Dawn wears ink there.
    public static var mark: Color { p.tone.hex == "#FF5A1F" ? p.ink : on(p.main) }
    /// White or ink, whichever reads on `c`.
    public static func on(_ c: Color) -> Color { Tone(c).light > 0.42 ? p.ink : .white }
}

public extension Dawn {
    /// Slices of a disk, in order, so neighbours never look alike.
    static func slice(_ i: Int, onInk: Bool = true) -> Color {
        [tangerine, amber, sky, onInk ? cream : ink, red, steel, Color(red: 0.55, green: 0.8, blue: 1), Color(red: 1, green: 0.6, blue: 0.42), Color(white: onInk ? 0.75 : 0.6)][i % 9]
    }
}

public extension Font {
    /// The voice of Tactile: very heavy, very wide.
    static func giant(_ size: CGFloat) -> Font {
        switch LookBook.shared.theme.type {
        case .wide: return .system(size: size, weight: .black).width(.expanded)
        case .plain: return .system(size: size, weight: .bold)
        case .round: return .system(size: size, weight: .heavy, design: .rounded)
        case .slim: return .system(size: size, weight: .heavy).width(.condensed)
        case .mono: return .system(size: size * 0.86, weight: .bold, design: .monospaced)
        }
    }
}

/// Bytes the way Finder writes them, split so the number can be set large.
public enum Bytes {
    public static func split(_ b: Double) -> (String, String) {
        let units = ["B", "KB", "MB", "GB", "TB"]
        var v = max(b, 0), i = 0
        while v >= 999.5, i < units.count - 1 { v /= 1000; i += 1 }
        return (String(format: v < 10 && i > 2 ? "%.1f" : "%.0f", v), units[i])
    }
    public static func text(_ b: Double) -> String { let s = split(b); return "\(s.0) \(s.1)" }
}
