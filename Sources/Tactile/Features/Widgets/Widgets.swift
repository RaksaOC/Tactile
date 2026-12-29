import AppKit
import Combine
import SwiftUI

/// Feature widgets: one menu bar item per Tactile feature, each with its own quick controls.
enum MenuWidget: String, Codable, CaseIterable, Identifiable {
    case storage, charge, mixer, controlPad, windows, clipboard, awake, hinge, slap, notch, ring, voice, prompter, sounds, booth
    var id: String { rawValue }

    var label: String {
        switch self {
        case .storage: return "Storage"
        case .charge: return "Charging"
        case .mixer: return "Sound Mixer"
        case .controlPad: return "Control Pad"
        case .windows: return "Window Layouts"
        case .clipboard: return "Clipboard"
        case .awake: return "Keep Awake"
        case .hinge: return "Lid Angle"
        case .slap: return "Slap"
        case .notch: return "Notch"
        case .ring: return "Ring Light"
        case .voice: return "Voice Changer"
        case .prompter: return "Teleprompter"
        case .sounds: return "Calm Sounds"
        case .booth: return "Photo Booth"
        }
    }

    var symbol: String {
        switch self {
        case .storage: return "internaldrive"
        case .charge: return "battery.75percent"
        case .mixer: return "slider.vertical.3"
        case .controlPad: return "hand.tap"
        case .windows: return "rectangle.split.2x2"
        case .clipboard: return "doc.on.clipboard"
        case .awake: return "cup.and.saucer"
        case .hinge: return "laptopcomputer"
        case .slap: return "hand.raised"
        case .notch: return "rectangle.topthird.inset.filled"
        case .ring: return "rectangle"
        case .voice: return "waveform"
        case .prompter: return "text.aligncenter"
        case .sounds: return "cloud.rain"
        case .booth: return "camera"
        }
    }

    var blurb: String {
        switch self {
        case .storage: return "Free space, what fills it, and piles to clean"
        case .charge: return "The battery and its charge limit"
        case .mixer: return "A volume slider for every app"
        case .controlPad: return "Turn the control pad on or off"
        case .windows: return "Snap the front window into a layout"
        case .clipboard: return "Open clipboard history in one click"
        case .awake: return "Keep awake and closed-lid mode"
        case .hinge: return "The lid's angle, live"
        case .slap: return "Turn slap on or off"
        case .notch: return "Turn the notch on or off"
        case .ring: return "Light yourself up, in any colour"
        case .voice: return "Sound like someone else in calls"
        case .prompter: return "Your script under the camera"
        case .sounds: return "Rain, fire and more, mixed"
        case .booth: return "Four pictures on a strip"
        }
    }
}

final class WidgetsController: NSObject, NSMenuDelegate {
    static let shared = WidgetsController()

    private var items: [MenuWidget: NSStatusItem] = [:]
    private var cancellables = Set<AnyCancellable>()
    private var store: ConfigStore { .shared }

