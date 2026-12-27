import AppKit
import Combine
import Darwin
import SwiftUI

// MARK: - Config

enum StatKind: String, Codable, CaseIterable, Identifiable {
    case cpu, gpu, memory, network, temperature, fans, power, disk
    var id: String { rawValue }
    var label: String {
        switch self {
        case .cpu: return "CPU"
        case .gpu: return "GPU"
        case .memory: return "Memory"
        case .network: return "Network"
        case .temperature: return "Temperature"
        case .fans: return "Fans"
        case .power: return "Power"
        case .disk: return "Disk"
        }
    }
    var symbol: String {
        switch self {
        case .cpu: return "cpu"
        case .gpu: return "cube.transparent"
        case .memory: return "memorychip"
        case .network: return "arrow.up.arrow.down"
        case .temperature: return "thermometer.medium"
        case .fans: return "fan"
        case .power: return "bolt"
        case .disk: return "internaldrive"
        }
    }
}

struct MenuBarConfig: Codable, Equatable {
    var stats: [StatKind] = []
    var widgets: [MenuWidget] = []
    var showGraphs = true
    var interval: Double = 2
    var hiderEnabled = false
    var autoCollapse: Double = 10
}

// MARK: - Sampler

final class StatsSampler: ObservableObject {
    static let shared = StatsSampler()

    struct Proc: Identifiable { let id: Int32; let name: String; let cpu: Double; let memory: Double }

    @Published private(set) var cpu = 0.0
    @Published private(set) var cores: [Double] = []
    @Published private(set) var cpuHistory: [Double] = Array(repeating: 0, count: 24)
    @Published private(set) var gpu = 0.0
    @Published private(set) var gpuHistory: [Double] = Array(repeating: 0, count: 24)
    @Published private(set) var memUsed = 0.0
    @Published private(set) var memTotal = Double(ProcessInfo.processInfo.physicalMemory)
    @Published private(set) var memWired = 0.0
    @Published private(set) var memCompressed = 0.0
    @Published private(set) var swapUsed = 0.0
    @Published private(set) var memPressure = 0.0
    @Published private(set) var thermal = ThermalSummary()
    @Published private(set) var diskFree = 0.0
    @Published private(set) var diskTotal = 0.0
    @Published private(set) var topCPU: [Proc] = []
    @Published private(set) var topMemory: [Proc] = []

    private var previousTicks: [UInt32] = []
    private var timer: Timer?
    private var users = 0
    private var processUsers = 0
    private var lastProc: [Int32: UInt64] = [:]
    private var lastProcTime = mach_absolute_time()
    private var tick = 0

    func retain() { users += 1; reschedule() }
    func release() { users = max(0, users - 1); reschedule() }
    func sampleNow() { sample() }
    /// Process lists are only gathered while a stats menu is open.
    func retainProcesses() { processUsers += 1; sampleProcesses() }
    func releaseProcesses() { processUsers = max(0, processUsers - 1) }

