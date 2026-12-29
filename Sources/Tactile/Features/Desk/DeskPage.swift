import SwiftUI
import UniformTypeIdentifiers

/// What is being arranged. The camera goes to it, and clicking a thing in 3D picks it here.
final class DeskEditor: ObservableObject {
    static let shared = DeskEditor()
    enum Tab: String, CaseIterable, Identifiable { case devices, desk, extras, stickers; var id: String { rawValue }
        var symbol: String { switch self { case .devices: "keyboard.badge.ellipsis"; case .desk: "table.furniture.fill"; case .extras: "leaf.fill"; case .stickers: "face.smiling.inverse" } } }
    @Published var tab = Tab.devices { didSet { if tab != oldValue { aim() } } }
    @Published var thing: String? { didSet { if thing != oldValue { aim() } } }
    @Published var extra: UUID? { didSet { if extra != oldValue { aim() } } }
    @Published var sticker: UUID?
    /// The panel is open, and the camera stands still in front of the desk.
    @Published var arranging = false { didSet { if arranging != oldValue { shift() } } }
    /// Somebody goes around with the keys, and has done so before.
    @Published var walking = false
    @Published private(set) var walked = !ConfigStore.pretend && UserDefaults.standard.bool(forKey: "walked")
    func stroll() { if !walking { walking = true }; if !walked, !ConfigStore.pretend { UserDefaults.standard.set(true, forKey: "walked") }; walked = true }
    func shift() { if arranging { walking = false } else { thing = nil; extra = nil; sticker = nil; if tab == .stickers { tab = .devices } }; stage?.arranging = arranging; aim() }

    private var book: DeskBook { .shared }
    private var stage: MacStage? { MacPageModel.open?.stage }
    /// The name of the thing in the 3D scene.
    var node: String? {
        switch tab {
        case .devices: thing.flatMap { t in book.desk.ids.first { $0.value == t }?.key }
        case .extras: extra.map { "extra:" + $0.uuidString }
        case .stickers: "lid"
        case .desk: nil }
    }
    private var still = false
    func aim() { guard let stage else { return }; stage.pick(arranging ? node : nil); if !still || !arranging { stage.focus(on: arranging ? node : nil) } }

    /// Clicked in 3D: the panel opens for it. Once it is open, the camera stays where it is.
    func open(_ n: String) { if !arranging { arranging = true }; touch(n) }
    func touch(_ n: String) { still = n != "lid"; pick(n); still = false }
    func remove(_ n: String) { if n.hasPrefix("extra:") { extra = nil; ConfigStore.shared.config.desk.extras.removeAll { $0.node == n } } }

