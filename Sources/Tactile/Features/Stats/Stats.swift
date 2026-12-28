import AppKit
import Combine
import SwiftUI

// MARK: - Apps instead of processes

/// Everything one app runs, added up.
struct AppLoad: Identifiable {
    struct Home: Equatable { let id: String, name: String, path: String? }
    let home: Home
    var id: String { home.id }
    var name: String { home.name }
    var cpu = 0.0, memory = 0.0, disk = 0.0, pids: [Int32] = []
    init(home: Home) { self.home = home }
    mutating func add(_ p: StatsSampler.Proc) { cpu += p.cpu; memory += p.memory; disk += p.disk; pids.append(p.id) }

    /// The outermost app a program lives in, so a browser's helpers count as the browser.
    static func home(path: String, name: String, pid: Int32) -> Home {
        if let r = path.range(of: ".app/") {
            let app = String(path[..<r.lowerBound]) + ".app"
            return Home(id: app, name: ((app as NSString).lastPathComponent as NSString).deletingPathExtension, path: app)
        }
        return Home(id: path.isEmpty ? "pid:\(pid)" : path, name: name, path: nil)
    }
    static func home(_ pid: Int32, _ name: String) -> Home {
        var b = [CChar](repeating: 0, count: 4096)
        return home(path: proc_pidpath(pid, &b, 4096) > 0 ? String(cString: b) : "", name: name, pid: pid)
    }

    enum Sort: String, CaseIterable, Identifiable { case cpu = "Processor", memory = "Memory", disk = "Disk", network = "Network"; var id: String { rawValue } }
    var running: NSRunningApplication? { pids.lazy.compactMap { NSRunningApplication(processIdentifier: $0) }.first { $0.bundleURL?.path == home.path && home.path != nil } }
}

/// Network use per program, from the tool macOS brings. Runs only while someone looks.
final class NetByApp: ObservableObject {
    static let shared = NetByApp()
    struct Row: Identifiable { let id: String, name: String, path: String?, down: Double, up: Double }
    @Published private(set) var rows: [Row] = []
    private var users = 0, last: [String: (Double, Double)] = [:], at = 0.0, busy = false, timer: Timer?

    func retain() { users += 1; if timer == nil { ask(); timer = Timer.scheduledTimer(withTimeInterval: 3, repeats: true) { [weak self] _ in self?.ask() } } }
    func release() { users = max(0, users - 1); if users == 0 { timer?.invalidate(); timer = nil; last = [:]; rows = [] } }

    /// `Name.123,downBytes,upBytes,`
    static func parse(_ s: String) -> [(name: String, pid: Int32, down: Double, up: Double)] {
        s.split(separator: "\n").compactMap { l in
            let c = l.split(separator: ",", omittingEmptySubsequences: false)
            guard c.count >= 3, let dot = c[0].lastIndex(of: "."), let pid = Int32(c[0][c[0].index(after: dot)...]), let d = Double(c[1]), let u = Double(c[2]) else { return nil }
            return (String(c[0][..<dot]), pid, d, u)
        }
    }
    private func ask() {
        guard !busy else { return }
        busy = true
        DispatchQueue.global(qos: .utility).async {
            let out = AwakeHelper.run("/usr/bin/nettop", ["-P", "-L", "1", "-x", "-n", "-J", "bytes_in,bytes_out"]).1
            var now: [String: (Double, Double)] = [:], homes: [String: AppLoad.Home] = [:]
            for r in Self.parse(out) { let h = AppLoad.home(r.pid, r.name); homes[h.id] = h; let o = now[h.id] ?? (0, 0); now[h.id] = (o.0 + r.down, o.1 + r.up) }
            DispatchQueue.main.async {
                self.busy = false
                guard self.users > 0 else { return }
                let t = CACurrentMediaTime(), dt = max(t - self.at, 0.5)
                if !self.last.isEmpty {
                    self.rows = now.compactMap { k, v in
                        guard let h = homes[k], let o = self.last[k] else { return nil }
                        let d = max(v.0 - o.0, 0) / dt, u = max(v.1 - o.1, 0) / dt
                        return d + u > 50 ? Row(id: k, name: h.name, path: h.path, down: d, up: u) : nil
                    }.sorted { $0.down + $0.up > $1.down + $1.up }
                }
                self.last = now; self.at = t
            }
        }
    }
}

