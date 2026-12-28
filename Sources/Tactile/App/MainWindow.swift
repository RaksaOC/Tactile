import AppKit
import AVFoundation
import CoreLocation
import EventKit
import ServiceManagement
import SwiftUI

// MARK: - Pages

enum Page: String, CaseIterable, Identifiable, Hashable {
    case overview
    case controlPad, notch, slap, knock, hinge
    case launcher, storage, windows, switcher, mixer, mouse, clipboard, menuBar, widgets, awake, tweaks
    case wallpaper, stats, fans, look, ring
    case motion, light, force, sound, camera, haptics
    case charge, ports, power, bluetooth, network, disks
    case general, permissions

    var id: String { rawValue }

    var title: String {
        switch self {
        case .overview: return "Dashboard"
        case .wallpaper: return "Live Wallpaper"
        case .ring: return "Ring Light"
        case .stats: return "Stats"
        case .fans: return "Fans"
        case .look: return "Look"
        case .controlPad: return "Control Pad"
        case .launcher: return "Launcher"
        case .mixer: return "Mixer & Equaliser"
        case .switcher: return "Switcher"
        case .charge: return "Charging"
        case .mouse: return "Mouse & Scroll"
        case .clipboard: return "Clipboard"
        case .menuBar: return "Menu Bar"
        case .storage: return "Storage"
        case .widgets: return "Widgets"
        case .tweaks: return "Animations & Gestures"
        case .windows: return "Window Snapping"
        case .notch: return "Notch"
        case .awake: return "Awake & Lid"
        case .slap: return "Slap"
        case .knock: return "Knock Codes"
        case .hinge: return "Hinge"
        case .motion: return "Motion & Alarm"
        case .light: return "Ambient Light"
        case .force: return "Trackpad Force"
        case .sound: return "Sound"
        case .camera: return "Camera"
        case .haptics: return "Haptics & Keyboard"
        case .ports: return "Ports & Cables"
        case .power: return "Power & Thermals"
        case .bluetooth: return "Bluetooth"
        case .network: return "Wi‑Fi & Network"
        case .disks: return "Disks"
        case .general: return "General"
        case .permissions: return "Permissions"
        }
    }

    var symbol: String {
        switch self {
        case .overview: return "rectangle.3.group.fill"
        case .wallpaper: return "sparkles.tv.fill"
        case .ring: return "rectangle.inset.filled"
        case .stats: return "chart.bar.fill"
        case .fans: return "fan.fill"
        case .look: return "paintpalette.fill"
        case .controlPad: return "rectangle.and.hand.point.up.left.fill"
        case .launcher: return "text.magnifyingglass"
        case .mixer: return "slider.vertical.3"
        case .switcher: return "macwindow.on.rectangle"
        case .charge: return "battery.75percent"
        case .mouse: return "computermouse.fill"
        case .clipboard: return "doc.on.clipboard.fill"
        case .menuBar: return "menubar.rectangle"
        case .storage: return "externaldrive.fill.badge.checkmark"
        case .widgets: return "widget.small"
        case .tweaks: return "hare.fill"
        case .windows: return "rectangle.split.2x2.fill"
        case .notch: return "rectangle.topthird.inset.filled"
        case .awake: return "cup.and.saucer.fill"
        case .slap: return "hand.raised.fill"
        case .knock: return "hand.tap.fill"
        case .hinge: return "laptopcomputer"
        case .motion: return "gyroscope"
        case .light: return "sun.max.fill"
        case .force: return "scalemass.fill"
        case .sound: return "waveform"
        case .camera: return "camera.fill"
        case .haptics: return "light.max"
        case .ports: return "cable.connector"
        case .power: return "bolt.fill"
        case .bluetooth: return "dot.radiowaves.left.and.right"
        case .network: return "wifi"
        case .disks: return "internaldrive.fill"
        case .general: return "gearshape.fill"
        case .permissions: return "checkmark.shield.fill"
        }
    }

    var tint: Color {
        if LookBook.shared.theme.oneColour { return Dawn.tangerine }
        switch self {
        case .controlPad, .clipboard, .sound, .storage, .launcher, .stats, .look: return Dawn.tangerine
        case .slap, .tweaks, .motion: return Dawn.deep
        case .overview, .knock, .awake, .light, .power, .widgets, .charge, .switcher, .ring, .permissions: return Dawn.amber
        case .hinge, .windows, .camera, .ports, .bluetooth, .network, .mixer, .fans, .wallpaper: return Dawn.sky
        case .notch, .menuBar, .haptics, .disks: return Dawn.ink
        case .mouse, .force, .general: return Dawn.steel
        }
    }