    func pick(_ n: String) {
        if n.isEmpty { thing = nil; extra = nil; if tab == .stickers { tab = .devices }; return }
        if n == "lid" { tab = .stickers; return }
        if n.hasPrefix("extra:") { extra = UUID(uuidString: String(n.dropFirst(6))); tab = .extras; return }
        if let id = book.desk.ids[n.hasPrefix("tablet:") ? "screen:" + n.dropFirst(7) : n] { thing = id; tab = .devices }
    }
    /// Let go somewhere on the desk. `key` is what its place is remembered by.
    func put(_ n: String, _ key: String, _ s: DeskSpot) {
        if n.hasPrefix("extra:"), let i = ConfigStore.shared.config.desk.extras.firstIndex(where: { $0.node == n }) { var e = ConfigStore.shared.config.desk.extras[i]; (e.x, e.z, e.turn) = (s.x, s.z, s.turn); ConfigStore.shared.config.desk.extras[i] = e } else { ConfigStore.shared.config.desk.places[key] = s }
    }
    /// What the place of a device is remembered by, and where it is now.
    func key(_ id: String) -> String? { guard let n = book.desk.ids.first(where: { $0.value == id })?.key else { return nil }; return n.hasPrefix("screen:") ? id : n }
    func spot(_ id: String) -> DeskSpot? {
        guard let k = key(id), let m = stage?.mac, let n = m.movable.first(where: { m.place($0.key, book.desk) == k })?.value else { return nil }
        return DeskSpot(x: Double(n.position.x), z: Double(n.position.z), turn: Double(n.eulerAngles.y) * 180 / .pi)
    }
    func add(_ k: DeskExtra.Kind) {
        let s = stage?.mac.free(k.room) ?? DeskSpot(x: 48, z: -14); var e = DeskExtra(k, x: s.x, z: s.z, turn: s.x > 0 ? -18 : 18); if k == .tower { e.turn = s.x > 0 ? 0 : 180 }
        ConfigStore.shared.config.desk.extras.append(e); extra = e.id
    }
    /// Search leads to a setting: open the tab it is in, with something picked that has it.
    func reveal(_ section: String, _ name: String) {
        arranging = true
        func pick(_ k: DeskNote.Kind...) { tab = .devices; let all = book.all.filter { k.contains($0.kind) }; if !all.contains(where: { $0.id == thing }) { thing = (all.first { book.here.contains($0.id) } ?? all.first)?.id } }
        switch section {
        case "Keyboard look", "Keycaps": pick(.keyboard); case "Mouse look": pick(.mouse); case "Monitor look": pick(.monitor)
        case "Look": pick(.gadget, .trackpad, .tablet); case "On the desk": pick(.keyboard, .mouse, .monitor, .gadget, .trackpad, .tablet, .drive)
        case "More stickers": tab = .stickers; case "This sticker": tab = .stickers; sticker = sticker ?? ConfigStore.shared.config.desk.stickers.last?.id
        case "": if ["Size", "Take it off the desk"].contains(name) { tab = .extras; extra = extra ?? ConfigStore.shared.config.desk.extras.last?.id } else if name.hasPrefix("Pick a device") { tab = .devices } else if name.hasPrefix("Pick a sticker") { tab = .stickers } else { tab = .desk }
        default: tab = .desk }
    }
    var lid: CGSize { stage?.mac.back ?? CGSize(width: 31, height: 21.6) }
}

/// Choices one can see all at once, for anything.
struct Chips<T: Hashable>: View {
    let title: String, all: [T]; @Binding var pick: T; let name: (T) -> String
    init(_ title: String, _ all: [T], _ pick: Binding<T>, name: @escaping (T) -> String) { self.title = title; self.all = all; _pick = pick; self.name = name }
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
            FlowRow(spacing: 6) { ForEach(all, id: \.self) { t in let on = pick == t
                Button { withAnimation(.easeOut(duration: 0.18)) { pick = t } } label: {
                    Text(name(t)).font(.system(size: 12, weight: .semibold)).lineLimit(1).foregroundStyle(on ? Dawn.mark : Dawn.text).padding(.horizontal, 12).frame(height: 28).background(Capsule(style: .continuous).fill(on ? Dawn.tangerine : Dawn.text.opacity(0.09))).contentShape(Capsule())
                }.buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : []) } }
        }
        .padding(.vertical, 3).accessibilityElement(children: .contain)
    }
}

/// A colour: a few good ones, any other, or as it comes.
struct HueRow: View {
    let title: String; @Binding var hex: String; var plain = true
    init(_ title: String, _ hex: Binding<String>, plain: Bool = true) { self.title = title; _hex = hex; self.plain = plain }
    static let some = ["#F4EFE6", "#C9CBD0", "#17181B", "#FF5A1F", "#FFB43A", "#2B62F5", "#8FC7F2", "#1FA971", "#EC4B7B", "#7A4DE8"]
    var body: some View {
        LabeledContent(title) {
            HStack(spacing: 6) {
                if plain { dot("", "As it comes") }
                ForEach(Self.some, id: \.self) { dot($0, $0) }
                ColorPicker("", selection: Binding(get: { (Tone(hex: hex) ?? Tone(0.6, 0.6, 0.62)).color }, set: { hex = Tone($0).hex }), supportsOpacity: false).labelsHidden().accessibilityLabel("Any colour").frame(width: 30)
            }
        }
    }
    private func dot(_ h: String, _ say: String) -> some View {
        let on = hex.caseInsensitiveCompare(h) == .orderedSame
        return Button { hex = h } label: {
            ZStack { if h.isEmpty { Circle().strokeBorder(Dawn.text.opacity(0.4), lineWidth: 1.5); Rectangle().fill(Dawn.text.opacity(0.4)).frame(width: 1.5, height: 15).rotationEffect(.degrees(45)) } else { Circle().fill((Tone(hex: h) ?? Tone(0, 0, 0)).color); Circle().strokeBorder(Dawn.text.opacity(0.18), lineWidth: 1) } }
                .frame(width: 18, height: 18).padding(2.5).overlay(Circle().strokeBorder(Dawn.text, lineWidth: on ? 2 : 0)).contentShape(Circle())
        }.buttonStyle(.plain).help(h.isEmpty ? say : "").accessibilityLabel(say).accessibilityAddTraits(on ? .isSelected : [])
    }
}

