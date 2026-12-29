import AppKit
import Combine
import SwiftUI
import WidgetKit

/// Keeps the Mac widgets up to date: writes what they show to a file and tells macOS which ones changed.
/// Without a widget on the desktop it does nothing but ask once a minute.
final class WidgetFeed: ObservableObject {
    static let shared = WidgetFeed()

    @Published private(set) var installed: Set<WidgetFaceKind> = []
    private var cancellables = Set<AnyCancellable>()
    private var timer: Timer?
    private var shown: [WidgetFaceKind: (mark: String, at: Date)] = [:]
    private var lastApp: NSRunningApplication?
    private var soon: DispatchWorkItem?
    private var key: String {
        if let k = UserDefaults.standard.string(forKey: "widgets.key") { return k }
        let k = UUID().uuidString.replacingOccurrences(of: "-", with: "")
        UserDefaults.standard.set(k, forKey: "widgets.key")
        return k
    }

    func start() {
        guard !CommandLine.arguments.contains("--screenshots") else { return }
        lastApp = NSWorkspace.shared.frontmostApplication
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { [weak self] n in
            guard let a = n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication, a.activationPolicy == .regular, a != .current else { return }
            self?.lastApp = a
        }
        let changes: [AnyPublisher<Void, Never>] = [
            ConfigStore.shared.$config.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            ClipboardHistory.shared.$items.map { _ in }.eraseToAnyPublisher(),
            NowPlaying.shared.$title.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            NowPlaying.shared.$isPlaying.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            FocusTimer.shared.$running.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            AwakeController.shared.$session.map { _ in }.eraseToAnyPublisher(),
            SlapController.shared.$todayCount.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            StorageLab.shared.$scan.map { _ in }.eraseToAnyPublisher(),
            PetModel.shared.$mood.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            Tally.shared.$book.map(\.won.count).removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            Sky.shared.$outside.removeDuplicates().map { _ in }.eraseToAnyPublisher(),
            BodyLab.shared.$beats.map { _ in }.eraseToAnyPublisher(),
        ]
        ConfigStore.shared.$config.map(\.fun.pet).removeDuplicates().sink { [weak self] _ in self?.shown[.pet] = nil }.store(in: &cancellables)
        Publishers.MergeMany(changes).sink { [weak self] in self?.nudge() }.store(in: &cancellables)
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in self?.tick() }
        timer?.tolerance = 10
        write(build())
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) { self.tick() }
    }

    private func nudge() {
        soon?.cancel()
        let w = DispatchWorkItem { [weak self] in self?.push() }
        soon = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6, execute: w)
    }

    private func tick() {
        WidgetCenter.shared.getCurrentConfigurations { r in
            let kinds = Set(((try? r.get()) ?? []).compactMap { WidgetFaceKind(rawValue: $0.kind) })
            DispatchQueue.main.async {
                if kinds != self.installed { self.installed = kinds }
                guard !kinds.isEmpty else { return }
                // sensors that only run while somebody looks: look for three seconds
                let radio = !kinds.isDisjoint(with: [.wifi]), light = kinds.contains(.light), stats = !kinds.isDisjoint(with: [.system, .processor, .memory, .heat, .battery, .everything])
                if radio { NetworkLab.shared.retain() }
                if light { LightController.shared.retainUI() }
                if stats { StatsSampler.shared.sampleNow() }
                DispatchQueue.main.asyncAfter(deadline: .now() + (radio || light ? 3 : 0.1)) {
                    if radio { NetworkLab.shared.release() }
                    if light { LightController.shared.releaseUI() }
                    self.push()
                }
            }
        }
    }

    /// macOS allows a widget a few dozen refreshes a day, so numbers that drift wait ten minutes between them.
    private func push() {
        guard !installed.isEmpty else { return }
        let s = build()
        write(s)
        for k in installed {
            let m = mark(k, s), old = shown[k]
            guard old?.mark != m, k.eventful || Date().timeIntervalSince(old?.at ?? .distantPast) > 600 else { continue }
            shown[k] = (m, Date())
            WidgetCenter.shared.reloadTimelines(ofKind: k.rawValue)
        }
    }
    func lookChanged() { write(build()); WidgetCenter.shared.reloadAllTimelines() }
    private func write(_ s: WidgetSnapshot) { do { try s.save() } catch { NSLog("Tactile: widgets: \(error.localizedDescription)") } }

    /// What of the snapshot a widget shows, rounded to what one can see.
    private func mark(_ k: WidgetFaceKind, _ s: WidgetSnapshot) -> String {
        switch k {
        case .storage, .storageRing, .storageBig: return "\(Int(s.free / 1e9)) \(s.groups.map(\.bytes))"
        case .cleanup: return "\(s.piles.map(\.count))"
        case .system, .processor, .everything: return "\(Int(s.cpu * 20)) \(Int(s.memUsed / 5e8)) \(s.percent) \(s.timerEnd as Any)"
        case .memory: return "\(Int(s.memUsed / 2e8))"
        case .heat: return "\(Int(s.heat / 2))"
        case .battery: return "\(s.percent) \(s.charging) \(s.plugged)"
        case .wifi: return "\(s.network) \(s.signal / 4)"
        case .devices: return "\(s.devices)"
        case .ports: return "\(s.ports)"
        case .clipboard: return "\(s.clips)"
        case .playing: return "\(s.title) \(s.artist) \(s.playing)"
        case .timer: return "\(s.timerEnd.map { Int($0.timeIntervalSince1970) } ?? 0)"
        case .awake: return "\(s.awake) \(s.closedLid) \(s.awakeUntil as Any)"
        case .lid: return "\(Int(s.lid / 3))"
        case .slaps: return "\(s.slaps)"
        case .light: return "\(Int((s.lux ?? 0) / 20))"
        case .pad: return "\(s.pad) \(s.padOn) \(s.padKey)"
        case .switches: return "\(s.switches)"
        case .layouts: return ""
        case .pet: return "\(s.pet?.on ?? false) \(s.pet?.name ?? "") \(s.pet?.mood.rawValue ?? "") \(Int((s.pet?.food ?? 0) * 10)) \(Int((s.pet?.joy ?? 0) * 10))"
        case .achievements: return "\(s.goals?.won ?? 0) \(s.goals?.next.map { "\($0.title)\(Int($0.done * 20))" } ?? [])"
        case .weather: return "\(s.sky?.on ?? false) \(s.sky?.kind ?? "") \(s.sky?.outside ?? "")"
        case .heartbeat: return "\(s.beats?.last?.at.timeIntervalSince1970 ?? 0)"
        }
    }

    // MARK: what there is to show

    func build() -> WidgetSnapshot {
        let c = ConfigStore.shared.config, st = StatsSampler.shared, lab = StorageLab.shared, ports = PortMonitor.shared, net = NetworkLab.shared, awake = AwakeController.shared, timer = FocusTimer.shared, song = NowPlaying.shared
        var s = WidgetSnapshot()
        s.key = key; s.look = c.widgetLook; s.tint = LookBook.shared.palette.tone.hex
        s.total = lab.total; s.free = lab.free
        s.groups = lab.groups.prefix(8).map { .init(name: $0.name, bytes: $0.bytes) }
        s.piles = PileKind.allCases.compactMap { k in let p = lab.pile(k); return p.isEmpty ? nil : .init(id: k.rawValue, name: k.label, symbol: k.symbol, count: p.count, bytes: p.reduce(0) { $0 + $1.bytes }) }
        s.cpu = st.cpu; s.gpu = st.gpu; s.memUsed = st.memUsed; s.memTotal = st.memTotal; s.cpuHistory = Array(st.cpuHistory.suffix(24)); s.gpuHistory = Array(st.gpuHistory.suffix(24))
        s.heat = st.thermal.soc; s.heatMax = st.thermal.socMax; s.ssdHeat = st.thermal.ssd; s.fans = st.thermal.fans.map(\.actual); s.watts = st.thermal.systemWatts
        let b = ports.battery
        s.percent = b.percent; s.charging = b.charging; s.plugged = b.external; s.health = b.health; s.cycles = b.cycles
        let day = PowerLab.shared.samples.filter { $0.t > Date().timeIntervalSince1970 - 86400 }
        s.batteryHistory = stride(from: 0, to: day.count, by: max(1, day.count / 40)).map { Double(day[$0].percent) }
        s.network = net.ssid ?? ""; s.signal = net.rssi; s.down = net.down; s.up = net.up
        s.devices = BluetoothMonitor.shared.devices.filter { $0.connected && !$0.batteries.isEmpty }.map { d in .init(name: d.name, symbol: d.symbol, charges: d.batteries.map { .init(label: d.batteries.count > 1 ? $0.label.replacingOccurrences(of: "Left", with: "L").replacingOccurrences(of: "Right", with: "R") : "", percent: $0.percent) }) }
        s.ports = ports.ports.map { .init(name: $0.name, symbol: $0.symbol, detail: $0.connected ? $0.title : "Empty", on: $0.connected) }
        if c.clipboard.enabled { s.clips = ClipboardHistory.shared.items.prefix(7).map { .init(id: $0.id.uuidString, symbol: $0.symbol, text: String($0.title.prefix(90)), pinned: $0.pinned) } }
        s.title = song.title; s.artist = song.artist; s.playing = song.isPlaying
        s.lid = LidAngleSensor.shared.angle ?? HingeController.shared.model.angle
        s.closedLid = c.awake.closedLid; s.awake = awake.session != nil; s.awakeUntil = awake.session?.until
        s.slaps = SlapController.shared.todayCount; s.hardest = SlapController.shared.hardest; s.lux = LightController.shared.lux
        s.padOn = c.enabled; s.padKey = c.trigger.label; s.padColumns = c.columns; s.pad = c.buttons.map { .init(name: $0.displayName, symbol: $0.kind.symbol) }
        s.switches = Self.switches.map { .init(id: $0.id, name: $0.name, symbol: $0.symbol, on: c[keyPath: $0.path]) }
        let pet = PetModel.shared, f = c.fun, book = Tally.shared.book
        s.pet = .init(on: f.pet, name: f.petName, mood: pet.mood, food: pet.life.food, joy: pet.life.joy)
        s.goals = .init(won: book.won.count, all: Award.all.count, last: Award.all.filter { book.won[$0.id] != nil }.sorted { book.won[$0.id]! > book.won[$1.id]! }.prefix(5).map(\.symbol),
                        next: Award.all.filter { book.won[$0.id] == nil }.map { .init(title: $0.title, need: $0.need, symbol: $0.symbol, done: min(book.total($0.what) / $0.goal, 1)) }.sorted { $0.done > $1.done }.prefix(3).map { $0 })
        s.sky = .init(on: f.weather, kind: f.skyReal ? Sky.shared.now.kind.rawValue : f.sky.rawValue, amount: f.skyAmount, outside: f.skyReal ? Sky.shared.outside : nil)
        s.beats = BodyLab.shared.beats
        if timer.running { s.timerEnd = Date().addingTimeInterval(timer.remaining); s.timerTotal = timer.total }
        return s
    }

    private static let switches: [(id: String, name: String, symbol: String, path: WritableKeyPath<Config, Bool>)] = [
        ("pad", "Control Pad", "hand.tap.fill", \.enabled), ("notch", "Notch", "rectangle.topthird.inset.filled", \.notch.enabled),
        ("slap", "Slap", "hand.raised.fill", \.slap.enabled), ("knock", "Knock Codes", "hand.tap", \.knock.enabled),
        ("closedLid", "Closed Lid", "laptopcomputer", \.awake.closedLid), ("clipboard", "Clipboard", "doc.on.clipboard.fill", \.clipboard.enabled),
        ("mouse", "Mouse", "computermouse.fill", \.mouse.enabled), ("motion", "Motion", "gyroscope", \.motion.enabled),
    ]

    // MARK: clicks

    /// `tactile://page/…` opens a page. `tactile://do/…` acts, and only with the key from the widgets' own file.
    func open(_ url: URL) {
        guard url.scheme == "tactile" else { return }
        let parts = url.pathComponents.filter { $0 != "/" }
        if url.host == "page" {
            let page = parts.first.flatMap(Page.init(rawValue:)) ?? .overview
            if page == .storage { StorageNav.shared.review = false; StorageNav.shared.pile = parts.count > 1 ? PileKind(rawValue: parts[1]) : nil }
            MainWindow.shared.show(page)
            return
        }
        guard url.host == "do", URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems?.first(where: { $0.name == "k" })?.value == key, parts.count > 1 else { NSLog("Tactile: ignored a link"); return }
        let n = Int(parts[1])
        switch parts[0] {
        case "switch": if let s = Self.switches.first(where: { $0.id == parts[1] }) { ConfigStore.shared.config[keyPath: s.path].toggle() }
        case "clip": if let i = ClipboardHistory.shared.items.first(where: { $0.id.uuidString == parts[1] }) { ClipboardHistory.shared.copy(i); ActivityBus.shared.post(.toast(symbol: "doc.on.clipboard", text: "Copied")) }
        case "run": if let k = ActionKind(rawValue: parts[1]), [.playPause, .nextTrack, .previousTrack].contains(k) { ActionRunner.run(PadAction(k)) }
        case "pad": if let n, ConfigStore.shared.config.buttons.indices.contains(n) { back { ActionRunner.run(ConfigStore.shared.config.buttons[n]) } }
        case "snap": if let n, parts.count > 2, let z = Int(parts[2]), SnapLayout.all.indices.contains(n), SnapLayout.all[n].zones.indices.contains(z) { back { WidgetMenuView.place(SnapLayout.all[n], z) } }
        case "timer": if let n { n > 0 && n <= 180 ? FocusTimer.shared.start(minutes: Double(n)) : FocusTimer.shared.cancel() }
        case "awake": if let n { n < 0 ? AwakeController.shared.stopSession() : AwakeController.shared.startSession(minutes: n == 0 ? nil : n) }
        case "pet":
            switch parts[1] { case "on": ConfigStore.shared.config.fun.pet = true; case "feed": PetModel.shared.feed(); case "pat": PetModel.shared.stroke(); default: return }
            shown[.pet] = nil; nudge(); DispatchQueue.main.asyncAfter(deadline: .now() + 4) { self.shown[.pet] = nil; self.nudge() }
        case "sky":
            if parts[1] == "off" { ConfigStore.shared.config.fun.weather = false } else if let k = SkyKind(rawValue: parts[1]) { ConfigStore.shared.config.fun.sky = k; ConfigStore.shared.config.fun.skyReal = false; ConfigStore.shared.config.fun.weather = true }
        case "pulse": MainWindow.shared.show(.body); DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { BodyLab.shared.read(true) }
        default: break
        }
    }
    /// A click on a widget brings Tactile to the front; hand the front back before acting on "the front window".
    private func back(_ then: @escaping () -> Void) {
        lastApp?.activate()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: then)
    }
}

