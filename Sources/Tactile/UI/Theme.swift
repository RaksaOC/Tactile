import SwiftUI
@_exported import TactileKit // Dawn, Font.giant, Bytes

// MARK: - Look

/// Every step stands on its own floor.
struct Floor {
    let base: Color, a: Color, b: Color, c: Color, type: Color
    private static let dawn: [Floor] = [
        Floor(base: Color(red: 1, green: 0.42, blue: 0.13), a: Dawn.amber, b: Dawn.cream, c: Color(red: 0.42, green: 0.77, blue: 1), type: Dawn.ink),
        Floor(base: Dawn.ink, a: Color(red: 0.75, green: 0.22, blue: 0.05), b: Color(red: 0.2, green: 0.1, blue: 0.05), c: Color(red: 0.5, green: 0.2, blue: 0.04), type: Dawn.cream),
        Floor(base: Dawn.amber, a: Color(red: 1, green: 0.82, blue: 0.4), b: Dawn.cream, c: Color(red: 1, green: 0.55, blue: 0.08), type: Dawn.ink),
        Floor(base: Color(red: 0.5, green: 0.8, blue: 1), a: .white, b: Color(red: 0.8, green: 0.93, blue: 1), c: Color(red: 0.2, green: 0.62, blue: 0.95), type: Dawn.ink),
        Floor(base: Color(red: 1, green: 0.42, blue: 0.13), a: Dawn.cream, b: Dawn.amber, c: Color(red: 0.42, green: 0.77, blue: 1), type: Dawn.ink),
    ]
    /// Dawn is drawn by hand; the others are worked out from their colour.
    static var all: [Floor] {
        let p = LookBook.shared.palette
        if p.tone.hex == "#FF5A1F" { return dawn }
        let type = Dawn.on(p.main)
        return [
            Floor(base: p.main, a: p.second, b: p.pale, c: p.third, type: type),
            Floor(base: p.ink, a: p.deep.opacity(0.8), b: p.deep.opacity(0.25), c: p.deep.opacity(0.5), type: p.pale),
            Floor(base: p.second, a: p.pale, b: p.pale, c: p.main.opacity(0.6), type: p.ink),
            Floor(base: p.third, a: .white, b: p.pale, c: p.third, type: Dawn.on(p.third)),
            Floor(base: p.main, a: p.pale, b: p.second, c: p.third, type: type),
        ]
    }
    static func at(_ i: Int) -> Floor { all[min(max(i, 0), all.count - 1)] }
}

/// Glass: the system's own where there is one, a drawn one elsewhere (and in screenshots, which cannot capture it).
struct Glass<S: InsettableShape>: ViewModifier {
    let shape: S
    var fill: Double = 0.3
    static var drawn: Bool { CommandLine.arguments.contains("--screenshots") }
    @ViewBuilder func body(content: Content) -> some View {
        if #available(macOS 26, *), !Self.drawn {
            content.glassEffect(.clear.tint(.white.opacity(fill * 0.5)), in: shape)
        } else {
            content
                .background(shape.fill(LinearGradient(colors: [.white.opacity(fill + 0.12), .white.opacity(fill * 0.6)], startPoint: .top, endPoint: .bottom)))
                .overlay(shape.strokeBorder(LinearGradient(colors: [.white.opacity(0.9), .white.opacity(0.15), .white.opacity(0.45)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1.2))
        }
    }
}

/// What a floating panel is made of: the system's Liquid Glass (macOS 26 and later), its older blur before that.
/// The panel's window must be clear; the glass picks up whatever is behind it.
struct PanelGlass<S: InsettableShape>: ViewModifier {
    let shape: S
    var tint: Color?
    @ViewBuilder func body(content: Content) -> some View {
        if #available(macOS 26, *), !Glass<S>.drawn {
            content.clipShape(shape).glassEffect(.regular.tint(tint), in: shape)
        } else {
            content
                .background { ZStack { VisualEffect(); tint ?? .clear } }
                .clipShape(shape)
                .overlay(shape.strokeBorder(Color.white.opacity(0.14)))
        }
    }
}

extension View {
    func panelGlass(_ radius: CGFloat, tint: Color? = nil) -> some View {
        modifier(PanelGlass(shape: RoundedRectangle(cornerRadius: corner(radius), style: .continuous), tint: tint)).background(CardProbe(radius: corner(radius)))
    }
}

