import AppKit
import SwiftUI

// MARK: - Control pad

struct ControlPadPage: View {
    @ObservedObject var store: ConfigStore
    @StateObject private var preview = HUDModel()
    @State private var trusted = AXIsProcessTrusted()
    @State private var padSection = 0
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 10) {
            if !trusted {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.yellow)
                    Text("Tactile needs Accessibility access for the hold key.")
                    Spacer()
                    Button("Open Settings") { Permissions.openAccessibilitySettings() }
                }
                .padding(10)
                .background(RoundedRectangle(cornerRadius: corner(10)).fill(Color.yellow.opacity(0.15)))
            }
            PadView(model: preview, showTouches: false)
                .frame(height: 210)
                .padding(16)
                .background(RoundedRectangle(cornerRadius: corner(16)).fill(Color.black.opacity(0.88)))
                .environment(\.colorScheme, .dark)
            Picker("", selection: $padSection) {
                Text("General").tag(0); Text("Edges").tag(1); Text("Buttons").tag(2); Text("Shapes").tag(3)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .frame(width: 380)
            switch padSection {
            case 1: edges
            case 2: buttons
            case 3: shapes
            default: general
            }
        }
        .padding([.horizontal, .top], 20)
        .onAppear { syncPreview() }
        .onReceive(store.$config) { _ in DispatchQueue.main.async { syncPreview() } }
        .onReceive(timer) { _ in trusted = AXIsProcessTrusted() }
    }

    private func syncPreview() {
        preview.config = store.config
        preview.aspect = MultitouchMonitor.shared.aspect
        var values: [PadEdge: Double] = [:]
        for e in PadEdge.allCases { values[e] = store.config.function(for: e).isContinuous ? 0.6 : nil }
        preview.edgeValues = values
    }

    private var general: some View {
        Form {
            Section {
                Toggle("Enable the control pad", isOn: $store.config.enabled)
                Picker("Hold key", selection: $store.config.trigger) {
                    ForEach(TriggerKey.allCases) { Text($0.label).tag($0) }
                }
                LabeledContent("Hold delay") {
                    HStack {
                        Slider(value: $store.config.holdDelay, in: 0...0.5)
                        Text("\(Int(store.config.holdDelay * 1000)) ms").monospacedDigit().frame(width: 56, alignment: .trailing)
                    }
                }
            } footer: {
                Text("Hold the key to turn the trackpad into a control pad; let go to get the normal trackpad back. Typing a key while holding cancels it, so ⌥-shortcuts still work.")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Section {
                Toggle("Freeze the cursor while active", isOn: $store.config.freezeCursor)
                Toggle("Hide the cursor while active", isOn: $store.config.hideCursor)
                Picker("Overlay position", selection: $store.config.hudPosition) {
                    ForEach(HUDPosition.allCases) { Text($0.label).tag($0) }
                }
                Toggle("Haptic feedback", isOn: $store.config.haptics)
                Toggle("Also use external Magic Trackpads", isOn: $store.config.externalTrackpads)
                LabeledContent("Overlay size") {
                    Slider(value: $store.config.hudScale, in: 0.7...1.5)
                }
            }
            Section {
                LabeledContent("Accessibility", value: trusted ? "Granted" : "Not granted")
                LabeledContent("Trackpads found", value: "\(max(MultitouchMonitor.shared.deviceCount, 0))")
            }
        }
        .tactileForm()
    }

    private var edges: some View {
        Form {
            Section {
                ForEach(PadEdge.allCases) { e in
                    Picker("\(e.label) edge", selection: Binding(
                        get: { store.config.function(for: e) },
                        set: { store.config.setFunction($0, for: e) })) {
                        ForEach(EdgeFunction.allCases) { Label($0.label, systemImage: $0.symbol).tag($0) }
                    }
                }
            } footer: {
                Text("Slide a finger along an edge. Sliders (volume, brightness, keyboard light) move smoothly; the others fire one step per notch.")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Section {
                LabeledContent("Slider sensitivity") {
                    HStack {
                        Slider(value: $store.config.sensitivity, in: 0.5...3)
                        Text(String(format: "%.1f×", store.config.sensitivity)).monospacedDigit().frame(width: 40)
                    }
                }
                LabeledContent("Edge thickness") {
                    Slider(value: $store.config.edgeThickness, in: 0.08...0.3)
                }
            }
        }
        .tactileForm()
    }

    private var buttons: some View {
        Form {
            Section {
                Stepper("Columns: \(store.config.columns)", value: $store.config.columns, in: 1...4)
                Stepper("Rows: \(store.config.rows)", value: $store.config.rows, in: 1...3)
            } footer: {
                Text("Tap a button area in the middle of the trackpad to trigger it.").font(.caption).foregroundStyle(.secondary)
            }
            ForEach(0..<store.config.rows, id: \.self) { row in
                Section("Row \(row + 1)") {
                    ForEach(0..<store.config.columns, id: \.self) { col in
                        let i = row * store.config.columns + col
                        ActionEditor(title: "Button \(col + 1)", action: Binding(
                            get: { i < store.config.buttons.count ? store.config.buttons[i] : PadAction() },
                            set: { if i < store.config.buttons.count { store.config.buttons[i] = $0 } }))
                    }
                }
            }
        }
        .tactileForm()
    }

    private var shapes: some View {
        Form {
            Section {
                ForEach(ShapeKind.allCases) { s in
                    ActionEditor(title: "\(s.glyph)  \(s.label)", action: Binding(
                        get: { store.config.shapeAction(s) },
                        set: { store.config.shapes[s.rawValue] = $0 }))
                }
            } footer: {
                Text("Draw a shape with one finger in the middle of the trackpad, then lift.").font(.caption).foregroundStyle(.secondary)
            }
        }
        .tactileForm()
    }
}

// MARK: - Notch

struct NotchPage: View {
    @ObservedObject var store: ConfigStore

    var body: some View {
        Form {
            Section {
                Toggle("Enable the notch", isOn: $store.config.notch.enabled)
                Toggle("Open when the pointer hovers over it", isOn: $store.config.notch.openOnHover)
                SliderRow(title: "Hover delay", value: $store.config.notch.hoverDelay, range: 0...0.8) { "\(Int($0 * 1000)) ms" }
                Toggle("Haptic tick on hover and open", isOn: $store.config.notch.haptics)
                Toggle("Show a virtual notch on displays without one", isOn: $store.config.notch.virtualNotchOnOtherScreens)
                Toggle("Swipe sideways to change tabs", isOn: $store.config.notch.swipe)
                Button("Open the notch now") { NotchController.shared.toggle() }
            } footer: {
                Footnote("Hover or click the notch to open it. Drag files onto it to drop them on the shelf.")
            }
            Section("Size") {
                SliderRow(title: "Width when closed", value: $store.config.notch.extraWidth, range: NotchConfig.extras) { $0 < 1 ? "Notch" : "+\(Int($0))" }
                SliderRow(title: "Width when open", value: $store.config.notch.openWidth, range: NotchConfig.openWidths)
                SliderRow(title: "Height when open", value: $store.config.notch.openHeight, range: NotchConfig.openHeights)
            }
            .onChange(of: store.config.notch.extraWidth) { NotchController.shared.peek(open: false) }
            .onChange(of: store.config.notch.openWidth) { NotchController.shared.peek(open: true) }
            .onChange(of: store.config.notch.openHeight) { NotchController.shared.peek(open: true) }
            NotchTabsEditor(store: store)
            AgentSettings(store: store)
            Section("Beside the closed notch") {
                Picker("Left", selection: $store.config.notch.left) { ForEach(NotchGlance.allCases) { Text($0.label).tag($0) } }
                Picker("Right", selection: $store.config.notch.right) { ForEach(NotchGlance.allCases) { Text($0.label).tag($0) } }
            }
            Section("Live activities (closed notch)") {
                Toggle("Now playing: artwork & visualizer", isOn: $store.config.notch.musicActivity)
                Toggle("Visualizer follows the real audio (asks for audio capture permission)", isOn: $store.config.audio.realVisualizer)
                Toggle("Volume, brightness & keyboard light HUD", isOn: $store.config.notch.hud)
                Toggle("Charger plugged in / unplugged", isOn: $store.config.notch.batteryActivity)
                Toggle("Slap reactions", isOn: $store.config.notch.slapActivity)
                Toggle("Ports: devices connected / removed", isOn: $store.config.notch.portActivity)
                Toggle("Bluetooth devices with battery levels", isOn: $store.config.bluetooth.connectActivity)
                Toggle("Disk activity light", isOn: $store.config.disks.notchLED)
            }
            Section {
                Toggle("Network speed in the header", isOn: $store.config.network.speedInNotch)
            } header: { Text("Open notch") } footer: {
                Footnote("Now Playing reads Music and Spotify (macOS asks once to allow Tactile to control them). Play/pause/skip work for any player.")
            }
        }
        .tactileForm()
    }
}

// MARK: - Slap

struct SlapPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var slap = SlapController.shared
    @ObservedObject private var motion = MotionHub.shared

    var body: some View {
        PageForm(heroHeight: 120) {
            HStack(spacing: 24) {
                VStack(alignment: .leading) {
                    BigValue(value: "\(slap.todayCount)", unit: "today", caption: String(format: "Hardest ever %.2f g", slap.hardest))
                    Button("Test slap") { SlapController.shared.test() }.buttonStyle(.borderedProminent).tint(Dawn.control)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text("Accelerometer (last 10 s)").font(.caption).foregroundStyle(.white.faint(0.6))
                    Sparkline(values: motion.seismo, range: 0...max(400, (motion.seismo.max() ?? 0)), color: Dawn.tangerine)
                }
            }
        } content: {
            Section {
                Toggle("Detect slaps", isOn: $store.config.slap.enabled)
                LabeledContent("Sensor", value: slap.running ? "Accelerometer streaming" : (Accelerometer.shared.available ? "Off" : "Not found on this Mac"))
                Picker("Sensitivity", selection: $store.config.slap.sensitivity) {
                    ForEach(SlapSensitivity.allCases) { Text($0.label).tag($0) }
                }
                Toggle("Ignore while typing or clicking", isOn: $store.config.slap.ignoreWhileTyping)
            } footer: {
                Footnote("Uses the motion sensor inside Apple Silicon MacBooks. Slap the palm rest or the side of the lid. Gentler taps are left for knock codes.")
            }
            Section("Sound") {
                Picker("Sound", selection: $store.config.slap.sound) {
                    ForEach(SoundPack.allCases) { Text($0.label).tag($0) }
                }
                SliderRow(title: "Volume", value: $store.config.slap.volume, range: 0...1) { "\(Int($0 * 100))%" }
                Toggle("Louder for harder slaps", isOn: $store.config.slap.dynamicVolume)
                Toggle("Combo announcer (double, triple…)", isOn: $store.config.slap.announcer)
                if store.config.slap.sound == .custom {
                    Button("Open my sounds folder") { NSWorkspace.shared.open(store.soundsFolder) }
                }
            }
            Section {
                ActionEditor(title: "Single slap", action: $store.config.slap.single)
                ActionEditor(title: "Double slap", action: $store.config.slap.double)
                ActionEditor(title: "Triple slap", action: $store.config.slap.triple)
                SliderRow(title: "Combo window", value: $store.config.slap.comboWindow, range: 0.25...0.9) { "\(Int($0 * 1000)) ms" }
            } header: { Text("Actions") } footer: {
                Footnote("Sounds play on every slap; the action runs once the combo is over.")
            }
            Section("Feedback") {
                Toggle("Trackpad haptic", isOn: $store.config.slap.haptics)
                Toggle("Flash the screen", isOn: $store.config.slap.flash)
            }
        }
        .live({ MotionHub.shared.retainUI() }, { MotionHub.shared.releaseUI() })
    }
}