    func start() {
        store.$config.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.apply(c.menuBar.widgets)
            self?.refresh()
        }.store(in: &cancellables)
        AwakeController.shared.objectWillChange.receive(on: RunLoop.main).sink { [weak self] in
            DispatchQueue.main.async { self?.refresh() }
        }.store(in: &cancellables)
        RingLight.shared.$on.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.refresh(only: .ring) }.store(in: &cancellables)
        Prompter.shared.$on.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.refresh(only: .prompter) }.store(in: &cancellables)
        VoiceChanger.shared.$running.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.refresh(only: .voice) }.store(in: &cancellables)
        StorageLab.shared.$free.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.refresh(only: .storage) }.store(in: &cancellables)
        PortMonitor.shared.$battery.map(\.percent).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in self?.refresh(only: .charge) }.store(in: &cancellables)
        HingeController.shared.model.$angle
            .map { ($0 / 2).rounded() * 2 }.removeDuplicates()
            .throttle(for: .milliseconds(250), scheduler: RunLoop.main, latest: true)
            .sink { [weak self] _ in self?.refresh(only: .hinge) }
            .store(in: &cancellables)
    }

    private func apply(_ wanted: [MenuWidget]) {
        let set = Set(wanted)
        for (k, item) in items where !set.contains(k) {
            NSStatusBar.system.removeStatusItem(item)
            items[k] = nil
        }
        for k in MenuWidget.allCases.reversed() where set.contains(k) && items[k] == nil {
            let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
            item.autosaveName = "TactileWidget-\(k.rawValue)"
            if k == .clipboard {
                item.button?.target = self
                item.button?.action = #selector(clipboardClicked)
            } else {
                let menu = NSMenu()
                menu.delegate = self
                menu.identifier = NSUserInterfaceItemIdentifier(k.rawValue)
                item.menu = menu
            }
            items[k] = item
        }
    }

    private func refresh(only: MenuWidget? = nil) {
        let c = store.config
        for (k, item) in items where only == nil || only == k {
            guard let button = item.button else { continue }
            var symbol = k.symbol
            var dim = false
            var title = ""
            switch k {
            case .controlPad: dim = !c.enabled
            case .slap: dim = !c.slap.enabled
            case .notch: dim = !c.notch.enabled
            case .voice: symbol = VoiceChanger.shared.running ? "waveform.circle.fill" : "waveform"
            case .prompter: symbol = Prompter.shared.on ? "text.bubble.fill" : "text.aligncenter"
            case .sounds: symbol = c.ambience.on ? "cloud.rain.fill" : "cloud.rain"
            case .ring: symbol = RingLight.shared.on ? "rectangle.inset.filled" : "rectangle"
            case .awake:
                let a = AwakeController.shared
                symbol = a.engaged || a.session != nil ? "cup.and.saucer.fill" : "cup.and.saucer"
                if c.awake.closedLid { symbol = "laptopcomputer.and.arrow.down" }
            case .storage: title = " " + Bytes.text(StorageLab.shared.free)
            case .charge: dim = !c.charge.enabled; title = " \(PortMonitor.shared.battery.percent)%"
            case .hinge:
                let angle = HingeController.shared.model.angle
                title = angle > 0 ? String(format: " %.0f°", angle) : ""
            default: break
            }
            let img = NSImage(systemSymbolName: symbol, accessibilityDescription: k.label)?
                .withSymbolConfiguration(.init(pointSize: 14, weight: .regular))
            img?.isTemplate = true
            button.image = img
            button.imagePosition = title.isEmpty ? .imageOnly : .imageLeading
            button.title = title
            button.font = .monospacedDigitSystemFont(ofSize: 12, weight: .medium)
            button.appearsDisabled = dim
            button.toolTip = "Tactile: \(k.label)"
        }
    }

    @objc private func clipboardClicked() {
        DispatchQueue.main.async { ClipboardPanel.shared.toggle() }
    }

    func menuWillOpen(_ menu: NSMenu) {
        guard let raw = menu.identifier?.rawValue, let w = MenuWidget(rawValue: raw) else { return }
        menu.removeAllItems()
        let host = NSHostingView(rootView: WidgetMenuView(widget: w, store: store, dismiss: { [weak menu] in menu?.cancelTracking() })
            .frame(width: 280).padding(12))
        host.frame.size = host.fittingSize
        let item = NSMenuItem()
        item.view = host
        menu.addItem(item)
        menu.addItem(.separator())
        let open = NSMenuItem(title: "Open Tactile…", action: #selector(openPage(_:)), keyEquivalent: "")
        open.representedObject = w.rawValue
        open.target = self
        menu.addItem(open)
    }

    @objc private func openPage(_ item: NSMenuItem) {
        let page: Page = {
            switch MenuWidget(rawValue: item.representedObject as? String ?? "") {
            case .controlPad: return .controlPad
            case .storage: return .storage
            case .charge: return .charge
            case .mixer: return .mixer
            case .windows: return .windows
            case .awake: return .awake
            case .hinge: return .hinge
            case .slap: return .slap
            case .notch: return .notch
            case .ring: return .ring
            case .voice: return .voice
            case .prompter: return .prompter
            case .sounds: return .ambience
            case .booth: return .booth
            default: return .menuBar
            }
        }()
        MainWindow.shared.show(page)
    }
}

