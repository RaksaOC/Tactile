import AppKit
import SwiftUI

/// The first page: how the Mac is doing, every feature with its switch, and what is worth a try.
struct DashboardPage: View {
    @ObservedObject var store: ConfigStore
    let go: (Page) -> Void
    @ObservedObject private var ed = DashEditor.shared

    var body: some View {
        GeometryReader { g in
            if ed.on { DashArranger(store: store, width: g.size.width - 48) { DashCardView(item: $0, store: store, width: g.size.width - 48, go: { _ in }) } }
            else { ScrollView { DashboardGrid(store: store, width: g.size.width - 48, go: go).padding(24) } }
        }
        .onDisappear { ed.on = false }
        .live({
            StatsSampler.shared.retain(); MotionHub.shared.retainUI(calm: true); LightController.shared.retainUI()
            NetworkLab.shared.retain(); DiskMonitor.shared.retain(); BluetoothMonitor.shared.refresh()
        }, {
            StatsSampler.shared.release(); MotionHub.shared.releaseUI(calm: true); LightController.shared.releaseUI()
            NetworkLab.shared.release(); DiskMonitor.shared.release()
        })
    }
}

struct DashboardGrid: View {
    @ObservedObject var store: ConfigStore
    let width: CGFloat
    let go: (Page) -> Void

    /// Every part listens to its own numbers, so a busy sensor redraws one card and not the page.
    var body: some View {
        DashLayout { ForEach(store.config.dashboard.all) { i in DashCardView(item: i, store: store, width: width, go: go).dashSpan(i.size) } }.frame(width: width)
    }
}

/// One thing on the dashboard.
struct DashCardView: View {
    let item: DashItem
    @ObservedObject var store: ConfigStore
    let width: CGFloat
    let go: (Page) -> Void

    var body: some View {
        switch item.kind {
        case .battery: BatteryCard(store: store, go: go)
        case .load: LoadCard(go: go)
        case .sensors: SensorStrip(go: go)
        case .network: NetworkCard(go: go)
        case .storage: StorageCard(go: go)
        case .heat: HeatCard(go: go)
        case .devices: DevicesCard(go: go)
        case .wrapped: WrappedStrip(store: store, wide: item.size.wide, go: go)
        case .features: SwitchBoard(store: store, columns: width > 940 ? 4 : 3, go: go)
        case .tryout: VStack(alignment: .leading, spacing: 14) { Text("Worth a try").font(.giant(26)).tracking(-0.5).foregroundStyle(Dawn.text).accessibilityAddTraits(.isHeader); Showcase(store: store, width: width, gap: DashPack.gap, go: go) }.padding(.top, 14)
        case .clock: ClockCard(go: go)
        case .timer: TimerCard(go: go)
        case .music: MusicCard(go: go)
        case .awake: AwakeCard(go: go)
        case .lid: single { LidSense(go: go) }
        case .tilt: single { TiltSense(go: go) }
        case .light: single { LightSense(go: go) }
        case .signal: single { SignalSense(go: go) }
        case .slaps: single { SlapSense(go: go) }
        }
    }
    private func single<V: View>(@ViewBuilder _ v: () -> V) -> some View { v().slab(24).environment(\.colorScheme, .dark).foregroundStyle(.white) }
}

// MARK: - Cards

/// A dark card that opens a page.
private struct DashCard<Content: View>: View {
    let page: Page
    let go: (Page) -> Void
    var inset: CGFloat = 18
    @ViewBuilder let content: Content
    var body: some View {
        Button { go(page) } label: {
            content.padding(inset).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .slab(24).environment(\.colorScheme, .dark).foregroundStyle(.white).contentShape(Rectangle())
        }
        .buttonStyle(PressableButtonStyle())
    }
}

private struct CardHead: View {
    let title: String, symbol: String, tint: Color
    var body: some View {
        HStack(spacing: 7) {
            Image(systemName: symbol).font(.system(size: 13, weight: .bold)).foregroundStyle(tint)
            Text(title).font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.faint(0.65)).lineLimit(1)
        }
    }
}

private extension Array where Element == Double {
    /// Without the zeros from before anybody measured.
    var measured: [Double] { let m = Array(drop { $0 == 0 }); return m.count > 1 ? m : [m.first ?? 0, m.first ?? 0] }
}

private struct BatteryCard: View {
    @ObservedObject var store: ConfigStore
    let go: (Page) -> Void
    @ObservedObject private var ports = PortMonitor.shared

