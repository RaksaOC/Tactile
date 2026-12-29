import SwiftUI

/// Focus: the timer, a beat to work to, and what keeps a body well at a desk.
struct TimerPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var timer = FocusTimer.shared
    @ObservedObject private var metronome = Metronome.shared

    var body: some View {
        PageForm(heroHeight: 120, wide: 680) {
            HeroLine(title: timer.running ? FocusTimer.format(timer.remaining) : "Focus", line: "") {
                if timer.running { HeroButton(title: "Stop", symbol: "stop.fill", main: true) { timer.cancel() } }
                else { ForEach([15, 25, 50], id: \.self) { m in HeroButton(title: "\(m) min", symbol: "timer", main: m == 25) { timer.start(minutes: Double(m)) } } }
            }
        } content: {
            Section("Timer") {
                Toggle("Count down with taps on the trackpad", isOn: $store.config.effects.hapticTimer)
                Toggle("Play my focus sounds", isOn: $store.config.ambience.withTimer)
                Toggle("The key lights breathe slowly", isOn: $store.config.effects.keyboardBreathing)
            }
            Section("Breaks & posture") {
                Toggle("Remind me to take breaks", isOn: $store.config.hinge.breakReminder)
                if store.config.hinge.breakReminder { SliderRow(title: "After", value: $store.config.hinge.breakMinutes, range: 15...120) { "\(Int($0)) min" } }
                Toggle("Tell me when I slouch", isOn: $store.config.camera.posture)
                if store.config.camera.posture { LabeledContent("Your good posture") { Button("Set it with the camera…") { MainWindow.shared.show(.camera) } } }
                Toggle("Tell me when the screen angle is uncomfortable", isOn: $store.config.hinge.angleReminder)
            }
            Section("Metronome") {
                HStack(spacing: 8) {
                    ForEach(0..<metronome.beats, id: \.self) { i in Circle().fill(metronome.running && i == metronome.beat ? (i == 0 ? Dawn.tangerine : Dawn.text) : Dawn.text.opacity(0.15)).frame(width: 14, height: 14) }
                    Spacer()
                    Button(metronome.running ? "Stop" : "Start") { metronome.toggle() }
                }
                SliderRow(title: "Tempo", value: $store.config.effects.metronomeBPM, range: 40...220) { "\(Int($0)) bpm" }
                Stepper("Beats per bar: \(store.config.effects.metronomeBeats)", value: $store.config.effects.metronomeBeats, in: 1...12)
                Toggle("Audible click", isOn: $metronome.audible)
            }
        }
        .onChange(of: store.config.effects.metronomeBPM) { _, _ in metronome.restartIfRunning() }
    }
}

