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

enum StatStyle: String, Codable, CaseIterable, Identifiable { case text, icon, graph, bar, ring; var id: String { rawValue }; var label: String { rawValue.capitalized } }
enum StatColour: String, Codable, CaseIterable, Identifiable { case mono, main, load; var id: String { rawValue }; var label: String { self == .mono ? "Like the menu bar" : self == .main ? "Tactile\u{2019}s colour" : "By load" } }

struct MenuBarConfig: Codable, Equatable {
    var stats: [StatKind] = []
    var widgets: [MenuWidget] = []
    var showGraphs = true
    var style = StatStyle.graph
    var colour = StatColour.mono
    var combined = false
    var interval: Double = 2
    var hiderEnabled = false
    var autoCollapse: Double = 10
    var alerts = AlertConfig()
    /// Older settings only knew graphs on or off.
    var look: StatStyle { style == .graph && !showGraphs ? .text : style }
}

struct AlertConfig: Codable, Equatable {
    var cpu = false, cpuLevel = 90.0
    var memory = false
    var disk = false, diskLevel = 20.0
}

// MARK: - Sampler

final class StatsSampler: ObservableObject {
    static let shared = StatsSampler()

    struct Proc: Identifiable { let id: Int32; let name: String; let cpu: Double; let memory: Double; var disk = 0.0 }
    static let span = 120

