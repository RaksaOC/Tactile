import AppKit
import CoreServices
import CryptoKit

/// One slice of the disk.
struct StorageGroup: Codable, Equatable, Identifiable {
    struct Item: Codable, Equatable { let name: String, path: String, bytes: Double }
    var id: String { name }
    let name: String, symbol: String
    var bytes: Double
    var top: [Item] = []
}

enum PileKind: String, Codable, CaseIterable, Identifiable {
    case large, duplicates, downloads, leftovers
    var id: String { rawValue }
    var label: String {
        switch self {
        case .large: return "Big files"
        case .duplicates: return "Duplicates"
        case .downloads: return "Old downloads"
        case .leftovers: return "Leftovers"
        }
    }
    var symbol: String {
        switch self {
        case .large: return "shippingbox.fill"
        case .duplicates: return "square.on.square"
        case .downloads: return "arrow.down.circle.fill"
        case .leftovers: return "sparkles"
        }
    }
    var blurb: String {
        switch self {
        case .large: return "100 MB and up"
        case .duplicates: return "Exact copies, one always stays"
        case .downloads: return "Untouched for two months"
        case .leftovers: return "Caches and builds that come back"
        }
    }
}

/// A file or folder that may go.
struct Candidate: Codable, Equatable, Identifiable {
    var id: String { path }
    let path: String
    let kind: PileKind
    /// What it takes on disk, and its length as a file.
    let bytes: Double, length: Int64
    let folder: Bool
    let modified: Date
    var opened: Date?
    /// The copy that stays, for duplicates.
    var original: String?
    var cloud = false
    var name: String { (path as NSString).lastPathComponent }
    var place: String { ((path as NSString).deletingLastPathComponent as NSString).abbreviatingWithTildeInPath }
}

struct StorageScan: Codable {
    var date = Date()
    var groups: [StorageGroup] = []
    var piles: [Candidate] = []
    /// Folders macOS did not let us read.
    var skipped = 0
    var fullAccess = false
}

/// Walks the disk. It only reads: nothing here moves or changes a file, and it never downloads one from iCloud.
final class StorageScanner {
    struct Options {
        var home = URL(fileURLWithPath: NSHomeDirectory())
        var apps = [URL(fileURLWithPath: "/Applications")]
        var fullAccess = StorageScanner.hasFullDiskAccess
        var large: Int64 = 100_000_000, duplicate: Int64 = 1_000_000, leftover: Int64 = 50_000_000, download: Int64 = 5_000_000
        var stale: TimeInterval = 60 * 86400
        var running = Set(NSWorkspace.shared.runningApplications.compactMap(\.bundleIdentifier))
    }

    /// Only readable with Full Disk Access, and asking does not raise a prompt.
    static var hasFullDiskAccess: Bool {
        let fd = open(NSHomeDirectory() + "/Library/Application Support/com.apple.TCC/TCC.db", O_RDONLY)
        if fd >= 0 { close(fd); return true }
        return false
    }

    private struct File { let path: String, length: Int64, bytes: Int64, inode: UInt64, modified: Date, created: Date }
    private struct Walk { var bytes: Int64 = 0, skipped = 0, large: [Candidate] = [], dupes: [File] = [], leftovers: [Candidate] = [], children: [String: Int64] = [:] }

    private let o: Options
    private let lock = NSLock()
    private var links = Set<UInt64>()
    private var stopped = false
    private(set) var files = 0
    var progress: ((String, Int) -> Void)?

    init(_ options: Options = Options()) { o = options }
    func cancel() { lock.withLock { stopped = true } }
    private var isStopped: Bool { lock.withLock { stopped } }

    /// Things that look like one file in Finder.
    private static let packages: Set<String> = ["app", "bundle", "framework", "plugin", "kext", "xcarchive", "xcodeproj", "xcworkspace", "playground", "photoslibrary", "photolibrary", "musiclibrary", "tvlibrary", "imovielibrary", "fcpbundle", "logicx", "band", "sparsebundle", "utm", "pvm", "vmwarevm", "rtfd", "pages", "numbers", "key", "sketch", "lrdata", "lrlibrary", "aplibrary", "scriptd", "backupdb"]
    /// Libraries hold a life's worth of things: they are counted, never offered.
    private static let precious: Set<String> = ["photoslibrary", "photolibrary", "musiclibrary", "tvlibrary", "imovielibrary", "lrdata", "lrlibrary", "aplibrary", "backupdb"]
    private static let build: Set<String> = ["node_modules", ".build", "DerivedData"]

