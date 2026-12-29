import SwiftUI

// MARK: - What it can look like

/// How the notch is cut. Any shape goes with any finish.
enum NotchForm: String, Codable, CaseIterable, Identifiable {
    case notch, island, boxes, bubbles, drops, drawer
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
    /// Hangs free, under the edge of the screen.
    var floats: Bool { self == .island || self == .boxes || self == .bubbles }
    /// Every block has a box of its own.
    var split: Bool { self == .boxes || self == .drops }
    /// One body when open, with everything in it.
    var whole: Bool { self == .notch || self == .island || self == .drawer }
}

/// What the notch is made of.
enum NotchFinish: String, Codable, CaseIterable, Identifiable {
    case black, glass, smoke, clear, tactile, night, paper, pop, neon, cover
    var id: String { rawValue }
    var label: String { self == .cover ? "Album cover" : rawValue.capitalized }
    /// Dark letters on it.
    var light: Bool { switch self { case .glass, .paper, .pop: return true; case .tactile: return !LookBook.shared.dark; default: return false } }
}

/// Which screen has the notch.
enum NotchPlace: String, Codable, CaseIterable, Identifiable {
    case auto, main, pointer
    var id: String { rawValue }
    var label: String { switch self { case .auto: return "MacBook's own notch first"; case .main: return "Main display"; case .pointer: return "Where the pointer is" } }
}

extension ShapeStyle where Self == Color {
    /// White on a dark finish, ink on a light one.
    static var lit: Color { notchInk }
}
extension Color {
    /// Amber that can be read on a light finish too.
    static let notchAmber = Color(nsColor: NSColor(name: nil) { $0.bestMatch(from: [.aqua, .darkAqua]) == .aqua ? NSColor(srgbRed: 0.72, green: 0.33, blue: 0, alpha: 1) : NSColor(Dawn.amber) })
}
private let notchInk = Color(nsColor: NSColor(name: nil) { $0.bestMatch(from: [.aqua, .darkAqua]) == .aqua ? NSColor(srgbRed: 0.07, green: 0.07, blue: 0.08, alpha: 1) : .white })

// MARK: - Shape

/// Flares into the edge of the screen (`topRadius`), or is round all over (`round`).
struct NotchShape: Shape {
    var topRadius: CGFloat
    var bottomRadius: CGFloat
    var round: CGFloat = 0

    var animatableData: AnimatablePair<CGFloat, AnimatablePair<CGFloat, CGFloat>> {
        get { .init(topRadius, .init(bottomRadius, round)) }
        set { topRadius = newValue.first; bottomRadius = newValue.second.first; round = newValue.second.second }
    }

    func path(in r: CGRect) -> Path {
        if round > 0.5 {
            let k = r.insetBy(dx: topRadius, dy: 0), most = max(min(k.width, k.height) / 2, 0), u = min(round, most), b = min(bottomRadius, most)
            return UnevenRoundedRectangle(topLeadingRadius: u, bottomLeadingRadius: b, bottomTrailingRadius: b, topTrailingRadius: u, style: (u + b) * 1.3 > min(k.width, k.height) ? .circular : .continuous).path(in: k) // smooth corners need more room than round ones
        }
        let t = topRadius, b = min(bottomRadius, (r.height - t) / 1.0, (r.width - 2 * t) / 2)
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addQuadCurve(to: CGPoint(x: r.minX + t, y: r.minY + t), control: CGPoint(x: r.minX + t, y: r.minY))
        p.addLine(to: CGPoint(x: r.minX + t, y: r.maxY - b))
        p.addQuadCurve(to: CGPoint(x: r.minX + t + b, y: r.maxY), control: CGPoint(x: r.minX + t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t - b, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.maxX - t, y: r.maxY - b), control: CGPoint(x: r.maxX - t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t, y: r.minY + t))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.minY), control: CGPoint(x: r.maxX - t, y: r.minY))
        p.closeSubpath()
        return p
    }
}