struct DeskPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var ed = DeskEditor.shared
    @ObservedObject private var book = DeskBook.shared
    @State private var emoji = ""
    @State private var words = ""
    @Namespace private var space

    private var c: DeskConfig { store.config.desk }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                tabs
                switch ed.tab { case .devices: devices; case .desk: desk; case .extras: extras; case .stickers: stickers }
            }
            .padding(.horizontal, 22).padding(.vertical, 14)
        }
        .onAppear { book.watch(true); ed.aim() }.onDisappear { book.watch(false) }
    }

    private var tabs: some View {
        HStack(spacing: 4) {
            ForEach(DeskEditor.Tab.allCases) { t in let on = ed.tab == t
                Button { withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) { ed.tab = t } } label: {
                    HStack(spacing: 7) { Image(systemName: t.symbol).font(.system(size: 13, weight: .bold)); Text(t.rawValue.capitalized).font(.system(size: 13, weight: .bold)).fixedSize() }
                        .foregroundStyle(on ? Dawn.mark : Dawn.text.opacity(0.8)).frame(maxWidth: .infinity).frame(height: 36).background { if on { Capsule(style: .continuous).fill(Dawn.tangerine).matchedGeometryEffect(id: "tab", in: space) } }.contentShape(Capsule())
                }.buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : []) }
        }
        .padding(4).background(Capsule(style: .continuous).fill(Dawn.row))
    }

    private func form<V: View>(@ViewBuilder _ v: () -> V) -> some View { Form { v() }.formStyle(.grouped).scrollContentBackground(.hidden).scrollDisabled(true).fixedSize(horizontal: false, vertical: true).padding(.horizontal, -20).padding(.vertical, -12) }
    private func card(_ on: Bool, _ dim: Bool = false) -> some View { RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(Dawn.row).overlay(RoundedRectangle(cornerRadius: corner(16), style: .continuous).strokeBorder(Dawn.tangerine, lineWidth: on ? 2.5 : 0)) }

    // MARK: Devices

    private var notes: [DeskNote] { book.all.sorted { (book.here.contains($0.id) ? 1 : 0, $0.last) > (book.here.contains($1.id) ? 1 : 0, $1.last) } }

    @ViewBuilder private var devices: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 158), spacing: 10)], spacing: 10) { ForEach(notes) { tile($0) } }
        if let n = book.all.first(where: { $0.id == ed.thing }) { look(n) }
    }
    private func tile(_ n: DeskNote) -> some View {
        let on = ed.thing == n.id, here = book.here.contains(n.id)
        return Button { ed.thing = on ? nil : n.id } label: {
            HStack(spacing: 11) {
                Image(systemName: n.symbol).font(.system(size: 18, weight: .semibold)).frame(width: 30)
                VStack(alignment: .leading, spacing: 2) {
                    Text(n.name).font(.system(size: 12.5, weight: .bold)).lineLimit(1)
                    HStack(spacing: 5) { Circle().fill(here ? Color.green : Dawn.text.opacity(0.3)).frame(width: 6, height: 6); Text(here ? "Connected" : n.last.formatted(.relative(presentation: .named))).font(.system(size: 11, weight: .medium)).opacity(0.65).lineLimit(1) }
                }
                Spacer(minLength: 0)
            }
            .foregroundStyle(Dawn.text).opacity(here ? 1 : 0.7).padding(.horizontal, 12).frame(height: 56).background(card(on)).contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }

    private func own(_ id: String) -> Binding<ThingLook> { Binding(get: { store.config.desk.looks[id] ?? ThingLook() }, set: { store.config.desk.looks[id] = $0 == ThingLook() ? nil : $0 }) }
    private func has(_ id: String, _ k: WritableKeyPath<DeskConfig, [String]>, _ yes: Bool = true) -> Binding<Bool> { Binding(get: { store.config.desk[keyPath: k].contains(id) == yes }, set: { v in store.config.desk[keyPath: k].removeAll { $0 == id }; if v == yes { store.config.desk[keyPath: k].append(id) } }) }

    private static let sets: [(name: String, key: String, mod: String, hot: String, box: String)] = [
        ("Cream", "#FAF4E8", "#E0D9C9", "#FF6B2B", "#C9C1B0"), ("Night", "#36373C", "#25262A", "#FF6B2B", "#1A1B1E"), ("Rose", "#F7D9DC", "#D98C98", "#7B2D43", "#F2E6E1"), ("Mint", "#DDF3E6", "#7CC7A4", "#14604A", "#EEF4EF"),
        ("Ocean", "#DCE9F7", "#3E6FB8", "#FFB43A", "#1D3357"), ("Arcade", "#4B4E57", "#2D2F36", "#E8344A", "#D9D4C7"), ("Plum", "#EADFF6", "#6E4BA8", "#F4B740", "#33254C"), ("Mono", "#FFFFFF", "#D7D9DD", "#17181B", "#F1F2F4"), ("Forest", "#EFE9D8", "#3C5B43", "#D8902F", "#2A3A2E")]

    private static func paints(_ s: MacGadget.Shape) -> Bool { switch s { case .adapter, .vision, .superDrive, .appleTV, .earpods: false; default: true } }
    private static func kin(_ s: MacGadget.Shape) -> [MacGadget.Shape] { [s] + s.kin.filter { $0 != s } }
    private func kind(_ l: Binding<ThingLook>, _ s: MacGadget.Shape) -> Binding<MacGadget.Shape> { Binding(get: { MacGadget.Shape(rawValue: l.wrappedValue.shape) ?? s }, set: { l.wrappedValue.shape = $0 == s ? "" : $0.rawValue }) }
    private static func bend(_ v: Double) -> String { v < 0.02 ? "Flat" : String(Int((3300 - 2450 * v) / 100) * 100) + "R" }

    @ViewBuilder private func look(_ n: DeskNote) -> some View {
        let l = own(n.id), v = l.wrappedValue, slim = v.board == .magic || v.board == .auto && n.magic
        form {
            switch n.kind {
            case .keyboard:
                Section("Keyboard look") {
                    Chips("Keyboard type", ThingLook.Board.allCases, l.board, name: \.label)
                    if slim { Toggle("With numbers", isOn: Binding(get: { v.layout == .full }, set: { l.wrappedValue.layout = $0 ? .full : .auto })) } else { Chips("Keyboard size", ThingLook.Layout.allCases, l.layout, name: \.label) }
                }
                Section("Keycaps") {
                    if !slim { FlowRow(spacing: 8) { ForEach(Self.sets, id: \.name) { s in swatch(s, on: v.main == s.key && v.body == s.box) { l.wrappedValue.main = s.key; l.wrappedValue.second = s.mod; l.wrappedValue.accent = s.hot; l.wrappedValue.body = s.box } } }.padding(.vertical, 4) }
                    HueRow("Keys", l.main); if !slim { HueRow("Other keys", l.second); HueRow("Esc and return", l.accent) }; HueRow("Case", l.body)
                    Toggle("Letters on the keys", isOn: l.letters)
                    if !slim { Toggle("Knob", isOn: l.knob); Toggle("Light under the keys", isOn: l.glow) }
                }
            case .mouse:
                Section("Mouse look") { Chips("Mouse shape", ThingLook.Mouse.allCases, l.mouse, name: \.label); HueRow("Main colour", l.main); if [.gaming, .vertical, .trackball].contains(v.mouse) { HueRow("Wheel, ball and light", l.accent) } }
            case .monitor:
                Section("Monitor look") {
                    HueRow("Back and stand", l.main); HueRow("Front frame", l.second)
                    SliderRow(title: "Frame width", value: Binding(get: { v.frame > 0 ? v.frame : 0.8 }, set: { l.wrappedValue.frame = $0 }), range: 0.2...3) { String(format: "%.1f cm", $0) }
                    SliderRow(title: "Curve", value: l.curve, range: 0...1, format: Self.bend)
                    Chips("Stand", ThingLook.Stand.allCases, l.stand, name: \.label); Toggle("Light bar on top", isOn: l.bar)
                }
            case .trackpad, .tablet: Section("Look") { HueRow("Main colour", l.main) }
            case .gadget:
                if let g = n.gadget, Self.paints(g.shape) { Section("Look") { if !g.shape.kin.isEmpty { Chips("Shape", Self.kin(g.shape), kind(l, g.shape), name: \.label) }; HueRow("Main colour", l.main) } }
            case .drive: EmptyView()
            }
            Section("On the desk") {
                if n.display?.main != true { Toggle("Show it on the desk", isOn: has(n.id, \.hidden, false)) }
                if n.gadget?.shape != .charger { Toggle("Keep it there while it is away", isOn: has(n.id, \.kept)) }
                if let k = ed.key(n.id), let s = ed.spot(n.id) {
                    SliderRow(title: "Turn", value: Binding(get: { c.places[k]?.turn ?? s.turn }, set: { var q = c.places[k] ?? s; q.turn = $0; store.config.desk.places[k] = q }), range: -180...180) { "\(Int($0))°" }
                    if c.places[k] != nil { Button("Back to its usual place") { store.config.desk.places[k] = nil } }
                }
                LabeledContent("First seen", value: n.first.formatted(date: .abbreviated, time: .omitted))
                HStack { if c.looks[n.id] != nil { Button("Look as it comes") { store.config.desk.looks[n.id] = nil } }; if !book.here.contains(n.id) { Button("Forget this device", role: .destructive) { ed.thing = nil; book.forget(n) } } }
            }
        }
    }
    private func swatch(_ s: (name: String, key: String, mod: String, hot: String, box: String), on: Bool, _ go: @escaping () -> Void) -> some View {
        func t(_ h: String) -> Color { (Tone(hex: h) ?? Tone(0, 0, 0)).color }
        return Button(action: go) {
            VStack(spacing: 5) {
                HStack(spacing: 3) { ForEach([s.hot, s.key, s.mod], id: \.self) { h in RoundedRectangle(cornerRadius: 4, style: .continuous).fill(t(h)).frame(width: 17, height: 17).overlay(RoundedRectangle(cornerRadius: 4, style: .continuous).strokeBorder(.black.opacity(0.12))) } }.padding(6).background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(t(s.box))).overlay(RoundedRectangle(cornerRadius: 11, style: .continuous).strokeBorder(Dawn.text, lineWidth: on ? 2 : 0).padding(-3))
                Text(s.name).font(.system(size: 11, weight: on ? .heavy : .medium)).foregroundStyle(Dawn.text)
            }.contentShape(Rectangle())
        }.buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }

    // MARK: Desk

    @ViewBuilder private var desk: some View {
        form {
            Section("Desk top") {
                FlowRow(spacing: 10) { ForEach(DeskTop.allCases) { t in slab(t.label, on: c.top == t) { store.config.desk.top = t } art: { topArt(t) } } }.padding(.vertical, 4)
                if c.top == .own { HueRow("Desk colour", $store.config.desk.topColour, plain: false) }
            }
            Section("Mouse pad and mat") {
                FlowRow(spacing: 10) { ForEach(DeskMat.allCases) { m in slab(m.label, on: c.mat == m) { if m == .picture, c.matPicture.isEmpty { choose { store.config.desk.matPicture = $0; store.config.desk.mat = m } } else { store.config.desk.mat = m } } art: { if m == .none { none } else if m == .picture, c.matPicture.isEmpty { ZStack { Dawn.text.opacity(0.06); Image(systemName: "photo").font(.system(size: 18, weight: .bold)).foregroundStyle(Dawn.text.opacity(0.4)) } } else { MatArt(mat: m, colour: Tone(hex: c.matColour) ?? Tone(1, 0.35, 0.1), picture: c.matPicture).frame(width: 240, height: 150).scaleEffect(0.35).frame(width: 84, height: 52) } } } }.padding(.vertical, 4)
                if c.mat != .none { Picker("Mat size", selection: $store.config.desk.matWide) { Text("Whole desk").tag(true); Text("Mouse only").tag(false) }.pickerStyle(.segmented) }
                if [.waves, .grid, .peaks, .own].contains(c.mat) { HueRow("Mat colour", $store.config.desk.matColour, plain: false) }
                if c.mat == .picture { Button("Choose a picture…") { choose { store.config.desk.matPicture = $0 } } }
            }
            Section {
                Toggle("Live wallpaper of this desk", isOn: Binding(get: { store.config.wallpaper.enabled && store.config.wallpaper.scene == .desk }, set: { store.config.wallpaper.enabled = $0; if $0 { store.config.wallpaper.scene = .desk; store.config.wallpaper.screens = [:] } }))
                Toggle("Screen saver of this desk", isOn: Binding(get: { store.config.wallpaper.saver && store.config.wallpaper.saverScene == .desk }, set: { store.config.wallpaper.saver = $0; if $0 { store.config.wallpaper.saverScene = .desk } }))
            }
        }
    }
    private var none: some View { ZStack { Dawn.text.opacity(0.06); Image(systemName: "nosign").font(.system(size: 18, weight: .bold)).foregroundStyle(Dawn.text.opacity(0.4)) } }
    @ViewBuilder private func topArt(_ t: DeskTop) -> some View {
        switch t { case .none: none
        case .oak, .walnut, .birch: if let i = MacModel.grain(t) { Image(decorative: i, scale: 1).resizable().aspectRatio(contentMode: .fill) }
        case .white: Color(white: 0.95); case .black: Color(white: 0.09); case .glass: LinearGradient(colors: [Color(red: 0.8, green: 0.93, blue: 0.92), Color(red: 0.62, green: 0.8, blue: 0.8), Color(red: 0.86, green: 0.96, blue: 0.95)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .own: (Tone(hex: c.topColour) ?? Tone(0, 0, 1)).color }
    }
    private func slab<V: View>(_ name: String, on: Bool, _ go: @escaping () -> Void, @ViewBuilder art: () -> V) -> some View {
        Button(action: go) {
            VStack(spacing: 5) { art().frame(width: 84, height: 52).clipShape(RoundedRectangle(cornerRadius: corner(10), style: .continuous)).overlay(RoundedRectangle(cornerRadius: corner(10), style: .continuous).strokeBorder(Dawn.text.opacity(0.12))).overlay(RoundedRectangle(cornerRadius: corner(13), style: .continuous).strokeBorder(Dawn.text, lineWidth: on ? 2.5 : 0).padding(-3.5)); Text(name).font(.system(size: 11, weight: on ? .heavy : .medium)).foregroundStyle(Dawn.text) }.contentShape(Rectangle())
        }.buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }
    private func choose(_ take: @escaping (String) -> Void) { let p = NSOpenPanel(); p.allowedContentTypes = [.image]; if p.runModal() == .OK, let u = p.url { take(u.path) } }

    // MARK: Extras

    @ViewBuilder private var extras: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 104), spacing: 9)], spacing: 9) {
            ForEach(DeskExtra.Kind.allCases) { k in
                Button { ed.add(k) } label: {
                    VStack(spacing: 7) { Image(systemName: k.symbol).font(.system(size: 20, weight: .semibold)).frame(height: 24); Text(k.label).font(.system(size: 11.5, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8) }.padding(.horizontal, 6)
                        .foregroundStyle(Dawn.text).frame(maxWidth: .infinity).frame(height: 70).background(card(false)).overlay(alignment: .topTrailing) { Image(systemName: "plus").font(.system(size: 9, weight: .heavy)).foregroundStyle(Dawn.text.opacity(0.45)).padding(9) }.contentShape(Rectangle())
                }.buttonStyle(.plain).accessibilityLabel("Add: \(k.label)")
            }
        }
        if !c.extras.isEmpty {
            FlowRow(spacing: 6) { ForEach(c.extras) { e in let on = ed.extra == e.id
                Button { ed.extra = on ? nil : e.id } label: { HStack(spacing: 6) { Image(systemName: e.kind.symbol); Text(e.kind.label) }.font(.system(size: 12, weight: .semibold)).foregroundStyle(on ? Dawn.mark : Dawn.text).padding(.horizontal, 12).frame(height: 30).background(Capsule().fill(on ? Dawn.tangerine : Dawn.text.opacity(0.09))).contentShape(Capsule()) }.buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : []) } }
        }
        if let i = c.extras.firstIndex(where: { $0.id == ed.extra }) {
            let e = Binding(get: { store.config.desk.extras.indices.contains(i) ? store.config.desk.extras[i] : DeskExtra(.mug) }, set: { if store.config.desk.extras.indices.contains(i) { store.config.desk.extras[i] = $0 } })
            form { Section(c.extras[i].kind.label) {
                HueRow("Main colour", e.colour)
                if c.extras[i].kind == .frame { Button("Choose a picture…") { choose { e.wrappedValue.picture = $0 } } }
                SliderRow(title: "Size", value: e.size, range: 0.5...1.8) { "\(Int($0 * 100))%" }
                SliderRow(title: "Turn", value: e.turn, range: -180...180) { "\(Int($0))°" }
                Button("Take it off the desk", role: .destructive) { let id = c.extras[i].id; ed.extra = nil; store.config.desk.extras.removeAll { $0.id == id } }
            } }
        }
    }

    // MARK: Stickers

    @ViewBuilder private var stickers: some View {
        LidBoard(store: store, ed: ed)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 44), spacing: 7)], spacing: 7) {
            ForEach(StickerArt.art, id: \.self) { a in Button { stick(.art, a) } label: { StickerArt(s: MacSticker(.art, a, colour: StickerArt.hues[(StickerArt.art.firstIndex(of: a) ?? 0) % StickerArt.hues.count]), side: 28).frame(width: 44, height: 44).background(card(false)).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel("Sticker: \(a.split(separator: ".").first ?? "")") }
        }
        form {
            Section("More stickers") {
                HStack { TextField("Emoji", text: $emoji).onSubmit(addEmoji); Button("Stick it on", action: addEmoji).disabled(emoji.isEmpty) }
                HStack { TextField("Your words", text: $words).onSubmit(addWords); Button("Stick them on", action: addWords).disabled(words.isEmpty) }
                Button("Your own picture…") { choose { stick(.picture, $0, 7) } }
            }
            if let i = c.stickers.firstIndex(where: { $0.id == ed.sticker }) {
                let s = Binding(get: { store.config.desk.stickers.indices.contains(i) ? store.config.desk.stickers[i] : MacSticker(.art, "star.fill") }, set: { if store.config.desk.stickers.indices.contains(i) { store.config.desk.stickers[i] = $0 } })
                Section("This sticker") {
                    if [.art, .words].contains(c.stickers[i].kind) { HueRow("Main colour", s.colour, plain: false) }
                    SliderRow(title: "Size", value: s.size, range: 2...16) { String(format: "%.0f cm", $0) }; SliderRow(title: "Turn", value: s.turn, range: -180...180) { "\(Int($0))°" }
                    HStack { Button("To the front") { var a = c.stickers; a.append(a.remove(at: i)); store.config.desk.stickers = a }; Button("Peel it off", role: .destructive) { ed.sticker = nil; store.config.desk.stickers.remove(at: i) } }
                }
            }
        }
    }
    private func addEmoji() { for e in emoji.prefix(6) where !e.isWhitespace { stick(.emoji, String(e)) }; emoji = "" }
    private func addWords() { let w = words.trimmingCharacters(in: .whitespaces); if !w.isEmpty { stick(.words, String(w.prefix(24)), 6) }; words = "" }
    private func stick(_ k: MacSticker.Kind, _ v: String, _ size: Double = 5) {
        // the next free corner of a loose grid
        let n = c.stickers.count, s = MacSticker(k, v, x: [0.2, 0.8, 0.5, 0.22, 0.78, 0.5, 0.35, 0.65][n % 8], y: [0.26, 0.28, 0.2, 0.74, 0.72, 0.8, 0.5, 0.5][n % 8], size: size, turn: [-10, 8, 4, 12, -7, -3, 6, -12][n % 8], colour: k == .art ? StickerArt.hues[(StickerArt.art.firstIndex(of: v) ?? 0) % StickerArt.hues.count] : "#FF5A1F")
        store.config.desk.stickers.append(s); ed.sticker = s.id
    }
}