    @Published private(set) var cpu = 0.0
    @Published private(set) var cores: [Double] = []
    @Published private(set) var cpuHistory: [Double] = Array(repeating: 0, count: StatsSampler.span)
    @Published private(set) var userShare = 0.0
    @Published private(set) var systemShare = 0.0
    @Published private(set) var load: [Double] = [0, 0, 0]
    @Published private(set) var processCount = 0
    @Published private(set) var gpuMemory = 0.0
    @Published private(set) var memApp = 0.0
    @Published private(set) var memCached = 0.0
    @Published private(set) var memHistory: [Double] = Array(repeating: 0, count: StatsSampler.span)
    @Published private(set) var heatHistory: [Double] = Array(repeating: 0, count: StatsSampler.span)
    @Published private(set) var diskHistory: [Double] = Array(repeating: 0, count: StatsSampler.span)
    @Published private(set) var apps: [AppLoad] = []
    @Published private(set) var gpu = 0.0
    @Published private(set) var gpuHistory: [Double] = Array(repeating: 0, count: StatsSampler.span)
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
    private var lastDisk: [Int32: UInt64] = [:]
    private var homes: [Int32: (start: UInt64, home: AppLoad.Home)] = [:]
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
        let g = Self.gpuStatistics()
        gpu = g.use; gpuMemory = g.memory
        gpuHistory = Array((gpuHistory + [gpu]).suffix(Self.span))
        if tick % 2 == 1 { thermal = ThermalSensors.shared.summary() }
        memHistory = Array((memHistory + [memTotal > 0 ? memUsed / memTotal : 0]).suffix(Self.span))
        heatHistory = Array((heatHistory + [thermal.soc]).suffix(Self.span))
        diskHistory = Array((diskHistory + [DiskMonitor.shared.disks.reduce(0) { $0 + $1.read + $1.write }]).suffix(Self.span))
        var l = [0.0, 0.0, 0.0]
        if getloadavg(&l, 3) == 3 { load = l }
        StatAlerts.shared.look(self)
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
        var busyAll = 0.0, totalAll = 0.0, sysAll = 0.0
        for c in 0..<Int(ncpu) {
            let b = c * Int(CPU_STATE_MAX)
            let d = (0..<Int(CPU_STATE_MAX)).map { Double(ticks[b + $0] &- previousTicks[b + $0]) }
            let busy = d[Int(CPU_STATE_USER)] + d[Int(CPU_STATE_SYSTEM)] + d[Int(CPU_STATE_NICE)]
            let total = d.reduce(0, +)
            perCore.append(total > 0 ? busy / total : 0)
            busyAll += busy; sysAll += d[Int(CPU_STATE_SYSTEM)]
            totalAll += total
        }
        cores = perCore
        cpu = totalAll > 0 ? busyAll / totalAll : 0
        systemShare = totalAll > 0 ? sysAll / totalAll : 0; userShare = max(cpu - systemShare, 0)
        cpuHistory = Array((cpuHistory + [cpu]).suffix(Self.span))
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
        // the same sum Activity Monitor makes
        memApp = max(Double(stats.internal_page_count) - Double(stats.purgeable_count), 0) * page
        memCached = (Double(stats.external_page_count) + Double(stats.purgeable_count)) * page
        memUsed = memApp + memWired + memCompressed
        var swap = xsw_usage()
        var swapSize = MemoryLayout<xsw_usage>.size
        if sysctlbyname("vm.swapusage", &swap, &swapSize, nil, 0) == 0 { swapUsed = Double(swap.xsu_used) }
        var level: Int32 = 0
        var levelSize = MemoryLayout<Int32>.size
        if sysctlbyname("kern.memorystatus_vm_pressure_level", &level, &levelSize, nil, 0) == 0 {
            memPressure = level >= 4 ? 1 : (level >= 2 ? 0.6 : 0.2)   // 1 normal, 2 warning, 4 critical
        }
    }

    static func gpuUtilization() -> Double { gpuStatistics().use }
    static func gpuStatistics() -> (use: Double, memory: Double) {
        var iterator: io_iterator_t = 0
        guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching("IOAccelerator"), &iterator) == KERN_SUCCESS else { return (0, 0) }
        defer { IOObjectRelease(iterator) }
        var best = 0.0, memory = 0.0
        while case let service = IOIteratorNext(iterator), service != 0 {
            defer { IOObjectRelease(service) }
            if let stats = IORegistryEntryCreateCFProperty(service, "PerformanceStatistics" as CFString, kCFAllocatorDefault, 0)?
                .takeRetainedValue() as? [String: Any], let u = stats["Device Utilization %"] as? NSNumber {
                best = max(best, u.doubleValue / 100)
                memory += (stats["In use system memory"] as? NSNumber)?.doubleValue ?? 0
            }
        }
        return (best, memory)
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
        var rows: [Proc] = [], disk: [Int32: UInt64] = [:], keep: [Int32: (start: UInt64, home: AppLoad.Home)] = [:], loads: [String: AppLoad] = [:]
        processCount = max(Int(got), 0)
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
            let io = info.ri_diskio_bytesread + info.ri_diskio_byteswritten
            disk[pid] = io
            let rate = lastDisk[pid].map { io >= $0 && wallNs > 0 ? Double(io - $0) / (wallNs / 1e9) : 0 } ?? 0
            let p = Proc(id: pid, name: s.isEmpty ? "pid \(pid)" : s, cpu: pct, memory: Double(info.ri_phys_footprint), disk: rate)
            rows.append(p)
            // a pid can be used again, so the start time goes with it
            let home = homes[pid].flatMap { $0.start == info.ri_proc_start_abstime ? $0.home : nil } ?? AppLoad.home(pid, p.name)
            keep[pid] = (info.ri_proc_start_abstime, home)
            loads[home.id, default: AppLoad(home: home)].add(p)
        }
        lastProc = current; lastDisk = disk; homes = keep
        apps = Array(loads.values)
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
    /// Every stat in one item, when asked for.
    private var together: NSStatusItem?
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
        let wanted = c.combined ? [] : Set(c.stats)
        if c.combined, !c.stats.isEmpty { ensureTogether() } else if let t = together { NSStatusBar.system.removeStatusItem(t); together = nil }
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
        if !c.stats.isEmpty != sampling {
            sampling = !c.stats.isEmpty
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
        for (kind, item) in statItems { item.button?.image = StatFace.image([StatFace.now(kind)], config) }
        together?.button?.image = StatFace.image(StatKind.allCases.filter(config.stats.contains).map(StatFace.now), config)
    }

    private func ensureTogether() {
        guard together == nil else { return }
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        item.autosaveName = "TactileStat-all"
        let menu = NSMenu()
        menu.delegate = self
        menu.identifier = NSUserInterfaceItemIdentifier("all")
        item.menu = menu
        together = item
    }

    // MARK: Stat menus

    func menuWillOpen(_ menu: NSMenu) {
        guard let raw = menu.identifier?.rawValue else { return }
        let kind = StatKind(rawValue: raw)
        guard kind != nil || raw == "all" else { return }
        StatsSampler.shared.retainProcesses()
        menu.removeAllItems()
        let host = NSHostingView(rootView: Group { if let kind { StatDetail(kind: kind) } else { StatTogether() } }.frame(width: 300).padding(12).tint(Dawn.control))
        host.frame.size = host.fittingSize
        let item = NSMenuItem()
        item.view = host
        menu.addItem(item)
        menu.addItem(.separator())
        let open = NSMenuItem(title: "Open Tactile…", action: #selector(openStats), keyEquivalent: "")
        open.target = self
        menu.addItem(open)
        if kind == .cpu || kind == .memory {
            let am = NSMenuItem(title: "Activity Monitor", action: #selector(openActivityMonitor), keyEquivalent: "")
            am.target = self
            menu.addItem(am)
        }
    }

    func menuDidClose(_ menu: NSMenu) {
        if let raw = menu.identifier?.rawValue, raw == "all" || StatKind(rawValue: raw) != nil { StatsSampler.shared.releaseProcesses() }
    }

    @objc private func openStats() { MainWindow.shared.show(.stats) }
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
                        .background(RoundedRectangle(cornerRadius: corner(10)).fill(on ? Dawn.tangerine : Color.white.opacity(0.08)))
                        .foregroundStyle(on ? Dawn.on(Dawn.tangerine) : .white)
                    }
                    .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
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
                Picker("Style", selection: Binding(get: { store.config.menuBar.look }, set: { store.config.menuBar.style = $0; store.config.menuBar.showGraphs = true })) { ForEach(StatStyle.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                Picker("Colour", selection: $store.config.menuBar.colour) { ForEach(StatColour.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                Toggle("All in one item", isOn: $store.config.menuBar.combined)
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
