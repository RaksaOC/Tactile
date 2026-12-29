import AppKit
import AVFoundation
import CoreLocation
import EventKit
import ServiceManagement
import Speech
import SwiftUI

// MARK: - Pages

enum Page: String, CaseIterable, Identifiable, Hashable {
    case overview, desk
    case controlPad, notch, slap, hinge
    case launcher, storage, windows, switcher, mixer, mouse, clipboard, menuBar, widgets, awake, tweaks
    case wallpaper, stats, fans, look, ring
    case timer, guardian, heat
    case motion, light, force, sound, camera, haptics
    case charge, ports, power, bluetooth, network, disks
    case capture, monitors, prompter, keyboard, voice, ambience, scanner, convert, uninstall, lock, privacy
    case body, fingers, face, booth, games, weather, wrapped
    case general, permissions, info

    var id: String { rawValue }

    var title: String {
        switch self {
        case .overview: return "Your Mac"
        case .desk: return "Your Desk"
        case .timer: return "Focus Timer & Breaks"
        case .guardian: return "Alarm & Locks"
        case .heat: return "Temperatures"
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
        case .slap: return "Slap & Knock"
        case .hinge: return "Hinge"
        case .motion: return "Motion"
        case .light: return "Ambient Light"
        case .force: return "Trackpad Force"
        case .sound: return "Sound"
        case .camera: return "Camera"
        case .haptics: return "Haptics"
        case .ports: return "Ports & Cables"
        case .power: return "Power"
        case .bluetooth: return "Bluetooth"
        case .network: return "Wi‑Fi & Network"
        case .disks: return "Disks"
        case .general: return "General"
        case .capture: return "Screenshots"
        case .monitors: return "Displays"
        case .prompter: return "Teleprompter"
        case .keyboard: return "Keyboard"
        case .voice: return "Dictation & Voice"
        case .ambience: return "Focus Sounds"
        case .scanner: return "Scan & QR"
        case .convert: return "Convert"
        case .uninstall: return "Uninstaller"
        case .lock: return "App Lock"
        case .privacy: return "Check-up"
        case .body: return "Body & Bumps"
        case .fingers: return "Finger Tricks"
        case .face: return "Head & Face"
        case .booth: return "Photo Booth"
        case .games: return "Games & Pet"
        case .weather: return "Desktop Weather"
        case .wrapped: return "Wrapped"
        case .permissions: return "Permissions"
        case .info: return "Info"
        }
    }

    var symbol: String {
        switch self {
        case .overview: return "macbook"
        case .desk: return "lamp.desk.fill"
        case .timer: return "timer"
        case .guardian: return "lock.shield.fill"
        case .heat: return "thermometer.medium"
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
        case .capture: return "camera.viewfinder"
        case .monitors: return "display.2"
        case .prompter: return "text.aligncenter"
        case .keyboard: return "keyboard.fill"
        case .voice: return "mic.fill"
        case .ambience: return "cloud.rain.fill"
        case .scanner: return "doc.viewfinder.fill"
        case .convert: return "arrow.triangle.2.circlepath"
        case .uninstall: return "shippingbox.fill"
        case .lock: return "lock.app.dashed"
        case .privacy: return "eye.trianglebadge.exclamationmark.fill"
        case .body: return "heart.text.square.fill"
        case .fingers: return "hand.point.up.left.fill"
        case .face: return "face.smiling.inverse"
        case .booth: return "photo.stack.fill"
        case .games: return "gamecontroller.fill"
        case .weather: return "cloud.sun.rain.fill"
        case .wrapped: return "trophy.fill"
        case .permissions: return "checkmark.shield.fill"
        case .info: return "info.circle.fill"
        }
    }

    var tint: Color {
        if LookBook.shared.theme.oneColour { return Dawn.tangerine }
        switch self {
        case .controlPad, .clipboard, .sound, .storage, .launcher, .stats, .look: return Dawn.tangerine
        case .slap, .tweaks, .motion: return Dawn.deep
        case .awake, .light, .power, .widgets, .charge, .switcher, .ring, .permissions, .info: return Dawn.amber
        case .hinge, .windows, .camera, .ports, .bluetooth, .network, .mixer, .fans, .wallpaper: return Dawn.sky
        case .notch, .menuBar, .haptics, .disks: return Dawn.ink
        case .mouse, .force, .general: return Dawn.steel
        case .capture, .keyboard, .convert, .fingers, .wrapped, .heat, .overview: return Dawn.tangerine
        case .voice, .uninstall, .body, .games: return Dawn.deep
        case .prompter, .scanner, .lock, .booth, .guardian, .desk: return Dawn.amber
        case .monitors, .ambience, .privacy, .face, .weather, .timer: return Dawn.sky
        }
    }

