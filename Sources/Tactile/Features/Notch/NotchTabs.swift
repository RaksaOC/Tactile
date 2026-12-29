import AppKit
import SwiftUI

// MARK: - What is in the notch

/// The pieces a tab of the open notch can be made of.
enum NotchBlock: String, Codable, CaseIterable, Identifiable {
    case music, calendar, shelf, camera, ring, timer, stats, tools, clipboard, mixer, layouts, buttons, agents
    case convert, sounds, booth, pet, games, hands
    var id: String { rawValue }
    var label: String {
        switch self {
        case .music: return "Now Playing"
        case .calendar: return "Calendar"
        case .shelf: return "File Shelf"
        case .camera: return "Mirror"
        case .ring: return "Ring Light"
        case .timer: return "Timer"
        case .stats: return "Stats"
        case .tools: return "Tools"
        case .clipboard: return "Clipboard"
        case .mixer: return "Mixer"
        case .layouts: return "Window Layouts"
        case .buttons: return "My Buttons"
        case .agents: return "AI Agents"
        case .convert: return "Drop to Convert"
        case .sounds: return "Focus Sounds"
        case .booth: return "Photo Booth"
        case .pet: return "Pet"
        case .games: return "Games"
        case .hands: return "Rock Paper Scissors"
        }
    }
    var symbol: String {
        switch self {
        case .music: return "music.note"
        case .calendar: return "calendar"
        case .shelf: return "tray.full.fill"
        case .camera: return "camera.fill"
        case .ring: return "rectangle.inset.filled"
        case .timer: return "timer"
        case .stats: return "chart.bar.fill"
        case .tools: return "wrench.and.screwdriver.fill"
        case .clipboard: return "doc.on.clipboard.fill"
        case .mixer: return "slider.vertical.3"
        case .layouts: return "rectangle.split.2x2.fill"
        case .buttons: return "square.grid.2x2.fill"
        case .agents: return "sparkles"
        case .convert: return "arrow.triangle.2.circlepath"
        case .sounds: return "cloud.rain.fill"
        case .booth: return "photo.stack.fill"
        case .pet: return "pawprint.fill"
        case .games: return "gamecontroller.fill"
        case .hands: return "hand.raised.fingers.spread.fill"
        }
    }
    /// Blocks that keep one width; the others share what is left.
    var width: CGFloat? {
        switch self { case .calendar: return 170; case .ring: return 176; case .timer: return 150; case .tools: return 124; case .pet: return 150; default: return nil }
    }
}

struct NotchPageSpec: Codable, Equatable, Identifiable {
    var id = UUID().uuidString
    var symbol = "star.fill"
    var blocks: [NotchBlock] = []
    static let most = 4
    static let symbols = ["house.fill", "sparkles", "star.fill", "heart.fill", "bolt.fill", "tray.full.fill", "camera.fill", "square.grid.2x2.fill", "music.note", "calendar", "timer", "chart.bar.fill", "doc.on.clipboard.fill", "slider.vertical.3", "rectangle.split.2x2.fill", "rectangle.inset.filled", "gamecontroller.fill", "briefcase.fill", "moon.fill", "leaf.fill", "flame.fill"]
}

/// Something small beside the closed notch.
enum NotchGlance: String, Codable, CaseIterable, Identifiable {
    case none, time, date, battery, processor, memory, heat, download, pet
    var id: String { rawValue }
    var label: String {
        switch self { case .none: return "Nothing"; case .pet: return "Pet"; case .time: return "Time"; case .date: return "Date"; case .battery: return "Battery"; case .processor: return "Processor"; case .memory: return "Memory"; case .heat: return "Heat"; case .download: return "Download speed" }
    }
}

extension NotchConfig {
    static let openWidths = 420.0...1000.0, openHeights = 180.0...340.0, extras = 0.0...320.0