    private func reschedule(force: Bool = false) {
        if users > 0, timer != nil, !force { return }
        timer?.invalidate()
        timer = nil
        guard users > 0 else { return }
        sample()
        let interval = max(ConfigStore.shared.config.menuBar.interval, 1)
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in self?.sample() }
    }

    private func sample() {
        tick += 1
        sampleCPU()
        sampleMemory()
        gpu = Self.gpuUtilization()
        gpuHistory = Array((gpuHistory + [gpu]).suffix(24))
        if tick % 2 == 1 { thermal = ThermalSensors.shared.summary() }
        if tick % 15 == 1, let v = try? URL(fileURLWithPath: "/").resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey, .volumeTotalCapacityKey]) {
            diskFree = Double(v.volumeAvailableCapacityForImportantUsage ?? 0)
            diskTotal = Double(v.volumeTotalCapacity ?? 0)
        }
        if processUsers > 0 { sampleProcesses() }
    }

    private func sampleCPU() {
        var count: mach_msg_type_number_t = 0
        var info: processor_info_array_t?
        var ncpu: natural_t = 0
        guard host_processor_info(mach_host_self(), PROCESSOR_CPU_LOAD_INFO, &ncpu, &info, &count) == KERN_SUCCESS, let info else { return }
        let ticks = (0..<Int(count)).map { UInt32(bitPattern: info[$0]) }
        vm_deallocate(mach_task_self_, vm_address_t(bitPattern: info), vm_size_t(Int(count) * MemoryLayout<integer_t>.stride))
        defer { previousTicks = ticks }
        guard previousTicks.count == ticks.count else { return }
        var perCore: [Double] = []
        var busyAll = 0.0, totalAll = 0.0
        for c in 0..<Int(ncpu) {
            let b = c * Int(CPU_STATE_MAX)
            let d = (0..<Int(CPU_STATE_MAX)).map { Double(ticks[b + $0] &- previousTicks[b + $0]) }
            let busy = d[Int(CPU_STATE_USER)] + d[Int(CPU_STATE_SYSTEM)] + d[Int(CPU_STATE_NICE)]
            let total = d.reduce(0, +)
            perCore.append(total > 0 ? busy / total : 0)
            busyAll += busy
            totalAll += total
        }
        cores = perCore
        cpu = totalAll > 0 ? busyAll / totalAll : 0
        cpuHistory = Array((cpuHistory + [cpu]).suffix(24))
    }

    private func sampleMemory() {
        var stats = vm_statistics64()
        var size = mach_msg_type_number_t(MemoryLayout<vm_statistics64>.size / MemoryLayout<integer_t>.size)
        let r = withUnsafeMutablePointer(to: &stats) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(size)) { host_statistics64(mach_host_self(), HOST_VM_INFO64, $0, &size) }
        }
        guard r == KERN_SUCCESS else { return }
        let page = Double(vm_kernel_page_size)
        memWired = Double(stats.wire_count) * page
        memCompressed = Double(stats.compressor_page_count) * page
        memUsed = Double(stats.active_count + stats.wire_count + stats.compressor_page_count) * page
        var swap = xsw_usage()
        var swapSize = MemoryLayout<xsw_usage>.size
        if sysctlbyname("vm.swapusage", &swap, &swapSize, nil, 0) == 0 { swapUsed = Double(swap.xsu_used) }
        var level: Int32 = 0
        var levelSize = MemoryLayout<Int32>.size
        if sysctlbyname("kern.memorystatus_vm_pressure_level", &level, &levelSize, nil, 0) == 0 {
            memPressure = level >= 4 ? 1 : (level >= 2 ? 0.6 : 0.2)   // 1 normal, 2 warning, 4 critical
        }
    }

    static func gpuUtilization() -> Double {
        var iterator: io_iterator_t = 0
        guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching("IOAccelerator"), &iterator) == KERN_SUCCESS else { return 0 }
        defer { IOObjectRelease(iterator) }
        var best = 0.0
        while case let service = IOIteratorNext(iterator), service != 0 {
            defer { IOObjectRelease(service) }
            if let stats = IORegistryEntryCreateCFProperty(service, "PerformanceStatistics" as CFString, kCFAllocatorDefault, 0)?
                .takeRetainedValue() as? [String: Any], let u = stats["Device Utilization %"] as? NSNumber {
                best = max(best, u.doubleValue / 100)
            }
        }
        return best
    }

    private func sampleProcesses() {
        let n = proc_listallpids(nil, 0)
        guard n > 0 else { return }
        var pids = [Int32](repeating: 0, count: Int(n) + 32)
        let got = proc_listallpids(&pids, Int32(pids.count * MemoryLayout<Int32>.size))
        let now = mach_absolute_time()
        var tb = mach_timebase_info_data_t()
        mach_timebase_info(&tb)
        let wallNs = Double(now - lastProcTime) * Double(tb.numer) / Double(tb.denom)
        var current: [Int32: UInt64] = [:]
        var rows: [Proc] = []
        for pid in pids.prefix(Int(max(got, 0))) where pid > 0 {
            var info = rusage_info_v2()
            let ok = withUnsafeMutablePointer(to: &info) {
                $0.withMemoryRebound(to: rusage_info_t?.self, capacity: 1) { proc_pid_rusage(pid, RUSAGE_INFO_V2, $0) }
            }
            guard ok == 0 else { continue }
            let cpuTime = info.ri_user_time + info.ri_system_time
            current[pid] = cpuTime
            var pct = 0.0
            if let prev = lastProc[pid], wallNs > 0, cpuTime >= prev {
                pct = Double(cpuTime - prev) * Double(tb.numer) / Double(tb.denom) / wallNs
            }
            var name = [CChar](repeating: 0, count: 256)
            proc_name(pid, &name, 256)
            let s = String(cString: name)
            rows.append(Proc(id: pid, name: s.isEmpty ? "pid \(pid)" : s, cpu: pct, memory: Double(info.ri_phys_footprint)))
        }
        lastProc = current
        lastProcTime = now
        topCPU = Array(rows.sorted { $0.cpu > $1.cpu }.prefix(6))
        topMemory = Array(rows.sorted { $0.memory > $1.memory }.prefix(6))
    }

    static func bytes(_ v: Double) -> String {
        let gb = v / 1_073_741_824
        return gb >= 1 ? String(format: "%.1f GB", gb) : String(format: "%.0f MB", v / 1_048_576)
    }
}