    var body: some View {
        let b = ports.battery, c = store.config.charge, low = !b.external && Double(b.percent) <= c.low.level
        DashCard(page: .charge, go: go, inset: 20) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .firstTextBaseline, spacing: 5) {
                    Text("\(b.percent)").font(.giant(66)).tracking(-2).monospacedDigit().contentTransition(.numericText())
                    Text("%").font(.giant(26)).foregroundStyle(.white.faint(0.55))
                }
                .lineLimit(1).minimumScaleFactor(0.5).frame(height: 66)
                Text(line(b)).font(.system(size: 13, weight: .semibold)).foregroundStyle(.white.faint(0.75)).lineLimit(1).padding(.top, 2)
                Spacer(minLength: 10)
                GeometryReader { g in
                    let r = RoundedRectangle(cornerRadius: corner(10), style: .continuous)
                    ZStack(alignment: .leading) {
                        r.fill(.white.opacity(0.12))
                        r.fill(LinearGradient(colors: low ? [.lowRed, .lowRed] : [Dawn.tangerine, Dawn.amber], startPoint: .leading, endPoint: .trailing)).frame(width: max(12, g.size.width * CGFloat(b.percent) / 100))
                        if c.enabled { Pill().fill(Dawn.cream).frame(width: 4, height: g.size.height + 8).offset(x: g.size.width * c.limit / 100 - 2).help("Charge limit: \(Int(c.limit))%") }
                    }
                }
                .frame(height: 30)
                ViewThatFits(in: .horizontal) { HStack(spacing: 14) {
                    fact("heart.fill", "\(Int(b.health))%", "Health")
                    fact("arrow.triangle.2.circlepath", "\(b.cycles) cycles", "Cycles")
                    if b.temperature > 0 { fact("thermometer.medium", "\(Int(b.temperature.rounded()))°", "Battery heat") }
                }
                HStack(spacing: 12) { fact("heart.fill", "\(Int(b.health))%", "Health"); if b.temperature > 0 { fact("thermometer.medium", "\(Int(b.temperature.rounded()))°", "Battery heat") } } }
                .padding(.top, 14)
            }
        }
    }

    private func line(_ b: BatteryInfo) -> String {
        if b.external { return b.charging ? String(format: "Charging with %.0f W", b.inputWatts) : "Plugged in" }
        let use = String(format: "%.0f W", abs(b.powerWatts))
        return b.timeRemaining > 0 && b.timeRemaining < 6000 ? "\(b.timeRemaining / 60) h \(b.timeRemaining % 60) min left · \(use)" : "On battery · \(use)"
    }
    private func fact(_ symbol: String, _ text: String, _ help: String) -> some View {
        HStack(spacing: 5) { Image(systemName: symbol).foregroundStyle(Dawn.amber); Text(text).monospacedDigit().foregroundStyle(.white.faint(0.75)) }
            .font(.system(size: 12, weight: .semibold)).lineLimit(1).help(help)
    }
}

/// Processor, memory and graphics as dials, over the last minutes of the processor.
private struct LoadCard: View {
    let go: (Page) -> Void
    @ObservedObject private var s = StatsSampler.shared

    var body: some View {
        let mem = s.memTotal > 0 ? s.memUsed / s.memTotal : 0
        DashCard(page: .stats, go: go, inset: 0) {
            GeometryReader { g in let d = min(94, (g.size.width - 24) / 3 - 16); ZStack(alignment: .bottom) {
                Sparkline(values: s.cpuHistory.measured, range: 0...1, color: Dawn.tangerine).frame(height: 46).opacity(0.8).accessibilityHidden(true)
                HStack(spacing: 0) {
                    dial(d, "Processor", s.cpu, "Load \(String(format: "%.1f", s.load[0]))", Dawn.tangerine)
                    dial(d, "Memory", mem, "\(Bytes.text(s.memUsed)) used", Dawn.amber)
                    dial(d, "Graphics", s.gpu, "\(Bytes.text(s.gpuMemory)) used", Dawn.sky)
                }
                .padding(.horizontal, 12).padding(.top, 18).frame(maxHeight: .infinity, alignment: .top)
            } }
        }
    }

    private func dial(_ d: CGFloat, _ name: String, _ v: Double, _ line: String, _ tint: Color) -> some View {
        VStack(spacing: 5) {
            ZStack {
                GaugeLayer(value: v, width: 11, tint: tint)
                Text("\(Int((v * 100).rounded()))").font(.giant(27)).monospacedDigit()
            }
            .frame(width: d, height: d).padding(5)
            VStack(spacing: 1) {
                Text(name).font(.system(size: 13, weight: .bold))
                Text(line).font(.system(size: 11, weight: .medium)).monospacedDigit().foregroundStyle(.white.faint(0.6)).lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore).accessibilityLabel(name).accessibilityValue("\(Int(v * 100)) percent, \(line)")
    }
}

private struct NetworkCard: View {
    let go: (Page) -> Void
    @ObservedObject private var net = NetworkLab.shared