    /// Set at the start, when this Mac has seen an agent.
    static var agentsTab = false
    /// The tabs to show. Until they are edited they follow the switches of older versions.
    var pages: [NotchPageSpec] {
        if !tabs.isEmpty { return tabs }
        var l = [NotchPageSpec(id: "home", symbol: "house.fill", blocks: calendar ? [.music, .calendar] : [.music])]
        if shelf { l.append(NotchPageSpec(id: "shelf", symbol: "tray.full.fill", blocks: [.shelf])) }
        if mirror { l.append(NotchPageSpec(id: "mirror", symbol: "camera.fill", blocks: [.camera, .ring])) }
        if Self.agentsTab { l.append(NotchPageSpec(id: "agents", symbol: "sparkles", blocks: [.agents])) }
        l.append(NotchPageSpec(id: "tools", symbol: "square.grid.2x2.fill", blocks: [.timer, .stats, .tools]))
        return l
    }
    func page(with b: NotchBlock) -> NotchPageSpec? { pages.first { $0.blocks.contains(b) } }
    /// The tab next to this one; the ends stay put.
    func neighbour(of id: String, _ step: Int) -> String? {
        let l = pages; let i = (l.firstIndex { $0.id == id } ?? 0) + step
        return l.indices.contains(i) ? l[i].id : nil
    }
    /// Black on each side of the closed notch.
    var wing: CGFloat {
        let e = CGFloat(min(max(extraWidth, Self.extras.lowerBound), Self.extras.upperBound)) / 2
        return max(e, left == .none && right == .none ? 0 : left == .download || right == .download ? 74 : 54)
    }
    func openSize(notch: CGSize) -> CGSize {
        CGSize(width: max(min(max(openWidth, Self.openWidths.lowerBound), Self.openWidths.upperBound), notch.width + 220), height: min(max(openHeight, Self.openHeights.lowerBound), Self.openHeights.upperBound))
    }
}

// MARK: - Swipes

/// Two fingers going sideways turn one page per swipe, however long the swipe is.
struct NotchSwipe {
    enum Phase { case began, moved, ended, coasting, wheel }
    private var x = 0.0, y = 0.0, done = false, lastWheel = -10.0
    /// Fingers to the left bring the next tab (1), to the right the one before (-1).
    mutating func move(_ dx: Double, _ dy: Double, _ phase: Phase, now: Double) -> Int? {
        switch phase {
        case .began: x = 0; y = 0; done = false
        case .ended: x = 0; y = 0; done = false; return nil
        case .coasting: return nil
        case .wheel: // a mouse has no fingers to lift
            guard abs(dx) > 0.5, abs(dx) > abs(dy), now - lastWheel > 0.35 else { return nil }
            lastWheel = now; return dx < 0 ? 1 : -1
        case .moved: break
        }
        guard !done else { return nil }
        x += dx; y += dy
        guard abs(x) > 34, abs(x) > abs(y) * 1.6 else { return nil }
        done = true
        return x < 0 ? 1 : -1
    }
    var sideways: Bool { done || abs(x) > abs(y) }
}

// MARK: - Blocks

struct NotchPageView: View {
    let page: NotchPageSpec
    let ns: Namespace.ID
    let targeted: Bool
    /// Every block in a box of its own, made of this.
    var boxes: NotchFinish?
    @ObservedObject private var store = ConfigStore.shared

    var body: some View {
        let tight = page.blocks.count > 2
        if page.blocks.isEmpty {
            Button("Choose what goes here") { MainWindow.shared.show(.notch) }.buttonStyle(.plain).font(.system(size: 12, weight: .medium)).foregroundStyle(Dawn.tangerine).frame(maxWidth: .infinity, maxHeight: .infinity)
                .background { if let boxes { NotchSkin(shape: RoundedRectangle(cornerRadius: corner(22), style: .continuous), finish: boxes) } }
        } else if let boxes {
            HStack(spacing: 8) {
                ForEach(page.blocks) { b in
                    placed(b, tight).padding(14).frame(maxHeight: .infinity).notchPiece(22, boxes)
                }
            }
        } else {
            HStack(spacing: tight ? 12 : 16) {
                ForEach(Array(page.blocks.enumerated()), id: \.element) { i, b in
                    if i > 0 { Rectangle().fill(Color.lit.opacity(0.1)).frame(width: 1) }
                    placed(b, tight)
                }
            }
        }
    }

