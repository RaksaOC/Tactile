import AppKit
import Charts
import SwiftUI

// MARK: - Ports & cables

struct PortsPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var monitor = PortMonitor.shared
    @ObservedObject private var disks = DiskMonitor.shared
    @State private var cables: [CablePort] = CableInspector.read()
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                PortsView(monitor: monitor)
                    .frame(height: 620)
                    .background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(Color(white: 0.07)))
                    .clipShape(RoundedRectangle(cornerRadius: corner(18), style: .continuous))
                    .environment(\.colorScheme, .dark)

                Text("Cable inspector").font(.title3.bold())
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 280), spacing: 12)], spacing: 12) {
                    ForEach(cables) { c in cableCard(c) }
                }

                let external = disks.disks.filter(\.external)
                if !external.isEmpty {
                    Text("Live transfer").font(.title3.bold())
                    ForEach(external) { d in
                        HStack {
                            Image(systemName: "externaldrive.fill").foregroundStyle(Dawn.tangerine)
                            Text(d.name)
                            if let p = d.port { Text("USB-C \(p)").foregroundStyle(.secondary) }
                            Spacer()
                            Text("↓ \(NetworkLab.rate(d.read))   ↑ \(NetworkLab.rate(d.write))").monospacedDigit()
                        }
                        .padding(10)
                        .background(RoundedRectangle(cornerRadius: corner(10)).fill(Color.secondary.opacity(0.1)))
                    }
                }

                GroupBox {
                    VStack(alignment: .leading) {
                        Toggle("Announce devices in the notch when plugged / unplugged", isOn: $store.config.ports.announce)
                        Toggle("Open this page when something is plugged in", isOn: $store.config.ports.openVisualizerOnPlug)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(20)
        }
        .onReceive(timer) { _ in cables = CableInspector.read() }
        .live({ DiskMonitor.shared.retain(); PortMonitor.shared.refresh() }, { DiskMonitor.shared.release() })
    }

    private func cableCard(_ c: CablePort) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Image(systemName: c.name.contains("MagSafe") ? "bolt.fill" : "cable.connector")
                    .foregroundStyle(c.connected ? .green : .secondary)
                Text(c.name == "USB-C" ? "USB-C \(c.number)" : c.name).font(.headline)
                Spacer()
                if c.connected, c.orientation > 0 { Text(c.orientation == 1 ? "Plug: side A" : "Plug: flipped").font(.caption).foregroundStyle(.secondary) }
            }
            Text(c.verdict).font(.subheadline)
            if c.connected {
                Text("Active lanes: \(c.transports.isEmpty ? "none" : c.transports.joined(separator: ", "))").font(.caption).foregroundStyle(.secondary)
                HStack(spacing: 8) {
                    if c.active { tag("Active cable", Dawn.amber) }
                    if c.optical { tag("Optical", Dawn.sky) }
                    if c.superSpeed { tag("SuperSpeed", .green) }
                    if c.overcurrent > 0 { tag("Overcurrent ×\(c.overcurrent)", .red) }
                }
            }
            Text("Port supports \(c.supported.joined(separator: " · ")) · plugged \(c.plugEvents)× since boot").font(.caption2).foregroundStyle(.tertiary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: corner(12)).fill(Color.secondary.opacity(0.08)))
    }

    private func tag(_ s: String, _ c: Color) -> some View {
        Text(s).font(.caption2.bold()).padding(.horizontal, 6).padding(.vertical, 2).background(Pill().fill(c.opacity(0.2))).foregroundStyle(c)
    }
}

// MARK: - Power & thermals