    /// Ink and steel would make a dull floor.
    var floor: Color {
        switch self {
        case .notch, .haptics: return Dawn.tangerine
        case .overview: return Dawn.amber
        case .menuBar, .disks, .mouse, .general: return Dawn.sky
        case .force: return Dawn.amber
        default: return tint
        }
    }

    /// For marks on black.
    var glow: Color { tint == Dawn.ink || tint == Dawn.steel ? Dawn.cream : tint }
}

final class MainModel: ObservableObject {
    @Published var page: Page? = .overview
    @Published var search = "" { didSet { if search != oldValue { chosen = nil; hits = PageSearch.find(search) } } }
    private(set) var hits: [PageSearch.Hit] = []
    /// Picked with the arrow keys.
    @Published var chosen: String?
    /// The search is open.
    @Published var searching = false
    /// The tab a place was left on.
    private var last: [Place: Page] = [:]

    func open(_ p: Place) {
        if let page { last[page.place] = page }
        page = last[p] ?? p.parts[0]
    }
}

final class MainWindow: NSObject, NSWindowDelegate {
    static let shared = MainWindow()
    let model = MainModel()
    private(set) var window: NSWindow?

    func show(_ page: Page? = nil) {
        if let page { model.page = page }
        if window == nil {
            // wide enough for the Mac and a panel beside it, and never more than the screen has
            let room = NSScreen.main?.visibleFrame.size ?? NSSize(width: 1440, height: 900)
            let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: min(1720, room.width * 0.94), height: min(1020, room.height * 0.92)),
                             styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView], backing: .buffered, defer: false)
            w.title = "Tactile"
            w.titlebarAppearsTransparent = true
            w.titleVisibility = .hidden
            // an empty toolbar moves the window's buttons down and in, clear of the round corner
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
            w.setFrameAutosaveName("TactileMac")
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
    }

    func windowWillClose(_ notification: Notification) {
        ForceLab.shared.stopCapture()
        model.search = ""; model.searching = false; WindowSight.shared.look(true)
        // Tear the view tree down so live pages stop their sensors.
        window?.contentView = nil
        window = nil
    }

    func windowDidChangeOcclusionState(_ notification: Notification) { WindowSight.shared.look(window?.occlusionState.contains(.visible) == true) }

    func windowDidResignKey(_ notification: Notification) {
        ForceLab.shared.stopCapture()
    }
}

/// The Mac stands in the middle of everything. What it can do floats beside it.
struct MainView: View {
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore

    var body: some View {
        let page = model.page ?? .overview
        ZStack(alignment: .topLeading) {
            PageFloor(tint: page.floor).id(page.floor).transition(.opacity)
            MacPage(store: store, model: model)
        }
        .animation(.easeOut(duration: 0.3), value: page.floor)
        .tint(Dawn.control)
        .ignoresSafeArea(edges: .top)
        .frame(minWidth: 1000, minHeight: 640)
    }
}

/// One page, whole.
struct PageView: View {
    @ObservedObject var model: MainModel
    @ObservedObject var store: ConfigStore

    var body: some View { detail }

