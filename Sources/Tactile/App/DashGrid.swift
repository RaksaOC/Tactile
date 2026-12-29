import SwiftUI

/// What can stand on the dashboard.
enum DashKind: String, CaseIterable, Identifiable {
    case battery, load, sensors, network, storage, heat, devices, wrapped, features, tryout
    case clock, timer, music, awake, lid, tilt, light, signal, slaps
    var id: String { rawValue }

    var title: String {
        switch self {
        case .load: "Processor & memory"; case .tryout: "Worth a try"; case .timer: "Focus timer"; case .music: "Now playing"; case .awake: "Keep awake"; case .signal: "Wi‑Fi signal"; case .slaps: "Slaps today"; case .lid: "Lid angle"; case .light: "Room light"
        default: rawValue.capitalized }
    }
    var symbol: String {
        switch self {
        case .battery: "battery.75percent"; case .load: "gauge.with.dots.needle.67percent"; case .sensors: "sensor.fill"; case .network: "arrow.up.arrow.down"; case .storage: "externaldrive.fill"; case .heat: "thermometer.medium"; case .devices: "dot.radiowaves.left.and.right"
        case .wrapped: "trophy.fill"; case .features: "switch.2"; case .tryout: "sparkles"; case .clock: "clock.fill"; case .timer: "timer"; case .music: "music.note"; case .awake: "cup.and.saucer.fill"; case .lid: "angle"; case .tilt: "gyroscope"; case .light: "sun.max.fill"; case .signal: "wifi"; case .slaps: "hand.raised.fill" }
    }
    /// How large it can be: columns of twelve, and rows. The first is where it starts. No rows: as tall as it has to be.
    var sizes: [DashSize] {
        switch self {
        case .battery: [.init(5, 3), .init(6, 3), .init(12, 3)]
        case .load: [.init(7, 3), .init(12, 3), .init(6, 3)]
        case .sensors: [.init(12, 2)]
        case .network, .storage, .heat, .devices: [.init(6, 2), .init(4, 2), .init(8, 2), .init(12, 2)]
        case .wrapped: [.init(12, 2), .init(6, 2), .init(8, 2)]
        case .features, .tryout: [.init(12, 0)]
        case .timer, .music, .awake: [.init(6, 2), .init(8, 2), .init(12, 2)]
        case .clock, .lid, .tilt, .light, .signal, .slaps: [.init(3, 2), .init(4, 2), .init(6, 2)] }
    }
    /// What this Mac has.
    static var here: [DashKind] { allCases.filter { MacKind.here.laptop || ![.battery, .sensors, .lid, .tilt, .slaps].contains($0) } }
}
struct DashSize: Equatable { let wide: Int, tall: Int; init(_ w: Int, _ t: Int) { wide = w; tall = t } }

struct DashItem: Equatable, Identifiable {
    var kind: DashKind, size: DashSize
    var id: String { kind.rawValue }
    init(_ k: DashKind, _ s: DashSize? = nil) { kind = k; size = s ?? k.sizes[0] }
    /// Written as `battery 5x3`.
    init?(_ t: String) {
        let p = t.split(separator: " "); guard let k = p.first.flatMap({ DashKind(rawValue: String($0)) }) else { return nil }
        kind = k; let n = p.dropFirst().first?.split(separator: "x").compactMap { Int($0) } ?? []; let s = n.count == 2 ? DashSize(n[0], n[1]) : k.sizes[0]; size = k.sizes.contains(s) ? s : k.sizes[0]
    }
    var text: String { "\(kind.rawValue) \(size.wide)x\(size.tall)" }
}

/// What stands on the dashboard, in its order. Empty: as Tactile sets it out.
struct DashConfig: Codable, Equatable {
    var items: [String] = []
    /// Everything was taken off on purpose.
    var bare = false

    static let usual: [DashItem] = [.init(.battery), .init(.load), .init(.sensors), .init(.network), .init(.storage), .init(.heat), .init(.devices), .init(.wrapped), .init(.features), .init(.tryout)]
    /// Written down while Wrapped was elsewhere: one that was never changed gets it too.
    var round: Int?
    private static let before = usual.filter { $0.kind != .wrapped }.map(\.text)
    var all: [DashItem] {
        get {
            var seen = Set<DashKind>(); let l = items.isEmpty && !bare || round == nil && items == Self.before ? Self.usual : items.compactMap { DashItem($0) }
            return l.filter { DashKind.here.contains($0.kind) && seen.insert($0.kind).inserted }
        }
        set { items = newValue.map(\.text); bare = newValue.isEmpty; round = 1 }
    }
}