    func run() -> StorageScan? {
        let home = o.home.path, fm = FileManager.default
        var out = StorageScan(); out.fullAccess = o.fullAccess
        struct Job { let path: String, group: String, symbol: String, user: Bool }
        var jobs: [Job] = o.apps.map { Job(path: $0.path, group: "Apps", symbol: "square.grid.3x3.fill", user: false) }
        let known: [String: String] = ["Desktop": "menubar.dock.rectangle", "Documents": "doc.fill", "Downloads": "arrow.down.circle.fill", "Movies": "film.fill", "Music": "music.note", "Pictures": "photo.fill", "Development": "hammer.fill", "Developer": "hammer.fill"]
        for name in ((try? fm.contentsOfDirectory(atPath: home)) ?? []).sorted() {
            let p = home + "/" + name
            var st = stat(); guard lstat(p, &st) == 0, st.st_mode & S_IFMT == S_IFDIR else { continue }
            if name == "Library" { continue }
            if name == "Applications" { jobs.append(Job(path: p, group: "Apps", symbol: "square.grid.3x3.fill", user: false)) }
            else if name == ".Trash" { if o.fullAccess { jobs.append(Job(path: p, group: "Trash", symbol: "trash.fill", user: false)) } }
            else if name.hasPrefix(".") { jobs.append(Job(path: p, group: "Hidden tools", symbol: "terminal.fill", user: false)) }
            else { jobs.append(Job(path: p, group: known[name] == nil ? "Other folders" : name, symbol: known[name] ?? "folder.fill", user: true)) }
        }
        // reading these makes macOS ask about each app, so they wait for Full Disk Access
        let guarded: Set<String> = ["Containers", "Group Containers", "Mobile Documents", "CloudStorage", "Mail", "Messages", "Safari", "Calendars", "HomeKit", "Daemon Containers", "AddressBook"]
        for name in ((try? fm.contentsOfDirectory(atPath: home + "/Library")) ?? []).sorted() {
            if guarded.contains(name), !o.fullAccess { out.skipped += 1; continue }
            let (g, s): (String, String) = name == "Caches" ? ("Caches", "sparkles") : name == "Developer" ? ("Xcode", "hammer.fill") : ["Mobile Documents", "CloudStorage"].contains(name) ? ("Cloud files", "icloud.fill") : ("App data", "shippingbox.fill")
            jobs.append(Job(path: home + "/Library/" + name, group: g, symbol: s, user: false))
        }

        var results = [Walk?](repeating: nil, count: jobs.count)
        // biggest folders first would need the answer already; a shared queue of jobs is close enough
        DispatchQueue.concurrentPerform(iterations: jobs.count) { i in
            guard !isStopped else { return }
            let w = walk(jobs[i].path, user: jobs[i].user)
            lock.withLock { results[i] = w }
        }
        guard !isStopped else { return nil }

        var groups: [String: StorageGroup] = [:], large: [Candidate] = [], dupes: [File] = [], leftovers: [Candidate] = []
        for (job, w) in zip(jobs, results) {
            guard let w else { continue }
            var g = groups[job.group] ?? StorageGroup(name: job.group, symbol: job.symbol, bytes: 0)
            g.bytes += Double(w.bytes); out.skipped += w.skipped
            let single = ["Other folders", "Hidden tools", "App data"].contains(job.group)
            g.top += single ? [.init(name: (job.path as NSString).lastPathComponent, path: job.path, bytes: Double(w.bytes))]
                : w.children.map { .init(name: ($0.key as NSString).lastPathComponent, path: $0.key, bytes: Double($0.value)) }
            g.top = Array(g.top.sorted { $0.bytes > $1.bytes }.prefix(8))
            groups[job.group] = g
            large += w.large; dupes += w.dupes; leftovers += w.leftovers
        }
        progress?("Comparing copies", files)
        let twins = duplicates(dupes)
        guard !isStopped else { return nil }
        leftovers += caches()
        let old = downloads()

        // a file is in one pile only, and the copy that stays is in none
        var seen = Set(twins.compactMap(\.original))
        var piles: [Candidate] = []
        for list in [twins, leftovers, old, large] {
            for c in list.sorted(by: { $0.bytes > $1.bytes }) where seen.insert(c.path).inserted { piles.append(c) }
        }
        out.piles = piles.map { c in
            var c = c
            let url = URL(fileURLWithPath: c.path)
            c.opened = c.opened ?? Self.lastUsed(c.path)
            c.cloud = (try? url.resourceValues(forKeys: [.isUbiquitousItemKey]).isUbiquitousItem) ?? false
            return c
        }
        out.groups = groups.values.filter { $0.bytes > 1_000_000 }.sorted { $0.bytes > $1.bytes }
        return out
    }