    var body: some View {
        let top = max(net.downHistory.max() ?? 0, net.upHistory.max() ?? 0, 20_000)
        DashCard(page: .network, go: go, inset: 0) {
            ZStack(alignment: .topLeading) {
                VStack { Spacer(); ZStack {
                    Sparkline(values: net.downHistory, range: 0...top, color: Dawn.sky)
                    Sparkline(values: net.upHistory, range: 0...top, color: Dawn.amber, fill: false)
                }.frame(height: 52) }.accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 8) {
                    CardHead(title: net.ssid ?? "Network", symbol: "wifi", tint: Dawn.sky)
                    HStack(spacing: 14) { speed("arrow.down", net.down, Dawn.sky); speed("arrow.up", net.up, Dawn.amber) }
                }
                .padding(18)
            }
        }
    }
    private func speed(_ symbol: String, _ v: Double, _ tint: Color) -> some View {
        HStack(spacing: 5) { Image(systemName: symbol).font(.system(size: 12, weight: .heavy)).foregroundStyle(tint); Text(NetworkLab.rate(v)).font(.giant(16)).monospacedDigit() }.lineLimit(1).minimumScaleFactor(0.6)
    }
}

private struct StorageCard: View {
    let go: (Page) -> Void
    @ObservedObject private var s = StatsSampler.shared

    var body: some View {
        let used = s.diskTotal > 0 ? (s.diskTotal - s.diskFree) / s.diskTotal : 0
        DashCard(page: .storage, go: go) {
            VStack(alignment: .leading, spacing: 8) {
                HStack { CardHead(title: "Storage", symbol: "externaldrive.fill", tint: Dawn.tangerine); Spacer(); DiskLights() }
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text(Bytes.text(s.diskFree)).font(.giant(23)).monospacedDigit()
                    Text("free").font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.faint(0.6))
                }
                .lineLimit(1).minimumScaleFactor(0.6)
                Spacer(minLength: 0)
                MeterBar(value: used, color: used > 0.92 ? .lowRed : Dawn.tangerine).accessibilityLabel("\(Int(used * 100)) percent full")
            }
        }
    }
}

private struct DiskLights: View {
    @ObservedObject private var disks = DiskMonitor.shared
    var body: some View {
        HStack(spacing: 4) {
            Circle().fill(disks.reading ? Color.savedGreen : .white.opacity(0.16)).frame(width: 7).help("Reading")
            Circle().fill(disks.writing ? Dawn.amber : .white.opacity(0.16)).frame(width: 7).help("Writing")
        }
        .accessibilityHidden(true)
    }
}

private struct HeatCard: View {
    let go: (Page) -> Void
    @ObservedObject private var s = StatsSampler.shared

    var body: some View {
        let t = s.thermal, f = t.fans.first
        DashCard(page: t.fans.isEmpty ? .power : .fans, go: go) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 8) {
                    CardHead(title: "Heat", symbol: "thermometer.medium", tint: t.soc > 90 ? .lowRed : Dawn.amber)
                    Text(t.soc > 0 ? "\(Int(t.soc.rounded()))°" : "–").font(.giant(23)).monospacedDigit()
                    Spacer(minLength: 0)
                    Text(f.map { $0.actual < 1 ? "Fans off" : "\(Int($0.actual)) rpm" } ?? String(format: "%.0f W", t.systemWatts)).font(.system(size: 11.5, weight: .medium)).monospacedDigit().foregroundStyle(.white.faint(0.6)).lineLimit(1)
                }
                Spacer(minLength: 0)
                if let f { FanWheel(rpm: f.actual, share: f.max > 0 ? f.actual / f.max : 0, size: 62) }
            }
        }
    }
}

/// The year so far, in a line.
private struct WrappedStrip: View {
    @ObservedObject var store: ConfigStore
    let wide: Int
    let go: (Page) -> Void
    @ObservedObject private var t = Tally.shared

    var body: some View {
        let year = String(Tally.day().prefix(4)), on = store.config.fun.tally, hours = Int(t.book.day(year).reduce(0, +) / 60), won = t.book.won.count
        Button { go(.wrapped) } label: {
            HStack(alignment: .bottom, spacing: 22) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 7) { Image(systemName: "trophy.fill").font(.system(size: 13, weight: .bold)); Text("Wrapped \(year)").font(.system(size: 12, weight: .bold)).lineLimit(1) }
                    Spacer(minLength: 0)
                    Text(on || hours > 0 ? "\(hours) \(hours == 1 ? "hour" : "hours") together" : "Count your year").font(.giant(wide == 6 ? 25 : 32)).tracking(-0.6).lineLimit(1).minimumScaleFactor(0.55)
                    Text(on || won > 0 ? "\(won) of \(Award.all.count) achievements" : "Clicks, scrolling and slaps. Only numbers").font(.system(size: 12, weight: .semibold)).opacity(0.8).lineLimit(1).padding(.top, 2)
                }
                .frame(maxHeight: .infinity, alignment: .leading)
                if wide > 6 {
                    Spacer(minLength: 0)
                    ForEach(wide == 12 ? [Tallied.clicks, .scrolled, .slaps] : [Tallied.clicks], id: \.self) { k in
                        VStack(alignment: .leading, spacing: 0) { Text(t.book.total(k, year).formatted(.number.notation(.compactName).precision(.significantDigits(1...3)))).font(.giant(24)); Text(k.label).font(.system(size: 11.5, weight: .bold)).opacity(0.75) }.fixedSize()
                    }
                }
            }
            .foregroundStyle(Dawn.mark).padding(18).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .background(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .topLeading, endPoint: .bottomTrailing)).clipShape(RoundedRectangle(cornerRadius: corner(24), style: .continuous)).contentShape(Rectangle())
        }
        .buttonStyle(PressableButtonStyle()).onAppear { t.refresh() }
    }
}

