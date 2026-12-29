import AppKit
import SwiftUI
import Combine
import CoreLocation
import CoreWLAN
import IOBluetooth
import IOKit

// MARK: - Power history & thermals

struct PowerSample: Codable, Identifiable {
    var id: Double { t }
    let t: Double           // seconds since 1970
    let percent: Int
    let watts: Double       // whole-system power
    let charging: Bool
    let external: Bool
}

final class PowerLab: ObservableObject {
    static let shared = PowerLab()

    @Published private(set) var samples: [PowerSample] = []
    @Published private(set) var thermal = ThermalSummary()
    @Published private(set) var temps: [TempReading] = []
    @Published private(set) var thermalState = ProcessInfo.processInfo.thermalState
    @Published private(set) var notChargingReason: String?

    private var sampleTimer: Timer?
    private var thermalTimer: Timer?
    private var alertTimer: Timer?
    private var uiUsers = 0
    private var lastAlert = 0.0
    private var lastSave = Date.distantPast

    private var fileURL: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("power-history.json") }
    private var config: PowerConfig { ConfigStore.shared.config.power }

    func start() {
        if let d = try? Data(contentsOf: fileURL), let s = try? JSONDecoder().decode([PowerSample].self, from: d) { samples = s }
        record()
        sampleTimer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in self?.record() }
        alertTimer = Timer.scheduledTimer(withTimeInterval: 15, repeats: true) { [weak self] _ in self?.checkHeat() }
        NotificationCenter.default.addObserver(forName: ProcessInfo.thermalStateDidChangeNotification, object: nil, queue: .main) { [weak self] _ in
            self?.thermalState = ProcessInfo.processInfo.thermalState
            self?.checkHeat()
        }
    }

    func retainUI() {
        uiUsers += 1
        if thermalTimer == nil {
            refreshThermals()
            thermalTimer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.refreshThermals() }
        }
    }

    func releaseUI() {
        uiUsers = max(0, uiUsers - 1)
        if uiUsers == 0 { thermalTimer?.invalidate(); thermalTimer = nil }
    }

    private func refreshThermals() {
        let t = ThermalSensors.shared.temperatures()
        temps = t.sorted { $0.celsius > $1.celsius }
        thermal = ThermalSensors.shared.summary(t)
        thermalState = ProcessInfo.processInfo.thermalState
        notChargingReason = Self.readNotChargingReason()
    }

    private func record() {
        guard config.history else { return }
        let b = PortMonitor.shared.battery
        let watts = SMC.shared.float("PSTR") ?? abs(b.powerWatts)
        let s = PowerSample(t: Date().timeIntervalSince1970, percent: b.percent, watts: watts, charging: b.charging, external: b.external)
        samples.append(s)
        let cutoff = Date().timeIntervalSince1970 - 48 * 3600
        samples.removeAll { $0.t < cutoff }
        if Date().timeIntervalSince(lastSave) > 600 { save() }
    }

    func save() {
        lastSave = Date()
        if let d = try? JSONEncoder().encode(samples) { try? d.write(to: fileURL, options: .atomic) }
    }

    private func checkHeat() {
        guard config.thermalAlerts else { return }
        let state = ProcessInfo.processInfo.thermalState
        let s = ThermalSensors.shared.summary()
        let now = CACurrentMediaTime()
        guard state.rawValue >= ProcessInfo.ThermalState.serious.rawValue || s.socMax > 98, now - lastAlert > 300 else { return }
        lastAlert = now
        let fan = s.fans.map { "\(Int($0.actual))" }.joined(separator: "/")
        ActivityBus.shared.post(.toast(symbol: "thermometer.high", text: "Running hot · \(Int(s.socMax))°C\(fan.isEmpty ? "" : " · fans \(fan) rpm")"))
    }

    static func readNotChargingReason() -> String? {
        let services = SPU.services("AppleSmartBattery")
        defer { services.forEach { IOObjectRelease($0) } }
        guard let s = services.first,
              let cd = IORegistryEntryCreateCFProperty(s, "ChargerData" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? [String: Any],
              let r = (cd["NotChargingReason"] as? NSNumber)?.intValue else { return nil }
        return r == 0 ? nil : String(format: "0x%X", r)
    }

    /// Plain-language verdict about the charger.
    static func chargerVerdict(_ b: BatteryInfo) -> (String, String, Color) {
        guard b.external else { return ("On battery", "Plug in a charger to check it.", .secondary) }
        guard b.adapterWatts > 0 else { return ("Charger connected", "The adapter didn't report its rating.", .secondary) }
        let using = b.inputWatts
        if b.adapterWatts < 30 {
            return ("Underpowered charger", "\(b.adapterWatts) W is less than this Mac can use; it will charge slowly or drain under load.", .orange)
        }
        if using > Double(b.adapterWatts) * 0.92 {
            return ("Charger at its limit", String(format: "Drawing %.0f of %d W. A bigger adapter would charge faster.", using, b.adapterWatts), .yellow)
        }
        if !b.charging, b.percent >= 79, b.percent < 100 {
            return ("Holding charge", "macOS is pausing charging (optimized charging or a charge limit) to protect the battery.", Dawn.sky)
        }
        return ("Charger is healthy", String(format: "Rated %d W at %.0f V; the Mac is drawing %.0f W.", b.adapterWatts, b.adapterVolts, using), .green)
    }
}