    // MARK: walking

    private func walk(_ root: String, user: Bool) -> Walk {
        var w = Walk()
        guard let cs = strdup(root) else { return w }
        defer { free(cs) }
        var argv: [UnsafeMutablePointer<CChar>?] = [cs, nil]
        guard let fts = fts_open(&argv, FTS_PHYSICAL | FTS_NOCHDIR | FTS_XDEV, nil) else { w.skipped += 1; return w }
        defer { fts_close(fts) }
        // the package or build folder we are inside of, and the code repository
        var box: (path: String, level: Int, bytes: Int64, build: Bool, modified: Date)?
        var repo = Int.max, childBytes: Int64 = 0, n = 0

        while let e = fts_read(fts) {
            n += 1
            if n & 0x3FFF == 0 { report(root, n); n = 0; if isStopped { return w } }
            let info = Int32(e.pointee.fts_info), level = Int(e.pointee.fts_level)
            switch info {
            case FTS_D:
                let path = String(cString: e.pointee.fts_path), name = (path as NSString).lastPathComponent, ext = (name as NSString).pathExtension.lowercased()
                if level == 1 { childBytes = w.bytes }
                if !o.fullAccess, ext == "photoslibrary" || ext == "musiclibrary" || ext == "tvlibrary" || path.hasSuffix("/Music/Music") || path.hasSuffix("/Movies/TV") {
                    w.skipped += 1; fts_set(fts, e, FTS_SKIP); continue
                }
                if user, box == nil, level > 0 {
                    let st = e.pointee.fts_statp.pointee
                    if Self.build.contains(name) { box = (path, level, 0, true, Self.date(st.st_mtimespec)) }
                    else if Self.packages.contains(ext) { box = (path, level, 0, false, Self.date(st.st_mtimespec)) }
                }
                if user, box == nil, repo == .max, access(path + "/.git", F_OK) == 0 { repo = level }
            case FTS_DP:
                let path = String(cString: e.pointee.fts_path)
                if let b = box, b.path == path {
                    let ext = (path as NSString).pathExtension.lowercased()
                    if b.build { if b.bytes >= o.leftover, quiet(path) { w.leftovers.append(Candidate(path: path, kind: .leftovers, bytes: Double(b.bytes), length: 0, folder: true, modified: b.modified)) } }
                    else if b.bytes >= o.large, !Self.precious.contains(ext) { w.large.append(Candidate(path: path, kind: .large, bytes: Double(b.bytes), length: 0, folder: true, modified: b.modified)) }
                    box = nil
                }
                if level == repo { repo = .max }
                if level == 1 { let d = w.bytes - childBytes; if d > 1_000_000 { w.children[path] = d } }
            case FTS_F, FTS_DEFAULT:
                let st = e.pointee.fts_statp.pointee
                if st.st_nlink > 1, !lock.withLock({ links.insert(UInt64(st.st_ino)).inserted }) { continue }
                let bytes = Int64(st.st_blocks) * 512
                w.bytes += bytes
                box?.bytes += bytes
                if level == 1, bytes > 1_000_000 { w.children[String(cString: e.pointee.fts_path)] = bytes }
                // files that live in iCloud only take no room here, and reading one would download it
                guard user, box == nil, info == FTS_F, st.st_size >= o.duplicate, bytes > 0, st.st_flags & UInt32(SF_DATALESS) == 0 else { continue }
                let path = String(cString: e.pointee.fts_path)
                if path.contains("/.") { continue }
                if bytes >= o.large { w.large.append(Candidate(path: path, kind: .large, bytes: Double(bytes), length: st.st_size, folder: false, modified: Self.date(st.st_mtimespec))) }
                // twins inside a code project are there on purpose
                if repo == .max { w.dupes.append(File(path: path, length: st.st_size, bytes: bytes, inode: UInt64(st.st_ino), modified: Self.date(st.st_mtimespec), created: Self.date(st.st_birthtimespec))) }
            case FTS_DNR, FTS_ERR, FTS_NS: w.skipped += 1
            default: break
            }
        }
        report(root, n)
        return w
    }