/// Cuts only when there is one body to cut to.
struct NotchCut: Shape {
    var shape: NotchShape
    var on: Bool
    var animatableData: NotchShape.AnimatableData { get { shape.animatableData } set { shape.animatableData = newValue } }
    func path(in r: CGRect) -> Path { on ? shape.path(in: r) : Path(r.insetBy(dx: -400, dy: -400)) }
}

// MARK: - Skin

struct NotchSkin<S: Shape>: View {
    let shape: S
    let finish: NotchFinish
    /// Off the edge of the screen, so it has a shadow and an edge.
    var lifted = true
    var hot = false
    /// Drawn glass, for small pictures.
    var still = false
    @ObservedObject private var player = NowPlaying.shared

    var body: some View {
        base
            .overlay { shape.stroke(hot ? Dawn.tangerine : edge, lineWidth: hot ? 2 : line) }
            .background { if finish == .pop { shape.fill(Dawn.tangerine).offset(x: lifted ? 5 : 2, y: lifted ? 5 : 2) } }
            .shadow(color: glow, radius: finish == .neon ? 12 : 18, y: finish == .neon ? 0 : 8)
    }

    private var line: CGFloat { finish == .pop || finish == .neon ? (lifted ? 2 : 1.5) : 1 }
    private var edge: Color {
        switch finish {
        case .pop: return Color(red: 0.07, green: 0.07, blue: 0.08)
        case .neon: return Dawn.tangerine
        case .black: return .white.opacity(lifted ? 0.08 : 0)
        case .glass, .smoke, .clear: return .white.opacity(real ? 0 : 0.45)
        case .paper: return .black.opacity(0.07)
        default: return .white.opacity(finish.light ? 0.5 : 0.12)
        }
    }
    private var glow: Color {
        if finish == .neon { return Dawn.tangerine.opacity(lifted ? 0.6 : 0.45) }
        guard lifted, finish != .pop, !(real && [.glass, .smoke, .clear].contains(finish)) else { return .clear }
        return .black.opacity(finish.light ? 0.25 : 0.55)
    }
    private var real: Bool { if #available(macOS 26, *) { return !still }; return false }

    @ViewBuilder private var base: some View {
        switch finish {
        case .black, .neon: shape.fill(.black)
        case .glass: glass(.white.opacity(0.42))
        case .smoke: glass(Color(red: 0.06, green: 0.06, blue: 0.08).opacity(0.62)).overlay { shape.fill(Color(red: 0.05, green: 0.05, blue: 0.07).opacity(still ? 0.1 : 0.5)) }
        case .clear: glass(.black.opacity(0.16), clear: true)
        case .tactile: PageFloor(tint: Dawn.tangerine).clipShape(shape)
        case .night: PageFloor(tint: Dawn.tangerine, night: true).clipShape(shape)
        case .paper: shape.fill(Color(red: 1, green: 0.985, blue: 0.96))
        case .pop: shape.fill(Dawn.amber.mix(.white, 0.55))
        case .cover:
            Color.black.overlay {
                if let a = player.artwork { Image(nsImage: a).resizable().scaledToFill().blur(radius: 26, opaque: true).saturation(1.3) } else { PageFloor(tint: Dawn.tangerine, night: true) }
            }
            .overlay(.black.opacity(0.42)).clipShape(shape)
        }
    }

    @ViewBuilder private func glass(_ tint: Color, clear: Bool = false) -> some View {
        if #available(macOS 26, *), !still {
            Color.clear.glassEffect((clear ? SwiftUI.Glass.clear : .regular).tint(tint), in: shape)
        } else if still {
            shape.fill(tint.opacity(1)).opacity(0.75)
        } else {
            VisualEffect().overlay(tint).clipShape(shape)
        }
    }
}

private extension Color {
    func mix(_ c: Color, _ k: Double) -> Color { Tone(self).mix(Tone(c), k).color }
}

extension View {
    /// A piece of the notch on its own.
    func notchPiece(_ radius: CGFloat, _ finish: NotchFinish) -> some View {
        background { NotchSkin(shape: RoundedRectangle(cornerRadius: corner(radius), style: .continuous), finish: finish) }
    }
}

// MARK: - Where everything sits