    /// Ink and steel would make a dull floor.
    var floor: Color {
        switch self {
        case .notch, .haptics: return Dawn.tangerine
        case .menuBar, .disks, .mouse, .general: return Dawn.sky
        case .force: return Dawn.amber
        default: return tint
        }
    }

    /// For marks on black.
    var glow: Color { tint == Dawn.ink || tint == Dawn.steel ? Dawn.cream : tint }

    static let sections: [(String, [Page])] = [
        ("", [.overview]),
        ("Tools", [.controlPad, .notch, .slap, .knock, .hinge]),
        ("Utilities", [.launcher, .switcher, .storage, .windows, .mixer, .wallpaper, .ring, .clipboard, .mouse, .menuBar, .widgets, .awake, .tweaks]),
        ("Sensors", [.motion, .light, .force, .sound, .camera, .haptics]),
        ("Hardware", [.stats, .fans, .charge, .ports, .power, .bluetooth, .network, .disks]),
        ("Tactile", [.look, .general, .permissions]),
    ]
}

final class MainModel: ObservableObject {
    @Published var page: Page? = .overview
    @Published var search = ""
    /// Picked with the arrow keys.
    @Published var chosen: Page?
}

final class MainWindow: NSObject, NSWindowDelegate {
    static let shared = MainWindow()
    let model = MainModel()
    private(set) var window: NSWindow?

    func show(_ page: Page? = nil) {
        if let page { model.page = page }
        if window == nil {
            let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1320, height: 860),
                             styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView], backing: .buffered, defer: false)
            w.title = "Tactile"
            w.titlebarAppearsTransparent = true
            w.titleVisibility = .hidden
            // an empty toolbar moves the window's buttons down and in, clear of the sidebar's round corner
            let bar = NSToolbar(identifier: "TactileMain"); bar.showsBaselineSeparator = false
            w.toolbar = bar
            w.toolbarStyle = .unified
            w.isMovableByWindowBackground = true
            w.appearance = LookController.shared.appearance
            w.isReleasedWhenClosed = false
            w.minSize = NSSize(width: 1000, height: 640)
            w.delegate = self
            w.contentView = NSHostingView(rootView: MainView(model: model, store: ConfigStore.shared))
            w.center()
            w.setFrameAutosaveName("TactileMain")
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
    }

    func windowWillClose(_ notification: Notification) {
        ForceLab.shared.stopCapture()
        model.search = ""
        // Tear the view tree down so live pages stop their sensors.
        window?.contentView = nil
        window = nil
    }

    func windowDidResignKey(_ notification: Notification) {
        ForceLab.shared.stopCapture()
    }
}

struct MainView: View {
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore

    var body: some View {
        let page = model.page ?? .overview
        ZStack {
            PageFloor(tint: page.floor).id(page.floor).transition(.opacity)
            HStack(spacing: 0) {
                Sidebar(model: model)
                VStack(alignment: .leading, spacing: 0) {
                    Text(page.title.uppercased())
                        .font(.giant(58)).foregroundStyle(Dawn.text).tracking(-1.5).lineLimit(1).minimumScaleFactor(0.4)
                        .frame(maxWidth: .infinity, minHeight: 62, alignment: .leading)
                        .padding(.horizontal, 26).padding(.top, 34)
                        .accessibilityAddTraits(.isHeader)
                    detail
                }
            }
        }
        .animation(.easeOut(duration: 0.3), value: page)
        .tint(Dawn.control)
        .ignoresSafeArea(edges: .top)
        .frame(minWidth: 1000, minHeight: 640)
    }