// MARK: - Warnings

/// Speaks up in the notch when something stays bad for a while.
final class StatAlerts {
    static let shared = StatAlerts()
    private var busySince: Double?, said: [String: Double] = [:]

    func look(_ s: StatsSampler, now: Double = CACurrentMediaTime()) {
        let c = ConfigStore.shared.config.menuBar.alerts
        if c.cpu, s.cpu * 100 >= c.cpuLevel { busySince = busySince ?? now; if now - busySince! > 30 { say("cpu", "cpu", "Processor at \(Int(s.cpu * 100))%", now) } } else { busySince = nil }
        if c.memory, s.memPressure > 0.9 { say("memory", "memorychip", "Memory is almost full", now) }
        if c.disk, s.diskTotal > 0, s.diskFree / 1e9 < c.diskLevel { say("disk", "internaldrive", "\(Bytes.text(s.diskFree)) left on the disk", now) }
    }
    private func say(_ k: String, _ symbol: String, _ text: String, _ now: Double) {
        guard now - (said[k] ?? -.infinity) > (k == "disk" ? 6 * 3600 : 600) else { return }
        said[k] = now
        ActivityBus.shared.post(.toast(symbol: symbol, text: text))
    }
}

// MARK: - Menu bar drawing

/// One stat, ready to be drawn in the menu bar.
struct StatFace {
    var label: String, value: String, symbol: String, share: Double, history: [Double]?, twoLines = false

    static func now(_ kind: StatKind) -> StatFace {
        let s = StatsSampler.shared, net = NetworkLab.shared, b = PortMonitor.shared.battery
        let pct = { (v: Double) in String(format: "%.0f%%", v * 100) }
        switch kind {
        case .cpu: return StatFace(label: "CPU", value: pct(s.cpu), symbol: kind.symbol, share: s.cpu, history: s.cpuHistory)
        case .gpu: return StatFace(label: "GPU", value: pct(s.gpu), symbol: kind.symbol, share: s.gpu, history: s.gpuHistory)
        case .memory: let u = s.memTotal > 0 ? s.memUsed / s.memTotal : 0; return StatFace(label: "MEM", value: pct(u), symbol: kind.symbol, share: u, history: s.memHistory)
        case .network: return StatFace(label: "↑ " + short(net.up), value: "↓ " + short(net.down), symbol: kind.symbol, share: 0, history: nil, twoLines: true)
        case .temperature: return StatFace(label: "SOC", value: s.thermal.soc > 0 ? String(format: "%.0f°", s.thermal.soc) : "–", symbol: kind.symbol, share: max(s.thermal.soc - 30, 0) / 70, history: s.heatHistory.map { max($0 - 30, 0) / 70 })
        case .fans: let f = s.thermal.fans.first; return StatFace(label: "FAN", value: f.map { $0.actual < 1 ? "Off" : String(format: "%.0f", $0.actual) } ?? "–", symbol: kind.symbol, share: f.map { $0.max > 0 ? $0.actual / $0.max : 0 } ?? 0, history: nil)
        case .power: return StatFace(label: b.external ? "IN" : "BAT", value: s.thermal.systemWatts > 0 ? String(format: "%.0fW", s.thermal.systemWatts) : "\(b.percent)%", symbol: kind.symbol, share: min(s.thermal.systemWatts / 100, 1), history: nil)
        case .disk: let u = s.diskTotal > 0 ? 1 - s.diskFree / s.diskTotal : 0; return StatFace(label: "SSD", value: s.diskTotal > 0 ? pct(u) : "–", symbol: kind.symbol, share: u, history: nil)
        }
    }
    static func short(_ bps: Double) -> String { bps >= 1e6 ? String(format: "%.1fM", bps / 1e6) : bps >= 1e3 ? String(format: "%.0fK", bps / 1e3) : String(format: "%.0fB", bps) }

    static func image(_ faces: [StatFace], _ c: MenuBarConfig) -> NSImage {
        let parts = faces.map { $0.part(c.look, c.colour) }, gap: CGFloat = 9
        let size = NSSize(width: max(parts.reduce(0) { $0 + $1.width } + gap * CGFloat(max(parts.count - 1, 0)), 1), height: 22)
        let img = NSImage(size: size, flipped: false) { _ in
            var x: CGFloat = 0
            for p in parts { p.draw(x); x += p.width + gap }
            return true
        }
        img.isTemplate = c.colour == .mono
        return img
    }