// MARK: - Menu bar controller (stats items + hider)

final class MenuBarController: NSObject, NSMenuDelegate {
    static let shared = MenuBarController()

    private var statItems: [StatKind: NSStatusItem] = [:]
    private var hiderToggle: NSStatusItem?
    private var hiderSeparator: NSStatusItem?
    private(set) var collapsed = false
    private var collapseWork: DispatchWorkItem?
    private var cancellables = Set<AnyCancellable>()
    private var timer: Timer?
    private var sampling = false
    private var config: MenuBarConfig { ConfigStore.shared.config.menuBar }

    func start() {
        ConfigStore.shared.$config.map(\.menuBar).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.apply(c)
        }.store(in: &cancellables)
    }

    private func apply(_ c: MenuBarConfig) {
        let wanted = Set(c.stats)
        let changed = Set(statItems.keys) != wanted
        if changed {
            // Rebuild hider items after the stats ones so new stats land to its right (visible).
            removeHider()
            for (k, item) in statItems where !wanted.contains(k) {
                NSStatusBar.system.removeStatusItem(item)
                statItems[k] = nil
            }
            for k in StatKind.allCases.reversed() where wanted.contains(k) && statItems[k] == nil {
                let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
                item.autosaveName = "TactileStat-\(k.rawValue)"
                let menu = NSMenu()
                menu.delegate = self
                menu.identifier = NSUserInterfaceItemIdentifier(k.rawValue)
                item.menu = menu
                statItems[k] = item
            }
        }
        if !wanted.isEmpty != sampling {
            sampling = !wanted.isEmpty
            if sampling { StatsSampler.shared.retain(); NetworkLab.shared.retain() } else { StatsSampler.shared.release(); NetworkLab.shared.release() }
        }
        timer?.invalidate()
        timer = nil
        if sampling {
            refresh()
            timer = Timer.scheduledTimer(withTimeInterval: max(c.interval, 1), repeats: true) { [weak self] _ in self?.refresh() }
        }
        if c.hiderEnabled { ensureHider() } else { removeHider() }
    }

    // MARK: Stats rendering

    private func refresh() {
        let s = StatsSampler.shared
        let net = NetworkLab.shared
        let b = PortMonitor.shared.battery
        for (kind, item) in statItems {
            let (label, value, history): (String, String, [Double]?) = {
                switch kind {
                case .cpu: return ("CPU", String(format: "%.0f%%", s.cpu * 100), s.cpuHistory)
                case .gpu: return ("GPU", String(format: "%.0f%%", s.gpu * 100), s.gpuHistory)
                case .memory: return ("MEM", String(format: "%.0f%%", s.memTotal > 0 ? s.memUsed / s.memTotal * 100 : 0), nil)
                case .network: return ("↑ " + Self.short(net.up), "↓ " + Self.short(net.down), nil)
                case .temperature: return ("SOC", s.thermal.soc > 0 ? String(format: "%.0f°", s.thermal.soc) : "–", nil)
                case .fans: return ("FAN", s.thermal.fans.first.map { String(format: "%.0f", $0.actual) } ?? "–", nil)
                case .power: return (b.external ? "IN" : "BAT", s.thermal.systemWatts > 0 ? String(format: "%.0fW", s.thermal.systemWatts) : "\(b.percent)%", nil)
                case .disk: return ("SSD", s.diskTotal > 0 ? String(format: "%.0f%%", (1 - s.diskFree / s.diskTotal) * 100) : "–", nil)
                }
            }()
            item.button?.image = Self.render(label: label, value: value, history: config.showGraphs ? history : nil, twoLineValue: kind == .network)
        }
    }

    private static func short(_ bps: Double) -> String {
        if bps >= 1_000_000 { return String(format: "%.1fM", bps / 1_000_000) }
        if bps >= 1_000 { return String(format: "%.0fK", bps / 1_000) }
        return String(format: "%.0fB", bps)
    }

    /// Two-row menu bar image: small label on top, value below, optional mini graph on the left.
    static func render(label: String, value: String, history: [Double]?, twoLineValue: Bool) -> NSImage {
        let small = NSFont.monospacedDigitSystemFont(ofSize: twoLineValue ? 8.5 : 7.5, weight: twoLineValue ? .semibold : .medium)
        let big = NSFont.monospacedDigitSystemFont(ofSize: twoLineValue ? 8.5 : 10.5, weight: .semibold)
        let topAttr: [NSAttributedString.Key: Any] = [.font: small, .foregroundColor: NSColor.black]
        let botAttr: [NSAttributedString.Key: Any] = [.font: big, .foregroundColor: NSColor.black]
        let textW = max((label as NSString).size(withAttributes: topAttr).width, (value as NSString).size(withAttributes: botAttr).width)
        let graphW: CGFloat = history == nil ? 0 : 22
        let size = NSSize(width: ceil(textW + graphW + (history == nil ? 2 : 5)), height: 22)
        let img = NSImage(size: size, flipped: false) { _ in
            if let h = history {
                let bars = h.suffix(11)
                for (i, v) in bars.enumerated() {
                    let height = max(1, CGFloat(min(max(v, 0), 1)) * 16)
                    NSColor.black.setFill()
                    NSBezierPath(rect: NSRect(x: 1 + CGFloat(i) * 2, y: 3, width: 1.4, height: height)).fill()
                }
            }
            let x = graphW + (history == nil ? 1 : 3)
            (label as NSString).draw(at: NSPoint(x: x, y: twoLineValue ? 11 : 12), withAttributes: topAttr)
            (value as NSString).draw(at: NSPoint(x: x, y: twoLineValue ? 1.5 : 1), withAttributes: botAttr)
            return true
        }
        img.isTemplate = true
        return img
    }

    // MARK: Stat menus

    func menuWillOpen(_ menu: NSMenu) {
        guard let raw = menu.identifier?.rawValue, let kind = StatKind(rawValue: raw) else { return }
        StatsSampler.shared.retainProcesses()
        menu.removeAllItems()
        let host = NSHostingView(rootView: StatDetail(kind: kind).frame(width: 300).padding(12))
        host.frame.size = host.fittingSize
        let item = NSMenuItem()
        item.view = host
        menu.addItem(item)
        menu.addItem(.separator())
        let open = NSMenuItem(title: "Open Tactile…", action: #selector(openMain), keyEquivalent: "")
        open.target = self
        menu.addItem(open)
        if kind == .cpu || kind == .memory {
            let am = NSMenuItem(title: "Activity Monitor", action: #selector(openActivityMonitor), keyEquivalent: "")
            am.target = self
            menu.addItem(am)
        }
    }

    func menuDidClose(_ menu: NSMenu) {
        if menu.identifier.flatMap({ StatKind(rawValue: $0.rawValue) }) != nil { StatsSampler.shared.releaseProcesses() }
    }

    @objc private func openMain() { MainWindow.shared.show(.menuBar) }
    @objc private func openActivityMonitor() {
        NSWorkspace.shared.openApplication(at: URL(fileURLWithPath: "/System/Applications/Utilities/Activity Monitor.app"), configuration: .init())
    }

    // MARK: Hider

    private func ensureHider() {
        guard hiderToggle == nil else { return }
        let toggle = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        toggle.autosaveName = "TactileHiderToggle"
        toggle.button?.target = self
        toggle.button?.action = #selector(toggleHidden)
        hiderToggle = toggle
        let sep = NSStatusBar.system.statusItem(withLength: 12)
        sep.autosaveName = "TactileHiderSeparator"
        hiderSeparator = sep
        setCollapsed(true)
    }

    private func removeHider() {
        collapseWork?.cancel()
        if let t = hiderToggle { NSStatusBar.system.removeStatusItem(t) }
        if let s = hiderSeparator { NSStatusBar.system.removeStatusItem(s) }
        hiderToggle = nil
        hiderSeparator = nil
    }

    @objc func toggleHidden() { setCollapsed(!collapsed) }

    func setCollapsed(_ c: Bool) {
        collapsed = c
        guard let sep = hiderSeparator, let toggle = hiderToggle else { return }
        // A very wide separator pushes everything to its left off the screen.
        sep.length = c ? 10_000 : 12
        sep.button?.image = c ? nil : Self.separatorImage
        let img = NSImage(systemSymbolName: c ? "chevron.left" : "chevron.right", accessibilityDescription: c ? "Show hidden icons" : "Hide icons")
        img?.isTemplate = true
        toggle.button?.image = img
        collapseWork?.cancel()
        if !c, config.autoCollapse > 0 {
            let w = DispatchWorkItem { [weak self] in self?.setCollapsed(true) }
            collapseWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + config.autoCollapse, execute: w)
        }
    }

    private static let separatorImage: NSImage = {
        let img = NSImage(size: NSSize(width: 6, height: 16), flipped: false) { r in
            NSColor.black.withAlphaComponent(0.6).setFill()
            NSBezierPath(roundedRect: NSRect(x: 2, y: 1, width: 1.5, height: r.height - 2), xRadius: 0.75, yRadius: 0.75).fill()
            return true
        }
        img.isTemplate = true
        return img
    }()
}

