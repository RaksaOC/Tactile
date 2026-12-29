import AppKit
import SwiftUI

/// Finds what an app left around the Library.
enum Leftovers {
    struct Item: Identifiable, Equatable { var id: String { url.path }; let url: URL, size: Int64; let sure: Bool }
    static let places = ["Application Support", "Caches", "Preferences", "Preferences/ByHost", "Containers", "Group Containers", "Logs", "Saved Application State", "HTTPStorages", "WebKit", "LaunchAgents", "Application Scripts", "Cookies"]
    /// Does this name belong to the app? `true`: by its identifier. `false`: only by its name, so look twice.
    static func match(_ file: String, id: String, name: String) -> Bool? {
        let f = file.lowercased(), i = id.lowercased()
        if i.split(separator: ".").count >= 2, i.count >= 6 {
            if f == i || f.hasPrefix(i + ".") { return true }
            // group containers: TEAM.com.example.app or group.com.example.app
            if let d = f.firstIndex(of: "."), f[f.index(after: d)...] == i || f[f.index(after: d)...].hasPrefix(i + ".") { return true }
        }
        let n = name.lowercased(); return n.count >= 4 && (f == n || f == n + ".log" || f == n + ".plist") ? false : nil
    }
    static func size(_ u: URL) -> Int64 {
        var n: Int64 = 0; let k: Set<URLResourceKey> = [.totalFileAllocatedSizeKey, .fileAllocatedSizeKey]
        func one(_ x: URL) { if let v = try? x.resourceValues(forKeys: k) { n += Int64(v.totalFileAllocatedSize ?? v.fileAllocatedSize ?? 0) } }
        one(u); if let e = FileManager.default.enumerator(at: u, includingPropertiesForKeys: Array(k)) { for case let x as URL in e { one(x) } }; return n
    }
    static func find(id: String, name: String, library: URL) -> [Item] {
        places.flatMap { p -> [Item] in let d = library.appendingPathComponent(p); return ((try? FileManager.default.contentsOfDirectory(at: d, includingPropertiesForKeys: nil)) ?? []).compactMap { u in match(u.lastPathComponent, id: id, name: name).map { Item(url: u, size: size(u), sure: $0) } } }.filter { !["ByHost"].contains($0.url.lastPathComponent) }.sorted { ($0.sure ? 1 : 0, $0.size) > ($1.sure ? 1 : 0, $1.size) }
    }
}
final class Uninstaller: ObservableObject {
    static let shared = Uninstaller()
    struct App: Identifiable, Equatable { let id: String, name: String, bundle: String, used: Date?; var size: Int64? }
    @Published private(set) var apps: [App] = []
    @Published private(set) var picked: App?
    @Published private(set) var left: [Leftovers.Item] = []
    @Published var ticked = Set<String>()
    @Published private(set) var looking = false
    @Published private(set) var note: String?
    @Published private(set) var gone: [(from: URL, to: URL)] = []
    static func allowed(_ path: String, _ bundle: String) -> Bool { !path.hasPrefix("/System/") && !bundle.lowercased().hasPrefix("com.apple.") && bundle != Bundle.main.bundleIdentifier && !bundle.isEmpty }
    static func used(_ path: String) -> Date? { MDItemCreate(nil, path as CFString).flatMap { MDItemCopyAttribute($0, kMDItemLastUsedDate) as? Date } }
    func load() {
        guard !ConfigStore.pretend else { return }
        DispatchQueue.global(qos: .userInitiated).async {
            let l = LaunchCatalog.findApps().compactMap { i -> App? in guard let p = i.path, let b = Bundle(path: p)?.bundleIdentifier, Self.allowed(p, b) else { return nil }; return App(id: p, name: i.title, bundle: b, used: Self.used(p)) }.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
            DispatchQueue.main.async { self.apps = l }
            for a in l { let s = Leftovers.size(URL(fileURLWithPath: a.id)); DispatchQueue.main.async { if let i = self.apps.firstIndex(where: { $0.id == a.id }) { self.apps[i].size = s } } }
        }
    }
    func pick(_ a: App?) {
        picked = a; left = []; ticked = []; note = nil; guard let a, !ConfigStore.pretend else { return }
        looking = true
        DispatchQueue.global(qos: .userInitiated).async {
            let l = Leftovers.find(id: a.bundle, name: a.name, library: FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask)[0])
            DispatchQueue.main.async { guard self.picked == a else { return }; self.looking = false; self.left = l; self.ticked = Set([a.id] + l.filter(\.sure).map(\.id)) }
        }
    }
    /// Everything goes to the Trash, and can come back.
    func remove() {
        guard let a = picked, !ConfigStore.pretend else { return }
        if let r = NSWorkspace.shared.runningApplications.first(where: { $0.bundleURL?.path == a.id }) { r.terminate(); note = "\(a.name) is closing. Press again in a moment."; return }
        let urls = ([URL(fileURLWithPath: a.id)] + left.map(\.url)).filter { ticked.contains($0.path) }; guard !urls.isEmpty else { return }
        NSWorkspace.shared.recycle(urls) { new, e in DispatchQueue.main.async {
            self.gone = new.map { ($0.key, $0.value) }
            if new.isEmpty { self.note = e?.localizedDescription ?? "Nothing was moved"; return }
            self.note = new.count < urls.count ? "\(new.count) of \(urls.count) moved. macOS kept the rest." : "\(a.name) is in the Trash with \(new.count - (new[URL(fileURLWithPath: a.id)] == nil ? 0 : 1)) leftovers"
            self.picked = nil; self.left = []; self.load(); Haptics.strong()
        } }
    }
    func putBack() {
        var n = 0; for g in gone where !FileManager.default.fileExists(atPath: g.from.path) { if (try? FileManager.default.moveItem(at: g.to, to: g.from)) != nil { n += 1 } }
        note = "\(n) put back"; gone = []; load()
    }
    func demo() {
        func a(_ n: String, _ s: Double, _ d: Double) -> App { App(id: "/Applications/\(n).app", name: n, bundle: "com.example.\(n.lowercased())", used: Date().addingTimeInterval(-86400 * d), size: Int64(s)) }
        apps = [a("Atlas", 4.1e8, 2), a("Drumkit", 2.3e9, 260), a("Moodboard", 1.8e8, 41), a("Orbit", 9.6e8, 5), a("Quill", 7.4e7, 190)]; picked = apps[1]
        let h = URL(fileURLWithPath: "/Users/you/Library"); left = [("Application Support/com.example.drumkit", 8.8e8, true), ("Caches/com.example.drumkit", 3.1e8, true), ("Containers/com.example.drumkit", 4.4e7, true), ("Preferences/com.example.drumkit.plist", 8192, true), ("Application Support/Drumkit", 1.2e6, false)].map { Leftovers.Item(url: h.appendingPathComponent($0.0), size: Int64($0.1), sure: $0.2) }
        ticked = Set([apps[1].id] + left.filter(\.sure).map(\.id))
    }
}
struct UninstallPage: View {
    @ObservedObject private var u = Uninstaller.shared
    @State private var find = ""
    @State private var sort = 0
    var body: some View {
        let l = u.apps.filter { find.isEmpty || $0.name.localizedCaseInsensitiveContains(find) }.sorted { sort == 1 ? ($0.size ?? 0) > ($1.size ?? 0) : sort == 2 ? ($0.used ?? .distantPast) < ($1.used ?? .distantPast) : false || $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        PageForm(heroHeight: 110) {
            if let p = u.picked {
                let all = ([p.id] + u.left.map(\.id)).filter(u.ticked.contains), s = u.left.filter { u.ticked.contains($0.id) }.reduce(0) { $0 + $1.size } + (u.ticked.contains(p.id) ? p.size ?? 0 : 0)
                HStack(spacing: 18) {
                    icon(p.id, 64); VStack(alignment: .leading) { Text(p.name).font(.giant(26)); Text("\(Bytes.text(Double(s))) in \(all.count) places").foregroundStyle(.white.faint(0.7)) }
                    Spacer(); HeroButton(title: "Back", symbol: "chevron.left") { u.pick(nil) }; HeroButton(title: "Move to Trash", symbol: "trash.fill", main: true) { u.remove() }
                }
            } else { HeroLine(title: "Remove an app and all it left", line: "Everything goes to the Trash first.") { if !u.gone.isEmpty { HeroButton(title: "Put back", symbol: "arrow.uturn.backward", main: true) { u.putBack() } } } }
        } content: {
            if let n = u.note { Section { Text(n) } }
            if let p = u.picked {
                Section("Look it over") {
                    line(p.id, "The app", p.id, p.size ?? 0, true)
                    if u.looking { ProgressView().controlSize(.small) }
                    ForEach(u.left) { i in line(i.id, i.url.deletingLastPathComponent().lastPathComponent, i.url.lastPathComponent, i.size, i.sure) }
                    if !u.looking, u.left.isEmpty { Text("It left nothing else").foregroundStyle(.secondary) }
                }
            } else {
                Section { HStack { TextField("Find", text: $find, prompt: Text("Find an app")).labelsHidden(); Picker("Sort", selection: $sort) { Text("Name").tag(0); Text("Size").tag(1); Text("Not used").tag(2) }.pickerStyle(.segmented).fixedSize().labelsHidden() } }
                Section { ForEach(l) { a in Button { u.pick(a) } label: { HStack(spacing: 12) { icon(a.id, 30); Text(a.name).fontWeight(.semibold); Spacer(); if let d = a.used { Text(d, format: .relative(presentation: .named)).foregroundStyle(.secondary) }; Text(a.size.map { Bytes.text(Double($0)) } ?? "…").monospacedDigit().frame(width: 90, alignment: .trailing); Image(systemName: "chevron.right").foregroundStyle(.secondary) }.contentShape(Rectangle()) }.buttonStyle(.plain) } }
            }
        }
        .onAppear { if u.apps.isEmpty { u.load() } }
    }
    private func icon(_ p: String, _ s: CGFloat) -> some View { Image(nsImage: FileManager.default.fileExists(atPath: p) ? NSWorkspace.shared.icon(forFile: p) : NSWorkspace.shared.icon(for: .applicationBundle)).resizable().frame(width: s, height: s) }
    private func line(_ id: String, _ place: String, _ name: String, _ size: Int64, _ sure: Bool) -> some View {
        Toggle(isOn: Binding(get: { u.ticked.contains(id) }, set: { if $0 { u.ticked.insert(id) } else { u.ticked.remove(id) } })) {
            HStack { VStack(alignment: .leading, spacing: 1) { Text(name).lineLimit(1).truncationMode(.middle); Text(sure ? place : "\(place) · same name, look twice").font(.caption).foregroundStyle(sure ? Color.secondary : Dawn.red) }; Spacer(); Text(Bytes.text(Double(size))).monospacedDigit().foregroundStyle(.secondary) }
        }
        .toggleStyle(.checkbox)
    }
}