private struct WingSkinKey: EnvironmentKey { static let defaultValue: NotchFinish? = nil }
extension EnvironmentValues {
    /// Set when the two sides of the closed notch are boxes of their own.
    var wingSkin: NotchFinish? { get { self[WingSkinKey.self] } set { self[WingSkinKey.self] = newValue } }
}

/// Sizes and places, worked out from the shape, the screen's notch and whether it is open.
struct NotchFrame: Equatable {
    var form: NotchForm, real: Bool, open: Bool, notch: CGSize
    static let gap: CGFloat = 6, bubble: CGFloat = 38

    /// Around a real notch a closed one has nowhere to float: it goes back to being the notch.
    var loose: Bool { form.floats && (open || !real) }
    /// What the contents leave free in the middle.
    var seat: CGSize {
        guard loose else { return notch }
        return open ? CGSize(width: 0, height: 32) : CGSize(width: 24, height: max(notch.height - 4, 22))
    }
    /// From the top of the screen.
    var top: CGFloat {
        guard loose else { return 0 }
        return !open ? 2 : real ? notch.height + Self.gap : Self.gap
    }
    /// The least a closed one is, with nothing to show.
    var idle: CGFloat { loose && !open ? 104 : 0 }
    /// Room under the card for what hangs below it.
    var below: CGFloat { open && form == .bubbles ? Self.bubble + 10 : open && form.split ? 10 : 0 }

    func shape(tall: Bool) -> NotchShape {
        if loose { return open ? NotchShape(topRadius: 0, bottomRadius: 34, round: 34) : NotchShape(topRadius: 0, bottomRadius: tall ? 24 : 60, round: tall ? 24 : 60) }
        if form == .drawer { return NotchShape(topRadius: 0, bottomRadius: open ? 14 : 7) }
        return NotchShape(topRadius: open ? 16 : 7, bottomRadius: open ? 30 : tall ? 18 : 11)
    }
}

// MARK: - Choosing

struct NotchLookPicker: View {
    @ObservedObject var store: ConfigStore
    private let grid = [GridItem(.adaptive(minimum: 104), spacing: 12)]

    var body: some View {
        let c = store.config.notch
        Section {
            VStack(alignment: .leading, spacing: 10) {
                title("Shape")
                LazyVGrid(columns: grid, spacing: 12) {
                    ForEach(NotchForm.allCases) { f in tile(f.label, f, c.finish, on: c.form == f) { store.config.notch.form = f } }
                }
                title("Finish").padding(.top, 8)
                LazyVGrid(columns: grid, spacing: 12) {
                    ForEach(NotchFinish.allCases) { f in tile(f.label, c.form, f, on: c.finish == f) { store.config.notch.finish = f } }
                }
            }
            .padding(.vertical, 6)
            Picker("Show it on", selection: $store.config.notch.place) { ForEach(NotchPlace.allCases) { Text($0.label).tag($0) } }
        } header: {
            HStack {
                Text("Look"); Spacer()
                Button { pick { store.config.notch.form = NotchForm.allCases.filter { $0 != c.form }.randomElement()!; store.config.notch.finish = NotchFinish.allCases.filter { $0 != c.finish }.randomElement()! } } label: { Label("Surprise", systemImage: "dice.fill") }
                    .buttonStyle(.borderless).font(.system(size: 12, weight: .semibold))
            }
        }
    }

    private func title(_ s: String) -> some View { Text(s).font(.system(size: 12, weight: .semibold)).foregroundStyle(.secondary) }
    private func pick(_ f: () -> Void) { withAnimation(.spring(duration: 0.3)) { f() }; NotchController.shared.peek(open: true) }