    private func report(_ root: String, _ n: Int) {
        let total = lock.withLock { files += n; return files }
        progress?((root as NSString).lastPathComponent, total)
    }
    private static func date(_ t: timespec) -> Date { Date(timeIntervalSince1970: Double(t.tv_sec)) }

    /// Nobody has touched the project around a build folder for a while.
    private func quiet(_ path: String) -> Bool {
        let dir = (path as NSString).deletingLastPathComponent
        var newest = Date.distantPast
        for n in ((try? FileManager.default.contentsOfDirectory(atPath: dir)) ?? []) where dir + "/" + n != path && n != ".DS_Store" {
            var st = stat(); if lstat(dir + "/" + n, &st) == 0 { newest = max(newest, Self.date(st.st_mtimespec)) }
        }
        return Date().timeIntervalSince(newest) > o.stale / 2
    }

    // MARK: piles

    private func duplicates(_ all: [File]) -> [Candidate] {
        var out: [Candidate] = []
        let sizes = Dictionary(grouping: all, by: \.length).values.filter { $0.count > 1 }.sorted { $0[0].length > $1[0].length }
        for set in sizes {
            if isStopped { return [] }
            let heads = Dictionary(grouping: set) { Self.hash($0.path, full: false) ?? "" }
            for (h, list) in heads where !h.isEmpty && list.count > 1 {
                for (f, same) in Dictionary(grouping: list, by: { Self.hash($0.path, full: true) ?? "" }) where !f.isEmpty && same.count > 1 {
                    let ranked = same.sorted { a, b in let x = Self.untidy(a.path), y = Self.untidy(b.path); return x != y ? x < y : a.created != b.created ? a.created < b.created : a.path < b.path }
                    for c in ranked.dropFirst() {
                        // APFS copies share their blocks until one changes: throwing one away frees nothing
                        let own = Self.ownBytes(c.path) ?? c.bytes
                        guard own >= o.duplicate / 2 else { continue }
                        out.append(Candidate(path: c.path, kind: .duplicates, bytes: Double(min(own, c.bytes)), length: c.length, folder: false, modified: c.modified, original: ranked[0].path))
                    }
                }
            }
        }
        return out
    }
    /// The copy in a proper place, with a proper name, is the one to keep.
    private static func untidy(_ p: String) -> Int {
        let n = ((p as NSString).lastPathComponent as NSString).deletingPathExtension.lowercased()
        return (p.contains("/Downloads/") ? 2 : 0) + (p.contains("/Desktop/") ? 1 : 0) + (n.contains(" copy") || n.range(of: #"\(\d+\)$| \d$"#, options: .regularExpression) != nil ? 4 : 0)
    }

    static func hash(_ path: String, full: Bool) -> String? {
        guard let f = FileHandle(forReadingAtPath: path) else { return nil }
        defer { try? f.close() }
        _ = fcntl(f.fileDescriptor, F_NOCACHE, 1)
        var h = SHA256()
        do {
            if full { while let d = try autoreleasepool(invoking: { try f.read(upToCount: 4 << 20) }), !d.isEmpty { h.update(data: d) } }
            else {
                h.update(data: try f.read(upToCount: 65536) ?? Data())
                let end = try f.seekToEnd()
                if end > 131072 { try f.seek(toOffset: end - 65536); h.update(data: try f.read(upToCount: 65536) ?? Data()) }
            }
        } catch { return nil }
        return h.finalize().map { String(format: "%02x", $0) }.joined()
    }

    /// Bytes no other file shares.
    static func ownBytes(_ path: String) -> Int64? {
        var a = attrlist(); a.bitmapcount = UInt16(ATTR_BIT_MAP_COUNT); a.forkattr = UInt32(ATTR_CMNEXT_PRIVATESIZE)
        var buf = [UInt8](repeating: 0, count: 12)
        guard getattrlist(path, &a, &buf, buf.count, UInt32(FSOPT_ATTR_CMN_EXTENDED)) == 0 else { return nil }
        return buf.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 4, as: Int64.self) }
    }