// MARK: - Bluetooth

final class BluetoothMonitor: NSObject, ObservableObject {
    static let shared = BluetoothMonitor()

    struct Device: Identifiable, Equatable {
        let id: String
        let name: String
        var connected: Bool
        var rssi: Int?
        var batteries: [DeviceBattery]
        var kind: String
        var symbol: String {
            let k = kind.lowercased(), n = name.lowercased()
            if n.contains("airpods") { return "airpodspro" }
            if k.contains("headphone") || k.contains("headset") || k.contains("speaker") { return "headphones" }
            if k.contains("keyboard") { return "keyboard" }
            if k.contains("mouse") { return "magicmouse" }
            if k.contains("trackpad") { return "rectangle.and.hand.point.up.left" }
            if k.contains("phone") || n.contains("iphone") { return "iphone" }
            if n.contains("ipad") { return "ipad" }
            if n.contains("watch") { return "applewatch" }
            return "dot.radiowaves.left.and.right"
        }
    }

    @Published private(set) var devices: [Device] = []
    @Published private(set) var lastBatteryRead: Date?

    private var batteryCache: [String: (kind: String, batteries: [DeviceBattery])] = [:]
    private var startedAt = Date()
    private var proximityTimer: Timer?
    private var weakCount = 0
    private var wasNear = false
    private var lastLock = 0.0
    private var reading = false
    private var cancellables = Set<AnyCancellable>()
    private var notification: IOBluetoothUserNotification?

    private var config: BluetoothConfig { ConfigStore.shared.config.bluetooth }

    func start() {
        startedAt = Date()
        for d in (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? [] { if let id = d.addressString { news.start(id, d.isConnected()) } }
        notification = IOBluetoothDevice.register(forConnectNotifications: self, selector: #selector(connected(_:device:)))
        refresh()
        readBatteries()
        Timer.scheduledTimer(withTimeInterval: 180, repeats: true) { [weak self] _ in
            guard let self, self.devices.contains(where: \.connected) else { return }
            self.readBatteries()
        }
        ConfigStore.shared.$config.map(\.bluetooth).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.proximityTimer?.invalidate(); self?.proximityTimer = nil
            if c.proximityLock {
                self?.proximityTimer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.checkProximity() }
            }
        }.store(in: &cancellables)
    }

