import AppKit
import Combine
import CoreBluetooth
import SwiftUI

// MARK: - Who is on my Wi-Fi

struct Neighbour: Identifiable, Equatable {
    var id: String { key.isEmpty ? (mac.isEmpty ? ip : mac) : key }
    let ip: String, mac: String; var name = "", kind = "", isNew = false
    /// What it is remembered by. macOS 27 keeps hardware addresses to itself, so there it is the name it gives, or its address.
    var key = ""
}

final class HomeNetwork: ObservableObject {
    static let shared = HomeNetwork()
    @Published private(set) var people: [Neighbour] = []
    @Published private(set) var busy = false
    @Published private(set) var note: String?
    private var timer: Timer?, bag = Set<AnyCancellable>()

    func start() { ConfigStore.shared.$config.map(\.tools.watchWifi).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in self?.timer?.invalidate(); self?.timer = on && !ConfigStore.pretend ? Timer.scheduledTimer(withTimeInterval: 600, repeats: true) { _ in self?.scan(quiet: true) } : nil }.store(in: &bag) }

    /// `? (192.168.1.7) at 3c:22:fb:1:2:3 on en0 ifscope [ethernet]`
    static func arp(_ s: String, on card: String? = nil) -> [Neighbour] {
        s.split(separator: "\n").compactMap { l in
            let w = l.split(separator: " ").map(String.init); guard w.count > 5, w[2] == "at", w[3].contains(":"), w[1].hasPrefix("("), card == nil || w[5] == card else { return nil }
            let m = w[3].split(separator: ":").map { $0.count == 1 ? "0" + $0 : String($0) }.joined(separator: ":").lowercased(), ip = String(w[1].dropFirst().dropLast())
            guard m.count == 17, m != "ff:ff:ff:ff:ff:ff", let first = UInt8(m.prefix(2), radix: 16), first & 1 == 0 else { return nil }
            return Neighbour(ip: ip, mac: m)
        }
    }
    /// A made-up address: phones and laptops use one per network.
    static func hidden(_ mac: String) -> Bool { (UInt8(mac.prefix(2), radix: 16) ?? 0) & 2 != 0 }
    /// Every other address of a small network. Never more than 254.
    static func range(_ ip: String) -> [String] { let p = ip.split(separator: "."); guard p.count == 4 else { return [] }; return (1...254).map { p.prefix(3).joined(separator: ".") + ".\($0)" }.filter { $0 != ip } }
    static func symbol(_ n: String) -> String {
        let l = n.lowercased()
        for (w, s) in [("iphone", "iphone"), ("ipad", "ipad"), ("macbook", "laptopcomputer"), ("imac", "desktopcomputer"), ("mac", "macmini.fill"), ("watch", "applewatch"), ("tv", "tv.fill"), ("homepod", "homepod.fill"), ("printer", "printer.fill"), ("epson", "printer.fill"), ("canon", "printer.fill"), ("hp", "printer.fill"), ("router", "wifi.router.fill"), ("android", "smartphone"), ("galaxy", "smartphone"), ("pixel", "smartphone"), ("camera", "web.camera.fill"), ("playstation", "gamecontroller.fill"), ("xbox", "gamecontroller.fill")] where l.contains(w) { return s }
        return "questionmark.circle.fill"
    }
    private static func own() -> (ip: String, card: String)? {
        var a: UnsafeMutablePointer<ifaddrs>?; guard getifaddrs(&a) == 0 else { return nil }; defer { freeifaddrs(a) }
        var found: [(String, String)] = [], p = a
        while let i = p { defer { p = i.pointee.ifa_next }
            let n = String(cString: i.pointee.ifa_name); guard n.hasPrefix("en"), let s = i.pointee.ifa_addr, s.pointee.sa_family == UInt8(AF_INET), i.pointee.ifa_flags & UInt32(IFF_UP) != 0 else { continue }
            var h = [CChar](repeating: 0, count: Int(NI_MAXHOST)); getnameinfo(s, socklen_t(s.pointee.sa_len), &h, socklen_t(h.count), nil, 0, NI_NUMERICHOST); let ip = String(cString: h); if !ip.hasPrefix("169.254") { found.append((ip, n)) } }
        return found.min { $0.1 < $1.1 }
    }
    static func name(_ ip: String) -> String? {
        var s = sockaddr_in(); s.sin_family = sa_family_t(AF_INET); s.sin_len = UInt8(MemoryLayout<sockaddr_in>.size); inet_pton(AF_INET, ip, &s.sin_addr)
        var h = [CChar](repeating: 0, count: Int(NI_MAXHOST))
        let r = withUnsafePointer(to: &s) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getnameinfo($0, socklen_t(MemoryLayout<sockaddr_in>.size), &h, socklen_t(h.count), nil, 0, NI_NAMEREQD) } }
        return r == 0 ? String(cString: h) : nil
    }
    /// Everyone who answers an echo, on a socket that needs no special rights.
    static func echo(_ ips: [String]) -> Set<String> {
        let f = socket(AF_INET, SOCK_DGRAM, IPPROTO_ICMP); guard f >= 0 else { return [] }; defer { Darwin.close(f) }
        var got = Set<String>(); let want = Set(ips)
        func listen(_ seconds: Double) {
            let end = CACurrentMediaTime() + seconds
            while CACurrentMediaTime() < end {
                var p = pollfd(fd: f, events: Int16(POLLIN), revents: 0); guard poll(&p, 1, 60) > 0 else { continue }
                var from = sockaddr_in(), n = socklen_t(MemoryLayout<sockaddr_in>.size), b = [UInt8](repeating: 0, count: 256), t = [CChar](repeating: 0, count: Int(INET_ADDRSTRLEN))
                let r = withUnsafeMutablePointer(to: &from) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { recvfrom(f, &b, b.count, 0, $0, &n) } }
                guard r > 0, inet_ntop(AF_INET, &from.sin_addr, &t, socklen_t(t.count)) != nil else { continue }
                let ip = String(cString: t); if want.contains(ip) { got.insert(ip) }
            }
        }
        for _ in 0..<2 { // sleeping phones miss the first one
            for (i, ip) in ips.enumerated() where !got.contains(ip) {
                var s = sockaddr_in(); s.sin_family = sa_family_t(AF_INET); s.sin_len = UInt8(MemoryLayout<sockaddr_in>.size); inet_pton(AF_INET, ip, &s.sin_addr)
                var m: [UInt8] = [8, 0, 0, 0, 0x54, 0x61, 0, UInt8(i & 0xFF)], sum = 0; for k in stride(from: 0, to: 8, by: 2) { sum += Int(m[k]) << 8 | Int(m[k + 1]) }
                sum = (sum >> 16) + (sum & 0xFFFF); let c = ~sum & 0xFFFF; m[2] = UInt8(c >> 8); m[3] = UInt8(c & 0xFF)
                _ = withUnsafePointer(to: &s) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { sendto(f, m, 8, 0, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) } }
                if i % 64 == 63 { listen(0.05) }
            }
            listen(1.2)
        }
        return got
    }
    func scan(quiet: Bool = false) {
        guard !busy, !ConfigStore.pretend else { return }
        busy = true; note = nil
        DispatchQueue.global(qos: .userInitiated).async {
            guard let me = Self.own() else { DispatchQueue.main.async { self.busy = false; self.note = "Not on a network" }; return }
            // one empty packet to each address makes the Mac ask who has it
            let f = socket(AF_INET, SOCK_DGRAM, 0); var one: UInt8 = 0
            for ip in Self.range(me.ip) { var s = sockaddr_in(); s.sin_family = sa_family_t(AF_INET); s.sin_len = UInt8(MemoryLayout<sockaddr_in>.size); s.sin_port = UInt16(9).bigEndian; inet_pton(AF_INET, ip, &s.sin_addr); _ = withUnsafePointer(to: &s) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { sendto(f, &one, 1, 0, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) } }; usleep(2500) }
            Darwin.close(f); let heard = Self.echo(Self.range(me.ip))
            var l = Self.arp(AwakeHelper.run("/usr/sbin/arp", ["-an"]).1, on: me.card); l += heard.subtracting(l.map(\.ip)).map { Neighbour(ip: $0, mac: "") }
            let gate = AwakeHelper.run("/sbin/route", ["-n", "get", "default"]).1.split(separator: "\n").first { $0.contains("gateway:") }?.split(separator: " ").last.map(String.init)
            let lock = NSLock(); var names: [String: String] = [:]
            DispatchQueue.concurrentPerform(iterations: l.count) { i in if let n = Self.name(l[i].ip) { lock.lock(); names[l[i].ip] = n.replacingOccurrences(of: ".local", with: "").replacingOccurrences(of: "-", with: " "); lock.unlock() } }
            for i in l.indices { l[i].name = l[i].ip == gate ? "Router" : names[l[i].ip] ?? ""; l[i].kind = l[i].ip == gate ? "" : !l[i].mac.isEmpty && Self.hidden(l[i].mac) ? "Hides its real address" : ""; l[i].key = !l[i].mac.isEmpty ? l[i].mac : names[l[i].ip].map { "name:" + $0 } ?? "ip:" + l[i].ip }
            l.sort { $0.ip.compare($1.ip, options: .numeric) == .orderedAscending }
            DispatchQueue.main.async { self.busy = false; self.got(l, quiet) }
        }
    }
    private func got(_ l: [Neighbour], _ quiet: Bool) {
        let known = ConfigStore.shared.config.tools.knownDevices, first = known.isEmpty
        people = l.map { var n = $0; n.isNew = !first && known[n.id] == nil; if let k = known[n.id], !k.isEmpty { n.name = k }; return n }
        let new = people.filter(\.isNew)
        if first { for n in l { ConfigStore.shared.config.tools.knownDevices[n.id] = n.name } }
        else if ConfigStore.shared.config.tools.watchWifi, quiet, let n = new.first { toast("wifi.exclamationmark", new.count == 1 ? "New on your Wi‑Fi: \(n.name.isEmpty ? n.ip : n.name)" : "\(new.count) new devices on your Wi‑Fi"); for n in new { ConfigStore.shared.config.tools.knownDevices[n.id] = n.name } }
        if l.count <= 1 { note = "Nobody answered. If macOS asks, allow Tactile to find devices on the local network." }
    }
    func rename(_ n: Neighbour, _ s: String) { ConfigStore.shared.config.tools.knownDevices[n.id] = s; if let i = people.firstIndex(where: { $0.id == n.id }) { people[i].name = s; people[i].isNew = false } }
    func demo() { people = [("192.168.1.1", "Router", "", false), ("192.168.1.12", "Kitchen TV", "", false), ("192.168.1.14", "Study iPhone", "Hides its real address", false), ("192.168.1.20", "Printer", "", false), ("192.168.1.31", "", "Hides its real address", true)].enumerated().map { i, n in Neighbour(ip: n.0, mac: "02:00:00:00:00:0\(i)", name: n.1, kind: n.2, isNew: n.3) } }
}

