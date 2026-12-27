import SwiftUI

/// The same look as the website: tangerine, amber, cream and sky, ink type, clear glass.
public enum Dawn {
    public static let ink = Color(red: 0.043, green: 0.047, blue: 0.051)
    public static let tangerine = Color(red: 1, green: 0.353, blue: 0.122)
    public static let amber = Color(red: 1, green: 0.69, blue: 0.125)
    public static let cream = Color(red: 1, green: 0.906, blue: 0.769)
    public static let red = Color(red: 0.91, green: 0.2, blue: 0.11)
    public static let sky = Color(red: 0.16, green: 0.6, blue: 0.94)
    public static let steel = Color(red: 0.45, green: 0.49, blue: 0.53)
}

public extension Dawn {
    /// Slices of a disk, in order, so neighbours never look alike.
    static func slice(_ i: Int, onInk: Bool = true) -> Color {
        [tangerine, amber, sky, onInk ? cream : ink, red, steel, Color(red: 0.55, green: 0.8, blue: 1), Color(red: 1, green: 0.6, blue: 0.42), Color(white: onInk ? 0.75 : 0.6)][i % 9]
    }
}

public extension Font {
    /// The voice of Tactile: very heavy, very wide.
    static func giant(_ size: CGFloat) -> Font { .system(size: size, weight: .black).width(.expanded) }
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
