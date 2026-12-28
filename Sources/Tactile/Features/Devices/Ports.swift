import AppKit
import CoreAudio
import IOKit
import SwiftUI

// MARK: - Model

enum PortKind: String {
    case usbC, magSafe, hdmi, sd, headphone

    var symbol: String {
        switch self {
        case .usbC: return "cable.connector"
        case .magSafe: return "bolt.fill"
        case .hdmi: return "tv"
        case .sd: return "sdcard"
        case .headphone: return "headphones"
        }
    }
}

struct PortDetail: Hashable {
    let label: String
    let value: String
}

struct PortState: Identifiable, Equatable {
    let id: String
    let kind: PortKind
    let name: String
    let number: Int
    var connected = false
    var transports: [String] = []
    var title = "Empty"
    var symbol = "circle.dashed"
    var role: Role = .none
    var details: [PortDetail] = []

    enum Role { case none, power, display, data, audio, storage }

    var color: Color {
        switch role {
        case .none: return .gray
        case .power: return .green
        case .display: return Dawn.amber
        case .data: return Dawn.sky
        case .audio: return Dawn.tangerine
        case .storage: return .orange
        }
    }
}

struct BatteryInfo: Equatable {
    var percent = 0
    var charging = false
    var external = false
    var voltage = 0.0       // V
    var amperage = 0.0      // A (negative = discharging)
    var temperature = 0.0   // °C
    var cycles = 0
    var health = 0.0        // %
    var adapterWatts = 0
    var adapterVolts = 0.0
    var adapterAmps = 0.0
    var adapterName = ""
    var inputWatts = 0.0
    var timeRemaining = 0   // minutes

    var powerWatts: Double { voltage * amperage }
}

// MARK: - Monitor

final class PortMonitor: ObservableObject {
    static let shared = PortMonitor()

    @Published private(set) var ports: [PortState] = []
    @Published private(set) var battery = BatteryInfo()
    private var timer: Timer?
    private var primed = false
    private var demo = false