private struct DevicesCard: View {
    let go: (Page) -> Void
    @ObservedObject private var bt = BluetoothMonitor.shared
    @ObservedObject private var ports = PortMonitor.shared

    var body: some View {
        let l = bt.devices.filter(\.connected), used = ports.ports.filter(\.connected).count
        DashCard(page: l.isEmpty ? .ports : .bluetooth, go: go) {
            VStack(alignment: .leading, spacing: 6) {
                CardHead(title: "Devices", symbol: "dot.radiowaves.left.and.right", tint: Dawn.sky)
                ForEach(l.prefix(2)) { d in
                    HStack(spacing: 7) {
                        Image(systemName: d.symbol).font(.system(size: 13)).frame(width: 19)
                        Text(d.name).font(.system(size: 12.5, weight: .semibold)).lineLimit(1)
                        Spacer(minLength: 2)
                        if let p = d.batteries.map(\.percent).min() { Text("\(p)%").font(.system(size: 12, weight: .bold)).monospacedDigit().foregroundStyle(p <= 15 ? Color.lowRed : .white.faint(0.65)) }
                    }
                }
                Spacer(minLength: 0)
                Text((l.count > 2 ? "\(l.count - 2) more · " : "") + (used == 0 ? "No ports in use" : used == 1 ? "1 port in use" : "\(used) ports in use")).font(.system(size: 11.5, weight: .medium)).foregroundStyle(.white.faint(0.6)).lineLimit(1)
            }
        }
    }
}

// MARK: - More of them

private struct ClockCard: View {
    let go: (Page) -> Void
    var body: some View {
        DashCard(page: .timer, go: go) {
            TimelineView(.everyMinute) { t in
                VStack(alignment: .leading, spacing: 6) {
                    CardHead(title: t.date.formatted(.dateTime.weekday(.wide)), symbol: "clock.fill", tint: Dawn.amber)
                    Spacer(minLength: 0)
                    Text(t.date.formatted(.dateTime.hour(.defaultDigits(amPM: .omitted)).minute())).font(.giant(44)).tracking(-1.2).monospacedDigit().lineLimit(1).minimumScaleFactor(0.4)
                    Text(t.date.formatted(.dateTime.day().month(.wide))).font(.system(size: 11.5, weight: .medium)).foregroundStyle(.white.faint(0.6)).lineLimit(1)
                }
            }
        }
    }
}
/// A card with buttons of its own on it.
private struct ToolCard<A: View, B: View>: View {
    let page: Page, title: String, symbol: String, tint: Color, go: (Page) -> Void
    @ViewBuilder let words: A
    @ViewBuilder let buttons: B
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            CardHead(title: title, symbol: symbol, tint: tint)
            words
            Spacer(minLength: 0)
            HStack(spacing: 7) { buttons }
        }
        .padding(18).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading).slab(24).environment(\.colorScheme, .dark).foregroundStyle(.white).contentShape(Rectangle()).onTapGesture { go(page) }
    }
}
private struct TimerCard: View {
    let go: (Page) -> Void
    @ObservedObject private var t = FocusTimer.shared
    var body: some View {
        ToolCard(page: .timer, title: "Focus", symbol: "timer", tint: Dawn.tangerine, go: go) { Text(t.running ? FocusTimer.format(t.remaining) : "Ready").font(.giant(27)).monospacedDigit().lineLimit(1) } buttons: {
            if t.running { Button("Stop") { t.cancel() }.buttonStyle(SmallPill()) } else { ForEach([15, 25, 50], id: \.self) { m in Button("\(m) min") { t.start(minutes: Double(m)) }.buttonStyle(SmallPill()) } }
        }
    }
}
private struct MusicCard: View {
    let go: (Page) -> Void
    @ObservedObject private var n = NowPlaying.shared
    var body: some View {
        ToolCard(page: .mixer, title: n.artist.isEmpty ? "Now playing" : n.artist, symbol: "music.note", tint: Dawn.sky, go: go) { Text(n.title.isEmpty ? "Nothing" : n.title).font(.giant(22)).tracking(-0.4).lineLimit(1).minimumScaleFactor(0.6) } buttons: {
            ForEach([("backward.fill", "Previous", n.previous), (n.isPlaying ? "pause.fill" : "play.fill", "Play or pause", n.togglePlay), ("forward.fill", "Next", n.next)], id: \.1) { b in Button(action: b.2) { Image(systemName: b.0) }.buttonStyle(SmallPill()).accessibilityLabel(b.1) }
        }
    }
}
private struct AwakeCard: View {
    let go: (Page) -> Void
    @ObservedObject private var a = AwakeController.shared
    var body: some View {
        ToolCard(page: .awake, title: "Keep awake", symbol: "cup.and.saucer.fill", tint: Dawn.amber, go: go) { Text(a.session == nil ? "Off" : a.session?.until.map { "Until " + $0.formatted(date: .omitted, time: .shortened) } ?? "On").font(.giant(27)).lineLimit(1) } buttons: {
            if a.session != nil { Button("Turn off") { a.stopSession() }.buttonStyle(SmallPill()) } else { Button("1 hour") { a.startSession(minutes: 60) }.buttonStyle(SmallPill()); Button("Always") { a.startSession(minutes: nil) }.buttonStyle(SmallPill()) }
        }
    }
}

