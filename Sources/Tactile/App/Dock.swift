import SwiftUI

/// The way around, on the left: what finds things and the overview, the parts of the Mac, and the settings. The tools of the group that is open stand at the bottom.
enum DockGroup: Hashable, Identifiable {
    case overview, part(MacSpot), settings
    var id: String { switch self { case .overview: "overview"; case .part(let s): s.rawValue; case .settings: "settings" } }
    static var all: [DockGroup] { [.overview] + MacSpot.around.map(DockGroup.part) + [.settings] }
    static func of(_ p: Place) -> DockGroup { if let s = MacSpot.of(p) { return .part(s) }; return Place.bottom.contains(p) ? .settings : .overview }

    var places: [Place] { switch self { case .overview: Place.top; case .part(let s): s.places; case .settings: Place.bottom } }
    /// What stands in the bar at the bottom. Wrapped opens from the dashboard.
    var tools: [Place] { places.filter { $0 != .wrapped } }
    var title: String { switch self { case .overview: "Overview"; case .part(let s): s.title; case .settings: "Settings" } }
    var symbol: String { switch self { case .overview: "square.grid.2x2.fill"; case .part(let s): s.symbol; case .settings: "gearshape.fill" } }
    var line: String { switch self { case .overview: "Your Mac and your desk"; case .part(let s): s.line; case .settings: "Tactile itself, its look, and the menu bar" } }
    var spot: MacSpot? { if case .part(let s) = self { return s }; return nil }
}

struct Dock: View {
    @ObservedObject var model: MainModel
    @ObservedObject var m: MacPageModel
    /// How high the window is.
    let high: CGFloat
    let open: (DockGroup) -> Void
    @ObservedObject private var updates = Updates.shared
    @Namespace private var space
    @State private var over: (id: String, name: String, line: String, y: CGFloat)?
    @State private var mids: [String: CGFloat] = [:]

    /// What it takes of the window on the left, and how wide it is itself.
    static let room: CGFloat = 76, wide: CGFloat = 50
    /// The height of one symbol: they get lower in a low window.
    static func step(_ high: CGFloat) -> CGFloat { min(42, max((high - 62 - 20 - 46) / CGFloat(DockGroup.all.count + 1), 24)) }
    static func top(_ high: CGFloat) -> CGFloat { max(58, (high - step(high) * CGFloat(DockGroup.all.count + 1) - 46) / 2) }

    var body: some View {
        let step = Self.step(high)
        VStack(spacing: 8) {
            pill {
                icon("search", "magnifyingglass", "Search", "Every page and setting  ⌘F", false, step) { withAnimation(Self.spring) { model.searching = true } }.keyboardShortcut("f", modifiers: .command)
                group(.overview, step)
            }
            pill { ForEach(MacSpot.around) { group(.part($0), step) } }
            pill { group(.settings, step) }
        }
        .background(Color.clear.contentShape(Rectangle()).onTapGesture {})
        .overlay(alignment: .topLeading) {
            if let o = over { BarTip(name: o.name, line: o.line).offset(x: Self.wide + 10, y: o.y - 22).allowsHitTesting(false).transition(.opacity) }
        }
        .coordinateSpace(.named("dock")).environment(\.colorScheme, .dark).animation(.easeOut(duration: 0.12), value: over?.id)
    }
    private func pill<C: View>(@ViewBuilder _ c: () -> C) -> some View { VStack(spacing: 0, content: c).padding(5).modifier(BarGlass(shape: RoundedRectangle(cornerRadius: Self.wide / 2, style: .continuous))) }
    private func group(_ g: DockGroup, _ step: CGFloat) -> some View {
        let fresh = g == .settings && updates.offer != nil
        return icon(g.id, g.symbol, g.title, fresh ? "Tactile \(updates.offer!.version.description) is here" : g.line, DockGroup.of((model.page ?? .overview).place) == g, step, dot: fresh, spot: g.spot) { open(g) }
    }
    static let spring = Animation.spring(response: 0.42, dampingFraction: 0.86)