    private func tile(_ name: String, _ form: NotchForm, _ finish: NotchFinish, on: Bool, _ f: @escaping () -> Void) -> some View {
        Button { pick(f) } label: {
            VStack(spacing: 7) {
                NotchMini(form: form, finish: finish).frame(height: 70).frame(maxWidth: .infinity)
                    .background(LinearGradient(colors: [Color(red: 0.36, green: 0.55, blue: 0.86), Color(red: 0.73, green: 0.62, blue: 0.84), Color(red: 0.96, green: 0.72, blue: 0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .clipShape(RoundedRectangle(cornerRadius: corner(11), style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: corner(14), style: .continuous).strokeBorder(Dawn.text, lineWidth: on ? 2.5 : 0).padding(-4))
                Text(name).font(.system(size: 11.5, weight: on ? .bold : .medium)).lineLimit(1)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityLabel(name).accessibilityAddTraits(on ? .isSelected : []).tryOn { $0.notch.form = form; $0.notch.finish = finish }
    }
}

/// The open notch, very small.
struct NotchMini: View {
    /// What it holds: lines, or something real when it is shown large.
    enum Content { case plain, music, volume }
    let form: NotchForm, finish: NotchFinish
    var rich = Content.plain

    var body: some View {
        Group {
            switch form {
            case .notch: body(NotchShape(topRadius: 5, bottomRadius: 9), 86, 46, 5)
            case .drawer: body(NotchShape(topRadius: 0, bottomRadius: 4), 78, 46, 0)
            case .island: body(NotchShape(topRadius: 0, bottomRadius: 12, round: 12), 78, 46, 0).padding(.top, 7)
            case .boxes: VStack(spacing: 4) { HStack { piece(26, 9, 5); Spacer(); piece(18, 9, 5) }; cards }.frame(width: 80).padding(.top, 7)
            case .drops: VStack(spacing: 4) { body(NotchShape(topRadius: 4, bottomRadius: 5), 86, 11, 4, lines: false); cards }.frame(width: 86)
            case .bubbles: VStack(spacing: 4) { piece(78, 35, 9, lines: true); HStack(spacing: 4) { ForEach(0..<4, id: \.self) { _ in piece(10, 10, 5) } } }.padding(.top, 7)
            }
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .environment(\.colorScheme, finish.light ? .light : .dark)
    }
    private var cards: some View { HStack(spacing: 4) { piece(46, 36, 7, lines: true); piece(30, 36, 7, lines: true) } }
    private func body(_ s: NotchShape, _ w: CGFloat, _ h: CGFloat, _ side: CGFloat, lines l: Bool = true) -> some View {
        NotchSkin(shape: s, finish: finish, lifted: false, still: true).frame(width: w, height: h).overlay { if l { lines.padding(.horizontal, side) } }
    }
    private func piece(_ w: CGFloat, _ h: CGFloat, _ r: CGFloat, lines l: Bool = false) -> some View {
        NotchSkin(shape: RoundedRectangle(cornerRadius: r, style: .continuous), finish: finish, lifted: false, still: true).frame(width: w, height: h).overlay { if l { lines } }
    }
    @ViewBuilder private var lines: some View {
        switch rich {
        case .plain: bars
        case .music:
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 4) { RoundedRectangle(cornerRadius: 3.5).fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)).frame(width: 13, height: 13); VStack(alignment: .leading, spacing: 0) { Text("Now playing").font(.system(size: 4.6, weight: .bold)); Text("Music").font(.system(size: 3.8, weight: .medium)).opacity(0.6) }.lineLimit(1) }
                Capsule().fill(Color.lit.opacity(0.25)).frame(height: 2).overlay(alignment: .leading) { Capsule().fill(Dawn.tangerine).frame(width: 18) }
            }.foregroundStyle(Color.lit).padding(.horizontal, 7).padding(.top, 3).frame(maxWidth: .infinity, alignment: .leading)
        case .volume:
            HStack(spacing: 4) { Image(systemName: "speaker.wave.2.fill").font(.system(size: 6, weight: .bold)); Capsule().fill(Color.lit.opacity(0.25)).frame(height: 3).overlay(alignment: .leading) { Capsule().fill(Dawn.tangerine).frame(width: 24) } }.foregroundStyle(Color.lit).padding(.horizontal, 7)
        }
    }
    private var bars: some View {
        VStack(alignment: .leading, spacing: 4) { Capsule().fill(Color.lit.opacity(0.85)).frame(height: 4); Capsule().fill(Color.lit.opacity(0.4)).frame(height: 3).padding(.trailing, 9); Capsule().fill(Dawn.tangerine).frame(height: 3).padding(.trailing, 14) }.padding(.horizontal, 8)
    }
}