    @ViewBuilder private func placed(_ b: NotchBlock, _ tight: Bool) -> some View {
        // pictures and games are drawn for the dark: on a light finish they get a dark plate
        let plate = store.config.notch.finish.light && [.games, .pet, .hands, .booth, .convert, .sounds, .layouts].contains(b)
        Group { if plate { block(b, tight).padding(10).background(RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(Color(red: 0.08, green: 0.08, blue: 0.09))).environment(\.colorScheme, .dark) } else { block(b, tight) } }
            .frame(maxWidth: page.blocks.count == 1 ? .infinity : b.width ?? .infinity, alignment: b == .calendar ? .leading : .center)
    }

    @ViewBuilder private func block(_ b: NotchBlock, _ tight: Bool) -> some View {
        switch b {
        case .music: MusicBlock(ns: ns, tight: tight, flies: store.config.notch.form.whole)
        case .calendar: CalendarPanel(calendar: .shared)
        case .shelf: ShelfTab(targeted: targeted)
        case .camera: MirrorTab()
        case .ring: RingBlock(store: store)
        case .timer: TimerBlock()
        case .stats: StatsBlock()
        case .tools: ToolsBlock()
        case .clipboard: ClipBlock()
        case .mixer: ScrollView(showsIndicators: false) { MixerMenu(store: store).controlSize(.small) }
        case .layouts: LayoutsBlock()
        case .agents: AgentsBlock(tight: tight)
        case .convert: ConvertBlock()
        case .sounds: SoundsBlock(store: store)
        case .booth: BoothBlock()
        case .pet: PetBlock()
        case .games: GamesBlock()
        case .hands: HandsBlock()
        case .buttons: ButtonsBlock(buttons: store.config.notch.buttons)
        }
    }
}

private struct RingBlock: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var ring = RingLight.shared
    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            Button { ring.toggle() } label: {
                Label(ring.on ? "Light on" : "Ring light", systemImage: ring.on ? "rectangle.inset.filled" : "rectangle")
                    .font(.system(size: 12, weight: .semibold)).lineLimit(1).frame(maxWidth: .infinity).padding(.vertical, 7)
                    .foregroundStyle(ring.on ? Dawn.mark : Color.lit).background(Pill().fill(ring.on ? Dawn.tangerine : Color.lit.opacity(0.12)))
            }
            .buttonStyle(PressableButtonStyle())
            RingSwatches(config: $store.config.ring, size: 18, ink: .lit)
            Slider(value: $store.config.ring.level, in: 0.1...1).controlSize(.mini).tint(Dawn.tangerine).accessibilityLabel("Brightness")
        }
    }
}

private struct ClipBlock: View {
    @ObservedObject private var clips = ClipboardHistory.shared
    @State private var copied: UUID?
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 4) {
                if clips.items.isEmpty { Text("Nothing copied yet").font(.system(size: 12)).foregroundStyle(Color.lit.faint(0.5)).padding(.top, 40) }
                ForEach(clips.items.prefix(12)) { i in
                    Button { clips.copy(i); copied = i.id } label: {
                        HStack(spacing: 8) {
                            Image(systemName: copied == i.id ? "checkmark" : i.kind == .image ? "photo" : i.kind == .files ? "doc" : "text.alignleft").frame(width: 14).foregroundStyle(copied == i.id ? Dawn.tangerine : Color.lit.opacity(0.5))
                            Text(i.kind == .image ? "Picture" : i.kind == .files ? (i.files ?? []).map { ($0 as NSString).lastPathComponent }.joined(separator: ", ") : (i.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "\n", with: " ")).lineLimit(1)
                            Spacer(minLength: 0)
                        }
                        .font(.system(size: 11.5, weight: .medium)).padding(.horizontal, 10).padding(.vertical, 6)
                        .background(RoundedRectangle(cornerRadius: corner(9)).fill(Color.lit.opacity(0.07))).contentShape(Rectangle())
                    }
                    .buttonStyle(PressableButtonStyle())
                }
            }
        }
    }
}

private struct LayoutsBlock: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 74), spacing: 8)], spacing: 8) {
                ForEach(SnapLayout.all) { l in LayoutTile(layout: l, onPick: { WidgetMenuView.place(l, $0) }).frame(height: 44) }
            }
        }
    }
}