    func start() {
        refresh()
        timer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.refresh() }
    }

    /// Sample data for offscreen design renders (`--render-all`).
    func loadDemo() {
        demo = true
        var b = BatteryInfo()
        b.percent = 73; b.charging = true; b.external = true; b.voltage = 12.6; b.amperage = 3.1; b.cycles = 921; b.health = 74; b.temperature = 31
        b.adapterWatts = 140; b.adapterVolts = 28; b.adapterAmps = 5; b.adapterName = "Apple 140W USB-C Power Adapter"; b.inputWatts = 61.4
        battery = b
        ports = [
            PortState(id: "m", kind: .magSafe, name: "MagSafe 3", number: 1, connected: true, transports: ["CC"], title: "140 W charger", symbol: "bolt.fill", role: .power,
                      details: [PortDetail(label: "Adapter", value: b.adapterName), PortDetail(label: "Negotiated", value: "28.0 V · 5.00 A"), PortDetail(label: "Drawing now", value: "61.4 W")]),
            PortState(id: "u1", kind: .usbC, name: "USB-C", number: 1, connected: true, transports: ["CC", "USB3"], title: "USB 3 device", symbol: "externaldrive.connected.to.line.below", role: .data,
                      details: [PortDetail(label: "Link", value: "USB 3 (5–20 Gb/s)"), PortDetail(label: "Extreme SSD", value: "SanDisk")]),
            PortState(id: "u2", kind: .usbC, name: "USB-C", number: 2),
            PortState(id: "u3", kind: .usbC, name: "USB-C", number: 3),
            PortState(id: "h", kind: .hdmi, name: "HDMI", number: 1, connected: true, transports: ["DisplayPort"], title: "Display", symbol: "tv", role: .display,
                      details: [PortDetail(label: "LG UltraFine", value: "3840×2160 @ 60 Hz")]),
            PortState(id: "s", kind: .sd, name: "SD Card", number: 1),
            PortState(id: "hp", kind: .headphone, name: "Headphone jack", number: 0),
        ]
        primed = false
    }

    func refresh() {
        if demo { return }
        let bat = readBattery()
        var new = readPorts(battery: bat)
        new.append(readHeadphones())
        if primed { announceChanges(old: ports, new: new, battery: bat) }
        primed = true
        if new != ports { ports = new }
        if bat != battery { battery = bat }
    }

    // MARK: Registry

    private func props(_ s: io_service_t) -> [String: Any] {
        var dict: Unmanaged<CFMutableDictionary>?
        guard IORegistryEntryCreateCFProperties(s, &dict, kCFAllocatorDefault, 0) == KERN_SUCCESS,
              let d = dict?.takeRetainedValue() as? [String: Any] else { return [:] }
        return d
    }

    private func readPorts(battery: BatteryInfo) -> [PortState] {
        var out: [PortState] = []
        for cls in ["AppleTCControllerType11", "AppleTCControllerType10", "AppleHDMIPortController", "AppleSDXCSlot"] {
            for s in SPU.services(cls) {
                defer { IOObjectRelease(s) }
                let p = props(s)
                guard let desc = (p["PortDescription"] ?? p["Description"]) as? String else { continue }
                let typeDesc = p["PortTypeDescription"] as? String ?? ""
                let kind: PortKind = typeDesc.contains("MagSafe") ? .magSafe : typeDesc == "HDMI" ? .hdmi : typeDesc.contains("SD") ? .sd : .usbC
                var st = PortState(id: desc, kind: kind, name: typeDesc.isEmpty ? desc : typeDesc, number: p["PortNumber"] as? Int ?? 1)
                st.connected = p["ConnectionActive"] as? Bool ?? false
                st.transports = p["TransportsActive"] as? [String] ?? []
                if st.connected {
                    if (p["ActiveCable"] as? Bool) == true { st.details.append(PortDetail(label: "Cable", value: "Active")) }
                    if (p["OpticalCable"] as? Bool) == true { st.details.append(PortDetail(label: "Cable", value: "Optical")) }
                }
                out.append(st)
            }
        }
        out.sort { order($0) < order($1) }
        describe(&out, battery: battery)
        return out
    }

    private func order(_ p: PortState) -> Int {
        switch p.kind {
        case .magSafe: return 0
        case .usbC: return p.number
        case .hdmi: return 10
        case .sd: return 11
        case .headphone: return 12
        }
    }

    /// Turn raw state into a human summary for every port.
    private func describe(_ ports: inout [PortState], battery: BatteryInfo) {
        let usb = usbDevicesByPort()
        let displays = NSScreen.screens.filter { s in
            guard let n = s.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber else { return false }
            return CGDisplayIsBuiltin(n.uint32Value) == 0
        }
        // Which port is feeding power?
        var powerPort: String?
        if battery.external {
            if let m = ports.first(where: { $0.kind == .magSafe && $0.connected }) { powerPort = m.id }
            else if let c = ports.first(where: { $0.kind == .usbC && $0.connected && Set($0.transports).isSubset(of: ["CC"]) }) { powerPort = c.id }
            else if let c = ports.first(where: { $0.kind == .usbC && $0.connected }) { powerPort = c.id }
        }

        for i in ports.indices {
            var p = ports[i]
            defer { ports[i] = p }
            guard p.connected else { p.title = "Empty"; p.symbol = p.kind.symbol; continue }
            let t = Set(p.transports)
            if p.id == powerPort {
                p.role = .power
                p.symbol = "bolt.fill"
                p.title = battery.adapterWatts > 0 ? "\(battery.adapterWatts) W charger" : "Power adapter"
                if !battery.adapterName.isEmpty { p.details.append(PortDetail(label: "Adapter", value: battery.adapterName)) }
                if battery.adapterVolts > 0 {
                    p.details.append(PortDetail(label: "Negotiated", value: String(format: "%.1f V · %.2f A", battery.adapterVolts, battery.adapterAmps)))
                }
                if battery.inputWatts > 0 { p.details.append(PortDetail(label: "Drawing now", value: String(format: "%.1f W", battery.inputWatts))) }
                p.details.append(PortDetail(label: "Battery", value: "\(battery.percent)% · \(battery.charging ? "charging" : "not charging")"))
            }
            switch p.kind {
            case .hdmi:
                p.role = .display
                p.symbol = "tv"
                p.title = "Display"
                for d in displays { p.details.append(displayDetail(d)) }
            case .sd:
                p.role = .storage
                p.symbol = "sdcard.fill"
                p.title = "SD card"
                for v in removableVolumes() { p.details.append(v) }
            case .usbC, .magSafe:
                if t.contains("DisplayPort") {
                    if p.role == .none { p.role = .display; p.symbol = "display"; p.title = "DisplayPort display" }
                    for d in displays { p.details.append(displayDetail(d)) }
                }
                if t.contains("CIO") {
                    if p.role == .none { p.role = .data; p.symbol = "bolt.horizontal"; p.title = "Thunderbolt / USB4" }
                    p.details.append(PortDetail(label: "Link", value: "Thunderbolt / USB4"))
                }
                if t.contains("USB3") || t.contains("USB2") {
                    if p.role == .none { p.role = .data; p.symbol = "externaldrive.connected.to.line.below"; p.title = t.contains("USB3") ? "USB 3 device" : "USB 2 device" }
                    p.details.append(PortDetail(label: "Link", value: t.contains("USB3") ? "USB 3 (5–20 Gb/s)" : "USB 2 (480 Mb/s)"))
                }
                for d in usb[p.number] ?? [] { p.details.append(d) }
                if p.role == .none { p.title = "Connected"; p.symbol = "cable.connector"; p.role = .data }
            case .headphone: break
            }
        }
    }

    private func displayDetail(_ s: NSScreen) -> PortDetail {
        let px = s.frame.size.applying(CGAffineTransform(scaleX: s.backingScaleFactor, y: s.backingScaleFactor))
        let hz = s.maximumFramesPerSecond
        return PortDetail(label: s.localizedName, value: "\(Int(px.width))×\(Int(px.height))\(hz > 0 ? " @ \(hz) Hz" : "")")
    }

    private func removableVolumes() -> [PortDetail] {
        let keys: [URLResourceKey] = [.volumeNameKey, .volumeIsRemovableKey, .volumeTotalCapacityKey, .volumeAvailableCapacityKey]
        let urls = FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: keys, options: [.skipHiddenVolumes]) ?? []
        return urls.compactMap { u in
            guard let v = try? u.resourceValues(forKeys: Set(keys)), v.volumeIsRemovable == true else { return nil }
            let fmt = ByteCountFormatter()
            let free = fmt.string(fromByteCount: Int64(v.volumeAvailableCapacity ?? 0))
            let total = fmt.string(fromByteCount: Int64(v.volumeTotalCapacity ?? 0))
            return PortDetail(label: v.volumeName ?? u.lastPathComponent, value: "\(free) free of \(total)")
        }
    }

    /// USB devices grouped by the USB-C port they hang off (via the usb-drdN controller they sit under).
    private func usbDevicesByPort() -> [Int: [PortDetail]] {
        var out: [Int: [PortDetail]] = [:]
        for s in SPU.services("IOUSBHostDevice") {
            defer { IOObjectRelease(s) }
            let p = props(s)
            let name = p["USB Product Name"] as? String ?? p["kUSBProductString"] as? String ?? "USB device"
            let vendor = p["USB Vendor Name"] as? String ?? p["kUSBVendorString"] as? String ?? ""
            if (p["Built-In"] as? Bool) == true { continue }
            // Walk up to the root port controller.
            var port = 0
            var entry = s
            IOObjectRetain(entry)
            for _ in 0..<16 {
                var parent: io_registry_entry_t = 0
                guard IORegistryEntryGetParentEntry(entry, kIOServicePlane, &parent) == KERN_SUCCESS else { break }
                IOObjectRelease(entry)
                entry = parent
                var nameBuf = [CChar](repeating: 0, count: 128)
                IORegistryEntryGetName(entry, &nameBuf)
                let n = String(cString: nameBuf)
                if n.hasPrefix("usb-drd"), let idx = Int(n.dropFirst(7).prefix { $0.isNumber }) { port = idx + 1; break }
            }
            IOObjectRelease(entry)
            out[port, default: []].append(PortDetail(label: name, value: vendor.isEmpty ? "USB" : vendor))
        }
        return out
    }

    // MARK: Battery

    private func readBattery() -> BatteryInfo {
        var b = BatteryInfo()
        let services = SPU.services("AppleSmartBattery")
        defer { services.forEach { IOObjectRelease($0) } }
        guard let s = services.first else { return b }
        let p = props(s)
        func int(_ k: String) -> Int? { (p[k] as? NSNumber)?.intValue }
        func signed(_ k: String) -> Int { Int(Int64(bitPattern: (p[k] as? NSNumber)?.uint64Value ?? 0)) }
        b.percent = int("CurrentCapacity") ?? 0
        b.charging = p["IsCharging"] as? Bool ?? false
        b.external = p["ExternalConnected"] as? Bool ?? false
        b.voltage = Double(int("Voltage") ?? 0) / 1000
        b.amperage = Double(signed("Amperage")) / 1000
        b.temperature = Double(int("Temperature") ?? 0) / 100
        b.cycles = int("CycleCount") ?? 0
        if let bd = p["BatteryData"] as? [String: Any],
           let full = (bd["FullChargeCapacity"] as? NSNumber)?.doubleValue ?? (p["AppleRawMaxCapacity"] as? NSNumber)?.doubleValue,
           let design = (bd["DesignCapacity"] as? NSNumber)?.doubleValue ?? (p["DesignCapacity"] as? NSNumber)?.doubleValue, design > 0 {
            b.health = full / design * 100
        }
        if let t = int("TimeRemaining"), t < 65535 { b.timeRemaining = t }
        if let a = p["AdapterDetails"] as? [String: Any] {
            b.adapterWatts = (a["Watts"] as? NSNumber)?.intValue ?? 0
            let mv = (a["AdapterVoltage"] as? NSNumber ?? a["Voltage"] as? NSNumber)?.doubleValue ?? 0
            let ma = (a["Current"] as? NSNumber)?.doubleValue ?? 0
            b.adapterVolts = mv / 1000
            b.adapterAmps = ma / 1000
            let name = (a["Name"] as? String) ?? (a["Description"] as? String) ?? ""
            let maker = a["Manufacturer"] as? String ?? ""
            b.adapterName = [maker, name].filter { !$0.isEmpty }.joined(separator: " ")
        }
        if let t = p["PowerTelemetryData"] as? [String: Any], let mw = (t["SystemPowerIn"] as? NSNumber)?.doubleValue {
            b.inputWatts = mw / 1000
        }
        return b
    }

    // MARK: Headphones

    private func readHeadphones() -> PortState {
        var st = PortState(id: "Port-Headphone", kind: .headphone, name: "Headphone jack", number: 0)
        guard let dev = builtInOutputDevice() else { return st }
        var connected = false
        var jack = UInt32(0)
        var size = UInt32(MemoryLayout<UInt32>.size)
        var addr = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyJackIsConnected, mScope: kAudioDevicePropertyScopeOutput, mElement: kAudioObjectPropertyElementMain)
        if AudioObjectHasProperty(dev, &addr), AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, &jack) == noErr { connected = jack != 0 }
        var source = UInt32(0)
        addr.mSelector = kAudioDevicePropertyDataSource
        if AudioObjectHasProperty(dev, &addr), AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, &source) == noErr {
            if source == 0x6864_706E { connected = true } // 'hdpn'
        }
        st.connected = connected
        if connected {
            st.role = .audio
            st.symbol = "headphones"
            st.title = "Headphones"
            st.details = [PortDetail(label: "Output", value: "Built-in headphone jack")]
            if let v = SystemVolume.get() { st.details.append(PortDetail(label: "Volume", value: "\(Int(v * 100))%")) }
        } else {
            st.symbol = PortKind.headphone.symbol
        }
        return st
    }

    private func builtInOutputDevice() -> AudioDeviceID? {
        var addr = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDevices, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
        var size: UInt32 = 0
        guard AudioObjectGetPropertyDataSize(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size) == noErr else { return nil }
        var ids = [AudioDeviceID](repeating: 0, count: Int(size) / MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &ids) == noErr else { return nil }
        for id in ids {
            var t = UInt32(0)
            var s = UInt32(MemoryLayout<UInt32>.size)
            var a = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyTransportType, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
            guard AudioObjectGetPropertyData(id, &a, 0, nil, &s, &t) == noErr, t == kAudioDeviceTransportTypeBuiltIn else { continue }
            var streams = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyStreams, mScope: kAudioDevicePropertyScopeOutput, mElement: kAudioObjectPropertyElementMain)
            var ss: UInt32 = 0
            if AudioObjectGetPropertyDataSize(id, &streams, 0, nil, &ss) == noErr, ss > 0 { return id }
        }
        return nil
    }

    // MARK: Events

    private func announceChanges(old: [PortState], new: [PortState], battery: BatteryInfo) {
        let byID = Dictionary(old.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        for p in new {
            guard let before = byID[p.id], before.connected != p.connected || (p.connected && before.role != p.role) else { continue }
            let detail = p.connected ? (p.details.first(where: { $0.label == "Negotiated" })?.value ?? p.details.first?.value ?? p.name) : p.name
            if ConfigStore.shared.config.ports.announce { ActivityBus.shared.post(.port(symbol: p.connected ? p.symbol : "powerplug", title: p.connected ? p.title : "\(before.title == "Empty" ? p.name : before.title) removed",
                                          detail: detail, connected: p.connected)) }
            if p.connected, ConfigStore.shared.config.ports.openVisualizerOnPlug { PortsWindow.shared.show() }
        }
    }
}