/// Everything that guards the Mac by itself.
struct GuardPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var alarm = TheftAlarm.shared
    @ObservedObject private var bt = BluetoothMonitor.shared
    private let tick = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        Form {
            Group {
            Section {
                HStack {
                    Image(systemName: alarm.state == .triggered ? "light.beacon.max.fill" : alarm.state == .disarmed ? "lock.open.fill" : "lock.shield.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(alarm.state == .triggered ? .red : alarm.state == .disarmed ? .secondary : .green)
                    VStack(alignment: .leading) {
                        Text(alarmTitle).font(.headline)
                        if !alarm.lastReason.isEmpty { Text("Last trigger: \(alarm.lastReason)").font(.caption).foregroundStyle(.secondary) }
                    }
                    Spacer()
                    if alarm.state == .disarmed {
                        Button("Arm now") { alarm.arm() }.buttonStyle(.borderedProminent)
                    } else {
                        Button("Disarm…") { alarm.disarmWithAuth() }.buttonStyle(.borderedProminent).tint(.red)
                    }
                }
                Toggle("Arm automatically when the screen locks", isOn: $store.config.motion.alarmAutoArmOnLock)
                Toggle("Also trigger when the charger is unplugged", isOn: $store.config.motion.alarmOnUnplug)
                Toggle("Take a camera photo when triggered", isOn: $store.config.motion.alarmPhoto)
                Toggle("Allow the alarm (needed for auto-arm)", isOn: $store.config.motion.alarmEnabled)
                if !alarm.photos.isEmpty {
                    HStack {
                        Text("\(alarm.photos.count) alarm photo\(alarm.photos.count == 1 ? "" : "s")")
                        Spacer()
                        Button("Show") { NSWorkspace.shared.open(TheftAlarm.photoFolder) }
                    }
                }
            } header: { Text("Theft alarm") } footer: {
                Footnote("Closing the lid stops the alarm.")
            }
            Section {
                Toggle("Lock when the Mac is carried around open", isOn: $store.config.motion.carryLock)
            } header: { Text("On the move") }
            Section {
                Toggle("Notice when I walk away", isOn: $store.config.camera.presence)
                Picker("When I'm away", selection: $store.config.camera.awayAction) {
                    ForEach(AwayAction.allCases) { Text($0.label).tag($0) }
                }
                SliderRow(title: "After", value: $store.config.camera.awayDelay, range: 5...120) { "\(Int($0)) s" }
            } header: { Text("When I walk away") }
            Section {
                Toggle("Lock the Mac when this device leaves", isOn: $store.config.bluetooth.proximityLock)
                Picker("Device", selection: $store.config.bluetooth.proximityDevice) {
                    Text("Choose…").tag("")
                    ForEach(bt.devices) { Text($0.name).tag($0.name) }
                }
                SliderRow(title: "Lock below", value: $store.config.bluetooth.proximityRSSI, range: -95 ... -50) { "\(Int($0)) dBm" }
                if let d = bt.devices.first(where: { $0.name == store.config.bluetooth.proximityDevice }) {
                    LabeledContent("Signal now", value: d.rssi.map { "\($0) dBm" } ?? (d.connected ? "—" : "Not connected"))
                }
            } header: { Text("When my device leaves") }
            }.listRowBackground(Dawn.row)
        }
        .tactileForm()
        .onAppear { bt.refresh() }
        .onReceive(tick) { _ in if store.config.bluetooth.proximityLock { bt.refresh() } }
    }

    private var alarmTitle: String {
        switch alarm.state {
        case .disarmed: return "Disarmed"
        case .arming(let n): return "Arming in \(n) s — step away"
        case .armed: return "Armed"
        case .triggered: return "Triggered!"
        }
    }
}

/// How warm it is inside.
struct HeatPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var power = PowerLab.shared

    var body: some View {
        PageForm(heroHeight: 110) {
            HStack(spacing: 40) {
                BigValue(value: power.thermal.soc > 0 ? "\(Int(power.thermal.soc))" : "—", unit: "°C", caption: "Processor")
                BigValue(value: power.thermal.battery > 0 ? "\(Int(power.thermal.battery))" : "—", unit: "°C", caption: "Battery")
                BigValue(value: thermalLabel, unit: "", caption: "macOS says")
                Spacer()
            }.padding(.horizontal, 8)
        } content: {
            Section { Toggle("Warn in the notch when the Mac runs hot", isOn: $store.config.power.thermalAlerts) }
            Section {
                tempRow("cpu", "SoC (average / hottest)", power.thermal.soc, power.thermal.socMax)
                tempRow("battery.100", "Battery", power.thermal.battery, nil)
                tempRow("internaldrive", "SSD", power.thermal.ssd, nil)
                tempRow("square.grid.3x3", "Board", power.thermal.board, nil)
                DisclosureGroup("All \(power.temps.count) temperature sensors") {
                    ForEach(power.temps) { t in
                        LabeledContent(t.name, value: String(format: "%.1f °C", t.celsius)).font(.caption)
                    }
                }
            }
        }
        .live({ PowerLab.shared.retainUI() }, { PowerLab.shared.releaseUI() })
    }

    private var thermalLabel: String {
        switch power.thermalState {
        case .nominal: return "Nominal"
        case .fair: return "Fair"
        case .serious: return "Serious — throttling"
        case .critical: return "Critical"
        @unknown default: return "Unknown"
        }
    }

    private func tempRow(_ icon: String, _ label: String, _ v: Double, _ hot: Double?) -> some View {
        LabeledContent {
            HStack {
                MeterBar(value: v / 105, color: v > 90 ? .red : v > 70 ? .orange : .green).frame(width: 160)
                Text(v > 0 ? (hot.map { String(format: "%.0f / %.0f °C", v, $0) } ?? String(format: "%.0f °C", v)) : "—")
                    .monospacedDigit().frame(width: 100, alignment: .trailing)
            }
        } label: { Label(label, systemImage: icon) }
    }
}