    private func downloads() -> [Candidate] {
        let dir = o.home.appendingPathComponent("Downloads")
        let keys: Set<URLResourceKey> = [.isDirectoryKey, .contentModificationDateKey, .addedToDirectoryDateKey, .fileSizeKey]
        return ((try? FileManager.default.contentsOfDirectory(at: dir, includingPropertiesForKeys: Array(keys), options: .skipsHiddenFiles)) ?? []).compactMap { u in
            guard let v = try? u.resourceValues(forKeys: keys), !Self.precious.contains(u.pathExtension.lowercased()) else { return nil }
            var st = stat(); guard lstat(u.path, &st) == 0, st.st_flags & UInt32(SF_DATALESS) == 0, st.st_mode & S_IFMT != S_IFLNK else { return nil }
            let used = Self.lastUsed(u.path), touched = [v.contentModificationDate, v.addedToDirectoryDate, used].compactMap { $0 }.max() ?? Date()
            guard Date().timeIntervalSince(touched) > o.stale else { return nil }
            let folder = v.isDirectory ?? false, bytes = folder ? Self.weigh(u.path) : Int64(st.st_blocks) * 512
            guard bytes >= o.download else { return nil }
            return Candidate(path: u.path, kind: .downloads, bytes: Double(bytes), length: folder ? 0 : Int64(st.st_size), folder: folder, modified: v.contentModificationDate ?? touched, opened: used)
        }
    }

    /// Caches of apps that are not open. Apple's own look after themselves.
    private func caches() -> [Candidate] {
        let fm = FileManager.default, root = o.home.path + "/Library/Caches"
        var out: [Candidate] = []
        func add(_ dir: String, _ names: [String]) {
            for n in names where !n.hasPrefix(".") {
                var st = stat(); guard lstat(dir + "/" + n, &st) == 0, st.st_mode & S_IFMT == S_IFDIR else { continue }
                let b = Self.weigh(dir + "/" + n)
                if b >= o.leftover { out.append(Candidate(path: dir + "/" + n, kind: .leftovers, bytes: Double(b), length: 0, folder: true, modified: Self.date(st.st_mtimespec))) }
            }
        }
        add(root, ((try? fm.contentsOfDirectory(atPath: root)) ?? []).filter { n in
            !n.hasPrefix("com.apple.") && !o.running.contains { n == $0 || n.hasPrefix($0 + ".") } && !n.lowercased().contains("tactile")
                && !NSWorkspace.shared.runningApplications.contains { $0.localizedName?.lowercased() == n.lowercased() }
        })
        if !o.running.contains("com.apple.dt.Xcode") { let d = o.home.path + "/Library/Developer/Xcode/DerivedData"; add(d, (try? fm.contentsOfDirectory(atPath: d)) ?? []) }
        return out
    }

    static func weigh(_ path: String) -> Int64 {
        guard let cs = strdup(path) else { return 0 }
        defer { free(cs) }
        var argv: [UnsafeMutablePointer<CChar>?] = [cs, nil], sum: Int64 = 0
        guard let fts = fts_open(&argv, FTS_PHYSICAL | FTS_NOCHDIR | FTS_XDEV, nil) else { return 0 }
        defer { fts_close(fts) }
        while let e = fts_read(fts) { if Int32(e.pointee.fts_info) == FTS_F { sum += Int64(e.pointee.fts_statp.pointee.st_blocks) * 512 } }
        return sum
    }
    static func lastUsed(_ path: String) -> Date? {
        guard let i = MDItemCreate(nil, path as CFString) else { return nil }
        return MDItemCopyAttribute(i, kMDItemLastUsedDate) as? Date
    }
}

/// Moves what was binned to the Trash, and back. Every file is checked again first.
enum StorageBin {
    struct Moved: Equatable { let candidate: Candidate, from: URL, to: URL }
    struct Outcome { var moved: [Moved] = [], refused: [(Candidate, String)] = [] }