// MARK: - Every switch

private struct SwitchBoard: View {
    @ObservedObject var store: ConfigStore
    let columns: Int
    let go: (Page) -> Void
    @ObservedObject private var charge = ChargeController.shared
    @ObservedObject private var fans = FanController.shared

    var body: some View {
        let c = store.config, on = FeatureBoard.on(c), resting = FeatureBoard.resting(c)
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                Text("Features").font(.giant(26)).tracking(-0.5).accessibilityAddTraits(.isHeader)
                Text("\(on) of \(FeatureBoard.all.count) on").font(.system(size: 13, weight: .semibold)).monospacedDigit().opacity(0.6).contentTransition(.numericText())
                Spacer()
                if !resting.isEmpty { Button("Turn \(resting.count) back on") { change(FeatureBoard.backOn) }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark)) }
                if on > 0 { Button("All off") { change(FeatureBoard.allOff) }.buttonStyle(InkPill()).help("Tactile remembers what was on") }
            }
            HStack(alignment: .top, spacing: columns > 3 ? 14 : 4) {
                ForEach(Array(FeatureBoard.columns(columns).enumerated()), id: \.offset) { _, groups in
                    VStack(alignment: .leading, spacing: 18) {
                        ForEach(groups, id: \.self) { i in
                            let g = FeatureBoard.groups[i]
                            VStack(alignment: .leading, spacing: 1) {
                                Text(g.name).font(.system(size: 12, weight: .bold).width(.expanded)).opacity(0.55).padding(.leading, 7).padding(.bottom, 4)
                                ForEach(g.features) { f in
                                    FeatureRow(feature: f, on: f.get(c), needs: needs(f), flip: { v in change { FeatureBoard.set(f, v, &$0) } }, open: { go(f.page) })
                                }
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                }
            }
        }
        .foregroundStyle(Dawn.text).padding(20)
        .background(RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill(Dawn.row))
    }

    private func change(_ f: (inout Config) -> Void) {
        var c = store.config; f(&c)
        withAnimation(.easeOut(duration: 0.18)) { store.config = c }
    }

    /// Why a switch can't be used here.
    private func needs(_ f: Feature) -> String? {
        switch f.id {
        case "limit": return charge.checked && !charge.supported ? "Not on this Mac" : nil
        case "fans": return !fans.hasFans ? "This Mac has no fans" : !fans.ready ? "Needs your OK on the Fans page" : nil
        default: return nil
        }
    }
}

/// The whole row is the switch; the arrow leads to the settings.
private struct FeatureRow: View {
    let feature: Feature, on: Bool, needs: String?
    let flip: (Bool) -> Void, open: () -> Void
    @State private var hover = false

