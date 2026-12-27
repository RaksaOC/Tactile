import SwiftUI
@_exported import TactileKit // Dawn, Font.giant, Bytes

// MARK: - Look

/// Every step stands on its own floor.
struct Floor {
    let base: Color, a: Color, b: Color, c: Color, type: Color
    static let all: [Floor] = [
        Floor(base: Color(red: 1, green: 0.42, blue: 0.13), a: Dawn.amber, b: Dawn.cream, c: Color(red: 0.42, green: 0.77, blue: 1), type: Dawn.ink),
        Floor(base: Dawn.ink, a: Color(red: 0.75, green: 0.22, blue: 0.05), b: Color(red: 0.2, green: 0.1, blue: 0.05), c: Color(red: 0.5, green: 0.2, blue: 0.04), type: Dawn.cream),
        Floor(base: Dawn.amber, a: Color(red: 1, green: 0.82, blue: 0.4), b: Dawn.cream, c: Color(red: 1, green: 0.55, blue: 0.08), type: Dawn.ink),
        Floor(base: Color(red: 0.5, green: 0.8, blue: 1), a: .white, b: Color(red: 0.8, green: 0.93, blue: 1), c: Color(red: 0.2, green: 0.62, blue: 0.95), type: Dawn.ink),
        Floor(base: Color(red: 1, green: 0.42, blue: 0.13), a: Dawn.cream, b: Dawn.amber, c: Color(red: 0.42, green: 0.77, blue: 1), type: Dawn.ink),
    ]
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
        modifier(PanelGlass(shape: RoundedRectangle(cornerRadius: radius, style: .continuous), tint: tint))
    }
}

/// The floor under a page of the main window: its colour over cream. It stands still, so an open window costs nothing.
struct PageFloor: View {
    let tint: Color
    var body: some View {
        GeometryReader { g in
            let w = max(g.size.width, g.size.height)
            ZStack {
                Color(red: 1, green: 0.95, blue: 0.87)
                spot(tint.opacity(0.95), x: 1.02, y: -0.06, r: w * 0.52, g)
                spot(Dawn.amber.opacity(0.75), x: 0.18, y: 1.08, r: w * 0.46, g)
                spot(.white.opacity(0.9), x: 0.62, y: 0.55, r: w * 0.34, g)
                spot(tint.opacity(0.5), x: 0.02, y: 0.1, r: w * 0.36, g)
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