// MARK: - Visualizer window

final class PortsWindow {
    static let shared = PortsWindow()
    func show() {
        PortMonitor.shared.refresh()
        MainWindow.shared.show(.ports)
    }
}

/// Physical layout of a 14"/16" Apple Silicon MacBook Pro seen from above (hinge at the top).
private struct PortSlot {
    let side: Int        // -1 left, +1 right
    let depth: CGFloat   // 0 = back (hinge), 1 = front
}

private func slot(for p: PortState) -> PortSlot {
    switch p.kind {
    case .magSafe: return PortSlot(side: -1, depth: 0.16)
    case .usbC:
        switch p.number {
        case 1: return PortSlot(side: -1, depth: 0.30)
        case 2: return PortSlot(side: -1, depth: 0.42)
        default: return PortSlot(side: 1, depth: 0.32)
        }
    case .headphone: return PortSlot(side: -1, depth: 0.78)
    case .hdmi: return PortSlot(side: 1, depth: 0.18)
    case .sd: return PortSlot(side: 1, depth: 0.74)
    }
}

struct PortsView: View {
    @ObservedObject var monitor: PortMonitor

    var body: some View {
        GeometryReader { geo in
            let colW: CGFloat = 240
            let laptopW = max(320, min(geo.size.width - 2 * (colW + 20 + 110), (geo.size.height - 170) * 1.43))
            let laptopH = laptopW / 1.43
            let laptop = CGRect(x: (geo.size.width - laptopW) / 2, y: 70, width: laptopW, height: laptopH)
            ZStack(alignment: .topLeading) {
                LinearGradient(colors: [Color(white: 0.09), Color(white: 0.03)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()

                LaptopTopView()
                    .frame(width: laptop.width, height: laptop.height)
                    .position(x: laptop.midX, y: laptop.midY)

                let layout = cardLayout(laptop: laptop, colW: colW, width: geo.size.width)

                // Connectors from each connected port to its card
                ForEach(monitor.ports.filter(\.connected)) { p in
                    if let card = layout[p.id] {
                        let s = slot(for: p)
                        let start = CGPoint(x: s.side < 0 ? laptop.minX - 62 : laptop.maxX + 62, y: laptop.minY + laptop.height * s.depth)
                        let end = CGPoint(x: s.side < 0 ? card.maxX : card.minX, y: card.midY)
                        Path { path in
                            path.move(to: start)
                            let mid = (start.x + end.x) / 2
                            path.addCurve(to: end, control1: CGPoint(x: mid, y: start.y), control2: CGPoint(x: mid, y: end.y))
                        }
                        .stroke(p.color.opacity(0.7), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [1, 5]))
                        .transition(.opacity)
                    }
                }

                ForEach(monitor.ports) { p in
                    let s = slot(for: p)
                    let y = laptop.minY + laptop.height * s.depth
                    let x = s.side < 0 ? laptop.minX : laptop.maxX
                    PortMarker(port: p, side: s.side)
                        .position(x: x, y: y)
                    if p.connected, let card = layout[p.id] {
                        PortCard(port: p)
                            .frame(width: card.width)
                            .position(x: card.midX, y: card.midY)
                            .transition(.asymmetric(insertion: .move(edge: s.side < 0 ? .leading : .trailing).combined(with: .opacity),
                                                    removal: .opacity))
                    } else if !p.connected {
                        Text(p.name)
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.faint(0.35))
                            .position(x: s.side < 0 ? laptop.minX - 54 : laptop.maxX + 54, y: y)
                    }
                }

                BatteryStrip(battery: monitor.battery)
                    .frame(width: min(geo.size.width - 80, 820))
                    .position(x: geo.size.width / 2, y: max(laptop.maxY + 62, (layout.values.map(\.maxY).max() ?? 0) + 56)) // below the longest card

                Text("Ports")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .position(x: geo.size.width / 2, y: 34)
            }
            .animation(.spring(response: 0.5, dampingFraction: 0.78), value: monitor.ports)
        }
        .frame(minWidth: 900, minHeight: 600)
    }