struct PowerPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var ports = PortMonitor.shared
    @ObservedObject private var power = PowerLab.shared
    @State private var range = 24.0

    var body: some View {
        let b = ports.battery
        let verdict = PowerLab.chargerVerdict(b)
        PageForm(heroHeight: 150) {
            HStack(spacing: 26) {
                VStack(alignment: .leading, spacing: 8) {
                    BigValue(value: "\(b.percent)", unit: "%", caption: b.external ? (b.charging ? "Charging" : "Plugged in, not charging") : timeLeft(b))
                    MeterBar(value: Double(b.percent) / 100, color: b.external ? .green : .white).frame(width: 200)
                }
                Divider().overlay(Color.white.opacity(0.15))
                VStack(alignment: .leading, spacing: 6) {
                    stat("bolt.fill", "System power", String(format: "%.1f W", power.thermal.systemWatts > 0 ? power.thermal.systemWatts : abs(b.powerWatts)))
                    stat("battery.100", "Battery", String(format: "%.2f V · %+.2f A", b.voltage, b.amperage))
                    stat("heart.fill", "Health", String(format: "%.0f%% · %d cycles", b.health, b.cycles))
                }
                Divider().overlay(Color.white.opacity(0.15))
                VStack(alignment: .leading, spacing: 6) {
                    Label(verdict.0, systemImage: "powerplug.fill").font(.headline).foregroundStyle(verdict.2)
                    Text(verdict.1).font(.caption).foregroundStyle(.white.faint(0.7)).fixedSize(horizontal: false, vertical: true)
                    if b.external, b.adapterWatts > 0 {
                        Text(String(format: "%@ · %d W · %.0f V × %.2f A", b.adapterName.ifEmpty("Adapter"), b.adapterWatts, b.adapterVolts, b.adapterAmps))
                            .font(.caption2).foregroundStyle(.white.faint(0.5))
                    }
                }
                .frame(maxWidth: 320, alignment: .leading)
            }
        } content: {
            Section {
                Picker("Range", selection: $range) {
                    Text("6 h").tag(6.0); Text("24 h").tag(24.0); Text("48 h").tag(48.0)
                }
                .pickerStyle(.segmented)
                let cutoff = Date().timeIntervalSince1970 - range * 3600
                let pts = power.samples.filter { $0.t >= cutoff }
                if pts.count < 2 {
                    Text("Collecting… a point is recorded every minute.").foregroundStyle(.secondary)
                } else {
                    Chart {
                        ForEach(pts) { s in
                            AreaMark(x: .value("Time", Date(timeIntervalSince1970: s.t)), y: .value("Battery", s.percent))
                                .foregroundStyle(LinearGradient(colors: [.green.opacity(0.35), .green.opacity(0.02)], startPoint: .top, endPoint: .bottom))
                            LineMark(x: .value("Time", Date(timeIntervalSince1970: s.t)), y: .value("Battery", s.percent))
                                .foregroundStyle(.green)
                        }
                        ForEach(pts.filter(\.external)) { s in
                            PointMark(x: .value("Time", Date(timeIntervalSince1970: s.t)), y: .value("Battery", 2)).symbolSize(6).foregroundStyle(.yellow)
                        }
                        RuleMark(y: .value("Limit", 80)).foregroundStyle(Dawn.sky.opacity(0.5)).lineStyle(StrokeStyle(lineWidth: 1, dash: [4, 3]))
                            .annotation(position: .top, alignment: .leading) { Text("80% (optimized charging)").font(.caption2).foregroundStyle(Dawn.sky) }
                    }
                    .chartYScale(domain: 0...100)
                    .frame(height: 170)
                    Chart(pts) { s in
                        BarMark(x: .value("Time", Date(timeIntervalSince1970: s.t)), y: .value("Watts", s.watts))
                            .foregroundStyle(Dawn.tangerine.gradient)
                    }
                    .frame(height: 110)
                }
            } header: { Text("History") } footer: {
                Footnote("Top: battery level (yellow dots = plugged in). Bottom: whole-system power draw in watts.")
            }
            Section("Thermals") {
                LabeledContent("Thermal pressure", value: thermalLabel)
                tempRow("cpu", "SoC (average / hottest)", power.thermal.soc, power.thermal.socMax)
                tempRow("battery.100", "Battery", power.thermal.battery, nil)
                tempRow("internaldrive", "SSD", power.thermal.ssd, nil)
                tempRow("square.grid.3x3", "Board", power.thermal.board, nil)
                ForEach(Array(power.thermal.fans.enumerated()), id: \.offset) { i, f in
                    LabeledContent("Fan \(i + 1)") {
                        HStack {
                            MeterBar(value: f.max > 0 ? f.actual / f.max : 0, color: Dawn.sky).frame(width: 160)
                            Text("\(Int(f.actual)) rpm").monospacedDigit().frame(width: 80, alignment: .trailing)
                        }
                    }
                }
                DisclosureGroup("All \(power.temps.count) temperature sensors") {
                    ForEach(power.temps) { t in
                        LabeledContent(t.name, value: String(format: "%.1f °C", t.celsius)).font(.caption)
                    }
                }
            }
            Section("Alerts & recording") {
                Toggle("Warn in the notch when the Mac runs hot", isOn: $store.config.power.thermalAlerts)
                Toggle("Record battery and power history", isOn: $store.config.power.history)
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

    private func timeLeft(_ b: BatteryInfo) -> String {
        b.timeRemaining > 0 ? "\(b.timeRemaining / 60) h \(b.timeRemaining % 60) min left" : "On battery"
    }

    private func stat(_ icon: String, _ label: String, _ value: String) -> some View {
        HStack {
            Image(systemName: icon).foregroundStyle(.white.faint(0.5)).frame(width: 18)
            Text(label).foregroundStyle(.white.faint(0.6))
            Spacer(minLength: 12)
            Text(value).monospacedDigit()
        }
        .font(.system(size: 12, weight: .medium))
        .frame(width: 260)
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

// MARK: - Bluetooth

struct BluetoothPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var bt = BluetoothMonitor.shared
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        Form {
            Section {
                ForEach(bt.devices) { d in
                    HStack(spacing: 12) {
                        Image(systemName: d.symbol).font(.system(size: 20)).frame(width: 30).foregroundStyle(d.connected ? Dawn.sky : .secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(d.name)
                            Text(d.connected ? (d.rssi.map { "Connected · signal \($0) dBm" } ?? "Connected") : "Not connected")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        ForEach(d.batteries, id: \.self) { b in
                            VStack(spacing: 2) {
                                BatteryGlyph(level: Double(b.percent) / 100, charging: false).environment(\.colorScheme, .light)
                                    .colorMultiply(.primary)
                                Text("\(b.label == "Battery" ? "" : b.label + " ")\(b.percent)%").font(.caption2).monospacedDigit()
                            }
                        }
                        if d.connected, let r = d.rssi {
                            MeterBar(value: Double(r + 95) / 60, color: Dawn.sky).frame(width: 60)
                        }
                    }
                }
                HStack {
                    Button("Refresh battery levels") { bt.readBatteries() }
                    if let t = bt.lastBatteryRead { Text("Updated \(t.formatted(date: .omitted, time: .shortened))").font(.caption).foregroundStyle(.secondary) }
                }
            } header: { Text("Paired devices") } footer: {
                Footnote("AirPods and other Apple accessories report their batteries (left, right, case) a few seconds after connecting.")
            }
            Section {
                Toggle("Show devices connecting in the notch", isOn: $store.config.bluetooth.connectActivity)
            }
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
            } header: { Text("Proximity lock") } footer: {
                Footnote("Works with devices that stay connected to the Mac (AirPods, Apple Watch via Bluetooth, headphones). Locks when the signal stays weak for 6 seconds or the device disconnects.")
            }
        }
        .tactileForm()
        .onAppear { bt.refresh() }
        .onReceive(timer) { _ in bt.refresh() }
    }
}

// MARK: - Wi-Fi & network

struct NetworkPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var net = NetworkLab.shared
    @State private var spotName = ""

    var body: some View {
        PageForm(heroHeight: 170) {
            HStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 6) {
                    BigValue(value: net.rssi != 0 ? "\(net.rssi)" : "—", unit: "dBm", caption: quality)
                    Text(net.ssid ?? (net.locationAuthorized ? "Not connected" : "Network name hidden (needs Location)"))
                        .font(.system(size: 13, weight: .semibold))
                    Text("\(net.band) · noise \(net.noise) dBm · \(Int(net.txRate)) Mb/s link").font(.caption).foregroundStyle(.white.faint(0.6))
                }
                .frame(width: 280, alignment: .leading)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Signal").font(.caption).foregroundStyle(.white.faint(0.6))
                    Sparkline(values: net.signalHistory, range: -95 ... -30, color: Dawn.sky)
                    HStack {
                        Text("↓ \(NetworkLab.rate(net.down))").foregroundStyle(.green)
                        Text("↑ \(NetworkLab.rate(net.up))").foregroundStyle(Dawn.sky)
                    }
                    .font(.caption.monospacedDigit())
                    ZStack {
                        Sparkline(values: net.downHistory, range: 0...max(1, (net.downHistory + net.upHistory).max() ?? 1), color: .green)
                        Sparkline(values: net.upHistory, range: 0...max(1, (net.downHistory + net.upHistory).max() ?? 1), color: Dawn.sky, fill: false)
                    }
                }
            }
        } content: {
            if !net.locationAuthorized {
                Section {
                    HStack {
                        Text("macOS only reveals the Wi‑Fi network name to apps with Location access.")
                        Spacer()
                        Button("Allow…") { net.requestLocation() }
                    }
                }
            }
            Section {
                HStack {
                    TextField("Spot name", text: $spotName, prompt: Text("e.g. Kitchen")).textFieldStyle(.roundedBorder)
                    Button(net.currentSpot == nil ? "Start measuring here" : "Stop") {
                        if net.currentSpot != nil { net.currentSpot = nil } else {
                            let s = NetworkLab.Spot(name: spotName.isEmpty ? "Spot \(net.spots.count + 1)" : spotName)
                            net.spots.append(s)
                            net.currentSpot = s.id
                            spotName = ""
                        }
                    }
                }
                ForEach(net.spots.sorted { $0.average > $1.average }) { s in
                    HStack {
                        Text(s.name).frame(width: 140, alignment: .leading)
                        MeterBar(value: (s.average + 95) / 60, color: color(s.average))
                        Text(s.readings.isEmpty ? "…" : String(format: "%.0f dBm", s.average)).monospacedDigit().frame(width: 70, alignment: .trailing)
                        if net.currentSpot == s.id { Image(systemName: "record.circle").foregroundStyle(.red) }
                    }
                }
                if !net.spots.isEmpty { Button("Clear spots") { net.spots.removeAll(); net.currentSpot = nil } }
            } header: { Text("Signal walk") } footer: {
                Footnote("Carry the Mac around: name a spot, measure for a few seconds, move on. The list ranks where your Wi‑Fi is strongest.")
            }
            Section {
                ForEach($store.config.network.places) { $rule in
                    HStack(alignment: .top) {
                        TextField("Network name", text: $rule.ssid).textFieldStyle(.roundedBorder).frame(width: 180)
                        ActionEditor(title: "", action: $rule.action)
                        Button(role: .destructive) { store.config.network.places.removeAll { $0.id == rule.id } } label: { Image(systemName: "trash") }
                            .buttonStyle(.borderless)
                    }
                }
                Button("Add a place\(net.ssid.map { " (\($0))" } ?? "")") {
                    store.config.network.places.append(PlaceRule(ssid: net.ssid ?? "", action: PadAction(.none)))
                }
            } header: { Text("Places") } footer: {
                Footnote("Run an action when the Mac joins a network — e.g. open Slack at the office, start music at home.")
            }
            Section {
                Toggle("Show network speed in the open notch", isOn: $store.config.network.speedInNotch)
            }
        }
        .live({ NetworkLab.shared.retain() }, { NetworkLab.shared.release() })
    }

    private var quality: String {
        let r = net.rssi
        if r == 0 { return "Wi‑Fi off" }
        return r > -55 ? "Excellent" : r > -67 ? "Good" : r > -75 ? "Fair" : "Weak"
    }

    private func color(_ v: Double) -> Color { v > -55 ? .green : v > -67 ? .mint : v > -75 ? .yellow : .red }
}