private struct ButtonsBlock: View {
    let buttons: [PadAction]
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 104), spacing: 8)], spacing: 8) {
            ForEach(Array(buttons.enumerated()), id: \.offset) { _, a in
                Button { ActionRunner.run(a) } label: {
                    Label(a.displayName, systemImage: a.kind.symbol).font(.system(size: 11.5, weight: .medium)).lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading).padding(.horizontal, 10).padding(.vertical, 9).background(Pill().fill(Color.lit.opacity(0.1)))
                }
                .buttonStyle(PressableButtonStyle())
            }
        }
        .frame(maxHeight: .infinity, alignment: .center)
    }
}

/// One small fact beside the closed notch.
struct GlanceView: View {
    let glance: NotchGlance
    @ObservedObject private var stats = StatsSampler.shared
    @ObservedObject private var ports = PortMonitor.shared
    @ObservedObject private var net = NetworkLab.shared
    private var samples: Bool { [.processor, .memory, .heat].contains(glance) }

    var body: some View {
        Group {
            switch glance {
            case .none: Color.clear
            case .pet: PetFace(size: 24)
            case .time: TimelineView(.everyMinute) { Text($0.date, format: .dateTime.hour().minute()) }
            case .date: TimelineView(.everyMinute) { Text($0.date, format: .dateTime.day().month(.abbreviated)) }
            case .battery: Text("\(ports.battery.percent)%").foregroundStyle(ports.battery.external ? Color.green : Color.lit)
            case .processor: Label("\(Int(stats.cpu * 100))%", systemImage: "cpu")
            case .memory: Label("\(Int(Double(stats.memUsed) / Double(max(stats.memTotal, 1)) * 100))%", systemImage: "memorychip")
            case .heat: Text(stats.thermal.soc > 0 ? "\(Int(stats.thermal.soc))°" : "")
            case .download: Label(NetworkLab.rate(net.down), systemImage: "arrow.down")
            }
        }
        .labelStyle(GlanceLabel()).font(.system(size: 11, weight: .semibold, design: .rounded)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.7)
        .onAppear { if samples { stats.retain() }; if glance == .download { net.retain() } }.onDisappear { if samples { stats.release() }; if glance == .download { net.release() } }
        .id(glance)
    }
}
private struct GlanceLabel: LabelStyle {
    func makeBody(configuration c: Configuration) -> some View { HStack(spacing: 3) { c.icon.font(.system(size: 9.5, weight: .bold)).foregroundStyle(Dawn.tangerine); c.title } }
}

// MARK: - Settings

struct NotchTabsEditor: View {
    @ObservedObject var store: ConfigStore

    private var pages: [NotchPageSpec] { store.config.notch.pages }
    private func edit(_ f: (inout [NotchPageSpec]) -> Void) { var l = pages; f(&l); if !l.isEmpty { withAnimation(.spring(duration: 0.3)) { store.config.notch.tabs = l } } }