/// The lid from behind, to push stickers around on. The one in 3D follows.
private struct LidBoard: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject var ed: DeskEditor
    @State private var hand: (id: UUID, x: Double, y: Double)?

    private var all: [MacSticker] { store.config.desk.stickers.map { s in var s = s; if let h = hand, h.id == s.id { s.x = h.x; s.y = h.y }; return s } }
    var body: some View {
        let lid = ed.lid, k = MacKind.here.finish.rgb, a = lid.width / max(lid.height, 1)
        GeometryReader { g in
            let u = g.size.width / lid.width
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous).fill(LinearGradient(colors: [Color(nsColor: MacFinish.color(k, 1.08)), Color(nsColor: MacFinish.color(k, 0.9))], startPoint: .topLeading, endPoint: .bottomTrailing)).onTapGesture { ed.sticker = nil }
                ForEach(all) { s in
                    StickerArt(s: s, side: s.size * u).overlay { if ed.sticker == s.id { RoundedRectangle(cornerRadius: 6).strokeBorder(Dawn.tangerine, style: StrokeStyle(lineWidth: 1.5, dash: [5, 3])).padding(-7) } }.contentShape(Rectangle())
                        .rotationEffect(.degrees(s.turn)).position(x: s.x * g.size.width, y: s.y * g.size.height)
                        .gesture(DragGesture(minimumDistance: 0, coordinateSpace: .named("lid")).onChanged { v in
                            ed.sticker = s.id; let o = store.config.desk.stickers.first { $0.id == s.id } ?? s; guard hypot(v.translation.width, v.translation.height) > 2 || hand != nil else { return }
                            hand = (s.id, min(max(o.x + v.translation.width / g.size.width, 0.03), 0.97), min(max(o.y + v.translation.height / g.size.height, 0.04), 0.96)); MacPageModel.open?.stage?.mac.paste(all); MacPageModel.open?.stage?.stir()
                        }.onEnded { _ in if let h = hand, let i = store.config.desk.stickers.firstIndex(where: { $0.id == h.id }) { store.config.desk.stickers[i].x = h.x; store.config.desk.stickers[i].y = h.y }; hand = nil })
                        .accessibilityElement(children: .ignore).accessibilityLabel("Sticker \(s.value)")
                }
                if all.isEmpty { Text("Pick a sticker").font(.system(size: 13, weight: .bold)).foregroundStyle((k.sum() > 1.5 ? Color.black : .white).opacity(0.45)).allowsHitTesting(false) }
            }
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous)).coordinateSpace(.named("lid"))
        }
        .aspectRatio(a, contentMode: .fit).frame(maxHeight: 300).frame(maxWidth: .infinity)
    }
}