    var body: some View {
        let lit = on && needs == nil
        HStack(spacing: 0) {
            Button { needs == nil ? flip(!on) : open() } label: {
                HStack(spacing: 9) {
                    Image(systemName: feature.symbol).font(.system(size: 11, weight: .bold)).foregroundStyle(lit ? Dawn.on(feature.page.tint) : Dawn.text.opacity(0.5))
                        .frame(width: 24, height: 24).background(RoundedRectangle(cornerRadius: corner(7), style: .continuous).fill(!lit ? Dawn.text.opacity(0.09) : feature.page.tint == Dawn.ink && LookBook.shared.dark ? Color(white: 0.34) : feature.page.tint))
                    Text(feature.name).font(.system(size: 13, weight: .medium)).lineLimit(1).minimumScaleFactor(0.8).allowsTightening(true).opacity(needs == nil ? 1 : 0.45)
                    Spacer(minLength: 4)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain).accessibilityHidden(true)
            Button(action: open) { Image(systemName: "chevron.right").font(.system(size: 10, weight: .heavy)).opacity(0.55).frame(width: 16, height: 24).contentShape(Rectangle()) }
                .buttonStyle(.plain).opacity(hover ? 1 : 0).help("Settings").accessibilityLabel("\(feature.name) settings")
            Toggle(feature.name, isOn: Binding(get: { lit }, set: flip)).toggleStyle(InkSwitch()).disabled(needs != nil).accessibilityHint(needs ?? "")
        }
        .padding(.leading, 5).padding(.trailing, 7).frame(height: 32)
        .background(RoundedRectangle(cornerRadius: corner(9), style: .continuous).fill(Dawn.text.opacity(hover ? 0.06 : 0)))
        .onHover { hover = $0 }
        .help(needs ?? "")
        .contextMenu { Button("Settings…", action: open) }
    }
}

/// A small switch that keeps its colour when the window isn't in front.
struct InkSwitch: ToggleStyle {
    /// On the dark sidebar.
    var night = false
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration: Configuration) -> some View {
        let on = configuration.isOn
        Button { configuration.isOn.toggle() } label: {
            ZStack(alignment: on ? .trailing : .leading) {
                Pill().fill(on ? Dawn.tangerine : night ? .white.opacity(0.24) : Dawn.text.opacity(0.2))
                Pill().fill(.white).frame(width: 14, height: 14).padding(2).shadow(color: .black.opacity(0.2), radius: 1, y: 0.5)
            }
            .frame(width: 32, height: 18).contentShape(Rectangle()).opacity(enabled ? 1 : 0.35)
        }
        .buttonStyle(.plain).animation(.spring(duration: 0.22), value: on)
        .accessibilityRepresentation { Toggle(isOn: configuration.$isOn) { configuration.label } }
    }
}

// MARK: - Worth a try

/// One big picture and six small ones.
private struct Showcase: View {
    @ObservedObject var store: ConfigStore
    let width: CGFloat, gap: CGFloat
    let go: (Page) -> Void
    @ObservedObject private var ring = RingLight.shared
    @State private var wall: CGImage?
    @State private var glow: CGImage?

    var body: some View {
        let c = store.config, h: CGFloat = 176
        Group {
            if width > 880 {
                HStack(spacing: gap) {
                    heart.frame(width: (width - gap) * 0.34)
                    VStack(spacing: gap) {
                        HStack(spacing: gap) { alive(c); wallpaper(c); agents }
                        HStack(spacing: gap) { light; launcher(c); mixer }
                    }
                }
                .frame(height: h * 2 + gap)
            } else {
                VStack(spacing: gap) {
                    heart.frame(height: h)
                    HStack(spacing: gap) { alive(c); wallpaper(c); agents }.frame(height: h)
                    HStack(spacing: gap) { light; launcher(c); mixer }.frame(height: h)
                }
            }
        }
        .task(id: c.wallpaper.palette) {
            let s = c.wallpaper.scene.isDrawn && c.wallpaper.scene != .picture ? c.wallpaper.scene : .dawn
            wall = WallPainter.shared.still(s, 640, 400, palette: c.wallpaper.palette)
            await Task.yield()
            glow = RingPainter.shared.still(RingConfig(), 640, 400)
        }
    }