/// The dark cards: solid ink, dark glass, or ink with a hard edge.
struct Slab: ViewModifier {
    let radius: CGFloat
    func body(content: Content) -> some View {
        let t = LookBook.shared.theme, shape = RoundedRectangle(cornerRadius: corner(radius), style: .continuous)
        let line = t.contrast == .strong ? 0.4 : LookBook.shared.dark ? 0.13 : 0.08
        switch t.surface {
        case .ink:
            content.background(shape.fill(Dawn.slab)).overlay(shape.strokeBorder(.white.opacity(line)).allowsHitTesting(false)).clipShape(shape)
        case .glass:
            glass(content, shape, t.contrast == .strong ? 0.82 : t.contrast == .soft ? 0.5 : 0.64)
        case .sharp:
            content.background(shape.fill(Dawn.slab)).clipShape(shape)
                .overlay(shape.strokeBorder(LookBook.shared.dark ? Dawn.tangerine : Dawn.ink, lineWidth: 2).allowsHitTesting(false))
                .background(shape.fill(LookBook.shared.dark ? Dawn.tangerine.opacity(0.45) : Dawn.ink.opacity(0.3)).offset(x: 5, y: 5))
        }
    }
    @ViewBuilder private func glass(_ content: Content, _ shape: RoundedRectangle, _ depth: Double) -> some View {
        if #available(macOS 26, *), !Glass<RoundedRectangle>.drawn {
            content.clipShape(shape).glassEffect(.regular.tint(Dawn.ink.opacity(depth)), in: shape)
        } else {
            content.clipShape(shape).background(shape.fill(LinearGradient(colors: [Dawn.ink.opacity(depth - 0.06), Dawn.ink.opacity(depth + 0.1)], startPoint: .top, endPoint: .bottom)))
                .overlay(shape.strokeBorder(LinearGradient(colors: [.white.opacity(0.7), .white.opacity(0.08), .white.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1.2).allowsHitTesting(false))
        }
    }
}

extension View {
    func slab(_ radius: CGFloat) -> some View { modifier(Slab(radius: radius)) }
}

/// The floor under a page of the main window: its colour over cream, or over ink. It stands still, so an open window costs nothing.
struct PageFloor: View {
    let tint: Color
    /// Dark whatever the look says.
    var night = false
    var body: some View {
        let look = LookBook.shared, dark = look.dark || night, t = Tone(tint)
        let paper = look.palette.tone.hex == "#FF5A1F" ? Tone(1, 0.95, 0.87) : Tone(1, 1, 1).mix(look.palette.tone, 0.09), dusk = Tone(0.055, 0.057, 0.062).mix(look.palette.tone, 0.05)
        GeometryReader { g in
            let w = max(g.size.width, g.size.height)
            ZStack {
                switch look.theme.ground {
                case .flat: (dark ? dusk.mix(t, 0.22) : Tone(1, 1, 1).mix(t, 0.62)).color
                case .plain: (dark ? dusk : paper).color
                case .glow:
                    (dark ? dusk : paper).color
                    if dark {
                        spot(tint.opacity(0.42), x: 1.02, y: -0.06, r: w * 0.55, g)
                        spot(Dawn.amber.opacity(0.16), x: 0.18, y: 1.08, r: w * 0.46, g)
                        spot(tint.opacity(0.16), x: 0.02, y: 0.1, r: w * 0.36, g)
                    } else {
                        spot(tint.opacity(0.95), x: 1.02, y: -0.06, r: w * 0.52, g)
                        spot(Dawn.amber.opacity(0.75), x: 0.18, y: 1.08, r: w * 0.46, g)
                        spot(.white.opacity(0.9), x: 0.62, y: 0.55, r: w * 0.34, g)
                        spot(tint.opacity(0.5), x: 0.02, y: 0.1, r: w * 0.36, g)
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
    private func spot(_ c: Color, x: Double, y: Double, r: CGFloat, _ g: GeometryProxy) -> some View {
        Circle().fill(RadialGradient(colors: [c, c.opacity(0.5), c.opacity(0)], center: .center, startRadius: 0, endRadius: r))
            .frame(width: r * 2, height: r * 2).position(x: g.size.width * x, y: g.size.height * y)
    }
}

extension View {
    /// A grouped form that lets the floor through.
    func tactileForm() -> some View { formStyle(.grouped).scrollContentBackground(.hidden) }
}