    /// macOS also reports attempts that failed and links that last a moment, every few minutes on some Macs.
    /// So a change counts only when it is still true a little later, differs from what was last known, and isn't a repeat.
    struct News {
        private var known: [String: Bool] = [:]
        private var told: [String: Double] = [:]
        mutating func start(_ id: String, _ connected: Bool) { known[id] = connected }
        /// What to do with a settled state: nil when nothing really changed, else whether to show it.
        mutating func settle(_ id: String, connected: Bool, now: Double) -> Bool? {
            guard known[id, default: false] != connected else { return nil }
            known[id] = connected
            let key = "\(id) \(connected)"
            defer { told[key] = now }
            return told[key].map { now - $0 > 300 } ?? true
        }
        /// Phones and computers come and go by themselves all day.
        static func isAccessory(major: UInt32, paired: Bool) -> Bool { paired && major != 1 && major != 2 }
    }
    private var news = News()
    private var watched = Set<String>()

    @objc private func connected(_ n: IOBluetoothUserNotification, device: IOBluetoothDevice) {
        guard let id = device.addressString else { return }
        if watched.insert(id).inserted { device.register(forDisconnectNotification: self, selector: #selector(disconnected(_:device:))) }
        if Date().timeIntervalSince(startedAt) < 4 { news.start(id, device.isConnected()); refresh(); return }
        settle(device, id)
    }

    @objc private func disconnected(_ n: IOBluetoothUserNotification, device: IOBluetoothDevice) {
        guard let id = device.addressString else { return }
        n.unregister(); watched.remove(id)
        settle(device, id)
    }

    private func settle(_ device: IOBluetoothDevice, _ id: String) {
        // Battery levels show up a moment after connecting, too.
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
            guard let self else { return }
            let on = device.isConnected()
            self.refresh()
            guard let show = self.news.settle(id, connected: on, now: CACurrentMediaTime()) else { return }
            let name = device.name ?? "Bluetooth device"
            if !on, self.config.proximityLock, device.name == self.config.proximityDevice { self.lockForProximity("\(name) disconnected") }
            guard show, self.config.connectActivity, News.isAccessory(major: device.deviceClassMajor, paired: device.isPaired()) else { return }
            let post = {
                let d = self.devices.first { $0.id == id }
                ActivityBus.shared.post(.device(symbol: d?.symbol ?? "dot.radiowaves.left.and.right", name: name, batteries: on ? d?.batteries ?? [] : [], connected: on))
            }
            if on { self.readBatteries(post) } else { post() }
        }
    }

    /// For the pictures in the README.
    func loadDemo() {
        demo = true
        devices = [Device(id: "1", name: "AirPods Pro", connected: true, rssi: -48, batteries: [], kind: "Headphones"), Device(id: "2", name: "Magic Mouse", connected: true, rssi: -52, batteries: [], kind: "Mouse")]
    }
    private var demo = false

    func refresh() {
        if demo { return }
        let paired = (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? []
        devices = paired.map { d in
            let addr = d.addressString ?? UUID().uuidString
            let cache = batteryCache[addr.uppercased().replacingOccurrences(of: "-", with: ":")]
            let raw = d.isConnected() ? Int(d.rawRSSI()) : 127
            return Device(id: addr, name: d.name ?? "Unknown", connected: d.isConnected(), rssi: raw == 127 ? nil : raw,
                          batteries: cache?.batteries ?? [], kind: cache?.kind ?? "")
        }.sorted { ($0.connected ? 0 : 1, $0.name) < ($1.connected ? 0 : 1, $1.name) }
    }

    /// Battery levels for AirPods and other Apple accessories come from system_profiler (about a second).
    func readBatteries(_ done: (() -> Void)? = nil) {
        guard !reading else { done?(); return }
        reading = true
        DispatchQueue.global(qos: .utility).async {
            let p = Process()
            p.executableURL = URL(fileURLWithPath: "/usr/sbin/system_profiler")
            p.arguments = ["SPBluetoothDataType", "-json"]
            let pipe = Pipe()
            p.standardOutput = pipe
            p.standardError = FileHandle.nullDevice
            var cache: [String: (String, [DeviceBattery])] = [:]
            if (try? p.run()) != nil {
                let data = pipe.fileHandleForReading.readDataToEndOfFile()
                p.waitUntilExit()
                if let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let ctrls = root["SPBluetoothDataType"] as? [[String: Any]] {
                    for c in ctrls {
                        for key in ["device_connected", "device_not_connected"] {
                            for entry in (c[key] as? [[String: Any]]) ?? [] {
                                for (_, v) in entry {
                                    guard let info = v as? [String: Any], let addr = info["device_address"] as? String else { continue }
                                    var b: [DeviceBattery] = []
                                    for (k, label) in [("device_batteryLevelMain", "Battery"), ("device_batteryLevelLeft", "Left"),
                                                       ("device_batteryLevelRight", "Right"), ("device_batteryLevelCase", "Case")] {
                                        if let s = info[k] as? String, let n = Int(s.trimmingCharacters(in: CharacterSet(charactersIn: "% "))) {
                                            b.append(DeviceBattery(label: label, percent: n))
                                        }
                                    }
                                    cache[addr.uppercased()] = (info["device_minorType"] as? String ?? "", b)
                                }
                            }
                        }
                    }
                }
            }
            DispatchQueue.main.async {
                for (k, v) in cache { self.batteryCache[k] = (v.0, v.1) }
                self.reading = false
                self.lastBatteryRead = Date()
                self.refresh()
                done?()
            }
        }
    }

    private func checkProximity() {
        let c = config
        guard c.proximityLock, !c.proximityDevice.isEmpty else { return }
        refresh()
        guard let d = devices.first(where: { $0.name == c.proximityDevice }) else { return }
        if d.connected, let r = d.rssi {
            if Double(r) < c.proximityRSSI { weakCount += 1 } else { weakCount = 0; wasNear = true }
            if weakCount >= 3, wasNear { lockForProximity("\(d.name) walked away") }
        }
    }

    private func lockForProximity(_ why: String) {
        let now = CACurrentMediaTime()
        guard now - lastLock > 60 else { return }
        lastLock = now
        weakCount = 0
        wasNear = false
        ActivityBus.shared.post(.toast(symbol: "lock.fill", text: why))
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { ActionRunner.run(PadAction(.lockScreen)) }
    }
}

// MARK: - Wi-Fi, network speed, places

final class NetworkLab: NSObject, ObservableObject, CLLocationManagerDelegate {
    static let shared = NetworkLab()

    struct Spot: Identifiable, Equatable {
        let id = UUID()
        var name: String
        var readings: [Int] = []
        var average: Double { readings.isEmpty ? -100 : Double(readings.reduce(0, +)) / Double(readings.count) }
    }

    @Published private(set) var rssi = 0
    @Published private(set) var noise = 0
    @Published private(set) var txRate = 0.0
    @Published private(set) var ssid: String?
    @Published private(set) var band = ""
    @Published private(set) var signalHistory: [Double] = Array(repeating: -100, count: 120)
    @Published private(set) var down = 0.0          // bytes/s
    @Published private(set) var up = 0.0
    @Published private(set) var downHistory: [Double] = Array(repeating: 0, count: 120)
    @Published private(set) var upHistory: [Double] = Array(repeating: 0, count: 120)
    @Published var spots: [Spot] = []
    @Published var currentSpot: UUID?
    @Published private(set) var locationAuthorized = false

    private var timer: Timer?
    private var users = 0
    private var lastBytes: (down: UInt64, up: UInt64, t: Double)?
    private var lastSSID: String??
    private let location = CLLocationManager()
    private var cancellables = Set<AnyCancellable>()

    private var config: NetworkConfig { ConfigStore.shared.config.network }

    func start() {
        location.delegate = self
        locationAuthorized = Self.isAuthorized(location.authorizationStatus)
        ConfigStore.shared.$config.map(\.network).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.reschedule() }
        }.store(in: &cancellables)
        reschedule()
    }