// MARK: - Knock codes

struct KnockPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var knock = KnockController.shared

    var body: some View {
        PageForm(heroHeight: 120) {
            VStack(spacing: 10) {
                HStack(spacing: 22) {
                    if knock.live.isEmpty {
                        Text(store.config.knock.enabled ? "Knock gently on the palm rest…" : "Turn on knock codes below")
                            .foregroundStyle(.white.faint(0.6))
                    }
                    ForEach(Array(knock.live.enumerated()), id: \.offset) { _, n in
                        HStack(spacing: 6) {
                            ForEach(0..<n, id: \.self) { _ in Circle().fill(Dawn.tangerine).frame(width: 18, height: 18) }
                        }
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                .frame(height: 40)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: knock.live)
                if !knock.lastPattern.isEmpty {
                    Text("Last pattern: \(knock.lastPattern.replacingOccurrences(of: " ", with: " · "))\(knock.lastMatched.map { " → \($0)" } ?? " (no match)")")
                        .font(.system(size: 13, weight: .medium, design: .rounded)).foregroundStyle(.white.faint(0.7))
                }
            }
        } content: {
            Section {
                Toggle("Listen for knock codes", isOn: $store.config.knock.enabled)
            } footer: {
                Footnote("Knock with a knuckle near the trackpad. Pause between groups: \"2 1\" is knock-knock … knock. Knocks right after typing or clicking are ignored, and hard hits count as slaps.")
            }
            Section("Codes") {
                ForEach($store.config.knock.codes) { $code in
                    HStack(alignment: .top) {
                        TextField("Pattern", text: $code.pattern, prompt: Text("e.g. 2 1")).labelsHidden()
                            .textFieldStyle(.roundedBorder).frame(width: 90)
                        ActionEditor(title: "", action: $code.action)
                        Button(role: .destructive) { store.config.knock.codes.removeAll { $0.id == code.id } } label: { Image(systemName: "trash") }
                            .buttonStyle(.borderless)
                    }
                }
                Button("Add code") {
                    let p = knock.lastPattern.isEmpty ? "2 2 1" : knock.lastPattern
                    store.config.knock.codes.append(KnockCode(pattern: p, action: PadAction(.none)))
                }
            }
        }
    }
}