    private func icon(_ id: String, _ i: String, _ name: String, _ words: String, _ on: Bool, _ step: CGFloat, dot: Bool = false, spot: MacSpot? = nil, _ f: @escaping () -> Void) -> some View {
        let lit = over?.id == id || spot != nil && m.hover?.home == spot
        return Button { over = nil; f() } label: {
            Image(systemName: i).font(.system(size: 15, weight: .semibold)).foregroundStyle(on ? Dawn.mark : .white).frame(width: Self.wide - 10, height: step)
                .background { if on { Capsule(style: .continuous).fill(Dawn.tangerine).padding(.vertical, 1).matchedGeometryEffect(id: "here", in: space) } else if lit { Capsule(style: .continuous).fill(.white.opacity(0.18)).padding(.vertical, 1) } }
                .overlay(alignment: .topTrailing) { if dot { Circle().fill(Dawn.tangerine).overlay(Circle().strokeBorder(.white, lineWidth: 1.5)).frame(width: 11, height: 11).offset(x: -4, y: 3) } }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain).accessibilityLabel(name).accessibilityHint(words).accessibilityAddTraits(on ? .isSelected : [])
        .background(GeometryReader { g in Color.clear.onAppear { mids[id] = g.frame(in: .named("dock")).midY }.onChange(of: g.frame(in: .named("dock")).midY) { _, y in mids[id] = y } })
        .onHover { v in if v { over = (id, name, words, mids[id] ?? 0); if let spot { m.onName = spot } } else { if over?.id == id { over = nil }; if spot != nil, m.onName == spot { m.onName = nil } } }
    }
}

/// What the open part of the Mac does, by name, at the bottom.
struct ToolBar: View {
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore
    let room: CGFloat
    @Namespace private var space

    var body: some View {
        let now = (model.page ?? .overview).place, here = now == .wrapped ? .mac : now, all = DockGroup.of(here).tools
        ViewThatFits(in: .horizontal) {
            row(all, here, named: true)
            row(all, here, named: false)
            ScrollView(.horizontal) { row(all, here, named: false) }.scrollIndicators(.never)
        }
        .frame(maxWidth: max(room - 24, 200)).fixedSize(horizontal: false, vertical: true)
    }
    private func row(_ all: [Place], _ here: Place, named: Bool) -> some View {
        HStack(spacing: 2) { ForEach(all) { p in chip(p, p == here, named || p == here) } }
            .padding(4).modifier(BarGlass(shape: Capsule(style: .continuous))).environment(\.colorScheme, .dark)
    }
    private func chip(_ p: Place, _ on: Bool, _ named: Bool) -> some View {
        Button { model.open(p) } label: {
            HStack(spacing: 7) { Image(systemName: p.symbol).font(.system(size: 12.5, weight: .bold)); if named { Text(p.title).font(.system(size: 12.5, weight: .bold)).lineLimit(1).fixedSize() } }
                .foregroundStyle(on ? Dawn.ink : .white).padding(.horizontal, named ? 13 : 0).frame(minWidth: 38).frame(height: 32)
                .background { if on { Capsule(style: .continuous).fill(Dawn.cream).matchedGeometryEffect(id: "tool", in: space) } }
                .overlay(alignment: .topTrailing) { if p.on(store.config) { Circle().fill(Dawn.tangerine).frame(width: 7, height: 7).offset(x: -4, y: 3).accessibilityLabel("On") } }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain).help(p.line).accessibilityLabel(p.title).accessibilityHint(p.line).accessibilityAddTraits(on ? .isSelected : [])
    }
}

/// The name of a symbol in a bar, and a few words about it.
struct BarTip: View {
    let name: String, line: String
    var body: some View {
        VStack(alignment: .leading, spacing: 1) { Text(name).font(.system(size: 13, weight: .bold)); Text(line).font(.system(size: 11.5, weight: .medium)).opacity(0.72) }
            .foregroundStyle(.white).fixedSize().padding(.horizontal, 14).frame(height: 44).background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Dawn.slab)).overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(.white.opacity(0.14)))
    }
}

/// The search: its field opens where its symbol was, and what it finds stands under it in a box as tall as it has to be.
struct SearchPane: View {
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore
    @FocusState private var typing: Bool
    @State private var hover: String?