    func retain() { users += 1; reschedule() }
    func release() { users = max(0, users - 1); reschedule() }

    private func reschedule() {
        let interval: Double? = users > 0 ? 1 : (!config.places.isEmpty ? 10 : nil)
        timer?.invalidate(); timer = nil
        guard let interval else { return }
        let t = Timer(timeInterval: interval, repeats: true) { [weak self] _ in self?.tick() }
        RunLoop.main.add(t, forMode: .common)
        timer = t
        tick()
    }

    func requestLocation() {
        location.requestWhenInUseAuthorization()
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        locationAuthorized = Self.isAuthorized(manager.authorizationStatus)
    }

    private static func isAuthorized(_ s: CLAuthorizationStatus) -> Bool { s == .authorizedAlways || s.rawValue == 4 }

    private func tick() {
        if let i = CWWiFiClient.shared().interface() {
            rssi = i.rssiValue()
            noise = i.noiseMeasurement()
            txRate = i.transmitRate()
            let s = i.ssid()
            if ssid != s { ssid = s }
            if let ch = i.wlanChannel() {
                let b: String
                switch ch.channelBand {
                case .band2GHz: b = "2.4 GHz"
                case .band5GHz: b = "5 GHz"
                case .band6GHz: b = "6 GHz"
                default: b = ""
                }
                band = "\(b) · ch \(ch.channelNumber)"
            }
            checkPlaces(s)
        }
        guard users > 0 else { return }
        var h = signalHistory
        h.removeFirst(); h.append(Double(rssi))
        signalHistory = h
        if let id = currentSpot, let idx = spots.firstIndex(where: { $0.id == id }), rssi != 0 {
            spots[idx].readings.append(rssi)
        }
        let now = CACurrentMediaTime()
        let bytes = Self.interfaceBytes()
        if let l = lastBytes, now > l.t {
            down = Double(bytes.down &- l.down) / (now - l.t)
            up = Double(bytes.up &- l.up) / (now - l.t)
            var d = downHistory, u = upHistory
            d.removeFirst(); d.append(down)
            u.removeFirst(); u.append(up)
            downHistory = d; upHistory = u
        }
        lastBytes = (bytes.down, bytes.up, now)
    }