    private var detail: some View {
            Group {
                switch model.page ?? .overview {
                case .overview: DashboardPage(store: store, go: { model.page = $0 })
                case .controlPad: ControlPadPage(store: store)
                case .launcher: LauncherPage(store: store)
                case .mixer: MixerPage(store: store)
                case .wallpaper: WallpaperPage(store: store)
                case .ring: RingPage(store: store)
                case .stats: StatsPage(store: store, go: { model.page = $0 })
                case .fans: FansPage(store: store)
                case .look: LookPage(store: store)
                case .switcher: SwitcherPage(store: store)
                case .charge: ChargePage(store: store)
                case .mouse: MousePage(store: store)
                case .clipboard: ClipboardPage(store: store)
                case .menuBar: MenuBarPage(store: store)
                case .storage: StoragePage()
                case .widgets: MacWidgetsPage(store: store)
                case .tweaks: TweaksPage(store: store)
                case .windows: WindowsPage(store: store)
                case .notch: NotchPage(store: store)
                case .awake: AwakePage(store: store)
                case .slap: SlapPage(store: store)
                case .knock: KnockPage(store: store)
                case .hinge: HingePage(store: store)
                case .motion: MotionPage(store: store)
                case .light: LightPage(store: store)
                case .force: ForcePage(store: store)
                case .sound: SoundPage(store: store)
                case .camera: CameraPage(store: store)
                case .haptics: HapticsPage(store: store)
                case .ports: PortsPage(store: store)
                case .power: PowerPage(store: store)
                case .bluetooth: BluetoothPage(store: store)
                case .network: NetworkPage(store: store)
                case .disks: DisksPage(store: store)
                case .general: GeneralPage(store: store)
                case .permissions: PermissionsPage()
                }
            }
            .id(model.page)
            .scrollIndicators(.never)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// The list of tools: a slab of ink on the floor.
private struct Sidebar: View {
    @ObservedObject var model: MainModel
    @State private var hover: Page?
    @FocusState private var searching: Bool

    var body: some View {
        let hits = PageSearch.find(model.search), looking = !model.search.trimmingCharacters(in: .whitespaces).isEmpty, first = marked(hits)
        VStack(spacing: 0) {
        SidebarSearchField(text: $model.search, focused: $searching, move: step, open: { if let p = marked(PageSearch.find(model.search)) { model.page = p } })
        .onChange(of: model.search) { model.chosen = nil }
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 2) {
                    if looking {
                        ForEach(hits) { h in row(h.page, setting: h.setting, marked: h.page == first).id(h.page) }
                        if hits.isEmpty { Text("Nothing found").font(.system(size: 13, weight: .medium)).foregroundStyle(.white.faint(0.6)).frame(maxWidth: .infinity).padding(.top, 24) }
                    } else { ForEach(Array(Page.sections.enumerated()), id: \.offset) { _, section in
                        if !section.0.isEmpty {
                            Text(section.0).font(.system(size: 12, weight: .bold).width(.expanded)).foregroundStyle(.white.faint(0.6))
                                .padding(.horizontal, 10).padding(.top, 14).padding(.bottom, 4)
                        }
                        ForEach(section.1) { p in row(p).id(p) }
                    } }
                }
                .padding(.horizontal, 10).padding(.bottom, 14)
            }
            .scrollIndicators(.never)
            .onAppear { if let p = model.page { proxy.scrollTo(p, anchor: .center) } }
            .onChange(of: model.page) { _, p in if let p { withAnimation { proxy.scrollTo(p) } } }
            .onChange(of: model.chosen) { _, p in if let p { proxy.scrollTo(p) } }
        }
        .clipped() // rows must not slide under the window's buttons
        UpdateCard() }
        .padding(.top, 48)
        .frame(width: 226)
        .slab(22)
        .padding(8)
        .focusable().focusEffectDisabled()
        .onMoveCommand { d in
            let all = Page.sections.flatMap(\.1)
            guard let i = all.firstIndex(of: model.page ?? .overview) else { return }
            if d == .down, i + 1 < all.count { model.page = all[i + 1] }
            if d == .up, i > 0 { model.page = all[i - 1] }
        }
    }

    /// What Return opens.
    private func marked(_ hits: [PageSearch.Hit]) -> Page? { hits.contains { $0.page == model.chosen } ? model.chosen : hits.first?.page }

    private func step(_ d: Int) {
        let hits = PageSearch.find(model.search), at = marked(hits)
        guard let i = hits.firstIndex(where: { $0.page == at }) else { return }
        model.chosen = hits[min(max(i + d, 0), hits.count - 1)].page
    }

    /// marked: what Return opens while searching.
    private func row(_ p: Page, setting: String? = nil, marked: Bool = false) -> some View {
        let on = (model.page ?? .overview) == p
        return Button { model.page = p } label: {
            HStack(spacing: 10) {
                Image(systemName: p.symbol)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Dawn.on(p.tint))
                    .frame(width: 25, height: 25)
                    .background(RoundedRectangle(cornerRadius: corner(8), style: .continuous).fill(p.tint == Dawn.ink ? Color(white: 0.24) : p.tint))
                VStack(alignment: .leading, spacing: 0) {
                    Text(p.title).font(.system(size: 13, weight: on ? .bold : .medium)).lineLimit(1)
                    if let setting { Text(setting).font(.system(size: 10.5, weight: .medium)).opacity(0.65).lineLimit(1) }
                }
                Spacer(minLength: 0)
            }
            .foregroundStyle(on ? Dawn.ink : .white)
            .padding(.horizontal, 7).frame(height: setting != nil ? 42 : LookBook.shared.theme.compact ? 29 : 35)
            .background(RoundedRectangle(cornerRadius: corner(12), style: .continuous).fill(on ? Dawn.cream : .white.opacity(hover == p ? 0.1 : 0)))
            .overlay(RoundedRectangle(cornerRadius: corner(12), style: .continuous).strokeBorder(.white.opacity(marked && !on ? 0.45 : 0), lineWidth: 1.5))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { hover = $0 ? p : (hover == p ? nil : hover) }
        .accessibilityAddTraits(on ? .isSelected : [])
    }
}

