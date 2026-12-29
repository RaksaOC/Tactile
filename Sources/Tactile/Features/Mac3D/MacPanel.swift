import SwiftUI

/// The glass of a floating bar: the system's own, clear enough to see the Mac behind it.
struct BarGlass<S: InsettableShape>: ViewModifier {
    let shape: S
    /// Darker, for text over the Mac.
    var deep = false
    // between its symbols it is still the bar, and not the Mac behind it
    func body(content: Content) -> some View { glass(content).contentShape(shape).onTapGesture {} }
    @ViewBuilder private func glass(_ content: Content) -> some View {
        let dark = LookBook.shared.dark
        if #available(macOS 26, *), !Glass<S>.drawn || Film.on || CommandLine.arguments.contains("--true") {
            // the paint under the glass keeps the white symbols readable while the window rests
            content.clipShape(shape).background(shape.fill(Dawn.ink.opacity(deep ? 0.5 : 0.28))).glassEffect(.regular.tint(Dawn.ink.opacity(deep ? 0.8 : dark ? 0.35 : 0.5)).interactive(), in: shape)
        } else {
            content.clipShape(shape).background(shape.fill(Dawn.ink.opacity(deep ? 0.88 : 0.62)))
                .overlay(shape.strokeBorder(LinearGradient(colors: [.white.opacity(0.65), .white.opacity(0.08), .white.opacity(0.35)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1).allowsHitTesting(false))
        }
    }
}

/// The glass of the large panel: it follows the look, light or dark, so every page can be read on it.
private struct SheetGlass<S: InsettableShape>: ViewModifier {
    let shape: S
    @ViewBuilder func body(content: Content) -> some View {
        let dark = LookBook.shared.dark, base = dark ? Color(red: 0.085, green: 0.087, blue: 0.095) : Dawn.cream
        if #available(macOS 26, *), !Glass<S>.drawn || Film.on || CommandLine.arguments.contains("--true") {
            content.clipShape(shape).glassEffect(.regular.tint(base.opacity(dark ? 0.76 : 0.7)), in: shape)
        } else {
            content.clipShape(shape).background(shape.fill(base.opacity(0.9))).overlay(shape.strokeBorder(.white.opacity(dark ? 0.16 : 0.7), lineWidth: 1).allowsHitTesting(false))
        }
    }
}

/// Everything about one place, floating beside the Mac.
struct MacPanel: View {
    let place: Place
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore
    let close: () -> Void
    @ObservedObject private var dash = DashEditor.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 12) {
                Text((place == .mac ? "Dashboard" : place.title).uppercased()).font(.giant(30)).tracking(-0.8).lineLimit(1).minimumScaleFactor(0.45).accessibilityAddTraits(.isHeader)
                Spacer(minLength: 0)
                if place == .mac { round(dash.on ? "checkmark" : "slider.horizontal.3", dash.on ? "Done" : "Customize the dashboard", lit: dash.on) { withAnimation(Dock.spring) { dash.on.toggle() } } }
                else { Button(action: close) { Image(systemName: "xmark").font(.system(size: 12, weight: .heavy)).frame(width: 32, height: 32).background(Circle().fill(Dawn.row)).contentShape(Circle()) }.buttonStyle(.plain).accessibilityLabel(place == .desk ? "Done" : "Back to the dashboard") }
            }
            .foregroundStyle(Dawn.text).frame(height: 40).padding(.horizontal, 22).padding(.top, 14)
            if place.parts.count > 1 { PlaceTabs(model: model, place: place).padding(.horizontal, 20).padding(.top, 10) }
            PageView(model: model, store: store)
        }
        .background(Color.clear.contentShape(Rectangle()).onTapGesture {})
        .modifier(SheetGlass(shape: RoundedRectangle(cornerRadius: corner(30), style: .continuous)))
    }

    private func round(_ i: String, _ name: String, lit: Bool, _ f: @escaping () -> Void) -> some View { RoundIcon(symbol: i, name: name, lit: lit, action: f) }
}

/// A round button of a header.
struct RoundIcon: View {
    let symbol: String, name: String, lit: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) { Image(systemName: symbol).font(.system(size: 13, weight: .heavy)).foregroundStyle(lit ? Dawn.mark : Dawn.text).frame(width: 34, height: 34).background(Circle().fill(lit ? Dawn.tangerine : Dawn.row)).contentShape(Circle()) }
            .buttonStyle(.plain).help(name).accessibilityLabel(name)
    }
}

/// Points of a choice: the Mac wears it while the pointer is on it.
private struct TryOn: ViewModifier {
    let change: (inout Config) -> Void
    @State private var id = UUID()
    func body(content: Content) -> some View { content.onHover { v in if v { MacPageModel.open?.tryOn(id, change) } else { MacPageModel.open?.takeOff(id) } } }
}
extension View { func tryOn(_ change: @escaping (inout Config) -> Void) -> some View { modifier(TryOn(change: change)) } }