    private func checkPlaces(_ s: String?) {
        defer { lastSSID = .some(s) }
        guard case let .some(previous) = lastSSID, previous != s, let s else { return }
        for rule in config.places where rule.ssid.caseInsensitiveCompare(s) == .orderedSame {
            ActivityBus.shared.post(.toast(symbol: "wifi", text: "Joined \(s)\(rule.action.kind == .none ? "" : " → \(rule.action.displayName)")"))
            ActionRunner.run(rule.action)
        }
    }

    /// 64-bit byte counters for the Wi-Fi / Ethernet interfaces.
    static func interfaceBytes() -> (down: UInt64, up: UInt64) {
        var mib: [Int32] = [CTL_NET, PF_ROUTE, 0, 0, NET_RT_IFLIST2, 0]
        var len = 0
        guard sysctl(&mib, 6, nil, &len, nil, 0) == 0, len > 0 else { return (0, 0) }
        var buf = [UInt8](repeating: 0, count: len)
        guard sysctl(&mib, 6, &buf, &len, nil, 0) == 0 else { return (0, 0) }
        var down: UInt64 = 0, up: UInt64 = 0
        buf.withUnsafeBytes { raw in
            var off = 0
            while off + MemoryLayout<if_msghdr>.size <= len {
                let hdr = raw.loadUnaligned(fromByteOffset: off, as: if_msghdr.self)
                if Int32(hdr.ifm_type) == RTM_IFINFO2, off + MemoryLayout<if_msghdr2>.size <= len {
                    let m = raw.loadUnaligned(fromByteOffset: off, as: if_msghdr2.self)
                    var name = [CChar](repeating: 0, count: Int(IF_NAMESIZE))
                    if if_indextoname(UInt32(m.ifm_index), &name) != nil, String(cString: name).hasPrefix("en") {
                        down &+= m.ifm_data.ifi_ibytes
                        up &+= m.ifm_data.ifi_obytes
                    }
                }
                guard hdr.ifm_msglen > 0 else { break }
                off += Int(hdr.ifm_msglen)
            }
        }
        return (down, up)
    }