// MARK: - Page

struct MacWidgetsPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var feed = WidgetFeed.shared
    @State private var snap = WidgetSnapshot.sample
    private struct Shape: Hashable { let kind: WidgetFaceKind, size: WidgetSize }
    private static var demo: Bool { CommandLine.arguments.contains("--screenshots") }
    private let rows: [(String, [WidgetFaceKind])] = [
        ("Storage", [.storage, .storageRing, .storageBig, .cleanup]), ("Your Mac", [.everything, .system, .processor, .memory, .heat, .battery, .wifi, .devices, .ports]),
        ("At hand", [.clipboard, .switches, .pad, .layouts, .playing, .timer]), ("Sensors", [.awake, .lid, .slaps, .light]), ("For fun", [.pet, .achievements, .weather, .heartbeat]),
    ]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 10) {
                    Text("Right-click the desktop, choose Edit Widgets, then Tactile.").font(.system(size: 14, weight: .semibold))
                    Spacer()
                    ForEach(WidgetLook.allCases) { l in
                        Button { store.config.widgetLook = l; WidgetFeed.shared.lookChanged() } label: {
                            HStack(spacing: 8) { WidgetBack(kind: .storage, look: l).frame(width: 22, height: 22).clipShape(Circle()).overlay(Circle().strokeBorder(.black.opacity(0.15))); Text(l.label) }
                        }
                        .buttonStyle(InkPill(fill: store.config.widgetLook == l ? Dawn.ink : Dawn.row, text: store.config.widgetLook == l ? .white : Dawn.text))
                        .accessibilityAddTraits(store.config.widgetLook == l ? .isSelected : [])
                    }
                }
                ForEach(rows, id: \.0) { row in
                    Text(row.0).font(.system(size: 20, weight: .heavy).width(.expanded)).padding(.top, 8)
                    Flow(spacing: 16) {
                        ForEach(row.1.flatMap { k in k.sizes.map { Shape(kind: k, size: $0) } }, id: \.self) { tile($0.kind, $0.size) }
                    }
                }
            }
            .foregroundStyle(Dawn.text).padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 28)
        }
        .onAppear { if !Self.demo { snap = feed.build() } }
    }

    private func tile(_ k: WidgetFaceKind, _ z: WidgetSize) -> some View {
        VStack(spacing: 7) {
            WidgetFace(kind: k, size: z, snapshot: snap, look: store.config.widgetLook)
                .padding(16).frame(width: z.points.width, height: z.points.height)
                .background(WidgetBack(kind: k, look: store.config.widgetLook))
                .clipShape(RoundedRectangle(cornerRadius: corner(24), style: .continuous))
                .shadow(color: Dawn.ink.opacity(0.16), radius: 10, y: 5)
                .allowsHitTesting(false)
            HStack(spacing: 5) { if feed.installed.contains(k) { Image(systemName: "checkmark.circle.fill") }; Text(k.title) }.font(.system(size: 12, weight: .semibold)).opacity(0.75)
        }
        .accessibilityElement(children: .ignore).accessibilityLabel("\(k.title), \(z.rawValue). \(k.blurb)")
    }
}

/// Lays things out in lines, like words.
struct Flow: Layout {
    var spacing: CGFloat = 12
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize { run(proposal.width ?? 800, subviews).1 }
    func placeSubviews(in b: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) { for (p, v) in zip(run(b.width, subviews).0, subviews) { v.place(at: CGPoint(x: b.minX + p.x, y: b.minY + p.y), proposal: .unspecified) } }
    private func run(_ w: CGFloat, _ s: Subviews) -> ([CGPoint], CGSize) {
        var out: [CGPoint] = [], x: CGFloat = 0, y: CGFloat = 0, line: CGFloat = 0
        for v in s { let z = v.sizeThatFits(.unspecified); if x > 0, x + z.width > w { x = 0; y += line + spacing; line = 0 }; out.append(CGPoint(x: x, y: y)); x += z.width + spacing; line = max(line, z.height) }
        return (out, CGSize(width: w, height: y + line))
    }
}