    private func part(_ style: StatStyle, _ colour: StatColour) -> (width: CGFloat, draw: (CGFloat) -> Void) {
        let share = min(max(share, 0), 1)
        // the bar's own text colour is only known while it draws
        let words: NSColor = colour == .mono ? .black : .labelColor
        let mark: NSColor = colour == .mono ? .black : colour == .main ? NSColor(Dawn.tangerine) : share > 0.85 ? .systemRed : share > 0.6 ? .systemOrange : .systemGreen
        let faint = colour == .mono ? NSColor.black.withAlphaComponent(0.25) : NSColor.labelColor.withAlphaComponent(0.2)
        let small = NSFont.monospacedDigitSystemFont(ofSize: twoLines ? 8.5 : 7.5, weight: twoLines ? .semibold : .medium), big = NSFont.monospacedDigitSystemFont(ofSize: twoLines ? 8.5 : 10.5, weight: .semibold), line = NSFont.monospacedDigitSystemFont(ofSize: 12, weight: .medium)
        func w(_ s: String, _ f: NSFont) -> CGFloat { ceil((s as NSString).size(withAttributes: [.font: f]).width) }
        func text(_ s: String, _ f: NSFont, _ x: CGFloat, _ y: CGFloat) { (s as NSString).draw(at: NSPoint(x: x, y: y), withAttributes: [.font: f, .foregroundColor: words]) }
        let stack = max(w(label, small), w(value, big))
        func stacked(_ x: CGFloat) { text(label, small, x, twoLines ? 11 : 12); text(value, big, x, twoLines ? 1.5 : 1) }
        let real: StatStyle = twoLines && style != .icon ? .text : style == .graph && history == nil ? .bar : style
        switch real {
        case .text: return (stack + 2, { stacked($0 + 1) })
        case .icon:
            if twoLines { return (stack + 2, { stacked($0 + 1) }) }
            let icon = NSImage(systemSymbolName: symbol, accessibilityDescription: label)?.withSymbolConfiguration(.init(pointSize: 11.5, weight: .medium).applying(.init(paletteColors: [mark]))), iw = ceil(icon?.size.width ?? 0)
            return (iw + 4 + w(value, line), { x in
                if let icon { icon.draw(in: NSRect(x: x, y: (22 - icon.size.height) / 2, width: icon.size.width, height: icon.size.height)) }
                text(value, line, x + iw + 4, 3.5)
            })
        case .graph:
            let h = Array((history ?? []).suffix(11))
            return (stack + 27, { x in
                mark.setFill()
                for (i, v) in h.enumerated() { NSBezierPath(rect: NSRect(x: x + 1 + CGFloat(i) * 2, y: 3, width: 1.4, height: max(1, CGFloat(min(max(v, 0), 1)) * 16))).fill() }
                stacked(x + 25)
            })
        case .bar: return (stack + 10, { x in
                let r = corner(2)
                faint.setFill(); NSBezierPath(roundedRect: NSRect(x: x + 1, y: 3, width: 5, height: 16), xRadius: r, yRadius: r).fill()
                mark.setFill(); NSBezierPath(roundedRect: NSRect(x: x + 1, y: 3, width: 5, height: max(2, 16 * share)), xRadius: r, yRadius: r).fill()
                stacked(x + 9)
            })
        case .ring: return (stack + 21, { x in
                let c = NSPoint(x: x + 9, y: 11)
                let full = NSBezierPath(); full.appendArc(withCenter: c, radius: 6.5, startAngle: 0, endAngle: 360); full.lineWidth = 3; faint.setStroke(); full.stroke()
                let arc = NSBezierPath(); arc.appendArc(withCenter: c, radius: 6.5, startAngle: 90, endAngle: 90 - 360 * max(share, 0.01), clockwise: true); arc.lineWidth = 3; arc.lineCapStyle = .round; mark.setStroke(); arc.stroke()
                stacked(x + 20)
            })
        }
    }
}

// MARK: - Pieces