    var body: some View {
        let hits = model.hits, looking = !model.search.trimmingCharacters(in: .whitespaces).isEmpty, first = marked(hits)
        GeometryReader { g in
            VStack(spacing: 8) {
                SidebarSearchField(text: $model.search, focused: $typing, move: step, open: { if let l = lines(model.hits).first(where: { $0.id == marked(model.hits) }) { open(l) } }, leave: close)
                ScrollViewReader { proxy in
                    ScrollView {
                        Group {
                            if hits.isEmpty { nothing(looking) } else {
                                VStack(alignment: .leading, spacing: 2) {
                                    ForEach(lines(hits)) { l in
                                        Group { if let s = l.setting { SettingLine(setting: s, marked: l.id == first, store: store) { open(l) } } else { hit(l.hit, marked: l.id == first) } }.id(l.id)
                                    }
                                }
                                .padding(10)
                            }
                        }
                        .background(GeometryReader { c in Color.clear.onAppear { tall = c.size.height }.onChange(of: c.size.height) { _, h in withAnimation(Dock.spring) { tall = h } } })
                    }
                    .scrollIndicators(.never).scrollDisabled(tall <= g.size.height - 52).onChange(of: model.chosen) { _, p in if let p { proxy.scrollTo(p) } }
                }
                .frame(height: min(tall, max(g.size.height - 52, 0)))
                .modifier(BarGlass(shape: RoundedRectangle(cornerRadius: corner(24), style: .continuous), deep: true))
                Spacer(minLength: 0)
            }
        }
        .frame(maxWidth: 340).environment(\.colorScheme, .dark)
        .onAppear { DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { typing = true } }
    }
    @State private var tall: CGFloat = 178

    private func nothing(_ looking: Bool) -> some View {
        VStack(spacing: 2) {
            SearchArt(lost: looking).id(looking).transition(.opacity)
            Text(looking ? "Nothing found" : "Every page and setting").font(.system(size: 13, weight: .semibold)).foregroundStyle(.white.faint(0.75))
        }
        .padding(.horizontal, 10).padding(.top, 12).padding(.bottom, 18).frame(maxWidth: .infinity)
    }

    private func close() { model.search = ""; withAnimation(Dock.spring) { model.searching = false } }

    /// A page that was found, or a setting on it.
    struct Line: Identifiable { let id: String, hit: PageSearch.Hit, setting: Setting? }

    /// Every page with the best of its settings under it. The fewer pages, the more of each.
    private func lines(_ hits: [PageSearch.Hit]) -> [Line] {
        let each = hits.count < 2 ? 30 : hits.count < 4 ? 8 : 4
        return hits.prefix(24).flatMap { h in [Line(id: h.page.rawValue, hit: h, setting: nil)] + h.items.prefix(each).map { Line(id: "\(h.page.rawValue)#\($0.id)", hit: h, setting: $0) } }
    }
    private func open(_ l: Line) { model.page = l.hit.page; if let s = l.setting { SettingSpotlight.show(s) }; close() }

    /// What Return opens: the page, or the setting that fits better.
    private func marked(_ hits: [PageSearch.Hit]) -> String? {
        if let c = model.chosen { return c }
        guard let h = hits.first else { return nil }
        return h.deep ? "\(h.page.rawValue)#\(h.items[0].id)" : h.page.rawValue
    }
    private func step(_ d: Int) {
        let all = lines(model.hits), at = marked(model.hits)
        guard let i = all.firstIndex(where: { $0.id == at }) else { return }
        model.chosen = all[min(max(i + d, 0), all.count - 1)].id
    }

    /// A page, and the setting or the place it was found by.
    private func hit(_ h: PageSearch.Hit, marked: Bool) -> some View {
        let p = h.page, on = model.page == p, note = p.place.parts.count > 1 ? "In \(p.place.title)" : h.items.isEmpty ? h.setting : nil
        return Button { model.page = p; close() } label: {
            HStack(spacing: 10) {
                Image(systemName: p.symbol).font(.system(size: 12, weight: .bold)).foregroundStyle(Dawn.on(p.tint)).frame(width: 25, height: 25)
                    .background(RoundedRectangle(cornerRadius: corner(8), style: .continuous).fill(p.tint == Dawn.ink ? Color(white: 0.24) : p.tint))
                VStack(alignment: .leading, spacing: 0) {
                    Text(p.title).font(.system(size: 13, weight: on ? .bold : .medium)).lineLimit(1)
                    if let note { Text(note).font(.system(size: 10.5, weight: .medium)).opacity(0.65).lineLimit(1) }
                }
                Spacer(minLength: 0)
            }
            .foregroundStyle(on ? Dawn.ink : .white).padding(.horizontal, 7).frame(height: note != nil ? 42 : 35)
            .background(RoundedRectangle(cornerRadius: corner(12), style: .continuous).fill(on ? Dawn.cream : .white.opacity(hover == p.rawValue ? 0.1 : 0)))
            .overlay(RoundedRectangle(cornerRadius: corner(12), style: .continuous).strokeBorder(.white.opacity(marked && !on ? 0.45 : 0), lineWidth: 1.5))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).onHover { hover = $0 ? p.rawValue : (hover == p.rawValue ? nil : hover) }.accessibilityAddTraits(on ? .isSelected : [])
    }
}