// MARK: - What an app sends

final class AppTraffic: ObservableObject {
    static let shared = AppTraffic()
    struct App: Identifiable { let id: String, name: String, path: String?, up: Double, down: Double; var pids: [Int32]; var upNow = 0.0 }
    struct Place: Identifiable, Equatable { let id: String; var name: String, port: String, count: Int }
    @Published private(set) var apps: [App] = []
    @Published var picked: String?
    @Published private(set) var places: [Place] = []
    private var timer: Timer?, users = 0, busy = false, last: [String: (Double, Double)] = [:], names: [String: String] = [:]
    func retain() { users += 1; guard timer == nil, !ConfigStore.pretend else { return }; ask(); timer = Timer.scheduledTimer(withTimeInterval: 4, repeats: true) { [weak self] _ in self?.ask() } }
    func release() { users = max(0, users - 1); if users == 0 { timer?.invalidate(); timer = nil; last = [:] } }
    /// lsof's `n` lines: `192.168.1.5:51234->17.57.146.20:443`
    static func parse(_ s: String) -> [(ip: String, port: String)] {
        s.split(separator: "\n").compactMap { l in
            guard l.hasPrefix("n"), let r = l.range(of: "->") else { return nil }
            let t = l[r.upperBound...]; guard let c = t.lastIndex(of: ":") else { return nil }
            let ip = t[..<c].trimmingCharacters(in: CharacterSet(charactersIn: "[]")); return ip == "127.0.0.1" || ip == "::1" ? nil : (ip, String(t[t.index(after: c)...]))
        }
    }
    private func ask() {
        guard !busy else { return }; busy = true; let pick = picked, pids = apps.first { $0.id == pick }?.pids ?? []
        DispatchQueue.global(qos: .utility).async {
            var g: [String: App] = [:]
            for r in NetByApp.parse(AwakeHelper.run("/usr/bin/nettop", ["-P", "-L", "1", "-x", "-n", "-J", "bytes_in,bytes_out"]).1) where r.up + r.down > 0 { let h = AppLoad.home(r.pid, r.name), o = g[h.id]; g[h.id] = App(id: h.id, name: h.name, path: h.path, up: (o?.up ?? 0) + r.up, down: (o?.down ?? 0) + r.down, pids: (o?.pids ?? []) + [r.pid]) }
            var p: [Place] = []
            if !pids.isEmpty { for x in Self.parse(AwakeHelper.run("/usr/sbin/lsof", ["-nP", "-i", "-a", "-p", pids.map(String.init).joined(separator: ","), "-Fn"]).1) { let k = x.ip; if let i = p.firstIndex(where: { $0.id == k }) { p[i].count += 1 } else { p.append(Place(id: k, name: "", port: x.port, count: 1)) } } }
            for q in p.prefix(30) where self.names[q.id] == nil { let n = Self.place(q.id); DispatchQueue.main.async { self.names[q.id] = n } }
            let now = CACurrentMediaTime()
            DispatchQueue.main.async {
                self.busy = false; guard self.users > 0 else { return }
                self.apps = g.values.map { var a = $0; if let l = self.last[a.id] { a.upNow = max(0, a.up - l.0) / max(now - l.1, 0.5) }; return a }.sorted { $0.up > $1.up }
                self.last = g.mapValues { ($0.up, now) }
                if self.picked == pick { self.places = p.map { var q = $0; q.name = self.names[$0.id] ?? ""; return q }.sorted { $0.count > $1.count } }
            }
        }
    }
    private static func place(_ ip: String) -> String { guard !ip.contains(":"), let n = HomeNetwork.name(ip) else { return "" }; return n.split(separator: ".").suffix(3).joined(separator: ".") }
    func pick(_ id: String?) { picked = id; places = []; if !ConfigStore.pretend { ask() } }
    func demo() {
        func p(_ n: String) -> String? { let a = "/System/Applications/\(n).app"; return FileManager.default.fileExists(atPath: a) ? a : nil }
        apps = [App(id: "a", name: "Photos", path: p("Photos"), up: 2.4e9, down: 3.1e8, pids: [], upNow: 1.9e6), App(id: "b", name: "Mail", path: p("Mail"), up: 8.8e7, down: 4.2e8, pids: [], upNow: 12_000), App(id: "c", name: "Music", path: p("Music"), up: 1.2e7, down: 1.9e9, pids: [], upNow: 0), App(id: "d", name: "Weather", path: p("Weather"), up: 9.1e5, down: 6.2e6, pids: [], upNow: 0)]
        picked = "a"; places = [Place(id: "203.0.113.20", name: "upload.example.com", port: "443", count: 6), Place(id: "203.0.113.41", name: "sync.example.com", port: "443", count: 2), Place(id: "198.51.100.7", name: "", port: "5223", count: 1)]
    }
}