// MARK: - Shared building blocks

/// Dark rounded card for live sensor views.
struct Hero<Content: View>: View {
    var height: CGFloat? = nil
    @ViewBuilder var content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .padding(16)
            .slab(24)
            .environment(\.colorScheme, .dark)
            .foregroundStyle(.white)
    }
}

/// A Form with a live hero card on top.
struct PageForm<HeroContent: View, Content: View>: View {
    var heroHeight: CGFloat? = nil
    @ViewBuilder var hero: HeroContent
    @ViewBuilder var content: Content

    var body: some View {
        Form {
            Section {
                Hero(height: heroHeight) { hero }
                    .listRowInsets(EdgeInsets())
            }
            .listRowBackground(Color.clear)
            content.listRowBackground(Dawn.row)
        }
        .tactileForm()
    }
}

struct SliderRow: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    var format: (Double) -> String = { String(format: "%.0f", $0) }

    var body: some View {
        LabeledContent(title) {
            HStack {
                Slider(value: $value, in: range)
                Text(format(value)).monospacedDigit().frame(width: 64, alignment: .trailing)
            }
        }
    }
}

struct Footnote: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View { Text(text).font(.caption).foregroundStyle(.secondary) }
}

/// Simple line chart for live values.
struct Sparkline: View {
    let values: [Double]
    var range: ClosedRange<Double>? = nil
    var color: Color = Dawn.tangerine
    var fill = true

    var body: some View {
        GeometryReader { g in
            let lo = range?.lowerBound ?? (values.min() ?? 0)
            let hi = range?.upperBound ?? max((values.max() ?? 1), lo + 1e-6)
            let span = max(hi - lo, 1e-9)
            let pts = values.enumerated().map { i, v in
                CGPoint(x: g.size.width * CGFloat(i) / CGFloat(max(values.count - 1, 1)),
                        y: g.size.height * (1 - CGFloat((min(max(v, lo), hi) - lo) / span)))
            }
            ZStack {
                if fill, let first = pts.first, let last = pts.last {
                    Path { p in
                        p.move(to: CGPoint(x: first.x, y: g.size.height))
                        pts.forEach { p.addLine(to: $0) }
                        p.addLine(to: CGPoint(x: last.x, y: g.size.height))
                        p.closeSubpath()
                    }
                    .fill(LinearGradient(colors: [color.opacity(0.35), color.opacity(0)], startPoint: .top, endPoint: .bottom))
                }
                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: first)
                    pts.dropFirst().forEach { p.addLine(to: $0) }
                }
                .stroke(color, style: StrokeStyle(lineWidth: 1.6, lineJoin: .round))
            }
        }
    }
}

struct BigValue: View {
    let value: String
    let unit: String
    var caption: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(value).font(.giant(42)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.45)
                    .contentTransition(.numericText())
                Text(unit).font(.system(size: 18, weight: .semibold, design: .rounded)).fixedSize().foregroundStyle(.white.faint(0.6))
            }
            if let caption { Text(caption).font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.6)) }
        }
    }
}

struct MeterBar: View {
    let value: Double   // 0…1
    var color: Color = Dawn.tangerine
    var track = Color.white.opacity(0.1)
    var body: some View {
        GeometryReader { g in
            ZStack(alignment: .leading) {
                Pill().fill(track)
                Pill().fill(color.gradient).frame(width: max(4, g.size.width * min(max(value, 0), 1)))
            }
        }
        .frame(height: 6)
    }
}