    private var heart: some View {
        Poster(title: "Low battery", line: "Your notch gets a broken heart until you plug in", page: .charge, big: true, action: ("Try it", { LowBattery.shared.rehearse() }), go: go) { hover in
            ZStack {
                RadialGradient(colors: [Color.lowRed.opacity(0.42), .clear], center: .center, startRadius: 0, endRadius: 190)
                LowBatteryPicture(look: store.config.charge.low.look, moves: hover).frame(width: 260, height: 150).padding(.bottom, 54).id(hover)
            }
        }
    }
    private func alive(_ c: Config) -> some View {
        Poster(title: "Alive", line: "Panels arrive with an effect", page: .look, action: c.alive.enabled ? ("Show me", { Alive.shared.demo() }) : ("Turn on", {
            store.config.alive.enabled = true; Alive.shared.prepare()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { Alive.shared.demo() }
        }), go: go) { hover in
            ZStack {
                LinearGradient(colors: [Color(red: 0.36, green: 0.38, blue: 0.44), Color(red: 0.2, green: 0.21, blue: 0.25)], startPoint: .topLeading, endPoint: .bottomTrailing)
                if hover, Alive.possible, !ConfigStore.pretend { AliveLoop(style: c.alive.style, config: c.alive).aspectRatio(1.6, contentMode: .fill) }
                else if let i = AliveStage.still(c.alive.style) { Image(decorative: i, scale: 1).resizable().aspectRatio(contentMode: .fill) }
            }
        }
    }
    private func wallpaper(_ c: Config) -> some View {
        Poster(title: "Live Wallpaper", line: "A moving desktop", page: .wallpaper, action: (c.wallpaper.enabled ? "Turn off" : "Turn on", { store.config.wallpaper.enabled.toggle() }), go: go) { _ in
            ZStack { Dawn.slab; if let wall { Image(decorative: wall, scale: 1).resizable().aspectRatio(contentMode: .fill) } }
        }
    }
    private var agents: some View {
        Poster(title: "AI agents", line: "See who is busy, in the notch", page: .notch, go: go) { _ in
            ZStack(alignment: .top) {
                LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)
                HStack(spacing: 5) {
                    ForEach([AgentKind.claude, .codex, .gemini], id: \.self) { AgentMark(run: AgentRun(id: $0.rawValue, pid: 0, kind: $0), size: 21) }
                    Spacer(minLength: 30)
                    Text("3 busy").font(.system(size: 12, weight: .bold, design: .rounded)).foregroundStyle(.white)
                }
                .padding(.horizontal, 15).frame(height: 42).frame(maxWidth: 230)
                .background(UnevenRoundedRectangle(bottomLeadingRadius: 17, bottomTrailingRadius: 17, style: .continuous).fill(.black)).padding(.horizontal, 14)
            }
        }
    }
    private var light: some View {
        Poster(title: "Ring Light", line: "Your screen lights your face", page: .ring, action: (ring.on ? "Turn off" : "Turn on", { ring.toggle() }), go: go) { _ in
            ZStack { Color.black; if let glow { Image(decorative: glow, scale: 1).resizable() } }
        }
    }
    private func launcher(_ c: Config) -> some View {
        Poster(title: "Launcher", line: "Apps, files, sums and units", page: .launcher, action: c.launcher.enabled ? ("Open", { LauncherController.shared.show() }) : nil, go: go) { _ in
            ZStack(alignment: .top) {
                LinearGradient(colors: [Dawn.sky, Dawn.sky.opacity(0.55)], startPoint: .top, endPoint: .bottom)
                HStack(spacing: 7) {
                    Image(systemName: "magnifyingglass").font(.system(size: 13, weight: .bold)).opacity(0.6)
                    Text("18% of 240").font(.system(size: 13, weight: .semibold)).fixedSize()
                    Spacer(minLength: 0)
                    Text("43.2").font(.giant(14)).fixedSize().foregroundStyle(Dawn.amber)
                }
                .foregroundStyle(.white).lineLimit(1).padding(.horizontal, 12).frame(height: 46)
                .background(RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(Color(white: 0.1))).padding(.horizontal, 16).padding(.top, 28)
            }
        }
    }
    private var mixer: some View {
        Poster(title: "Mixer & Equaliser", line: "A volume for every app", page: .mixer, go: go) { _ in
            ZStack(alignment: .top) {
                Dawn.slab
                HStack(alignment: .bottom, spacing: 7) {
                    ForEach(Array([0.62, 0.86, 0.74, 0.5, 0.36, 0.42, 0.58, 0.78, 0.92, 0.7].enumerated()), id: \.offset) { i, v in
                        Pill().fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)).frame(width: 10, height: 86 * v)
                    }
                }
                .frame(height: 88, alignment: .bottom).padding(.top, 14)
            }
        }
    }
}

/// A picture with a name on it. It leads to the page; the pill does the thing.
private struct Poster<Art: View>: View {
    let title: String, line: String, page: Page
    var big = false
    var action: (String, () -> Void)?
    let go: (Page) -> Void
    @ViewBuilder let art: (Bool) -> Art
    @State private var hover = false

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: corner(24), style: .continuous)
        ZStack(alignment: .bottomLeading) {
            Button { go(page) } label: {
                Color.clear.overlay { art(hover) }
                    .overlay { LinearGradient(colors: [.black.opacity(0.82), .black.opacity(0.45), .clear], startPoint: .bottom, endPoint: .center) }
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain).accessibilityLabel(title).accessibilityHint(line)
            HStack(alignment: .bottom, spacing: 8) {
                Text(line).font(.system(size: big ? 13 : 11.5, weight: .medium)).opacity(0.8).lineLimit(2).fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: action == nil ? 0 : big ? 34 : 28, alignment: .topLeading)
                    // over the line, where the pill can't squeeze it
                    .overlay(alignment: .topLeading) { Text(title).font(big ? .giant(28) : .system(size: 15, weight: .heavy)).tracking(big ? -0.8 : 0).fixedSize().alignmentGuide(.top) { $0.height + 2 } }
                    .allowsHitTesting(false).accessibilityHidden(true)
                if let action { Button(action.0, action: action.1).buttonStyle(SmallPill(big: big)) }
            }
            .padding(big ? 20 : 14)
        }
        .foregroundStyle(.white).background(Dawn.slab).clipShape(shape)
        .overlay(shape.strokeBorder(LookBook.shared.theme.surface == .sharp ? Dawn.ink : .white.opacity(hover ? 0.4 : 0.12), lineWidth: LookBook.shared.theme.surface == .sharp ? 2 : 1).allowsHitTesting(false))
        .environment(\.colorScheme, .dark)
        .onHover { h in withAnimation(.easeOut(duration: 0.15)) { hover = h } }
    }
}