// MARK: - Disks

struct DisksPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var disks = DiskMonitor.shared

    var body: some View {
        PageForm(heroHeight: 90) {
            HStack(spacing: 30) {
                led("Reading", disks.reading, .green)
                led("Writing", disks.writing, .orange)
                Spacer()
                let r = disks.disks.reduce(0) { $0 + $1.read }, w = disks.disks.reduce(0) { $0 + $1.write }
                Text("↓ \(NetworkLab.rate(r))   ↑ \(NetworkLab.rate(w))").font(.system(size: 22, weight: .bold, design: .rounded)).monospacedDigit()
            }
        } content: {
            Section("Drives") {
                ForEach(disks.disks) { d in
                    HStack {
                        Image(systemName: d.external ? "externaldrive.fill" : "internaldrive.fill").foregroundStyle(d.external ? .orange : .secondary)
                        Text(d.name)
                        if let p = d.port { Text("on USB-C \(p)").foregroundStyle(.secondary) }
                        Spacer()
                        Text("↓ \(NetworkLab.rate(d.read))").foregroundStyle(.green).frame(width: 110, alignment: .trailing)
                        Text("↑ \(NetworkLab.rate(d.write))").foregroundStyle(Dawn.tangerine).frame(width: 110, alignment: .trailing)
                    }
                    .monospacedDigit()
                }
            }
            Section {
                Toggle("Disk activity light on the notch", isOn: $store.config.disks.notchLED)
            } footer: {
                Footnote("A tiny green (read) or orange (write) light in the corner of the notch, like the drive LED on old computers.")
            }
        }
        .live({ DiskMonitor.shared.retain() }, { DiskMonitor.shared.release() })
    }

    private func led(_ label: String, _ on: Bool, _ c: Color) -> some View {
        HStack(spacing: 8) {
            Circle().fill(on ? c : Color.white.opacity(0.12)).frame(width: 14, height: 14).shadow(color: on ? c : .clear, radius: 6)
            Text(label).font(.system(size: 14, weight: .semibold))
        }
        .animation(.easeOut(duration: 0.1), value: on)
    }
}