// MARK: - Detail views

struct StatDetail: View {
    let kind: StatKind
    @ObservedObject private var s = StatsSampler.shared
    @ObservedObject private var net = NetworkLab.shared
    @ObservedObject private var ports = PortMonitor.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(kind.label, systemImage: kind.symbol).font(.headline)
            switch kind {
            case .cpu:
                row("Total", String(format: "%.0f%%", s.cpu * 100))
                Sparkline(values: s.cpuHistory, range: 0...1, color: Dawn.sky).frame(height: 36)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 3), count: 8), spacing: 3) {
                    ForEach(Array(s.cores.enumerated()), id: \.offset) { _, v in
                        GeometryReader { g in
                            ZStack(alignment: .bottom) {
                                RoundedRectangle(cornerRadius: 2).fill(Color.secondary.opacity(0.15))
                                RoundedRectangle(cornerRadius: 2).fill(Dawn.sky).frame(height: g.size.height * v)
                            }
                        }
                        .frame(height: 26)
                    }
                }
                processes(s.topCPU) { String(format: "%.1f%%", $0.cpu * 100) }
            case .gpu:
                row("Utilization", String(format: "%.0f%%", s.gpu * 100))
                Sparkline(values: s.gpuHistory, range: 0...1, color: Dawn.amber).frame(height: 36)
            case .memory:
                row("Used", "\(StatsSampler.bytes(s.memUsed)) of \(StatsSampler.bytes(s.memTotal))")
                MeterBar(value: s.memTotal > 0 ? s.memUsed / s.memTotal : 0, color: s.memPressure > 0.9 ? .red : (s.memPressure > 0.5 ? .orange : .green))
                row("Wired", StatsSampler.bytes(s.memWired))
                row("Compressed", StatsSampler.bytes(s.memCompressed))
                row("Swap", StatsSampler.bytes(s.swapUsed))
                processes(s.topMemory) { StatsSampler.bytes($0.memory) }
            case .network:
                row("Download", NetworkLab.rate(net.down))
                row("Upload", NetworkLab.rate(net.up))
                Sparkline(values: net.downHistory, color: .green).frame(height: 36)
                if let ssid = net.ssid, !ssid.isEmpty { row("Wi‑Fi", ssid) }
                row("Signal", net.rssi != 0 ? "\(net.rssi) dBm" : "–")
            case .temperature, .fans:
                row("SoC (average / hottest)", String(format: "%.0f / %.0f °C", s.thermal.soc, s.thermal.socMax))
                row("Battery", String(format: "%.0f °C", s.thermal.battery))
                row("SSD", String(format: "%.0f °C", s.thermal.ssd))
                ForEach(Array(s.thermal.fans.enumerated()), id: \.offset) { i, f in
                    row("Fan \(i + 1)", String(format: "%.0f of %.0f rpm", f.actual, f.max))
                }
            case .power:
                row("Battery", "\(ports.battery.percent)% · \(ports.battery.charging ? "charging" : (ports.battery.external ? "plugged in" : "on battery"))")
                row("System power", String(format: "%.1f W", s.thermal.systemWatts))
                row("Health", String(format: "%.0f%% · %d cycles", ports.battery.health, ports.battery.cycles))
            case .disk:
                row("Free", "\(StatsSampler.bytes(s.diskFree)) of \(StatsSampler.bytes(s.diskTotal))")
                MeterBar(value: s.diskTotal > 0 ? 1 - s.diskFree / s.diskTotal : 0, color: .orange)
            }
        }
        .font(.system(size: 12))
    }

    private func row(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label).foregroundStyle(.secondary)
            Spacer()
            Text(value).monospacedDigit()
        }
    }

    private func processes(_ list: [StatsSampler.Proc], _ value: @escaping (StatsSampler.Proc) -> String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Top processes").font(.caption).foregroundStyle(.secondary)
            if list.isEmpty { Text("Measuring…").font(.caption).foregroundStyle(.secondary) }
            ForEach(list) { p in row(p.name, value(p)) }
        }
    }
}