struct NetworkExtraSections: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var n = HomeNetwork.shared
    @ObservedObject private var a = AppTraffic.shared
    var body: some View {
        Section {
            HStack { Text(n.people.isEmpty ? "Who's here?" : "\(n.people.count) devices").fontWeight(.semibold); Spacer(); if n.busy { ProgressView().controlSize(.small) }; Button(n.busy ? "Looking…" : "Look around") { n.scan() }.disabled(n.busy) }
            ForEach(n.people) { p in
                HStack(spacing: 12) {
                    Image(systemName: p.name == "Router" ? "wifi.router.fill" : HomeNetwork.symbol(p.name)).font(.system(size: 17)).foregroundStyle(p.isNew ? Dawn.red : Dawn.tangerine).frame(width: 26)
                    TextField("", text: Binding(get: { p.name }, set: { n.rename(p, $0) }), prompt: Text("Name it")).textFieldStyle(.plain).labelsHidden().fontWeight(.semibold)
                    if p.isNew { Text("New").font(.system(size: 11, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 8).padding(.vertical, 3).background(Capsule().fill(Dawn.red)) }
                    Text(p.kind).font(.caption).foregroundStyle(.secondary); Text(p.ip).font(.system(size: 12).monospacedDigit()).foregroundStyle(.secondary).frame(width: 104, alignment: .trailing)
                }
            }
            if let t = n.note { Text(t).foregroundStyle(.secondary) }
            Toggle("Tell me when someone new joins", isOn: $store.config.tools.watchWifi)
        } header: { Text("Who's on my Wi‑Fi") }
        Section {
            if a.apps.isEmpty { Text("Listening…").foregroundStyle(.secondary) }
            ForEach(a.apps.prefix(a.picked == nil ? 10 : 14)) { p in
                VStack(alignment: .leading, spacing: 8) {
                    Button { a.pick(a.picked == p.id ? nil : p.id) } label: {
                        HStack(spacing: 10) {
                            if let f = p.path { Image(nsImage: NSWorkspace.shared.icon(forFile: f)).resizable().frame(width: 24, height: 24) } else { Image(systemName: "gearshape.fill").frame(width: 24) }
                            Text(p.name).fontWeight(.semibold); Spacer()
                            if p.upNow > 500 { Label("\(Bytes.text(p.upNow))/s", systemImage: "arrow.up").foregroundStyle(Dawn.tangerine) }
                            Text("sent \(Bytes.text(p.up))").monospacedDigit().frame(width: 120, alignment: .trailing); Text("got \(Bytes.text(p.down))").monospacedDigit().foregroundStyle(.secondary).frame(width: 120, alignment: .trailing)
                            Image(systemName: "chevron.right").rotationEffect(.degrees(a.picked == p.id ? 90 : 0)).foregroundStyle(.secondary)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    if a.picked == p.id {
                        if a.places.isEmpty { Text("Not connected to anything right now").font(.callout).foregroundStyle(.secondary).padding(.leading, 34) }
                        ForEach(a.places.prefix(20)) { q in HStack { Text(q.name.isEmpty ? q.id : q.name).textSelection(.enabled); Spacer(); Text(q.port == "443" ? "encrypted" : "port \(q.port)").foregroundStyle(q.port == "80" ? Dawn.red : .secondary); Text("\(q.count)×").monospacedDigit().foregroundStyle(.secondary).frame(width: 36, alignment: .trailing) }.font(.system(size: 12)).padding(.leading, 34) }
                    }
                }
            }
        } header: { Text("What is this app sending?") }
        .live({ a.retain() }, { a.release() })
    }
}

// MARK: - Lost AirPods

/// What AirPods say to everyone nearby, a few times a second.
struct PodSignal: Equatable {
    let model: String, left: Int?, right: Int?, box: Int?
    static let models: [UInt16: String] = [0x0220: "AirPods", 0x0F20: "AirPods 2", 0x1320: "AirPods 3", 0x1920: "AirPods 4", 0x1B20: "AirPods 4", 0x0E20: "AirPods Pro", 0x1420: "AirPods Pro 2", 0x2420: "AirPods Pro 2", 0x2720: "AirPods Pro 3", 0x0A20: "AirPods Max", 0x1F20: "AirPods Max", 0x0520: "BeatsX", 0x0B20: "Powerbeats Pro", 0x1120: "Beats Studio Buds", 0x1720: "Beats Studio Pro", 0x0C20: "Beats Solo Pro", 0x1220: "Beats Fit Pro"]
    init?(_ d: [UInt8]) {
        guard d.count >= 11, d[0] == 0x4C, d[1] == 0, d[2] == 0x07, d[3] == 0x19 else { return nil }
        model = Self.models[UInt16(d[5]) << 8 | UInt16(d[6])] ?? "Headphones"
        func pct(_ n: UInt8) -> Int? { n <= 10 ? Int(n) * 10 : nil }
        let flip = d[7] & 0x20 == 0, a = pct(d[8] >> 4), b = pct(d[8] & 15); left = flip ? a : b; right = flip ? b : a; box = pct(d[9] & 15)
    }
}
final class PodFinder: NSObject, ObservableObject, CBCentralManagerDelegate {
    static let shared = PodFinder()
    struct Found: Identifiable, Equatable { let id: UUID; var signal: PodSignal, rssi: Double, seen: Double }
    @Published private(set) var on = false
    @Published private(set) var list: [Found] = []
    @Published var chosen: UUID?
    @Published var sound = true
    @Published private(set) var note: String?
    private var central: CBCentralManager?, tick: Timer?, next = 0.0
    /// 0 is far away, 1 is right here.
    static func near(_ rssi: Double) -> Double { min(1, max(0, (rssi + 92) / 52)) }
    static func word(_ n: Double) -> String { n > 0.85 ? "Right here" : n > 0.65 ? "Hot" : n > 0.45 ? "Warm" : n > 0.25 ? "Cool" : "Cold" }
    func toggle() { on ? stop() : begin() }
    func begin() { guard !on, !ConfigStore.pretend else { return }; on = true; list = []; note = nil; central = CBCentralManager(delegate: self, queue: .main)
        let t = Timer(timeInterval: 0.05, repeats: true) { [weak self] _ in self?.beat() }; RunLoop.main.add(t, forMode: .common); tick = t }
    func stop() { on = false; central?.stopScan(); central = nil; tick?.invalidate(); tick = nil }
    func centralManagerDidUpdateState(_ c: CBCentralManager) {
        switch c.state { case .poweredOn: c.scanForPeripherals(withServices: nil, options: [CBCentralManagerScanOptionAllowDuplicatesKey: true]); case .unauthorized: note = "Allow Bluetooth for Tactile in System Settings"; case .poweredOff: note = "Bluetooth is off"; default: break }
    }
    func centralManager(_ c: CBCentralManager, didDiscover p: CBPeripheral, advertisementData a: [String: Any], rssi: NSNumber) {
        guard let d = a[CBAdvertisementDataManufacturerDataKey] as? Data, let s = PodSignal([UInt8](d)), rssi.doubleValue < 0 else { return }
        let now = CACurrentMediaTime()
        if let i = list.firstIndex(where: { $0.id == p.identifier }) { list[i].signal = s; list[i].rssi = list[i].rssi * 0.75 + rssi.doubleValue * 0.25; list[i].seen = now } else { list.append(Found(id: p.identifier, signal: s, rssi: rssi.doubleValue, seen: now)) }
        if chosen == nil { chosen = p.identifier }
    }
    private func beat() {
        let now = CACurrentMediaTime(); if list.contains(where: { now - $0.seen > 12 }) { list.removeAll { now - $0.seen > 12 }; if !list.contains(where: { $0.id == chosen }) { chosen = list.first?.id } }
        guard sound, now > next, let f = list.first(where: { $0.id == chosen }) else { return }
        let n = Self.near(f.rssi); next = now + 1.1 - n * 0.98; SoundEngine.shared.tone(420 + 900 * n, seconds: 0.05, volume: 0.22); if n > 0.65 { Haptics.weak() }
    }
    func demo() { on = true; let a = UUID(); chosen = a; list = [Found(id: a, signal: PodSignal([0x4C, 0, 7, 0x19, 1, 0x14, 0x20, 0x2B, 0x98, 0x06, 0])!, rssi: -55, seen: CACurrentMediaTime() + 1e6), Found(id: UUID(), signal: PodSignal([0x4C, 0, 7, 0x19, 1, 0x13, 0x20, 0x2B, 0x44, 0x03, 0])!, rssi: -84, seen: CACurrentMediaTime() + 1e6)] }
}
struct PodFinderSection: View {
    @ObservedObject private var f = PodFinder.shared
    var body: some View {
        Section {
            HStack { Text(f.on ? "Walk around slowly" : "Find AirPods that are nearby").fontWeight(.semibold); Spacer(); if f.on { Toggle("Sound", isOn: $f.sound).toggleStyle(.checkbox) }; Button(f.on ? "Stop" : "Start looking") { f.toggle() } }
            if let n = f.note { Text(n).foregroundStyle(Dawn.red) }
            if f.on, let c = f.list.first(where: { $0.id == f.chosen }) {
                let n = PodFinder.near(c.rssi)
                HStack(spacing: 24) {
                    ZStack { ForEach(0..<4, id: \.self) { i in Circle().stroke(Dawn.tangerine.opacity(n > Double(3 - i) * 0.24 ? 0.9 - Double(i) * 0.18 : 0.12), lineWidth: 5).frame(width: 50 + CGFloat(i) * 32) }; Image(systemName: c.signal.model.contains("Max") ? "airpods.max" : c.signal.model.contains("Pro") ? "airpods.pro" : "airpods").font(.system(size: 22, weight: .bold)) }.frame(width: 160, height: 160).animation(.easeOut(duration: 0.3), value: n)
                    VStack(alignment: .leading, spacing: 6) { Text(PodFinder.word(n)).font(.giant(34)); Text(c.signal.model).fontWeight(.semibold); HStack(spacing: 12) { if let l = c.signal.left { Text("L \(l)%") }; if let r = c.signal.right { Text("R \(r)%") }; if let b = c.signal.box { Text("Case \(b)%") } }.foregroundStyle(.secondary) }
                }
                .padding(.vertical, 6)
            } else if f.on { Text("Nothing heard yet. They have to be awake: out of the case, or with its lid open.").foregroundStyle(.secondary) }
            if f.list.count > 1 { ForEach(f.list) { l in Button { f.chosen = l.id } label: { HStack { Image(systemName: f.chosen == l.id ? "largecircle.fill.circle" : "circle"); Text(l.signal.model); Spacer(); MeterBar(value: PodFinder.near(l.rssi), color: Dawn.tangerine, track: Dawn.text.opacity(0.1)).frame(width: 120, height: 6) }.contentShape(Rectangle()) }.buttonStyle(.plain) } }
        } header: { Text("Lost AirPods") }
        .onDisappear { f.stop() }
    }
}