/// Puts boxes of twelve columns where the most room is left, always the same way for the same order.
enum DashPack {
    static let gap: CGFloat = 14, row: CGFloat = 62
    static func height(_ rows: Int) -> CGFloat { CGFloat(rows) * row + CGFloat(rows - 1) * gap }
    static func width(_ cols: Int, _ all: CGFloat) -> CGFloat { let c = (all - gap * 11) / 12; return CGFloat(cols) * c + CGFloat(cols - 1) * gap }
    static func rects(_ items: [(wide: Int, high: CGFloat)], _ all: CGFloat) -> [CGRect] {
        var low = [CGFloat](repeating: 0, count: 12); let step = (all - gap * 11) / 12 + gap
        return items.map { i in
            let w = min(max(i.wide, 1), 12); var best = (y: CGFloat.infinity, x: 0)
            for x in 0...(12 - w) { let y = low[x..<x + w].max()!; if y < best.y - 0.5 { best = (y, x) } }
            for k in best.x..<best.x + w { low[k] = best.y + i.high + gap }
            return CGRect(x: CGFloat(best.x) * step, y: best.y, width: width(w, all), height: i.high)
        }
    }
    /// The rows while it is arranged: what is as tall as it has to be stands there folded.
    static func rows(_ i: DashItem) -> Int { i.size.tall == 0 ? 2 : i.size.tall }
    static func rects(_ l: [DashItem], _ all: CGFloat) -> [CGRect] { rects(l.map { ($0.size.wide, height(rows($0))) }, all) }
    /// Where in the order something has to stand to be nearest to a point.
    static func place(_ i: DashItem, in others: [DashItem], near p: CGPoint, _ all: CGFloat) -> Int {
        (0...others.count).min { a, b in
            func far(_ n: Int) -> CGFloat { var l = others; l.insert(i, at: n); let r = rects(l, all)[n]; return hypot(r.midX - p.x, r.midY - p.y) }
            return far(a) < far(b) - 0.5
        } ?? others.count
    }
}

private struct DashSpan: LayoutValueKey { static let defaultValue = DashSize(12, 0) }
struct DashLayout: Layout {
    private func boxes(_ w: CGFloat, _ s: Subviews) -> [CGRect] {
        DashPack.rects(s.map { v in let z = v[DashSpan.self]; return (z.wide, z.tall > 0 ? DashPack.height(z.tall) : v.sizeThatFits(ProposedViewSize(width: DashPack.width(z.wide, w), height: nil)).height) }, w)
    }
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize { let w = proposal.width ?? 600; return CGSize(width: w, height: boxes(w, subviews).map(\.maxY).max() ?? 0) }
    func placeSubviews(in b: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) { for (v, r) in zip(subviews, boxes(b.width, subviews)) { v.place(at: CGPoint(x: b.minX + r.minX, y: b.minY + r.minY), proposal: ProposedViewSize(r.size)) } }
}
extension View { func dashSpan(_ s: DashSize) -> some View { layoutValue(key: DashSpan.self, value: s) } }

/// Whether the dashboard is being arranged, and what the pointer holds.
final class DashEditor: ObservableObject {
    static let shared = DashEditor()
    @Published var on = false { didSet { hand = nil } }
    struct Hand: Equatable { var item: DashItem, at: CGPoint, off: CGSize, fresh: Bool }
    @Published var hand: Hand?
    /// Where the cards and the names in the tray are in the window: for the test that drags them.
    static var origin = CGPoint.zero, width: CGFloat = 0, chips: [DashKind: CGRect] = [:]
}

/// A widget in the tray. It is drawn again when its values change, and not for every step of what the pointer drags.
private struct DashSample<V: View>: View, Equatable {
    let kind: DashKind, width: CGFloat
    @ViewBuilder let v: () -> V
    static func == (a: Self, b: Self) -> Bool { a.kind == b.kind && a.width == b.width }
    var body: some View { v() }
}