private struct AppIcon: View {
    let path: String?
    var size: CGFloat = 20
    var body: some View {
        if let path { Image(nsImage: NSWorkspace.shared.icon(forFile: path)).resizable().frame(width: size, height: size) } else { Image(systemName: "gearshape.fill").font(.system(size: size * 0.6)).frame(width: size, height: size).opacity(0.5) }
    }
}

/// One bar per core, the efficient ones first.
struct CoreBars: View {
    let cores: [Double]
    static let efficient: Int = { var n: Int32 = 0, z = MemoryLayout<Int32>.size; return sysctlbyname("hw.perflevel1.logicalcpu", &n, &z, nil, 0) == 0 ? Int(n) : 0 }()
    var track = Color.white.opacity(0.12)
    var body: some View {
        HStack(alignment: .bottom, spacing: 4) {
            ForEach(Array(cores.enumerated()), id: \.offset) { i, v in
                GeometryReader { g in
                    ZStack(alignment: .bottom) {
                        RoundedRectangle(cornerRadius: corner(3)).fill(track)
                        RoundedRectangle(cornerRadius: corner(3)).fill(i < Self.efficient ? Dawn.sky : Dawn.tangerine).frame(height: max(2, g.size.height * min(v, 1)))
                    }
                }
                .help(i < Self.efficient ? "Efficient core \(i + 1)" : "Fast core \(i - Self.efficient + 1)")
                .padding(.leading, i == Self.efficient && i > 0 ? 6 : 0)
            }
        }
        .animation(.easeOut(duration: 0.4), value: cores)
        .accessibilityElement().accessibilityLabel("\(cores.count) cores")
    }
}

struct MemoryBar: View {
    @ObservedObject private var s = StatsSampler.shared
    var onInk = true
    private var parts: [(String, Double, Color)] { [("Apps", s.memApp, Dawn.tangerine), ("Wired", s.memWired, Dawn.amber), ("Compressed", s.memCompressed, Dawn.sky), ("Cached", s.memCached, (onInk ? Dawn.cream : Dawn.steel).opacity(0.45))] }
    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            GeometryReader { g in
                HStack(spacing: 2) { ForEach(parts, id: \.0) { p in Rectangle().fill(p.2).frame(width: max(0, g.size.width * p.1 / max(s.memTotal, 1) - 2)) }; Rectangle().fill((onInk ? Color.white : Dawn.text).opacity(0.1)) }
            }
            .frame(height: 16).clipShape(RoundedRectangle(cornerRadius: corner(6), style: .continuous))
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading, spacing: 4) {
                ForEach(parts, id: \.0) { p in HStack(spacing: 6) { Circle().fill(p.2).frame(width: 7, height: 7); Text(p.0).opacity(0.65); Spacer(minLength: 2); Text(StatsSampler.bytes(p.1)).monospacedDigit() } }
            }
            .font(.system(size: 11, weight: .medium))
        }
    }
}

struct AppTable: View {
    @ObservedObject private var s = StatsSampler.shared
    @ObservedObject private var net = NetByApp.shared
    let sort: AppLoad.Sort
    var count = 8
    var quit = true
    @State private var hover: String?

    var body: some View {
        VStack(spacing: 2) {
            if sort == .network {
                if net.rows.isEmpty { waiting }
                ForEach(net.rows.prefix(count)) { r in line(r.id, r.name, r.path, "↓ \(NetworkLab.rate(r.down))  ↑ \(NetworkLab.rate(r.up))", (r.down + r.up) / max(net.rows.first.map { $0.down + $0.up } ?? 1, 1), nil) }
            } else {
                let list = s.apps.sorted { value($0) > value($1) }.prefix(count), top = max(list.first.map(value) ?? 1, 0.0001)
                if list.isEmpty { waiting }
                ForEach(list) { a in line(a.id, a.name, a.home.path, text(a), value(a) / top, a) }
            }
        }
        .onAppear { if sort == .network { net.retain() } }
        .onDisappear { if sort == .network { net.release() } }
        .id(sort)
    }
    private var waiting: some View { Text("Measuring…").font(.system(size: 12)).opacity(0.6).frame(maxWidth: .infinity, minHeight: 40) }
    private func value(_ a: AppLoad) -> Double { sort == .cpu ? a.cpu : sort == .memory ? a.memory : a.disk }
    private func text(_ a: AppLoad) -> String { sort == .cpu ? String(format: "%.1f%%", a.cpu * 100) : sort == .memory ? StatsSampler.bytes(a.memory) : NetworkLab.rate(a.disk) }