    var body: some View {
        Section {
            ForEach(Array(pages.enumerated()), id: \.element.id) { i, p in
                HStack(alignment: .top, spacing: 12) {
                    Menu {
                        ForEach(NotchPageSpec.symbols, id: \.self) { s in Button { edit { $0[i].symbol = s } } label: { Label(s.replacingOccurrences(of: ".fill", with: "").replacingOccurrences(of: ".", with: " ").capitalized, systemImage: s) } }
                    } label: { Image(systemName: p.symbol).font(.system(size: 13, weight: .bold)).foregroundStyle(.white).frame(width: 36, height: 30).background(Pill().fill(Dawn.ink)) }
                    .menuStyle(.button).buttonStyle(.plain).menuIndicator(.hidden).fixedSize().help("Icon")
                    ChipFlow(spacing: 6) {
                        ForEach(p.blocks) { b in
                            HStack(spacing: 5) {
                                Image(systemName: b.symbol).font(.system(size: 10, weight: .bold)); Text(b.label).lineLimit(1)
                                Button { edit { $0[i].blocks.removeAll { $0 == b } } } label: { Image(systemName: "xmark").font(.system(size: 8, weight: .heavy)).padding(3).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel("Remove \(b.label)")
                            }
                            .font(.system(size: 12, weight: .semibold)).padding(.leading, 10).padding(.trailing, 6).padding(.vertical, 6)
                            .foregroundStyle(Dawn.on(Dawn.tangerine)).background(Pill().fill(Dawn.tangerine))
                            .contextMenu { Button("Move left") { shift(i, b, -1) }; Button("Move right") { shift(i, b, 1) } }
                        }
                        if p.blocks.count < NotchPageSpec.most {
                            Menu { ForEach(NotchBlock.allCases.filter { !p.blocks.contains($0) }) { b in Button { edit { $0[i].blocks.append(b) } } label: { Label(b.label, systemImage: b.symbol) } } }
                            label: { Image(systemName: "plus").font(.system(size: 11, weight: .heavy)).frame(width: 30, height: 27).background(Pill().fill(Dawn.text.opacity(0.1))) }
                            .menuStyle(.button).buttonStyle(.plain).menuIndicator(.hidden).fixedSize().help("Add")
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 10) {
                        Button { edit { $0.swapAt(i, i - 1) } } label: { Image(systemName: "chevron.up") }.disabled(i == 0)
                        Button { edit { $0.swapAt(i, i + 1) } } label: { Image(systemName: "chevron.down") }.disabled(i == pages.count - 1)
                        Button { edit { $0.remove(at: i) } } label: { Image(systemName: "trash") }.disabled(pages.count == 1)
                    }
                    .buttonStyle(.borderless).padding(.top, 6)
                }
                .padding(.vertical, 3)
            }
            HStack {
                Button { edit { $0.append(NotchPageSpec()) } } label: { Label("Add a tab", systemImage: "plus") }.disabled(pages.count >= 6)
                Spacer()
                if !store.config.notch.tabs.isEmpty { Button("Start over") { withAnimation { store.config.notch.tabs = [] } } }
            }
        } header: { Text("Tabs") }
        if pages.contains(where: { $0.blocks.contains(.buttons) }) {
            Section("My buttons") {
                ForEach(store.config.notch.buttons.indices, id: \.self) { i in
                    HStack(alignment: .top) {
                        ActionEditor(title: "Button \(i + 1)", action: Binding(get: { store.config.notch.buttons.indices.contains(i) ? store.config.notch.buttons[i] : PadAction() }, set: { if store.config.notch.buttons.indices.contains(i) { store.config.notch.buttons[i] = $0 } }))
                        Button { store.config.notch.buttons.remove(at: i) } label: { Image(systemName: "trash") }.buttonStyle(.borderless).padding(.top, 4)
                    }
                }
                Button { store.config.notch.buttons.append(PadAction(.playPause)) } label: { Label("Add a button", systemImage: "plus") }.disabled(store.config.notch.buttons.count >= 8)
            }
        }
    }
    private func shift(_ i: Int, _ b: NotchBlock, _ by: Int) { edit { l in if let k = l[i].blocks.firstIndex(of: b), l[i].blocks.indices.contains(k + by) { l[i].blocks.swapAt(k, k + by) } } }
}

/// Chips that go on to the next line.
private struct ChipFlow: Layout {
    var spacing: CGFloat
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize { place(proposal.width ?? 400, subviews).size }
    func placeSubviews(in r: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) { for (v, p) in zip(subviews, place(r.width, subviews).at) { v.place(at: CGPoint(x: r.minX + p.x, y: r.minY + p.y), proposal: .unspecified) } }
    private func place(_ w: CGFloat, _ s: Subviews) -> (size: CGSize, at: [CGPoint]) {
        var x: CGFloat = 0, y: CGFloat = 0, line: CGFloat = 0, at: [CGPoint] = []
        for v in s { let z = v.sizeThatFits(.unspecified); if x > 0, x + z.width > w { x = 0; y += line + spacing; line = 0 }; at.append(CGPoint(x: x, y: y)); x += z.width + spacing; line = max(line, z.height) }
        return (CGSize(width: w, height: y + line), at)
    }
}