/// The dashboard while it is arranged: everything can be dragged, made larger, taken off, and put back from the tray.
struct DashArranger<Card: View>: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject var ed: DashEditor = .shared
    let width: CGFloat
    @ViewBuilder let card: (DashItem) -> Card
    @State private var frame = CGRect.zero
    @State private var trayHigh: CGFloat = 130
    /// The widget itself, small.
    private func sample(_ k: DashKind) -> some View {
        let i = DashItem(k), w = DashPack.width(i.size.wide, width), h = DashPack.height(DashPack.rows(i)), s = min(92 / h, 262 / w)
        return DashSample(kind: k, width: width) { face(i).frame(width: w, height: h).scaleEffect(s, anchor: .topLeading).frame(width: w * s, height: h * s, alignment: .topLeading) }.equatable()
    }

    private var fixed: [DashItem] { store.config.dashboard.all }
    /// The order as it would be if it were let go now.
    private func order() -> (list: [DashItem], over: Bool) {
        guard let h = ed.hand else { return (fixed, false) }
        var l = fixed; l.removeAll { $0.kind == h.item.kind }
        let over = !h.fresh || frame.insetBy(dx: -30, dy: -30).contains(h.at)
        guard over else { return (l, false) }
        let z = CGSize(width: DashPack.width(h.item.size.wide, width), height: DashPack.height(DashPack.rows(h.item)))
        let mid = CGPoint(x: h.at.x - frame.minX - h.off.width + z.width / 2, y: h.at.y - frame.minY - h.off.height + z.height / 2)
        l.insert(h.item, at: DashPack.place(h.item, in: l, near: mid, width)); return (l, true)
    }

    var body: some View {
        let now = order().list, boxes = DashPack.rects(now, width), high = boxes.map(\.maxY).max() ?? 0
        ScrollView {
            ZStack(alignment: .topLeading) {
                Color.clear.frame(width: width, height: max(high, 200))
                ForEach(Array(zip(now, boxes)), id: \.0.id) { i, r in
                    let mine = ed.hand?.item.kind == i.kind
                    Group { if mine { RoundedRectangle(cornerRadius: corner(24), style: .continuous).strokeBorder(Dawn.tangerine, style: StrokeStyle(lineWidth: 2, dash: [7, 5])).background(RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill(Dawn.tangerine.opacity(0.1))) } else { tile(i, r) } }
                        .frame(width: r.width, height: r.height).offset(x: r.minX, y: r.minY)
                }
            }
            .background(GeometryReader { g in Color.clear.onAppear { frame = g.frame(in: .named("dash")); DashEditor.origin = g.frame(in: .global).origin; DashEditor.width = width }.onChange(of: g.frame(in: .named("dash"))) { _, f in frame = f; DashEditor.origin = g.frame(in: .global).origin; DashEditor.width = width } })
            .animation(.spring(response: 0.34, dampingFraction: 0.84), value: now)
            .padding(24).padding(.bottom, trayHigh + 40)
        }
        .scrollDisabled(ed.hand != nil)
        .overlay(alignment: .bottom) { tray }
        .overlay(alignment: .topLeading) {
            // what the pointer holds
            if let h = ed.hand { let z = CGSize(width: DashPack.width(h.item.size.wide, width), height: DashPack.height(DashPack.rows(h.item)))
                face(h.item).frame(width: z.width, height: z.height).scaleEffect(1.03).shadow(color: .black.opacity(0.35), radius: 22, y: 12).offset(x: h.at.x - h.off.width, y: h.at.y - h.off.height).allowsHitTesting(false) }
        }
        .coordinateSpace(.named("dash"))
    }

    @ViewBuilder private func face(_ i: DashItem) -> some View {
        // one that is as tall as it has to be shows its top
        if i.size.tall == 0 { Color.clear.overlay(alignment: .top) { card(i).fixedSize(horizontal: false, vertical: true) }.clipShape(RoundedRectangle(cornerRadius: corner(24), style: .continuous)).allowsHitTesting(false) } else { card(i).allowsHitTesting(false) }
    }

    private func tile(_ i: DashItem, _ r: CGRect) -> some View {
        face(i).contentShape(Rectangle())
            .overlay(RoundedRectangle(cornerRadius: corner(24), style: .continuous).strokeBorder(Dawn.tangerine.opacity(0.55), lineWidth: 1.5).allowsHitTesting(false))
            .gesture(DragGesture(minimumDistance: 3, coordinateSpace: .named("dash")).onChanged { v in
                if ed.hand == nil { ed.hand = .init(item: i, at: v.location, off: CGSize(width: v.startLocation.x - frame.minX - r.minX, height: v.startLocation.y - frame.minY - r.minY), fresh: false) } else { ed.hand?.at = v.location }
            }.onEnded { _ in drop() })
            .overlay(alignment: .topLeading) { knob("minus", "Take off: \(i.kind.title)", .white, .black) { change { $0.removeAll { $0.kind == i.kind } } }.offset(x: -7, y: -7) }
            .overlay(alignment: .bottomTrailing) { if i.kind.sizes.count > 1 { knob("arrow.up.left.and.arrow.down.right", "Another size: \(i.kind.title)", Dawn.tangerine, Dawn.mark) { resize(i) }.offset(x: 7, y: 7) } }
            .contextMenu { if i.kind.sizes.count > 1 { Button("Another size") { resize(i) } }; Button("Take it off") { change { $0.removeAll { $0.kind == i.kind } } } }
            .accessibilityElement(children: .contain).accessibilityLabel(i.kind.title)
    }
    private func knob(_ s: String, _ name: String, _ back: Color, _ ink: Color, _ f: @escaping () -> Void) -> some View {
        Button(action: f) { Image(systemName: s).font(.system(size: 10.5, weight: .heavy)).foregroundStyle(ink).frame(width: 25, height: 25).background(Circle().fill(back)).overlay(Circle().strokeBorder(.black.opacity(0.18))).contentShape(Circle()) }.buttonStyle(.plain).accessibilityLabel(name)
    }

    private func change(_ f: (inout [DashItem]) -> Void) { var l = fixed; f(&l); store.config.dashboard.all = l }
    private func resize(_ i: DashItem) { change { l in guard let n = l.firstIndex(where: { $0.kind == i.kind }), let k = i.kind.sizes.firstIndex(of: i.size) else { return }; l[n].size = i.kind.sizes[(k + 1) % i.kind.sizes.count] } }
    private func drop() { let o = order(); if ed.hand != nil, o.over { store.config.dashboard.all = o.list }; withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { ed.hand = nil } }

    /// What is not on it yet.
    private var tray: some View {
        let left = DashKind.here.filter { k in !fixed.contains { $0.kind == k } }
        return VStack(alignment: .leading, spacing: 10) {
            HStack { Text(left.isEmpty ? "Everything is on it" : "Add").font(.system(size: 13, weight: .bold)); Spacer(); if store.config.dashboard != DashConfig() { Button("Start over") { store.config.dashboard = DashConfig() }.buttonStyle(InkPill()) } }.frame(height: 28)
            if !left.isEmpty { ScrollView { FlowRow(spacing: 14) {
                ForEach(left) { k in
                    VStack(alignment: .leading, spacing: 5) { sample(k); Text(k.title).font(.system(size: 11.5, weight: .semibold)).lineLimit(1) }.fixedSize()
                        .foregroundStyle(Dawn.text).contentShape(Rectangle()).opacity(ed.hand?.item.kind == k ? 0.3 : 1)
                        .background(GeometryReader { g in Color.clear.onAppear { DashEditor.chips[k] = g.frame(in: .global) }.onChange(of: g.frame(in: .global)) { _, f in DashEditor.chips[k] = f } })
                        .onTapGesture { change { $0.append(DashItem(k)) } }
                        .gesture(DragGesture(minimumDistance: 3, coordinateSpace: .named("dash")).onChanged { v in
                            if ed.hand == nil { let i = DashItem(k); ed.hand = .init(item: i, at: v.location, off: CGSize(width: DashPack.width(i.size.wide, width) / 2, height: DashPack.height(DashPack.rows(i)) / 2), fresh: true) } else { ed.hand?.at = v.location }
                        }.onEnded { _ in drop() })
                        .accessibilityElement(children: .combine).accessibilityAddTraits(.isButton).accessibilityLabel("Add: \(k.title)").accessibilityAction { change { $0.append(DashItem(k)) } }
                }
            }.padding(1).frame(maxWidth: .infinity, alignment: .leading)
            .background(GeometryReader { g in Color.clear.onAppear { trayHigh = min(g.size.height, 246) }.onChange(of: g.size.height) { _, h in trayHigh = min(h, 246) } }) }.frame(height: trayHigh).scrollIndicators(.automatic) }
        }
        .padding(16).background(RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill(LookBook.shared.dark ? Color(white: 0.17) : .white).shadow(color: .black.opacity(0.25), radius: 18, y: 6)).padding(14)
    }
}