// MARK: - Hinge

struct HingePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var hinge = HingeController.shared.model

    var body: some View {
        PageForm(heroHeight: 130) {
            HingeDiagram(angle: hinge.angle)
                .overlay(alignment: .trailing) {
                    Text("\(Int(hinge.angle))°").font(.system(size: 40, weight: .bold, design: .rounded)).monospacedDigit()
                        .contentTransition(.numericText()).padding(.trailing, 20)
                }
        } content: {
            Section {
                Toggle("Show the angle on screen while the lid moves", isOn: $store.config.hinge.angleOverlay)
                Toggle("Fade the screen as the lid closes (and back in as it opens)", isOn: $store.config.hinge.fade)
                SliderRow(title: "Start fading below", value: $store.config.hinge.fadeStart, range: 20...80) { "\(Int($0))°" }
                SliderRow(title: "Fully faded at", value: $store.config.hinge.fadeEnd, range: 0...30) { "\(Int($0))°" }
                Toggle("Pause music when the lid is nearly closed, resume on open", isOn: $store.config.hinge.pauseMediaOnClose)
            } header: { Text("Overlay & fade") } footer: {
                Footnote("Typing or clicking while faded cancels the fade until the lid is opened again.")
            }
            Section {
                Toggle("Creaky hinge sound", isOn: $store.config.hinge.creak)
                if store.config.hinge.creak {
                    SliderRow(title: "Creak volume", value: $store.config.hinge.creakVolume, range: 0...1) { "\(Int($0 * 100))%" }
                }
                ActionEditor(title: "Lid flick (close & reopen quickly)", action: $store.config.hinge.closeOpenAction)
            } header: { Text("Lid as a control") } footer: {
                Footnote("Hold the sensor key (Motion page) and move the lid to use it as a volume or brightness dial.")
            }
            Section("Wellbeing") {
                Toggle("Remind me to take breaks", isOn: $store.config.hinge.breakReminder)
                if store.config.hinge.breakReminder {
                    SliderRow(title: "After", value: $store.config.hinge.breakMinutes, range: 15...120) { "\(Int($0)) min" }
                }
                Toggle("Nudge me when the screen angle is uncomfortable for a while", isOn: $store.config.hinge.angleReminder)
            }
        }
    }
}

struct ActionEditor: View {
    let title: String
    @Binding var action: PadAction

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Picker(title, selection: $action.kind) {
                ForEach(ActionKind.allCases) { Label($0.label, systemImage: $0.symbol).tag($0) }
            }
            if action.kind.needsParam {
                HStack {
                    TextField("", text: $action.param, prompt: Text(action.kind.placeholder))
                        .textFieldStyle(.roundedBorder)
                    if action.kind == .openApp {
                        Button("Choose…") { chooseApp() }
                    }
                }
            }
        }
    }

    private func chooseApp() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.application]
        panel.directoryURL = URL(fileURLWithPath: "/Applications")
        if panel.runModal() == .OK, let url = panel.url { action.param = url.path }
    }
}

enum Permissions {
    static func promptAccessibility() {
        let key = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
        _ = AXIsProcessTrustedWithOptions([key: true] as CFDictionary)
    }

    static func openAccessibilitySettings() {
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
            NSWorkspace.shared.open(url)
        }
    }
}