    /// Stack the cards of connected ports in a column on each side, near their ports, without overlapping.
    private func cardLayout(laptop: CGRect, colW: CGFloat, width: CGFloat) -> [String: CGRect] {
        var out: [String: CGRect] = [:]
        for side in [-1, 1] {
            let items = monitor.ports.filter { $0.connected && slot(for: $0).side == side }
                .sorted { slot(for: $0).depth < slot(for: $1).depth }
            var cursor = laptop.minY - 30
            let x = side < 0 ? 20 : width - 20 - colW
            for p in items {
                let h = CGFloat(60 + 22 * p.details.count + (p.transports.isEmpty ? 0 : 21))
                let ideal = laptop.minY + laptop.height * slot(for: p).depth - h / 2
                let y = max(cursor, ideal)
                out[p.id] = CGRect(x: x, y: y, width: colW, height: h)
                cursor = y + h + 12
            }
        }
        return out
    }
}

private struct LaptopTopView: View {
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            ZStack {
                RoundedRectangle(cornerRadius: corner(w * 0.035), style: .continuous)
                    .fill(LinearGradient(colors: [Color(white: 0.32), Color(white: 0.2)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: corner(w * 0.035), style: .continuous).strokeBorder(Color.white.opacity(0.18), lineWidth: 1))
                    .shadow(color: .black.opacity(0.6), radius: 30, y: 18)
                // Hinge
                Pill().fill(Color.black.opacity(0.45)).frame(width: w * 0.8, height: h * 0.025).position(x: w / 2, y: h * 0.02)
                // Speaker grilles
                ForEach([0.07, 0.93], id: \.self) { fx in
                    RoundedRectangle(cornerRadius: corner(3)).fill(Color.black.opacity(0.35))
                        .frame(width: w * 0.075, height: h * 0.52).position(x: w * fx, y: h * 0.33)
                }
                // Keyboard
                VStack(spacing: h * 0.012) {
                    ForEach(0..<6, id: \.self) { r in
                        HStack(spacing: w * 0.007) {
                            ForEach(0..<(r == 0 ? 16 : 14), id: \.self) { _ in
                                RoundedRectangle(cornerRadius: corner(2)).fill(Color.black.opacity(0.55))
                            }
                        }
                    }
                }
                .frame(width: w * 0.76, height: h * 0.5)
                .position(x: w / 2, y: h * 0.33)
                // Trackpad
                RoundedRectangle(cornerRadius: corner(w * 0.02), style: .continuous)
                    .fill(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: corner(w * 0.02), style: .continuous).strokeBorder(Color.white.opacity(0.12)))
                    .frame(width: w * 0.44, height: h * 0.32)
                    .position(x: w / 2, y: h * 0.78)
            }
        }
    }
}