    private func line(_ id: String, _ name: String, _ path: String?, _ value: String, _ share: Double, _ app: AppLoad?) -> some View {
        HStack(spacing: 9) {
            AppIcon(path: path)
            Text(name).lineLimit(1)
            if let n = app?.pids.count, n > 1 { Text("\(n)").font(.system(size: 10, weight: .bold)).opacity(0.45) }
            Spacer(minLength: 6)
            if quit, hover == id, let r = app?.running, r != .current { Button("Quit") { r.terminate() }.buttonStyle(.plain).font(.system(size: 11, weight: .bold)).foregroundStyle(Dawn.tangerine) }
            Text(value).monospacedDigit()
        }
        .font(.system(size: 12, weight: .medium)).padding(.horizontal, 8).frame(height: 28)
        .background(alignment: .leading) { GeometryReader { g in RoundedRectangle(cornerRadius: corner(7), style: .continuous).fill(Dawn.tangerine.opacity(0.2)).frame(width: max(g.size.width * min(max(share, 0), 1), 4)) } }
        .contentShape(Rectangle())
        .onHover { hover = $0 ? id : (hover == id ? nil : hover) }
        .contextMenu {
            if let r = app?.running, r != .current { Button("Quit \(name)") { r.terminate() }; Button("Force Quit \(name)", role: .destructive) { r.forceTerminate() } }
            if let path { Button("Show in Finder") { NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: path)]) } }
        }
    }
}

// MARK: - What hangs from the menu bar

struct StatDetail: View {
    let kind: StatKind
    @ObservedObject private var s = StatsSampler.shared
    @ObservedObject private var net = NetworkLab.shared
    @ObservedObject private var ports = PortMonitor.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack { Label(kind.label, systemImage: kind.symbol).font(.headline); Spacer(); Text(StatFace.now(kind).value).font(.giant(19)).monospacedDigit() }
            switch kind {
            case .cpu:
                Sparkline(values: s.cpuHistory, range: 0...1).frame(height: 40)
                CoreBars(cores: s.cores, track: Color.secondary.opacity(0.18)).frame(height: 30)
                row("You · system", String(format: "%.0f%% · %.0f%%", s.userShare * 100, s.systemShare * 100))
                row("Load", s.load.map { String(format: "%.2f", $0) }.joined(separator: "  "))
                AppTable(sort: .cpu, count: 6, quit: false)
            case .gpu:
                Sparkline(values: s.gpuHistory, range: 0...1, color: Dawn.amber).frame(height: 40)
                row("Memory in use", StatsSampler.bytes(s.gpuMemory))
            case .memory:
                MemoryBar(onInk: false)
                row("Pressure", s.memPressure > 0.9 ? "High" : s.memPressure > 0.5 ? "Raised" : "Normal")
                row("Swap", StatsSampler.bytes(s.swapUsed))
                AppTable(sort: .memory, count: 6, quit: false)
            case .network:
                Sparkline(values: net.downHistory, color: Dawn.sky).frame(height: 40)
                row("Download", NetworkLab.rate(net.down))
                row("Upload", NetworkLab.rate(net.up))
                if let ssid = net.ssid, !ssid.isEmpty { row("Wi‑Fi", ssid) }
                if net.rssi != 0 { row("Signal", "\(net.rssi) dBm") }
                AppTable(sort: .network, count: 5, quit: false).frame(minHeight: 150, alignment: .top)
            case .temperature, .fans:
                Sparkline(values: s.heatHistory, range: 20...105, color: Dawn.tangerine).frame(height: 40)
                row("Chip, hottest", String(format: "%.0f °C", s.thermal.socMax))
                row("Battery", String(format: "%.0f °C", s.thermal.battery))
                row("SSD", String(format: "%.0f °C", s.thermal.ssd))
                ForEach(Array(s.thermal.fans.enumerated()), id: \.offset) { i, f in row("Fan \(i + 1)", f.actual < 1 ? "Off" : String(format: "%.0f rpm", f.actual)) }
                if !s.thermal.fans.isEmpty, FanController.shared.ready { FanModes(store: .shared) }
            case .power:
                row("Battery", "\(ports.battery.percent)% · \(ports.battery.charging ? "charging" : (ports.battery.external ? "plugged in" : "on battery"))")
                row("System power", String(format: "%.1f W", s.thermal.systemWatts))
                row("Health", String(format: "%.0f%% · %d cycles", ports.battery.health, ports.battery.cycles))
            case .disk:
                MeterBar(value: s.diskTotal > 0 ? 1 - s.diskFree / s.diskTotal : 0, track: .secondary.opacity(0.18))
                row("Free", "\(Bytes.text(s.diskFree)) of \(Bytes.text(s.diskTotal))")
                AppTable(sort: .disk, count: 5, quit: false)
            }
        }
        .font(.system(size: 12))
    }
    private func row(_ label: String, _ value: String) -> some View { HStack { Text(label).foregroundStyle(.secondary); Spacer(); Text(value).monospacedDigit() } }
}