    /// Why a file may not go, or nil if it may.
    static func objection(_ c: Candidate, binned: Set<String>, home: String = NSHomeDirectory()) -> String? {
        let parts = c.path.split(separator: "/")
        let inside = c.path.hasPrefix(home + "/") ? c.path.dropFirst(home.count + 1).split(separator: "/") : []
        guard !inside.isEmpty, !parts.contains(".."), !(inside.count == 1 && c.folder) else { return "It is not something Tactile may move" }
        if inside[0] == "Library" { guard c.kind == .leftovers, inside.count >= 3, ["Caches", "Developer"].contains(inside[1]) else { return "It is not something Tactile may move" } }
        var st = stat()
        guard lstat(c.path, &st) == 0 else { return "It is already gone" }
        guard (st.st_mode & S_IFMT == S_IFDIR) == c.folder, st.st_mode & S_IFMT != S_IFLNK else { return "It changed since the scan" }
        if !c.folder, Int64(st.st_size) != c.length || abs(Double(st.st_mtimespec.tv_sec) - c.modified.timeIntervalSince1970) > 1 { return "It changed since the scan" }
        if c.kind == .duplicates {
            guard let o = c.original, !binned.contains(o) else { return "The other copy is in the bin too" }
            var so = stat()
            guard lstat(o, &so) == 0, so.st_mode & S_IFMT == S_IFREG, Int64(so.st_size) == c.length, so.st_ino != st.st_ino else { return "The other copy is gone, so this one stays" }
            guard let a = StorageScanner.hash(o, full: false), a == StorageScanner.hash(c.path, full: false) else { return "The other copy changed, so this one stays" }
        }
        return nil
    }

    static func trash(_ list: [Candidate], home: String = NSHomeDirectory()) -> Outcome {
        var out = Outcome()
        let paths = Set(list.map(\.path))
        for c in list {
            if let why = objection(c, binned: paths, home: home) { out.refused.append((c, why)); continue }
            var to: NSURL?
            do {
                try FileManager.default.trashItem(at: URL(fileURLWithPath: c.path), resultingItemURL: &to)
                if let to { out.moved.append(Moved(candidate: c, from: URL(fileURLWithPath: c.path), to: to as URL)) }
            } catch { out.refused.append((c, error.localizedDescription)) }
        }
        return out
    }

    /// Returns what could not go back.
    static func putBack(_ list: [Moved]) -> [Moved] {
        list.filter { m in
            guard !FileManager.default.fileExists(atPath: m.from.path) else { return true }
            do { try FileManager.default.moveItem(at: m.to, to: m.from); return false } catch { return true }
        }
    }
}