private struct PortMarker: View {
    let port: PortState
    let side: Int
    @State private var glow = false

    var body: some View {
        ZStack {
            if port.connected {
                // Cable leaving the port
                HStack(spacing: 0) {
                    if side > 0 { plugHead }
                    Rectangle().fill(port.color.opacity(0.9)).frame(width: 46, height: 5)
                    if side < 0 { plugHead }
                }
                .offset(x: CGFloat(side) * 34)
                .transition(.move(edge: side < 0 ? .trailing : .leading).combined(with: .opacity))
            }
            RoundedRectangle(cornerRadius: corner(3))
                .fill(port.connected ? port.color : Color.black)
                .frame(width: 10, height: port.kind == .hdmi ? 26 : port.kind == .sd ? 30 : port.kind == .headphone ? 12 : 20)
                .overlay(RoundedRectangle(cornerRadius: corner(3)).strokeBorder(Color.white.opacity(0.3)))
                .shadow(color: port.connected ? port.color.opacity(glow ? 0.9 : 0.4) : .clear, radius: glow ? 12 : 5)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) { glow = true }
        }
    }

    private var plugHead: some View {
        RoundedRectangle(cornerRadius: corner(4))
            .fill(Color(white: 0.85))
            .frame(width: 22, height: 14)
            .overlay(Image(systemName: port.symbol).font(.system(size: 8, weight: .bold)).foregroundStyle(port.color))
    }
}