// MARK: - Page

struct MenuBarPage: View {
    @ObservedObject var store: ConfigStore

    var body: some View {
        PageForm(heroHeight: 110) {
            HStack(spacing: 18) {
                ForEach(StatKind.allCases) { k in
                    let on = store.config.menuBar.stats.contains(k)
                    Button {
                        if on { store.config.menuBar.stats.removeAll { $0 == k } } else { store.config.menuBar.stats.append(k) }
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: k.symbol).font(.system(size: 20))
                            Text(k.label).font(.caption)
                        }
                        .frame(width: 70, height: 64)
                        .background(RoundedRectangle(cornerRadius: 10).fill(on ? Dawn.tangerine.opacity(0.5) : Color.white.opacity(0.07)))
                        .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                }
            }
        } content: {
            Section {
                ForEach(MenuWidget.allCases) { w in
                    Toggle(isOn: Binding(get: { store.config.menuBar.widgets.contains(w) }, set: { on in
                        if on { store.config.menuBar.widgets.append(w) } else { store.config.menuBar.widgets.removeAll { $0 == w } }
                    })) {
                        HStack(spacing: 10) {
                            Image(systemName: w.symbol).frame(width: 22)
                            VStack(alignment: .leading, spacing: 1) {
                                Text(w.label)
                                Text(w.blurb).font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            } header: { Text("Tactile widgets") } footer: {
                Footnote("Each widget is its own menu bar icon with quick controls for that feature. Clipboard opens the history popup in one click; Lid Angle shows the hinge angle live.")
            }
            Section {
                Toggle("Mini graphs for CPU and GPU", isOn: $store.config.menuBar.showGraphs)
                SliderRow(title: "Update every", value: $store.config.menuBar.interval, range: 1...10) { "\(Int($0)) s" }
            } header: { Text("System stats in the menu bar") } footer: {
                Footnote("Click a stat above to add it to the menu bar. Click it in the menu bar for details, per-core load and the busiest processes. Hold ⌘ and drag to rearrange.")
            }
            Section {
                Toggle("Hide menu bar icons behind an arrow", isOn: $store.config.menuBar.hiderEnabled)
                SliderRow(title: "Hide again after", value: $store.config.menuBar.autoCollapse, range: 0...60) { $0 < 1 ? "Never" : "\(Int($0)) s" }
            } header: { Text("Tidy the menu bar") } footer: {
                Footnote("Turn it on, then hold ⌘ and drag the icons you want tucked away to the left of the thin divider. Click the arrow to show or hide them. Icons to the right of the arrow always stay visible.")
            }
        }
    }
}
