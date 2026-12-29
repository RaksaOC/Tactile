import AppKit
import Combine
import IOKit
import SwiftUI

struct Drive: Identifiable, Equatable { let id: String; let url: URL, name: String, format: String, total: Int64, free: Int64, out: Bool }

/// What an NVMe drive says about its own health.
struct DriveHealth: Equatable {
    var warning = 0, heat = 0, spare = 100, used = 0, written = 0.0, read = 0.0, cycles = 0, hours = 0, unsafe = 0, errors = 0
    init?(_ b: [UInt8]) {
        guard b.count >= 176, b[1] != 0 || b[2] != 0 else { return nil }
        func big(_ o: Int) -> Double { (0..<16).reversed().reduce(0) { $0 * 256 + Double(b[o + $1]) } }
        warning = Int(b[0]); heat = Int(b[1]) + Int(b[2]) * 256 - 273; spare = Int(b[3]); used = Int(b[5])
        read = big(32) * 512_000; written = big(48) * 512_000; cycles = Int(min(big(112), 1e12)); hours = Int(min(big(128), 1e12)); unsafe = Int(min(big(144), 1e12)); errors = Int(min(big(160), 1e12))
    }
    var left: Int { max(0, 100 - used) }
    var word: String { warning != 0 || errors > 0 || spare < 10 ? "Make a backup now" : left < 15 ? "Getting old" : left < 50 ? "Middle-aged" : "Healthy" }

    /// Asks the internal drive through the same plug-in macOS uses. Read only.
    static func read() -> DriveHealth? {
        // Apple's own drives answer at the block device, others at the controller
        for name in ["IOEmbeddedNVMeBlockDevice", "IONVMeBlockStorageDevice", "IONVMeController"] {
            var it: io_iterator_t = 0
            guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching(name), &it) == KERN_SUCCESS else { continue }
            defer { IOObjectRelease(it) }
            while case let s = IOIteratorNext(it), s != 0 { defer { IOObjectRelease(s) }; if let h = ask(s) { return h } }
        }
        return nil
    }
    private static func ask(_ s: io_service_t) -> DriveHealth? {
        let type = CFUUIDCreateFromString(nil, "AA0FA6F9-C2D6-457F-B10B-59A13253292F" as CFString), plug = CFUUIDCreateFromString(nil, "C244E858-109C-11D4-91D4-0050E4C6426F" as CFString), face = CFUUIDCreateFromString(nil, "CCD1DB19-FD9A-4DAF-BF95-12454B230AB6" as CFString)
        var p: UnsafeMutablePointer<UnsafeMutablePointer<IOCFPlugInInterface>?>?, score: Int32 = 0
        guard IOCreatePlugInInterfaceForService(s, type, plug, &p, &score) == KERN_SUCCESS, let p, let q = p.pointee?.pointee.QueryInterface else { return nil }
        defer { IODestroyPlugInInterface(p) }
        var o: LPVOID?; guard q(p, CFUUIDGetUUIDBytes(face), &o) == S_OK, let o else { return nil }
        // reserved, QueryInterface, AddRef, Release, two short numbers, then SMARTReadData
        let table = o.assumingMemoryBound(to: UnsafeRawPointer.self).pointee
        typealias Read = @convention(c) (UnsafeMutableRawPointer, UnsafeMutableRawPointer) -> IOReturn
        typealias Done = @convention(c) (UnsafeMutableRawPointer) -> UInt32
        defer { _ = unsafeBitCast(table.load(fromByteOffset: 24, as: UnsafeRawPointer.self), to: Done.self)(o) }
        var b = [UInt8](repeating: 0, count: 512)
        let r = b.withUnsafeMutableBytes { unsafeBitCast(table.load(fromByteOffset: 40, as: UnsafeRawPointer.self), to: Read.self)(o, $0.baseAddress!) }
        return r == kIOReturnSuccess ? DriveHealth(b) : nil
    }
}

final class Drives: ObservableObject {
    static let shared = Drives()
    @Published private(set) var list: [Drive] = []
    @Published private(set) var health: DriveHealth?
    @Published private(set) var speed: [String: (write: Double, read: Double)] = [:]
    @Published private(set) var check: [String: String] = [:]
    @Published private(set) var busy: String?
    private var bag = Set<AnyCancellable>(), shut = false