struct WidgetMenuView: View {
    let widget: MenuWidget
    @ObservedObject var store: ConfigStore
    @ObservedObject var awake = AwakeController.shared
    @ObservedObject var hinge = HingeController.shared.model
    let dismiss: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(widget.label, systemImage: widget.symbol).font(.headline)
            switch widget {
            case .storage: StorageMenu(dismiss: dismiss)
            case .charge: ChargeMenu(store: store)
            case .mixer: MixerMenu(store: store)
            case .ring: RingMenu(store: store)
            case .voice: VoiceMenu(store: store, dismiss: dismiss)
            case .prompter: PrompterMenu(store: store, dismiss: dismiss)
            case .sounds: SoundsMenu(store: store)
            case .booth: BoothMenu(store: store, dismiss: dismiss)
            case .controlPad:
                Toggle("Control pad", isOn: $store.config.enabled)
            case .slap:
                Toggle("Slap the Mac to trigger actions", isOn: $store.config.slap.enabled)
            case .notch:
                Toggle("Tactile notch", isOn: $store.config.notch.enabled)
            case .hinge:
                HStack(alignment: .firstTextBaseline) {
                    Text(String(format: "%.0f°", hinge.angle)).font(.system(size: 34, weight: .semibold, design: .rounded)).monospacedDigit()
                    Spacer()
                    Text("lid angle").foregroundStyle(.secondary)
                }
                Toggle("Fade the screen as the lid closes", isOn: $store.config.hinge.fade)
                Toggle("Angle overlay while moving", isOn: $store.config.hinge.angleOverlay)
            case .awake:
                Toggle("Closed-lid mode", isOn: $store.config.awake.closedLid)
                HStack(spacing: 6) {
                    ForEach([("Off", -1), ("1 h", 60), ("2 h", 120), ("∞", 0)], id: \.1) { title, minutes in
                        let selected = minutes == -1 ? awake.session == nil
                            : minutes == 0 ? (awake.session != nil && awake.session?.until == nil)
                            : false
                        Button(title) {
                            if minutes < 0 { awake.stopSession() } else { awake.startSession(minutes: minutes == 0 ? nil : minutes) }
                        }
                        .buttonStyle(.bordered)
                        .tint(selected ? Dawn.tangerine : nil)
                    }
                }
                if let r = awake.remaining { Text("Awake for \(AwakePage.format(r)) more").font(.caption).foregroundStyle(.secondary) }
            case .windows:
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 76), spacing: 8)], spacing: 8) {
                    ForEach(SnapLayout.all) { layout in
                        LayoutTile(layout: layout, onPick: { zone in
                            dismiss()
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { WidgetMenuView.place(layout, zone) }
                        })
                        .frame(height: 46)
                    }
                }
                .environment(\.colorScheme, .dark)
                HStack {
                    ForEach([WinAction.maximize, .center, .restore], id: \.self) { a in
                        Button(a.label) { dismiss(); DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { WindowManager.shared.perform(a) } }
                    }
                }
                .controlSize(.small)
            case .clipboard:
                EmptyView()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    static func place(_ layout: SnapLayout, _ zone: Int) {
        guard let w = AXWindow.focused(), let f = AXWindow.frame(w), let screen = AXWindow.screen(for: f) else { return }
        let zones = layout.zones(portrait: screen.visibleFrame.height > screen.visibleFrame.width)
        WindowManager.shared.snap(w, to: WindowManager.shared.rect(zones[zone], in: AXWindow.toAX(screen.visibleFrame)))
    }
}