/// Choices one can see all at once and try on, for a row of a form.
struct ChipPicker<T: Identifiable & Hashable>: View {
    let title: String, all: [T], key: WritableKeyPath<Config, T>
    @ObservedObject var store: ConfigStore
    let name: (T) -> String
    var picked: (T) -> Void = { _ in }
    init(_ title: String, _ all: [T], _ key: WritableKeyPath<Config, T>, _ store: ConfigStore, picked: @escaping (T) -> Void = { _ in }, name: @escaping (T) -> String) { self.title = title; self.all = all; self.key = key; self.store = store; self.picked = picked; self.name = name }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
            FlowRow(spacing: 6) {
                ForEach(all) { t in
                    let on = store.config[keyPath: key] == t
                    Button { withAnimation(.easeOut(duration: 0.18)) { store.config[keyPath: key] = t }; picked(t) } label: {
                        Text(name(t)).font(.system(size: 12, weight: .semibold)).lineLimit(1).foregroundStyle(on ? Dawn.mark : Dawn.text).padding(.horizontal, 12).frame(height: 28)
                            .background(Capsule(style: .continuous).fill(on ? Dawn.tangerine : Dawn.text.opacity(0.09))).contentShape(Capsule())
                    }
                    .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : []).tryOn { $0[keyPath: key] = t }
                }
            }
        }
        .padding(.vertical, 3).accessibilityElement(children: .contain)
    }
}

extension Place {
    /// How wide its panel is: some pages show pictures or many numbers. The Mac always keeps the larger part.
    func width(_ window: CGFloat) -> CGFloat {
        let w: CGFloat = switch self { case .mac, .connections: 680; case .desk, .wallpaper, .look, .stats, .mixer, .storage, .menuWidgets, .windows: 620; case .general: 560; default: 580 }
        return min(w + min(max((window - 1320) * 0.25, 0), 100), max(window * 0.52, self == .mac ? 612 : self == .storage ? 550 : 480))
    }
    /// The switch that turns the whole place on, where there is one.
    var main: Feature? {
        let id: String? = switch self {
        case .notch: "notch"; case .launcher: "launcher"; case .switcher: "switcher"; case .clipboard: "clipboard"; case .wallpaper: "wallpaper"; case .pad: "pad"; case .haptics: "haptics"; case .mouse: "mouse"
        case .slap: "slap"; case .motion: "motion"; case .mixer: "eq"; case .battery: "limit"; case .fans: "fans"; case .games: "pet"; case .wrapped: "tally"; case .capture: "shots"; default: nil }
        return id.flatMap { i in FeatureBoard.all.first { $0.id == i } }
    }
    /// Where the camera stands to see what this place does. The part's own view where that shows it.
    var view: MacSpot.View? {
        switch self {
        case .notch, .games, .connections: return (-13, 4, self == .notch ? 36 : 42, [0, self == .notch ? 16.2 : 14.6, 0], true)
        case .camera, .booth, .calls: return (-15, 6, 57, [0, 10.8, 0], true)
        case .windows, .switcher, .capture, .displays, .wallpaper, .launcher, .clipboard: return (16, 7, 57, [0, 10.2, 0], true)
        case .keyboard: return (24, 34, 52, [0, 3.6, -4], false)
        case .pad, .fingers, .haptics, .mouse: return (-20, 31, 61, [0, 5, 0.5], false)
        case .mixer, .voice, .focus: return (30, 19, 64, [0, 8, -3], false)
        case .lid: return (50, 11, 72, [0, 8, -4], false)
        case .slap, .motion, .security, .wrapped: return (-24, 16, 68, [0, 8.6, -3], false)
        case .storage, .files: return (-34, 13, 65, [-1, 8.6, -4], false)
        case .battery, .fans, .stats: return (18, 38, 70, [0, 5.2, -1], false)
        default: return nil
        }
    }
}

/// Lays small things out like words.
struct FlowRow: Layout {
    var spacing: CGFloat = 6
    private func rows(_ width: CGFloat, _ s: Subviews) -> ([CGPoint], CGSize) {
        var at: [CGPoint] = [], x: CGFloat = 0, y: CGFloat = 0, tall: CGFloat = 0, wide: CGFloat = 0
        for v in s { let z = v.sizeThatFits(.unspecified); if x > 0, x + z.width > width { x = 0; y += tall + spacing; tall = 0 }; at.append(CGPoint(x: x, y: y)); x += z.width + spacing; tall = max(tall, z.height); wide = max(wide, x - spacing) }
        return (at, CGSize(width: wide, height: y + tall))
    }
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize { rows(proposal.width ?? .infinity, subviews).1 }
    func placeSubviews(in b: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) { for (v, p) in zip(subviews, rows(b.width, subviews).0) { v.place(at: CGPoint(x: b.minX + p.x, y: b.minY + p.y), proposal: .unspecified) } }
}
