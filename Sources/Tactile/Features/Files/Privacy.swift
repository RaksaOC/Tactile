import AppKit
import SQLite3
import SwiftUI

/// The things an app can be allowed to do.
enum Grant: String, CaseIterable, Identifiable {
    case camera, microphone, screen, accessibility, keys, disk, files, contacts, calendar, photos, automation, bluetooth
    var id: String { rawValue }
    var label: String { switch self { case .screen: return "Record the screen"; case .accessibility: return "Control the Mac"; case .keys: return "See every key"; case .disk: return "Read the whole disk"; case .files: return "Desktop, Documents, Downloads"; case .automation: return "Control other apps"; default: return rawValue.capitalized } }
    var symbol: String { switch self { case .camera: return "camera.fill"; case .microphone: return "mic.fill"; case .screen: return "rectangle.dashed.badge.record"; case .accessibility: return "accessibility"; case .keys: return "keyboard.fill"; case .disk: return "internaldrive.fill"; case .files: return "folder.fill"; case .contacts: return "person.crop.circle.fill"; case .calendar: return "calendar"; case .photos: return "photo.fill"; case .automation: return "gearshape.2.fill"; case .bluetooth: return "dot.radiowaves.left.and.right" } }
    var strong: Bool { [.screen, .accessibility, .keys, .disk].contains(self) }
    var services: [String] {
        switch self {
        case .camera: return ["kTCCServiceCamera"]; case .microphone: return ["kTCCServiceMicrophone"]; case .screen: return ["kTCCServiceScreenCapture"]; case .accessibility: return ["kTCCServiceAccessibility", "kTCCServicePostEvent"]; case .keys: return ["kTCCServiceListenEvent"]; case .disk: return ["kTCCServiceSystemPolicyAllFiles"]
        case .files: return ["kTCCServiceSystemPolicyDesktopFolder", "kTCCServiceSystemPolicyDocumentsFolder", "kTCCServiceSystemPolicyDownloadsFolder", "kTCCServiceSystemPolicyRemovableVolumes"]; case .contacts: return ["kTCCServiceAddressBook"]; case .calendar: return ["kTCCServiceCalendar", "kTCCServiceReminders"]; case .photos: return ["kTCCServicePhotos"]; case .automation: return ["kTCCServiceAppleEvents"]; case .bluetooth: return ["kTCCServiceBluetoothAlways"]
        }
    }
    /// What an app has to say in its own papers before it may ask.
    var asks: [String] { switch self { case .camera: return ["NSCameraUsageDescription"]; case .microphone: return ["NSMicrophoneUsageDescription"]; case .contacts: return ["NSContactsUsageDescription"]; case .calendar: return ["NSCalendarsUsageDescription", "NSCalendarsFullAccessUsageDescription", "NSRemindersUsageDescription"]; case .photos: return ["NSPhotoLibraryUsageDescription"]; case .automation: return ["NSAppleEventsUsageDescription"]; case .bluetooth: return ["NSBluetoothAlwaysUsageDescription"]; case .files: return ["NSDocumentsFolderUsageDescription", "NSDesktopFolderUsageDescription", "NSDownloadsFolderUsageDescription"]; default: return [] } }
    var pane: String { switch self { case .camera: return "Privacy_Camera"; case .microphone: return "Privacy_Microphone"; case .screen: return "Privacy_ScreenCapture"; case .accessibility: return "Privacy_Accessibility"; case .keys: return "Privacy_ListenEvent"; case .disk: return "Privacy_AllFiles"; case .files: return "Privacy_FilesAndFolders"; case .contacts: return "Privacy_Contacts"; case .calendar: return "Privacy_Calendars"; case .photos: return "Privacy_Photos"; case .automation: return "Privacy_Automation"; case .bluetooth: return "Privacy_Bluetooth" } }
    func open() { NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?\(pane)")!) }
}
final class PrivacyCheck: ObservableObject {
    static let shared = PrivacyCheck()
    struct Holder: Identifiable, Equatable { let id: String, name: String, path: String?, used: Date?; var stale: Bool { used.map { Date().timeIntervalSince($0) > 86400 * 90 } ?? false } }
    @Published private(set) var held: [Grant: [Holder]] = [:]
    @Published private(set) var exact = false
    @Published private(set) var ready = false