/// Storage in the menu bar: the bar, the biggest groups and the piles.
struct StorageMenu: View {
    let dismiss: () -> Void
    @ObservedObject private var lab = StorageLab.shared
    var body: some View {
        let f = Bytes.split(lab.free)
        HStack(alignment: .firstTextBaseline, spacing: 5) { Text(f.0).font(.giant(38)).tracking(-1); Text("\(f.1) free").font(.system(size: 14, weight: .bold)); Spacer(); Text("of \(Bytes.text(lab.total))").font(.caption).foregroundStyle(.secondary) }
        StorageBar(groups: lab.groups, free: lab.free, total: lab.total, busy: lab.scanning).frame(height: 18).background(RoundedRectangle(cornerRadius: corner(12)).fill(Color.primary.opacity(0.1)))
        ForEach(Array(lab.groups.prefix(4).enumerated()), id: \.element.id) { i, g in
            HStack(spacing: 8) { RoundedRectangle(cornerRadius: corner(3)).fill(StorageBar.color(i)).frame(width: 10, height: 10); Text(g.name); Spacer(); Text(Bytes.text(g.bytes)).monospacedDigit().foregroundStyle(.secondary) }.font(.system(size: 12))
        }
        if lab.scan == nil || lab.scanning {
            Button(lab.scanning ? "Scanning…" : "Scan") { lab.startScan() }.disabled(lab.scanning)
        } else {
            Divider()
            ForEach(PileKind.allCases) { k in
                let p = lab.pile(k)
                if !p.isEmpty {
                    Button { dismiss(); StorageNav.shared.review = false; StorageNav.shared.pile = k; DispatchQueue.main.async { MainWindow.shared.show(.storage) } } label: {
                        HStack(spacing: 8) { Image(systemName: k.symbol).foregroundStyle(Dawn.tangerine).frame(width: 18); Text(k.label).fontWeight(.semibold); Spacer(); Text("\(p.count) · \(Bytes.text(p.reduce(0) { $0 + $1.bytes }))").monospacedDigit().foregroundStyle(.secondary); Image(systemName: "chevron.right").font(.caption2).foregroundStyle(.secondary) }.font(.system(size: 12)).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                }
            }
        }
    }
}

/// A row of signs to choose from, small enough for a menu.
private struct SignPick<T: Identifiable & Equatable>: View {
    let items: [T], name: KeyPath<T, String>, symbol: KeyPath<T, String>
    @Binding var pick: T
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 4), spacing: 6) {
            ForEach(items) { i in
                Button { pick = i } label: { VStack(spacing: 4) { Image(systemName: i[keyPath: symbol]).font(.system(size: 15, weight: .bold)).frame(height: 18); Text(i[keyPath: name]).font(.system(size: 10.5, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8) }.frame(maxWidth: .infinity).frame(height: 48).contentShape(Rectangle()) }
                    .buttonStyle(.plain).foregroundStyle(pick == i ? Dawn.on(Dawn.tangerine) : Color.primary)
                    .background(RoundedRectangle(cornerRadius: corner(11), style: .continuous).fill(pick == i ? Dawn.tangerine : Color.primary.opacity(0.08))).accessibilityAddTraits(pick == i ? .isSelected : [])
            }
        }
    }
}
struct VoiceMenu: View {
    @ObservedObject var store: ConfigStore
    let dismiss: () -> Void
    @ObservedObject private var v = VoiceChanger.shared
    var body: some View {
        SignPick(items: VoiceEffect.allCases, name: \.label, symbol: \.symbol, pick: $store.config.voice.effect)
        Slider(value: $store.config.voice.amount, in: 0...1) { Text("How much") }.labelsHidden()
        HStack {
            Button(v.trying ? "Say something…" : "Try it") { v.tryIt() }.disabled(v.trying)
            Spacer()
            if v.installed { Toggle("In calls", isOn: $store.config.voice.changer) }
            else { Button("Set it up for calls…") { dismiss(); DispatchQueue.main.async { MainWindow.shared.show(.voice) } } }
        }
        if let n = v.note { Text(n).font(.caption).foregroundStyle(Dawn.red) }
    }
}
struct PrompterMenu: View {
    @ObservedObject var store: ConfigStore
    let dismiss: () -> Void
    @ObservedObject private var p = Prompter.shared
    var body: some View {
        Text(store.config.prompter.text.split(whereSeparator: \.isNewline).joined(separator: " ")).font(.system(size: 12)).foregroundStyle(.secondary).lineLimit(3).frame(maxWidth: .infinity, alignment: .leading)
        HStack {
            Button { dismiss(); DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { p.toggle() } } label: { Label(p.on ? "Hide" : "Start", systemImage: p.on ? "stop.fill" : "play.fill") }.buttonStyle(.borderedProminent)
            if p.on { Button { p.playing.toggle() } label: { Image(systemName: p.playing ? "pause.fill" : "play.fill") }.accessibilityLabel(p.playing ? "Pause" : "Play") }
            Button("Script…") { dismiss(); DispatchQueue.main.async { MainWindow.shared.show(.prompter) } }
        }
        HStack(spacing: 8) { Image(systemName: "tortoise.fill"); Slider(value: $store.config.prompter.speed, in: 8...160).accessibilityLabel("Speed"); Image(systemName: "hare.fill") }.foregroundStyle(.secondary)
        Toggle("Only while I speak", isOn: $store.config.prompter.voice)
    }
}
struct SoundsMenu: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        Toggle("Play", isOn: $store.config.ambience.on)
        SoundMixGrid(store: store, small: true, ink: .primary)
        HStack(spacing: 8) { Image(systemName: "speaker.fill"); Slider(value: $store.config.ambience.volume, in: 0...1).accessibilityLabel("All together"); Image(systemName: "speaker.wave.3.fill") }.foregroundStyle(.secondary)
        Toggle("With the focus timer", isOn: $store.config.ambience.withTimer)
    }
}
struct BoothMenu: View {
    @ObservedObject var store: ConfigStore
    let dismiss: () -> Void
    @State private var strips: [URL] = []
    var body: some View {
        Button { dismiss(); DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { Stage.show(.booth) } } label: { Label("Open the booth", systemImage: "camera.fill").frame(maxWidth: .infinity) }.buttonStyle(.borderedProminent).controlSize(.large)
        Picker("Filter", selection: $store.config.booth.filter) { ForEach(BoothFilter.allCases) { Text($0.label).tag($0) } }
        Toggle("Light up the screen", isOn: $store.config.booth.light)
        Toggle("Date on the strip", isOn: $store.config.booth.caption)
        if !strips.isEmpty {
            HStack(spacing: 10) { ForEach(strips, id: \.self) { u in if let i = NSImage(contentsOf: u) { Button { NSWorkspace.shared.activateFileViewerSelecting([u]) } label: { Image(nsImage: i).resizable().scaledToFit().frame(height: 110).shadow(radius: 3) }.buttonStyle(.plain).accessibilityLabel(u.lastPathComponent) } } }.frame(maxWidth: .infinity)
        }
    }
    init(store: ConfigStore, dismiss: @escaping () -> Void) {
        self.store = store; self.dismiss = dismiss
        guard !ConfigStore.pretend else { return }
        let all = (try? FileManager.default.contentsOfDirectory(at: Booth.folder, includingPropertiesForKeys: nil)) ?? []
        _strips = State(initialValue: Array(all.filter { $0.pathExtension == "png" }.sorted { $0.lastPathComponent > $1.lastPathComponent }.prefix(3)))
    }
}