    private var detail: some View {
            Group {
                switch model.page ?? .overview {
                case .overview: DashboardPage(store: store, go: { model.page = $0 })
                case .desk: DeskPage(store: store)
                case .timer: TimerPage(store: store)
                case .guardian: GuardPage(store: store)
                case .heat: HeatPage(store: store)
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
                case .info: InfoPage()
                case .capture: CapturePage(store: store)
                case .monitors: MonitorsPage(store: store)
                case .prompter: PrompterPage(store: store)
                case .keyboard: KeyboardPage(store: store)
                case .voice: VoicePage(store: store)
                case .ambience: AmbiencePage(store: store)
                case .scanner: ScannerPage()
                case .convert: ConvertPage(store: store)
                case .uninstall: UninstallPage()
                case .lock: AppLockPage(store: store)
                case .privacy: PrivacyPage()
                case .body: BodyPage(store: store)
                case .fingers: FingersPage(store: store)
                case .face: FacePage(store: store)
                case .booth: BoothPage(store: store)
                case .games: GamesPage(store: store)
                case .weather: WeatherPage(store: store)
                case .wrapped: WrappedPage(store: store)
                }
            }
            .id(model.page)
            .scrollIndicators(.never)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// The name of a page, in the big letters.
struct PageHeading: View {
    let text: String
    var body: some View {
        Text(text.uppercased())
            .font(.giant(58)).foregroundStyle(Dawn.text).tracking(-1.5).lineLimit(1).minimumScaleFactor(0.4)
            .frame(maxWidth: .infinity, minHeight: 62, alignment: .leading)
            .padding(.horizontal, 26).padding(.top, 34)
            .accessibilityAddTraits(.isHeader)
    }
}

/// The pages of one place, side by side.
struct PlaceTabs: View {
    @ObservedObject var model: MainModel
    let place: Place
    @Namespace private var space

    var body: some View {
        HStack(spacing: 3) {
            ForEach(place.parts) { p in
                let on = model.page == p
                Button { model.page = p } label: {
                    Text(p.tab).font(.system(size: 13, weight: .semibold)).foregroundStyle(on ? Dawn.cream : Dawn.text.opacity(0.75))
                        .padding(.horizontal, 14).frame(height: 30)
                        .background { if on { RoundedRectangle(cornerRadius: corner(15), style: .continuous).fill(Dawn.slab).matchedGeometryEffect(id: "tab", in: space) } }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .padding(3).background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(Dawn.row))
        .animation(.spring(response: 0.3, dampingFraction: 0.85), value: model.page)
    }
}

/// A setting that was found, under its page. What is a feature can be switched right here.
struct SettingLine: View {
    let setting: Setting, marked: Bool
    @ObservedObject var store: ConfigStore
    let open: () -> Void
    @State private var hover = false

    var body: some View {
        let f = setting.feature
        HStack(spacing: 6) {
            Button(action: open) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(setting.name).font(.system(size: 12, weight: .medium)).lineLimit(2).multilineTextAlignment(.leading).fixedSize(horizontal: false, vertical: true)
                    if !setting.section.isEmpty, setting.section != setting.name { Text(setting.section).font(.system(size: 10, weight: .medium)).opacity(0.55).lineLimit(1) }
                }
                .frame(maxWidth: .infinity, alignment: .leading).contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            if let f, f.id != "fans", f.id != "limit" { Toggle(f.name, isOn: Binding(get: { f.get(store.config) }, set: { v in FeatureBoard.set(f, v, &store.config) })).toggleStyle(InkSwitch(night: true)) }
        }
        .foregroundStyle(.white.opacity(0.9)).padding(.vertical, 5).padding(.leading, 10).padding(.trailing, 6).frame(minHeight: 28)
        .background(RoundedRectangle(cornerRadius: corner(9), style: .continuous).fill(.white.opacity(marked ? 0.2 : hover ? 0.1 : 0)))
        .padding(.leading, 24).overlay(alignment: .leading) { Rectangle().fill(.white.opacity(0.16)).frame(width: 1).padding(.leading, 19) }
        .onHover { hover = $0 }
    }
}

// MARK: - Shared building blocks

private struct PanelWidthKey: EnvironmentKey { static let defaultValue: CGFloat? = nil }
extension EnvironmentValues { /// How wide the floating panel around a page is.
    var panelWidth: CGFloat? { get { self[PanelWidthKey.self] } set { self[PanelWidthKey.self] = newValue } }
}
/// Lays a view out at one width and shows it at another, smaller all over.
private struct ShrinkLayout: Layout {
    let width: CGFloat, scale: CGFloat
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize { let s = subviews[0].sizeThatFits(ProposedViewSize(width: width, height: nil)); return CGSize(width: width * scale, height: s.height * scale) }
    func placeSubviews(in b: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) { subviews[0].place(at: CGPoint(x: b.midX, y: b.midY), anchor: .center, proposal: ProposedViewSize(width: width, height: nil)) }
}
extension View {
    @ViewBuilder func shrunk(to room: CGFloat?, from wide: CGFloat) -> some View {
        if let room, room < wide { ShrinkLayout(width: wide, scale: room / wide) { frame(width: wide).scaleEffect(room / wide) } } else { self }
    }
}

/// Dark rounded card for live sensor views.
struct Hero<Content: View>: View {
    var height: CGFloat? = nil
    /// The width it is drawn for. In a narrower panel all of it becomes smaller together, so nothing is cut off.
    var wide: CGFloat = 600
    @Environment(\.panelWidth) private var panel
    @ViewBuilder var content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .shrunk(to: panel.map { $0 - 92 }, from: wide)
            .padding(16)
            .slab(24)
            .environment(\.colorScheme, .dark)
            .foregroundStyle(.white)
    }
}

/// A Form with a live hero card on top.
struct PageForm<HeroContent: View, Content: View>: View {
    var heroHeight: CGFloat? = nil
    var wide: CGFloat = 600
    @ViewBuilder var hero: HeroContent
    @ViewBuilder var content: Content

    var body: some View {
        Form {
            Section {
                Hero(height: heroHeight, wide: wide) { hero }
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
    /// Runs `start` when the view appears and `stop` when it goes away, or while nobody can see the window.
    func live(_ start: @escaping () -> Void, _ stop: @escaping () -> Void) -> some View { modifier(Live(start: start, stop: stop)) }
}

/// Whether any part of the window can be seen: not covered, not on another desktop, not in the Dock.
final class WindowSight: ObservableObject {
    static let shared = WindowSight()
    @Published private(set) var open = true
    private var later: DispatchWorkItem?
    /// Closing waits a moment, so a short look at another desktop changes nothing.
    func look(_ seen: Bool) {
        later?.cancel(); later = nil
        if seen { if !open { open = true } } else if open, !MacPageModel.always {
            let w = DispatchWorkItem { [weak self] in self?.open = false }; later = w; DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: w)
        }
    }
}
private struct Live: ViewModifier {
    let start: () -> Void, stop: () -> Void
    @ObservedObject private var sight = WindowSight.shared
    @State private var here = false
    @State private var on = false
    func body(content: Content) -> some View {
        content.onAppear { here = true; set(sight.open) }.onDisappear { here = false; set(false) }.onChange(of: sight.open) { _, o in set(here && o) }
    }
    private func set(_ v: Bool) { guard v != on else { return }; on = v; v ? start() : stop() }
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
                permission("Accessibility", "Control pad, keyboard features, Dock previews, sending keys", AXIsProcessTrusted() ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") { Permissions.promptAccessibility() }
                permission("Camera", "Mirror, gestures, posture, photo booth, scanner, head and hand features", status(AVCaptureDevice.authorizationStatus(for: .video)),
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera") { AVCaptureDevice.requestAccess(for: .video) { _ in } }
                permission("Microphone", "Noise meter, claps, dictation, voice changer", status(AVCaptureDevice.authorizationStatus(for: .audio)),
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone") { AVCaptureDevice.requestAccess(for: .audio) { _ in } }
                permission("Speech", "Dictation, on this Mac only", SFSpeechRecognizer.authorizationStatus() == .authorized ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_SpeechRecognition") { SFSpeechRecognizer.requestAuthorization { _ in } }
                permission("Screen Recording", "Screenshots, window and Dock previews", CGPreflightScreenCaptureAccess() ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture") { CGRequestScreenCaptureAccess() }
                permission("Location", "Wi‑Fi network names, weather like outside", NetworkLab.shared.locationAuthorized ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_LocationServices") { NetworkLab.shared.requestLocation() }
                permission("Calendar", "Upcoming events in the notch", EKEventStore.authorizationStatus(for: .event) == .fullAccess ? .granted : .missing,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Calendars") { CalendarService.shared.refresh() }
                permission("Audio capture", "Visualizer that reacts to what's playing", .unknown,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_AudioCapture") { AudioSpectrum.shared.retain(key: "probe"); DispatchQueue.main.asyncAfter(deadline: .now() + 2) { AudioSpectrum.shared.release(key: "probe") } }
                permission("Automation", "Music/Spotify now playing, Dark Mode switching", .unknown,
                           "x-apple.systempreferences:com.apple.preference.security?Privacy_Automation") { Appearance.setDark(Appearance.isDark) }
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