/// `--storagetest DIR`: builds a pretend home in DIR, scans it, and checks what may and may not go.
enum StorageTest {
    static func run(_ dir: String) -> Int32 {
        let fm = FileManager.default, home = URL(fileURLWithPath: dir).appendingPathComponent("home-\(getpid())")
        var bad: Int32 = 0
        func ok(_ what: String, _ v: Bool) { print((v ? "ok    " : "FAIL  ") + what); if !v { bad += 1 } }
        func put(_ p: String, _ mb: Int, _ seed: UInt8, age: Double = 0) {
            let u = home.appendingPathComponent(p); try? fm.createDirectory(at: u.deletingLastPathComponent(), withIntermediateDirectories: true)
            var d = Data(count: mb << 20); d.withUnsafeMutableBytes { b in for i in stride(from: 0, to: b.count, by: 512) { b[i] = seed &+ UInt8(truncatingIfNeeded: i >> 9) } }
            try? d.write(to: u); let t = Date().addingTimeInterval(-age * 86400); try? fm.setAttributes([.modificationDate: t, .creationDate: t], ofItemAtPath: u.path)
        }
        defer { try? fm.removeItem(at: home) }
        put("Movies/big.mov", 12, 1); put("Movies/Holiday.photoslibrary/originals/a.jpg", 12, 2); put("Documents/Report.pdf", 3, 3, age: 9); put("Downloads/Report (1).pdf", 3, 3); put("Desktop/Report copy.pdf", 3, 3)
        put("Documents/almost.pdf", 3, 3); do { let h = try FileHandle(forWritingTo: home.appendingPathComponent("Documents/almost.pdf")); try h.seek(toOffset: 1_500_000); try h.write(contentsOf: Data([99])); try h.close() } catch {}
        put("Code/.git/x", 1, 9); put("Code/a.bin", 3, 4); put("Code/b.bin", 3, 4)
        put("Old/node_modules/x/lib.js", 7, 5); put("Old/package.json", 0, 0, age: 90); put("New/node_modules/x/lib.js", 7, 6); put("New/package.json", 0, 0)
        put("Library/Caches/some.app/data", 8, 7); put("Library/Caches/com.apple.x/data", 8, 7); put("Library/Caches/open.app/data", 8, 7); put("Library/Mail/m", 12, 7); put("Documents/Tool.app/Contents/x", 12, 8)
        put("Movies/original.mov", 4, 11); clonefile(home.path + "/Movies/original.mov", home.path + "/Movies/clone.mov", 0)
        link(home.path + "/Movies/big.mov", home.path + "/Movies/hard.mov"); symlink(home.path + "/Movies", home.path + "/Documents/loop")
        var o = StorageScanner.Options(); o.home = home; o.apps = []; o.fullAccess = false; o.large = 10 << 20; o.leftover = 5 << 20; o.running = ["open.app"]
        guard let r = StorageScanner(o).run() else { print("FAIL  no result"); return 1 }
        func pile(_ k: PileKind) -> Set<String> { Set(r.piles.filter { $0.kind == k }.map { String($0.path.dropFirst(home.path.count + 1)) }) }
        ok("big files: \(pile(.large).sorted())", pile(.large).contains("Documents/Tool.app") && pile(.large).filter { $0.hasPrefix("Movies/") }.count == 1 && pile(.large).count == 2)
        ok("libraries are never offered", !r.piles.contains { $0.path.contains("photoslibrary") })
        ok("duplicates: \(pile(.duplicates).sorted())", pile(.duplicates) == ["Downloads/Report (1).pdf", "Desktop/Report copy.pdf"])
        ok("the tidy copy stays", r.piles.filter { $0.kind == .duplicates }.allSatisfy { $0.original?.hasSuffix("Documents/Report.pdf") == true })
        ok("one different byte is not a duplicate", !r.piles.contains { $0.path.hasSuffix("almost.pdf") })
        ok("twins in a code project are left alone", !r.piles.contains { $0.path.contains("/Code/") })
        ok("clones that free nothing are left alone", !r.piles.contains { $0.path.hasSuffix("clone.mov") || $0.path.hasSuffix("original.mov") })
        ok("leftovers: \(pile(.leftovers).sorted())", pile(.leftovers) == ["Old/node_modules", "Library/Caches/some.app"])
        ok("mail waits for Full Disk Access", !r.groups.contains { $0.top.contains { $0.name == "Mail" } } && r.skipped > 0)
        let sum = r.groups.reduce(0) { $0 + $1.bytes } / 1_048_576; ok(String(format: "hard links and links count once (%.0f MB)", sum), sum > 86 && sum < 96)
        // the rules at the moment of moving
        let two = r.piles.filter { $0.kind == .duplicates }, orig = two[0].original!
        func why(_ c: Candidate, _ also: [String] = []) -> String? { StorageBin.objection(c, binned: Set(also + [c.path]), home: home.path) }
        ok("a duplicate may go", why(two[0]) == nil)
        ok("not when its twin is in the bin too", why(two[0], [orig]) != nil)
        let big = r.piles.first { $0.kind == .large && !$0.folder }!
        ok("a big file may go", why(big) == nil)
        for p in ["/etc/hosts", home.path, home.path + "/Documents", home.path + "/Library/Mail", home.path + "/Library/Caches", home.path + "/Movies/../../x"] {
            ok("never \(p.replacingOccurrences(of: home.path, with: "~"))", why(Candidate(path: p, kind: .leftovers, bytes: 1, length: 0, folder: true, modified: Date())) != nil)
        }
        put("Movies/big.mov", 11, 1); put("Movies/hard.mov", 11, 1); ok("not when it changed since the scan", why(big) != nil)
        // to the Trash and back, for real
        let go = StorageBin.trash([two[0]], home: home.path)
        ok("moved to the Trash", go.moved.count == 1 && !fm.fileExists(atPath: two[0].path) && fm.fileExists(atPath: go.moved.first?.to.path ?? "/x"))
        ok("and put back", StorageBin.putBack(go.moved).isEmpty && fm.fileExists(atPath: two[0].path) && !fm.fileExists(atPath: go.moved.first?.to.path ?? "/x"))
        put("Documents/Report.pdf", 2, 3); ok("not when the other copy changed", why(two[0]) != nil)
        print(bad == 0 ? "all good" : "\(bad) failed")
        return bad
    }
}