    static func rate(_ bps: Double) -> String {
        if bps >= 1_000_000 { return String(format: "%.1f MB/s", bps / 1_000_000) }
        if bps >= 1000 { return String(format: "%.0f KB/s", bps / 1000) }
        return String(format: "%.0f B/s", bps)
    }
}

// MARK: - Disks

final class DiskMonitor: ObservableObject {
    static let shared = DiskMonitor()

    struct Disk: Identifiable, Equatable {
        let id: String
        let name: String
        let external: Bool
        let port: Int?
        var read = 0.0      // bytes/s
        var write = 0.0
    }

    @Published private(set) var disks: [Disk] = []
    @Published private(set) var reading = false
    @Published private(set) var writing = false

    private var timer: Timer?
    private var users = 0
    private var last: [String: (r: UInt64, w: UInt64, t: Double)] = [:]
    private var cancellables = Set<AnyCancellable>()

    func start() {
        ConfigStore.shared.$config.map(\.disks.notchLED).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in
            DispatchQueue.main.async { self?.reschedule() }
        }.store(in: &cancellables)
    }

    func retain() { users += 1; reschedule() }
    func release() { users = max(0, users - 1); reschedule() }

    private func reschedule() {
        let on = users > 0 || ConfigStore.shared.config.disks.notchLED
        if on, timer == nil {
            let t = Timer(timeInterval: 0.25, repeats: true) { [weak self] _ in self?.tick() }
            RunLoop.main.add(t, forMode: .common)
            timer = t
        } else if !on {
            timer?.invalidate(); timer = nil
            reading = false; writing = false
        }
    }

    private func tick() {
        let now = CACurrentMediaTime()
        var out: [Disk] = []
        for drv in SPU.services("IOBlockStorageDriver") {
            defer { IOObjectRelease(drv) }
            guard let stats = IORegistryEntryCreateCFProperty(drv, "Statistics" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? [String: Any] else { continue }
            let r = (stats["Bytes (Read)"] as? NSNumber)?.uint64Value ?? 0
            let w = (stats["Bytes (Write)"] as? NSNumber)?.uint64Value ?? 0
            var child: io_registry_entry_t = 0
            var name = "Disk", bsd = "\(drv)"
            if IORegistryEntryGetChildEntry(drv, kIOServicePlane, &child) == KERN_SUCCESS {
                var buf = [CChar](repeating: 0, count: 128)
                IORegistryEntryGetName(child, &buf)
                name = String(cString: buf).replacingOccurrences(of: " Media", with: "")
                bsd = IORegistryEntryCreateCFProperty(child, "BSD Name" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? String ?? bsd
                IOObjectRelease(child)
            }
            let (external, port) = Self.location(drv)
            var d = Disk(id: bsd, name: external ? name : "Internal SSD", external: external, port: port)
            if let l = last[bsd], now > l.t {
                d.read = Double(r &- l.r) / (now - l.t)
                d.write = Double(w &- l.w) / (now - l.t)
            }
            last[bsd] = (r, w, now)
            out.append(d)
        }
        // macOS lists the built-in drive once for every hidden part of it
        let inside = out.filter { !$0.external && $0.name == "Internal SSD" }
        if var one = inside.first, inside.count > 1 { one.read = inside.reduce(0) { $0 + $1.read }; one.write = inside.reduce(0) { $0 + $1.write }; out = [one] + out.filter { $0.external || $0.name != "Internal SSD" } }
        let rd = out.contains { $0.read > 4096 }, wr = out.contains { $0.write > 4096 }
        if rd != reading { reading = rd }
        if wr != writing { writing = wr }
        if users > 0, out != disks { disks = out.sorted { ($0.external ? 1 : 0, $0.name) < ($1.external ? 1 : 0, $1.name) } }
    }

    private static func location(_ drv: io_service_t) -> (Bool, Int?) {
        var external = false
        var port: Int?
        var entry = drv
        IOObjectRetain(entry)
        for _ in 0..<24 {
            if let pc = IORegistryEntryCreateCFProperty(entry, "Protocol Characteristics" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? [String: Any],
               let loc = pc["Physical Interconnect Location"] as? String {
                external = external || loc == "External"
            }
            var parent: io_registry_entry_t = 0
            guard IORegistryEntryGetParentEntry(entry, kIOServicePlane, &parent) == KERN_SUCCESS else { break }
            IOObjectRelease(entry)
            entry = parent
            var nameBuf = [CChar](repeating: 0, count: 128)
            IORegistryEntryGetName(entry, &nameBuf)
            let n = String(cString: nameBuf)
            if n.hasPrefix("usb-drd"), let idx = Int(n.dropFirst(7).prefix { $0.isNumber }) { port = idx + 1; external = true }
            if n.hasPrefix("sdxc") || n.contains("SDXC") { external = true }
        }
        IOObjectRelease(entry)
        return (external, port)
    }
}

// MARK: - Cable inspector

struct CablePort: Identifiable, Equatable {
    let id: String
    let name: String
    let number: Int
    var connected = false
    var active = false
    var optical = false
    var superSpeed = false
    var orientation = 0
    var plugEvents = 0
    var overcurrent = 0
    var supported: [String] = []
    var transports: [String] = []
    var authorization = ""

    var verdict: String {
        guard connected else { return "Nothing plugged in" }
        if transports.contains("CIO") { return "Thunderbolt / USB4 link\(active ? " (active cable)" : "")\(optical ? ", optical" : "")" }
        if transports.contains("DisplayPort") { return "DisplayPort video" + (transports.contains("USB3") ? " + USB 3 data" : "") }
        if transports.contains("USB3") || superSpeed { return "USB 3 data cable" }
        if transports.contains("USB2") { return "USB 2 only (charging cable or slow device)" }
        if transports == ["CC"] { return "Power only (no data lines in use)" }
        return transports.joined(separator: " + ")
    }
}

enum CableInspector {
    static func read() -> [CablePort] {
        var out: [CablePort] = []
        for cls in ["AppleTCControllerType11", "AppleTCControllerType10"] {
            for s in SPU.services(cls) {
                defer { IOObjectRelease(s) }
                var dict: Unmanaged<CFMutableDictionary>?
                guard IORegistryEntryCreateCFProperties(s, &dict, kCFAllocatorDefault, 0) == KERN_SUCCESS,
                      let p = dict?.takeRetainedValue() as? [String: Any] else { continue }
                let desc = p["PortDescription"] as? String ?? p["Description"] as? String ?? cls
                var c = CablePort(id: desc, name: p["PortTypeDescription"] as? String ?? "Port", number: (p["PortNumber"] as? NSNumber)?.intValue ?? 0)
                c.connected = p["ConnectionActive"] as? Bool ?? false
                c.active = p["ActiveCable"] as? Bool ?? false
                c.optical = p["OpticalCable"] as? Bool ?? false
                c.superSpeed = p["IOAccessoryUSBSuperSpeedActive"] as? Bool ?? false
                c.orientation = (p["PlugOrientation"] as? NSNumber)?.intValue ?? 0
                c.plugEvents = (p["Plug Event Count"] as? NSNumber)?.intValue ?? 0
                c.overcurrent = (p["Overcurrent Count"] as? NSNumber)?.intValue ?? 0
                c.supported = p["TransportsSupported"] as? [String] ?? []
                c.transports = p["TransportsActive"] as? [String] ?? []
                c.authorization = p["UserAuthorizationStatusDescription"] as? String ?? ""
                out.append(c)
            }
        }
        return out.sorted { ($0.name == "USB-C" ? 1 : 0, $0.number) < ($1.name == "USB-C" ? 1 : 0, $1.number) }
    }
}