private struct PortCard: View {
    let port: PortState

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: port.symbol)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(port.color)
                    .frame(width: 30, height: 30)
                    .background(Circle().fill(port.color.opacity(0.18)))
                VStack(alignment: .leading, spacing: 1) {
                    Text(port.title).font(.system(size: 14, weight: .semibold, design: .rounded))
                    Text(port.name).font(.system(size: 11)).foregroundStyle(.secondary)
                }
            }
            ForEach(port.details, id: \.self) { d in
                HStack(alignment: .firstTextBaseline) {
                    Text(d.label).foregroundStyle(.secondary).lineLimit(1)
                    Spacer(minLength: 8)
                    Text(d.value).monospacedDigit().lineLimit(1).truncationMode(.middle)
                }
                .font(.system(size: 11.5, design: .rounded))
            }
            if !port.transports.isEmpty {
                Text(port.transports.joined(separator: " · "))
                    .font(.system(size: 10, weight: .medium, design: .monospaced))
                    .foregroundStyle(.tertiary)
            }
        }
        .foregroundStyle(.white)
        .padding(14)
        .background(RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(Color.white.opacity(0.07)))
        .overlay(RoundedRectangle(cornerRadius: corner(16), style: .continuous).strokeBorder(port.color.opacity(0.45)))
    }
}

