import AppKit
import Combine
import SwiftUI

/// Feature widgets: one menu bar item per Tactile feature, each with its own quick controls.
enum MenuWidget: String, Codable, CaseIterable, Identifiable {
    case storage, charge, mixer, controlPad, windows, clipboard, awake, hinge, slap, notch, ring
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
            case .controlPad:
                Toggle("Control pad", isOn: $store.config.enabled)
                Text("Hold \(store.config.trigger.label) and touch the trackpad to bring it up.").font(.caption).foregroundStyle(.secondary)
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
                Text("Click a zone to put the front window there").font(.caption).foregroundStyle(.secondary)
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