/// Every chosen stat at a glance, for the single item.
struct StatTogether: View {
    @ObservedObject private var s = StatsSampler.shared
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                ForEach(StatKind.allCases.filter(ConfigStore.shared.config.menuBar.stats.contains)) { k in
                    let f = StatFace.now(k)
                    VStack(alignment: .leading, spacing: 3) {
                        Label(k.label, systemImage: k.symbol).font(.system(size: 10, weight: .semibold)).foregroundStyle(.secondary)
                        if f.twoLines { Text(f.value + "  " + f.label).font(.system(size: 12, weight: .bold)).frame(height: 22) } else { Text(f.value).font(.giant(17)) }
                        MeterBar(value: f.share, track: .secondary.opacity(0.18)).opacity(f.twoLines ? 0 : 1)
                    }
                    .monospacedDigit().lineLimit(1).padding(9).background(RoundedRectangle(cornerRadius: corner(10), style: .continuous).fill(.secondary.opacity(0.1)))
                }
            }
            AppTable(sort: .cpu, count: 5, quit: false)
        }
    }
}

// MARK: - Page

struct StatsPage: View {
    @ObservedObject var store: ConfigStore
    let go: (Page) -> Void
    @ObservedObject private var s = StatsSampler.shared
    @ObservedObject private var net = NetworkLab.shared
    @ObservedObject private var ports = PortMonitor.shared
    @ObservedObject private var disks = DiskMonitor.shared
    @State private var sort = AppLoad.Sort.cpu

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                HStack(alignment: .top, spacing: 14) {
                    card("Processor", "cpu", Dawn.tangerine, String(format: "%.0f%%", s.cpu * 100), String(format: "You %.0f%% · System %.0f%% · Load %.2f", s.userShare * 100, s.systemShare * 100, s.load[0])) {
                        Sparkline(values: s.cpuHistory, range: 0...1).frame(height: 78)
                        CoreBars(cores: s.cores).frame(height: 44)
                    }
                    card("Memory", "memorychip", s.memPressure > 0.5 ? Dawn.red : Dawn.amber, StatsSampler.bytes(s.memUsed), "of \(StatsSampler.bytes(s.memTotal)) · Swap \(StatsSampler.bytes(s.swapUsed))") {
                        Sparkline(values: s.memHistory, range: 0...1, color: Dawn.amber).frame(height: 60)
                        MemoryBar()
                    }
                }
                HStack(alignment: .top, spacing: 14) {
                    small("Graphics", "cube.transparent", String(format: "%.0f%%", s.gpu * 100), StatsSampler.bytes(s.gpuMemory) + " in use") { Sparkline(values: s.gpuHistory, range: 0...1, color: Dawn.amber) }
                    small("Network", "arrow.up.arrow.down", NetworkLab.rate(net.down), "Up \(NetworkLab.rate(net.up))") { Sparkline(values: net.downHistory, color: Dawn.sky) }
                    small("Disk", "internaldrive", Bytes.text(s.diskFree), "free · " + NetworkLab.rate(disks.disks.reduce(0) { $0 + $1.read + $1.write })) { Sparkline(values: s.diskHistory, color: Dawn.cream) }
                    Button { go(.fans) } label: {
                        small("Heat & fans", "thermometer.medium", s.thermal.soc > 0 ? String(format: "%.0f°", s.thermal.soc) : "–", fanLine) { Sparkline(values: s.heatHistory, range: 20...105, color: Dawn.tangerine) }
                    }.buttonStyle(.plain)
                }
                VStack(spacing: 12) {
                    HStack {
                        Text("Apps").font(.system(size: 16, weight: .heavy).width(.expanded))
                        Text("\(s.processCount) processes · up \(uptime)").font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.55))
                        Spacer()
                        Picker("Sort", selection: $sort) { ForEach(AppLoad.Sort.allCases) { Text($0.rawValue).tag($0) } }.pickerStyle(.segmented).labelsHidden().fixedSize()
                    }
                    AppTable(sort: sort, count: 9)
                }
                .padding(18).foregroundStyle(.white).slab(24).environment(\.colorScheme, .dark)
                HStack(spacing: 10) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Tell me when").font(.system(size: 14, weight: .heavy).width(.expanded))
                        alert("The processor stays above", $store.config.menuBar.alerts.cpu, $store.config.menuBar.alerts.cpuLevel, 50...100, "%")
                        Toggle("Memory is almost full", isOn: $store.config.menuBar.alerts.memory)
                        alert("The disk has less than", $store.config.menuBar.alerts.disk, $store.config.menuBar.alerts.diskLevel, 5...100, " GB")
                    }
                    .toggleStyle(.switch).controlSize(.small)
                    Spacer()
                    Button("Menu bar stats") { go(.menuBar) }.buttonStyle(InkPill())
                }
                .foregroundStyle(Dawn.text).padding(18).background(RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill(Dawn.row))
            }
            .padding(24)
        }
        .live({ s.retain(); s.retainProcesses(); net.retain(); disks.retain() }, { s.releaseProcesses(); s.release(); net.release(); disks.release() })
    }

    private var fanLine: String { s.thermal.fans.isEmpty ? String(format: "%.0f W", s.thermal.systemWatts) : s.thermal.fans.allSatisfy { $0.actual < 1 } ? "Fans off" : "Fans " + s.thermal.fans.map { "\(Int($0.actual))" }.joined(separator: " / ") }
    private var uptime: String { let m = Int(ProcessInfo.processInfo.systemUptime) / 60; return m >= 1440 ? "\(m / 1440) d \(m % 1440 / 60) h" : m >= 60 ? "\(m / 60) h \(m % 60) min" : "\(m) min" }

    private func alert(_ title: String, _ on: Binding<Bool>, _ level: Binding<Double>, _ range: ClosedRange<Double>, _ unit: String) -> some View {
        HStack { Toggle(title, isOn: on); Stepper("\(Int(level.wrappedValue))\(unit)", value: level, in: range, step: 5).monospacedDigit().disabled(!on.wrappedValue) }
    }
    private func head(_ title: String, _ symbol: String, _ tint: Color) -> some View { HStack(spacing: 8) { Image(systemName: symbol).font(.system(size: 13, weight: .bold)).foregroundStyle(tint); Text(title).font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.faint(0.65)) } }
    private func card<V: View>(_ title: String, _ symbol: String, _ tint: Color, _ value: String, _ line: String, @ViewBuilder _ v: () -> V) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            head(title, symbol, tint)
            HStack(alignment: .firstTextBaseline, spacing: 10) { Text(value).font(.giant(38)).monospacedDigit().contentTransition(.numericText()).fixedSize(); Text(line).font(.system(size: 12, weight: .medium)).foregroundStyle(.white.faint(0.6)).lineLimit(1).minimumScaleFactor(0.7) }
            v()
        }
        .padding(18).frame(maxWidth: .infinity, minHeight: 252, alignment: .topLeading).foregroundStyle(.white).slab(24).environment(\.colorScheme, .dark)
    }
    private func small<V: View>(_ title: String, _ symbol: String, _ value: String, _ line: String, @ViewBuilder _ v: () -> V) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            head(title, symbol, Dawn.amber)
            Text(value).font(.giant(24)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.5)
            v().frame(height: 40)
            Text(line).font(.system(size: 11)).foregroundStyle(.white.faint(0.6)).lineLimit(1)
        }
        .padding(16).frame(maxWidth: .infinity, alignment: .topLeading).foregroundStyle(.white).slab(24).environment(\.colorScheme, .dark).contentShape(Rectangle())
    }
}