private struct BatteryStrip: View {
    let battery: BatteryInfo

    var body: some View {
        HStack(spacing: 0) {
            stat("battery.100percent.bolt", "\(battery.percent)%", battery.charging ? "Charging" : battery.external ? "On power" : "On battery")
            stat("heart.fill", String(format: "%.0f%%", battery.health), "Health · \(battery.cycles) cycles")
            stat("bolt.fill", String(format: "%.1f W", abs(battery.powerWatts)), battery.amperage >= 0 ? "Into battery" : "From battery")
            stat("waveform.path.ecg", String(format: "%.2f V", battery.voltage), String(format: "%.2f A", battery.amperage))
            if battery.temperature > 0 {
                stat("thermometer.medium", String(format: "%.1f°C", battery.temperature), "Battery temp")
            }
            if battery.adapterWatts > 0 {
                stat("powerplug.fill", "\(battery.adapterWatts) W", String(format: "%.1f V · %.2f A", battery.adapterVolts, battery.adapterAmps))
            }
        }
        .padding(.vertical, 14)
        .background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(Color.white.opacity(0.06)))
        .overlay(RoundedRectangle(cornerRadius: corner(18), style: .continuous).strokeBorder(Color.white.opacity(0.1)))
    }

    private func stat(_ icon: String, _ value: String, _ caption: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon).foregroundStyle(.secondary)
            Text(value).font(.system(size: 17, weight: .semibold, design: .rounded)).monospacedDigit()
                .contentTransition(.numericText())
            Text(caption).font(.system(size: 10.5)).foregroundStyle(.secondary).lineLimit(1)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
    }
}