    func start() {
        let ws = NSWorkspace.shared.notificationCenter
        for n in [NSWorkspace.didMountNotification, NSWorkspace.didUnmountNotification] { ws.addObserver(forName: n, object: nil, queue: .main) { [weak self] _ in self?.look() } }
        ws.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in if ConfigStore.shared.config.tools.ejectOnSleep { self?.ejectAll(quiet: true) } }
        ConfigStore.shared.$config.map(\.tools.ejectOnLid).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in
            guard on, !ConfigStore.pretend else { LidAngleSensor.shared.unobserve("eject"); return }
            LidAngleSensor.shared.observe("eject") { a in DispatchQueue.main.async { guard let self else { return }; if a < 12, !self.shut { self.shut = true; self.ejectAll(quiet: true) } else if a > 25 { self.shut = false } } }; LidAngleSensor.shared.start()
        }.store(in: &bag)
        look()
    }
    func look() {
        guard !ConfigStore.pretend else { return }
        let k: Set<URLResourceKey> = [.volumeIsEjectableKey, .volumeIsRemovableKey, .volumeIsInternalKey, .volumeNameKey, .volumeLocalizedFormatDescriptionKey, .volumeTotalCapacityKey, .volumeAvailableCapacityKey, .volumeIsBrowsableKey]
        list = (FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: Array(k), options: .skipHiddenVolumes) ?? []).compactMap { u in
            guard let v = try? u.resourceValues(forKeys: k), v.volumeIsBrowsable != false else { return nil }
            return Drive(id: u.path, url: u, name: v.volumeName ?? u.lastPathComponent, format: v.volumeLocalizedFormatDescription ?? "", total: Int64(v.volumeTotalCapacity ?? 0), free: Int64(v.volumeAvailableCapacity ?? 0), out: v.volumeIsEjectable == true || v.volumeIsRemovable == true || (v.volumeIsInternal == false && u.path != "/"))
        }
    }
    func ejectAll(quiet: Bool = false) {
        guard !ConfigStore.pretend else { return }
        look(); let l = list.filter(\.out); if l.isEmpty { if !quiet { toast("eject", "Nothing to eject") }; return }
        var left = l.count, bad: [String] = []
        for d in l { eject(d) { e in left -= 1; if e != nil { bad.append(d.name) }; if left == 0 { toast(bad.isEmpty ? "eject.fill" : "exclamationmark.triangle.fill", bad.isEmpty ? "Safe to unplug" : "Still in use: " + bad.joined(separator: ", ")) } } }
    }
    func eject(_ d: Drive, _ done: @escaping (Error?) -> Void) { FileManager.default.unmountVolume(at: d.url, options: [.allPartitionsAndEjectDisk, .withoutUI]) { e in DispatchQueue.main.async { self.look(); done(e) } } }

    // MARK: Doctor

    func examine() { guard !ConfigStore.pretend else { return }; look(); DispatchQueue.global(qos: .userInitiated).async { let h = DriveHealth.read(); DispatchQueue.main.async { self.health = h } } }
    /// Writes and reads one file, past macOS's memory. The file is gone afterwards.
    static func measure(_ folder: URL, megabytes: Int = 256) -> (write: Double, read: Double)? {
        let u = folder.appendingPathComponent(".tactile-speed-\(UUID().uuidString)"), block = 4 << 20, n = megabytes / 4
        var mem: UnsafeMutableRawPointer?; guard posix_memalign(&mem, 16384, block) == 0, let mem else { return nil }
        defer { free(mem); unlink(u.path) }; arc4random_buf(mem, block)
        let f = open(u.path, O_RDWR | O_CREAT | O_EXCL, 0o600); guard f >= 0 else { return nil }; defer { Darwin.close(f) }
        _ = fcntl(f, F_NOCACHE, 1)
        var t = CACurrentMediaTime(); for _ in 0..<n where Darwin.write(f, mem, block) != block { return nil }; fsync(f); let w = Double(n * block) / (CACurrentMediaTime() - t)
        lseek(f, 0, SEEK_SET); t = CACurrentMediaTime(); for _ in 0..<n where Darwin.read(f, mem, block) != block { return nil }
        return (w, Double(n * block) / (CACurrentMediaTime() - t))
    }
    func time(_ d: Drive) {
        guard busy == nil, !ConfigStore.pretend else { return }
        guard d.free > 600_000_000 else { check[d.id] = "Too full to test"; return }
        busy = d.id; let folder = d.url.path == "/" ? FileManager.default.temporaryDirectory : d.url
        DispatchQueue.global(qos: .userInitiated).async { let r = Self.measure(folder); DispatchQueue.main.async { self.busy = nil; if let r { self.speed[d.id] = r } else { self.check[d.id] = "Can't write to it" } } }
    }
    /// macOS's own check. Looks, repairs nothing.
    func verify(_ d: Drive) {
        guard busy == nil, !ConfigStore.pretend else { return }
        busy = d.id; check[d.id] = "Checking…"
        DispatchQueue.global(qos: .userInitiated).async { let r = AwakeHelper.run("/usr/sbin/diskutil", ["verifyVolume", d.url.path]); DispatchQueue.main.async { self.busy = nil; self.check[d.id] = r.0 == 0 ? "No problems found" : "Problems found. Open Disk Utility and run First Aid." } }
    }
    func demo() {
        list = [Drive(id: "/", url: URL(fileURLWithPath: "/"), name: "Macintosh HD", format: "APFS", total: 994_000_000_000, free: 312_000_000_000, out: false), Drive(id: "/Volumes/Films", url: URL(fileURLWithPath: "/Volumes/Films"), name: "Films", format: "ExFAT", total: 2_000_000_000_000, free: 640_000_000_000, out: true), Drive(id: "/Volumes/Backup", url: URL(fileURLWithPath: "/Volumes/Backup"), name: "Backup", format: "APFS", total: 1_000_000_000_000, free: 96_000_000_000, out: true)]
        var b = [UInt8](repeating: 0, count: 512); b[1] = 0x35; b[2] = 1; b[3] = 100; b[5] = 4; b[48] = 0; b[49] = 0; b[50] = 0x20; b[51] = 2; b[34] = 0x60; b[35] = 3; b[112] = 212; b[128] = 0x40; b[129] = 5; b[144] = 9; health = DriveHealth(b)
        speed = ["/": (5.1e9, 5.6e9), "/Volumes/Films": (1.42e8, 1.51e8)]; check = ["/Volumes/Films": "No problems found"]
    }
}
struct DrivesSections: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var d = Drives.shared
    var body: some View {
        Section("Eject everything") {
            HStack { Text(d.list.filter(\.out).isEmpty ? "Nothing plugged in" : d.list.filter(\.out).map(\.name).joined(separator: ", ")); Spacer(); Button("Eject all") { d.ejectAll() }.disabled(d.list.filter(\.out).isEmpty) }
            Toggle("When I close the lid", isOn: $store.config.tools.ejectOnLid); Toggle("Before the Mac sleeps", isOn: $store.config.tools.ejectOnSleep)
        }
        Section {
            if let h = d.health {
                HStack(spacing: 20) {
                    ZStack { Circle().stroke(Dawn.text.opacity(0.1), lineWidth: 8); Circle().trim(from: 0, to: Double(h.left) / 100).stroke(h.left < 15 ? Dawn.red : Dawn.tangerine, style: StrokeStyle(lineWidth: 8, lineCap: .round)).rotationEffect(.degrees(-90)); Text("\(h.left)%").font(.system(size: 18, weight: .heavy)) }.frame(width: 76, height: 76)
                    VStack(alignment: .leading, spacing: 3) { Text(h.word).font(.system(size: 17, weight: .bold)); Text("Built-in drive, life left").foregroundStyle(.secondary) }
                    Spacer()
                    Grid(alignment: .leading, horizontalSpacing: 18, verticalSpacing: 4) {
                        GridRow { fact("Written", Bytes.text(h.written)); fact("Heat", "\(h.heat)°") }
                        GridRow { fact("Powered on", "\(h.hours) h"); fact("Bad blocks", "\(h.errors)") }
                        GridRow { fact("Read", Bytes.text(h.read)); fact("Lost power", "\(h.unsafe)×") }
                    }
                }
                .padding(.vertical, 6)
            }
            ForEach(d.list) { v in
                HStack(spacing: 14) {
                    Image(systemName: v.out ? "externaldrive.fill" : "internaldrive.fill").font(.system(size: 22)).foregroundStyle(Dawn.tangerine).frame(width: 30)
                    VStack(alignment: .leading, spacing: 5) {
                        HStack { Text(v.name).fontWeight(.semibold); Text(v.format).font(.caption).foregroundStyle(.secondary) }
                        MeterBar(value: v.total > 0 ? 1 - Double(v.free) / Double(v.total) : 0, color: Dawn.tangerine, track: Dawn.text.opacity(0.1)).frame(height: 6)
                        HStack(spacing: 12) { Text("\(Bytes.text(Double(v.free))) free"); if let s = d.speed[v.id] { Text("Writes \(Bytes.text(s.write))/s, reads \(Bytes.text(s.read))/s") }; if let c = d.check[v.id] { Text(c) } }.font(.caption).foregroundStyle(.secondary)
                    }
                    if d.busy == v.id { ProgressView().controlSize(.small) } else { Button("Speed") { d.time(v) }.disabled(d.busy != nil); Button("Check") { d.verify(v) }.disabled(d.busy != nil) }
                    if v.out { Button { d.eject(v) { e in toast(e == nil ? "eject.fill" : "exclamationmark.triangle.fill", e == nil ? "\(v.name) is safe to unplug" : "\(v.name) is still in use") } } label: { Image(systemName: "eject.fill") }.help("Eject").accessibilityLabel("Eject \(v.name)") }
                }
            }
        } header: { Text("Drive doctor") }
        .onAppear { d.examine() }
    }
    private func fact(_ a: String, _ b: String) -> some View { HStack(spacing: 6) { Text(a).foregroundStyle(.secondary); Text(b).fontWeight(.semibold).monospacedDigit() }.font(.system(size: 12)) }
}