private struct SmallPill: ButtonStyle {
    var big = false
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(.system(size: big ? 13.5 : 12, weight: .bold)).foregroundStyle(Color.black).lineLimit(1).fixedSize()
            .padding(.horizontal, big ? 16 : 12).frame(height: big ? 34 : 27).background(Pill().fill(.white)).contentShape(Pill())
            .scaleEffect(configuration.isPressed ? 0.94 : 1).animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

// MARK: - Sensors

/// One long card, a column for each.
private struct SensorStrip: View {
    let go: (Page) -> Void
    var body: some View {
        HStack(spacing: 0) {
            LidSense(go: go); line; TiltSense(go: go); line; LightSense(go: go); line; SignalSense(go: go); line; SlapSense(go: go)
        }
        .slab(24).environment(\.colorScheme, .dark).foregroundStyle(.white)
    }
    private var line: some View { Rectangle().fill(.white.opacity(0.1)).frame(width: 1).padding(.vertical, 20) }
}

private struct Sense<V: View>: View {
    let page: Page, name: String, value: String
    let go: (Page) -> Void
    @ViewBuilder let visual: V
    @State private var hover = false
    var body: some View {
        Button { go(page) } label: {
            VStack(alignment: .leading, spacing: 4) {
                Text(name).font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.faint(0.65))
                Text(value).font(.giant(21)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.5)
                Spacer(minLength: 0)
                visual.frame(height: 48)
            }
            .padding(18).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading).background(.white.opacity(hover ? 0.05 : 0)).contentShape(Rectangle())
        }
        .buttonStyle(.plain).onHover { hover = $0 }
    }
}

private struct LidSense: View {
    let go: (Page) -> Void
    @ObservedObject private var hinge = HingeController.shared.model
    var body: some View { Sense(page: .hinge, name: "Lid", value: "\(Int(hinge.angle))°", go: go) { HingeDiagram(angle: hinge.angle) } }
}
private struct TiltSense: View {
    let go: (Page) -> Void
    @ObservedObject private var motion = MotionHub.shared
    var body: some View { Sense(page: .motion, name: motion.surface.label, value: String(format: "%.0f° tilt", abs(motion.pitch)), go: go) { Sparkline(values: motion.seismo, range: 0...60, color: Dawn.tangerine) } }
}
private struct LightSense: View {
    let go: (Page) -> Void
    @ObservedObject private var light = LightController.shared
    var body: some View { Sense(page: .light, name: "Light", value: light.lux.map { String(format: "%.0f lux", $0) } ?? "–", go: go) { Sparkline(values: light.history.measured, color: Dawn.amber) } }
}
private struct SignalSense: View {
    let go: (Page) -> Void
    @ObservedObject private var net = NetworkLab.shared
    var body: some View {
        let bars = net.rssi == 0 ? 0 : net.rssi > -55 ? 4 : net.rssi > -67 ? 3 : net.rssi > -78 ? 2 : 1
        Sense(page: .network, name: "Wi‑Fi signal", value: net.rssi == 0 ? "Off" : ["", "Weak", "Fair", "Good", "Strong"][bars], go: go) {
            HStack(alignment: .bottom, spacing: 6) { ForEach(0..<4) { i in RoundedRectangle(cornerRadius: corner(4)).fill(i < bars ? Dawn.sky : .white.opacity(0.13)).frame(width: 13, height: 15 + CGFloat(i) * 11) } }
                .frame(maxHeight: .infinity, alignment: .bottom)
        }
    }
}
private struct SlapSense: View {
    let go: (Page) -> Void
    @ObservedObject private var slap = SlapController.shared
    var body: some View {
        Sense(page: .slap, name: "Slaps today", value: "\(slap.todayCount)", go: go) {
            VStack(alignment: .leading, spacing: 8) {
                Spacer(minLength: 0)
                Text(String(format: "Hardest %.1f g", slap.hardest)).font(.system(size: 11.5, weight: .medium)).foregroundStyle(.white.faint(0.6))
                MeterBar(value: slap.lastIntensity, color: Dawn.tangerine)
            }
        }
    }
}