    /// Rows of macOS's own list. nil when Tactile may not read it.
    static func rows(_ file: String) -> [(service: String, client: String, kind: Int, ok: Bool)]? {
        var db: OpaquePointer?; defer { sqlite3_close(db) }
        guard sqlite3_open_v2(file, &db, SQLITE_OPEN_READONLY, nil) == SQLITE_OK else { return nil }
        var q: OpaquePointer?; guard sqlite3_prepare_v2(db, "SELECT service, client, client_type, auth_value FROM access", -1, &q, nil) == SQLITE_OK else { return nil }; defer { sqlite3_finalize(q) }
        var l: [(String, String, Int, Bool)] = []; while sqlite3_step(q) == SQLITE_ROW { if let a = sqlite3_column_text(q, 0), let b = sqlite3_column_text(q, 1) { l.append((String(cString: a), String(cString: b), Int(sqlite3_column_int(q, 2)), sqlite3_column_int(q, 3) >= 2)) } }; return l
    }
    private static func holder(_ client: String, _ path: Bool) -> Holder? {
        let u: URL?
        if path { if let r = client.range(of: ".app/") { u = URL(fileURLWithPath: String(client[..<r.lowerBound]) + ".app") } else { u = URL(fileURLWithPath: client) } } else { u = NSWorkspace.shared.urlForApplication(withBundleIdentifier: client) }
        if client.hasPrefix("com.apple.") { return nil }
        guard let u, FileManager.default.fileExists(atPath: u.path) else { return Holder(id: client, name: path ? URL(fileURLWithPath: client).lastPathComponent : client, path: nil, used: nil) }
        return Holder(id: u.path, name: FileManager.default.displayName(atPath: u.path).replacingOccurrences(of: ".app", with: ""), path: u.path, used: u.pathExtension == "app" ? Uninstaller.used(u.path) : nil)
    }
    func look() {
        guard !ConfigStore.pretend else { return }
        DispatchQueue.global(qos: .userInitiated).async {
            var g: [Grant: [Holder]] = [:]; let mine = Self.rows(NSHomeDirectory() + "/Library/Application Support/com.apple.TCC/TCC.db"), all = Self.rows("/Library/Application Support/com.apple.TCC/TCC.db")
            func put(_ k: Grant, _ h: Holder) { if g[k]?.contains(where: { $0.id == h.id }) != true { g[k, default: []].append(h) } }
            if mine != nil || all != nil {
                for r in (mine ?? []) + (all ?? []) where r.ok { if let k = Grant.allCases.first(where: { $0.services.contains(r.service) }), let h = Self.holder(r.client, r.kind == 1) { put(k, h) } }
            } else {
                for i in LaunchCatalog.findApps() { guard let p = i.path, !p.hasPrefix("/System/"), let d = Bundle(path: p)?.infoDictionary else { continue }; for k in Grant.allCases where k.asks.contains(where: { d[$0] != nil }) { put(k, Holder(id: p, name: i.title, path: p, used: Uninstaller.used(p))) } }
            }
            for k in g.keys { g[k]?.sort { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending } }
            DispatchQueue.main.async { self.held = g; self.exact = mine != nil || all != nil; self.ready = true }
        }
    }
    func demo() {
        func h(_ n: String, _ d: Double) -> Holder { let p = "/System/Applications/\(n).app"; return Holder(id: n, name: n, path: FileManager.default.fileExists(atPath: p) ? p : nil, used: Date().addingTimeInterval(-86400 * d)) }
        held = [.camera: [h("Photo Booth", 200), h("FaceTime", 3)], .microphone: [h("FaceTime", 3), h("VoiceMemos", 12)], .screen: [h("Chess", 230)], .accessibility: [h("Automator", 9)], .disk: [h("Chess", 230)], .files: [h("Preview", 1), h("TextEdit", 2)], .photos: [h("Mail", 1)]]; exact = true; ready = true
    }
}
struct PrivacyPage: View {
    @ObservedObject private var p = PrivacyCheck.shared
    var body: some View {
        let stale = Set(p.held.values.flatMap { $0 }.filter(\.stale).map(\.id)).count, strong = Grant.allCases.filter(\.strong).reduce(0) { $0 + (p.held[$1]?.count ?? 0) }
        PageForm(heroHeight: 110) {
            HStack(spacing: 34) {
                BigValue(value: p.exact ? "\(strong)" : "\(Set(p.held.values.flatMap { $0 }.map(\.id)).count)", unit: "", caption: p.exact ? "strong permissions given" : "apps that may ask")
                if stale > 0 { BigValue(value: "\(stale)", unit: "", caption: "not opened for 3 months") }
                Spacer(); if !p.exact, p.ready { VStack(alignment: .trailing, spacing: 8) { HeroButton(title: "Show who really has it", symbol: "lock.open.fill", main: true) { Grant.disk.open() }; Text("Give Tactile Full Disk Access for that").font(.caption).foregroundStyle(.white.faint(0.6)) } }
            }
            .padding(.horizontal, 8)
        } content: {
            ForEach(Grant.allCases.filter { p.exact || !$0.asks.isEmpty }) { g in
                Section {
                    HStack { Label(g.label, systemImage: g.symbol).fontWeight(.semibold).foregroundStyle(g.strong && !(p.held[g] ?? []).isEmpty ? Dawn.red : Dawn.text); Spacer(); Button("Change…") { g.open() } }
                    ForEach(p.held[g] ?? []) { h in HStack(spacing: 10) { Image(nsImage: h.path.map { NSWorkspace.shared.icon(forFile: $0) } ?? NSWorkspace.shared.icon(for: .applicationBundle)).resizable().frame(width: 24, height: 24); Text(h.name); Spacer(); if h.stale, let d = h.used { Text("last opened \(d, format: .relative(presentation: .named))").foregroundStyle(Dawn.red) } else if h.path == nil { Text("no longer here").foregroundStyle(.secondary) } } }
                    if (p.held[g] ?? []).isEmpty { Text("Nobody").foregroundStyle(.secondary) }
                }
            }
        }
        .onAppear { p.look() }
    }
}