extension View {
    /// Runs `start` when the view appears and `stop` when it goes away.
    func live(_ start: @escaping () -> Void, _ stop: @escaping () -> Void) -> some View {
        onAppear(perform: start).onDisappear(perform: stop)
    }
}

// MARK: - General

struct GeneralPage: View {
    @ObservedObject var store: ConfigStore
    @State private var loginEnabled = SMAppService.mainApp.status == .enabled
    @State private var tick = 0
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        Form {
            Section {
                Toggle("Launch Tactile at login", isOn: Binding(get: { loginEnabled }, set: { on in
                    do {
                        if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
                    } catch { NSLog("Tactile login item: \(error)") }
                    loginEnabled = SMAppService.mainApp.status == .enabled
                }))
                HStack {
                    Button("Reveal config file") { NSWorkspace.shared.activateFileViewerSelecting([store.fileURL]) }
                    Button("Reload config") { store.reload() }
                    Spacer()
                    Button("Reset everything to defaults", role: .destructive) { store.config = Config() }
                }
            }

            UpdateRows(store: store)

            Section("About") {
                LabeledContent("Accelerometer", value: Accelerometer.shared.available ? "Found" : "Not found")
                LabeledContent("Gyroscope", value: SPUStream.gyroscope.available ? "Found" : "Not found")
                LabeledContent("Lid angle sensor", value: LidAngleSensor.shared.available ? "Found" : "Not found")
                LabeledContent("Ambient light sensor", value: AmbientLightSensor.shared.available ? "Found" : "Not found")
                LabeledContent("Trackpads", value: "\(max(MultitouchMonitor.shared.deviceCount, 0))")
                LabeledContent("Sensors streaming now", value: (Accelerometer.shared.subscribers + SPUStream.gyroscope.subscribers.map { "gyro:\($0)" }).joined(separator: ", ").ifEmpty("none"))
            }
        }
        .tactileForm()
        .onReceive(timer) { _ in tick += 1 }
    }
}

// MARK: - Permissions

struct PermissionsPage: View {
    @State private var tick = 0
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        Form {
            Section {
                permission("Accessibility", "Control pad hold key, tilt-scroll, sending keys", AXIsProcessTrusted() ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") { Permissions.promptAccessibility() }
                permission("Camera", "Notch mirror, presence, gestures, posture, alarm photos", status(AVCaptureDevice.authorizationStatus(for: .video)),
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera") { AVCaptureDevice.requestAccess(for: .video) { _ in } }
                permission("Microphone", "Noise meter, clap and whistle commands", status(AVCaptureDevice.authorizationStatus(for: .audio)),
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone") { AVCaptureDevice.requestAccess(for: .audio) { _ in } }
                permission("Location", "Wi‑Fi network names (for places)", NetworkLab.shared.locationAuthorized ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_LocationServices") { NetworkLab.shared.requestLocation() }
                permission("Calendar", "Upcoming events in the notch", EKEventStore.authorizationStatus(for: .event) == .fullAccess ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Calendars") { CalendarService.shared.refresh() }
                permission("Audio capture", "Visualizer that reacts to what's playing", .unknown,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_AudioCapture") { AudioSpectrum.shared.retain(key: "probe"); DispatchQueue.main.asyncAfter(deadline: .now() + 2) { AudioSpectrum.shared.release(key: "probe") } }
                permission("Automation", "Music/Spotify now playing, Dark Mode switching", .unknown,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Automation") { Appearance.setDark(Appearance.isDark) }
            } footer: {
                Footnote("Each feature asks for its permission the first time you turn it on. Everything stays on this Mac.")
            }
            .id(tick)
        }
        .tactileForm()
        .onReceive(timer) { _ in tick += 1 }
    }

    enum PermState { case granted, missing, unknown }

    private func status(_ s: AVAuthorizationStatus) -> PermState { s == .authorized ? .granted : .missing }

    private func permission(_ name: String, _ use: String, _ state: PermState, _ url: String, request: @escaping () -> Void) -> some View {
        HStack {
            Image(systemName: state == .granted ? "checkmark.circle.fill" : state == .missing ? "exclamationmark.circle.fill" : "questionmark.circle")
                .foregroundStyle(state == .granted ? .green : state == .missing ? .orange : .secondary)
            VStack(alignment: .leading) {
                Text(name)
                Text(use).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            if state != .granted {
                Button("Request") { request() }
            }
            Button("Settings") { if let u = URL(string: url) { NSWorkspace.shared.open(u) } }
        }
    }
}

extension String {
    func ifEmpty(_ other: String) -> String { isEmpty ? other : self }
}
