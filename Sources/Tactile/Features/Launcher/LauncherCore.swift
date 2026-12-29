import AppKit
import Combine
import CoreServices

// MARK: - Config

enum LaunchHotKey: String, Codable, CaseIterable, Identifiable {
    case auto, optSpace, cmdSpace, ctrlOptSpace, cmdShiftSpace, none
    var id: String { rawValue }
    static let choices: [LaunchHotKey] = [.cmdSpace, .optSpace, .ctrlOptSpace, .cmdShiftSpace, .none]
    var label: String {
        switch self {
        case .auto, .none: return "None"
        case .optSpace: return "⌥Space"
        case .cmdSpace: return "⌘Space"
        case .ctrlOptSpace: return "⌃⌥Space"
        case .cmdShiftSpace: return "⇧⌘Space"
        }
    }
    var carbonModifiers: UInt32? {
        switch self {                 // cmdKey 256, shiftKey 512, optionKey 2048, controlKey 4096
        case .optSpace: return 2048
        case .ctrlOptSpace: return 4096 | 2048
        case .cmdShiftSpace: return 256 | 512
        case .cmdSpace, .auto, .none: return nil          // ⌘Space goes through KeyTap
        }
    }
}

struct QuickLink: Codable, Equatable, Identifiable {
    var id = UUID()
    var keyword: String
    var name: String
    /// {query} is what you type after the keyword.
    var url: String
    var takesQuery: Bool { url.contains("{query}") }

    func resolved(_ q: String) -> URL? {
        var ok = CharacterSet.alphanumerics
        ok.insert(charactersIn: "-._~")
        let e = q.addingPercentEncoding(withAllowedCharacters: ok) ?? ""
        let s = url.replacingOccurrences(of: "{query}", with: e)
        return URL(string: s.contains(":") ? s : "https://\(s)")
    }
}

struct Snippet: Codable, Equatable, Identifiable {
    var id = UUID()
    var keyword: String
    var text: String

    /// {date}, {time} and {clipboard} are filled in when it is pasted.
    func filled(now: Date = Date(), clipboard: String? = nil) -> String {
        guard text.contains("{") else { return text }
        let d = DateFormatter(); d.dateStyle = .long; d.timeStyle = .none
        let t = DateFormatter(); t.dateStyle = .none; t.timeStyle = .short
        return text.replacingOccurrences(of: "{date}", with: d.string(from: now)).replacingOccurrences(of: "{time}", with: t.string(from: now))
            .replacingOccurrences(of: "{clipboard}", with: clipboard ?? NSPasteboard.general.string(forType: .string) ?? "")
    }
}

struct LauncherConfig: Codable, Equatable {
    var enabled = true
    var hotKey: LaunchHotKey = .auto
    var files = true
    var links: [QuickLink] = [
        QuickLink(keyword: "g", name: "Google", url: "https://www.google.com/search?q={query}"),
        QuickLink(keyword: "yt", name: "YouTube", url: "https://www.youtube.com/results?search_query={query}"),
        QuickLink(keyword: "maps", name: "Maps", url: "maps://?q={query}"),
        QuickLink(keyword: "wiki", name: "Wikipedia", url: "https://en.wikipedia.org/w/index.php?search={query}"),
        QuickLink(keyword: "tr", name: "Translate", url: "https://translate.google.com/?text={query}"),
    ]
    var snippets: [Snippet] = []
}

// MARK: - Matching

enum Matcher {
    static func fold(_ s: String) -> String { s.folding(options: [.diacriticInsensitive, .caseInsensitive, .widthInsensitive], locale: nil) }

    /// 0…1, or nil when it doesn't match. Both sides already folded.
    static func score(_ q: String, _ text: String) -> Double? {
        guard !q.isEmpty else { return 0 }
        if q == text { return 1 }
        let short = 0.04 * Double(q.count) / Double(max(text.count, 1))       // of two matches the shorter name wins
        if text.hasPrefix(q) { return 0.92 + short }
        let words = text.split { !$0.isLetter && !$0.isNumber }.map(String.init)
        if words.contains(where: { $0.hasPrefix(q) }) { return 0.82 + short }
        let initials = String(words.compactMap(\.first))
        if q.count > 1, initials.hasPrefix(q) { return 0.8 + short }
        let parts = q.split(separator: " ").map(String.init)
        if parts.count > 1 {
            return parts.allSatisfy { p in words.contains { $0.hasPrefix(p) } } ? 0.78 + short : parts.allSatisfy(text.contains) ? 0.55 + short : nil
        }
        if q.count > 1, text.contains(q) { return 0.6 + short }
        // Letters in order: "vsc" finds Visual Studio Code. It has to start a word and stay close together.
        guard q.count > 2, let start = words.contains(where: { $0.first == q.first }) ? text.firstIndex(of: q.first!) : nil else { return nil }
        var i = q.startIndex, last = 0, gaps = 0, n = 0
        for c in text[start...] {
            if i < q.endIndex, c == q[i] { if n > 0 { gaps += n - last - 1 }; last = n; i = q.index(after: i) }
            n += 1
        }
        guard i == q.endIndex, gaps <= q.count * 2 else { return nil }
        return 0.45 - 0.02 * Double(gaps) + short
    }
}

/// What gets picked goes up. Kept on this Mac only.
final class LaunchMemory {
    static let shared = LaunchMemory()
    struct Use: Codable { var count = 0.0; var last = Date.distantPast }
    private struct Saved: Codable { var uses: [String: Use] = [:]; var picks: [String: String] = [:] }
    private var saved = Saved()
    private let url: URL

    init(url: URL? = nil) {
        self.url = url ?? ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("launcher.json")
        if let d = try? Data(contentsOf: self.url), let s = try? JSONDecoder().decode(Saved.self, from: d) { saved = s }
    }

    func picked(_ id: String, for query: String, now: Date = Date()) {
        var u = saved.uses[id] ?? Use()
        u.count = u.count * Self.fade(u.last, now) + 1; u.last = now
        saved.uses[id] = u
        let q = Matcher.fold(query)
        if !q.isEmpty, q.count <= 20 { saved.picks[q] = id }
        if saved.uses.count > 500 { saved.uses = saved.uses.filter { Self.fade($0.value.last, now) > 0.1 } }
        if saved.picks.count > 1000 { saved.picks = [:] }
        try? JSONEncoder().encode(saved).write(to: url, options: .atomic)
    }
    func clear() { saved = Saved(); try? FileManager.default.removeItem(at: url) }
    /// Half as much after two weeks.
    private static func fade(_ d: Date, _ now: Date) -> Double { pow(0.5, max(now.timeIntervalSince(d), 0) / (14 * 86400)) }

    func weight(_ id: String, now: Date = Date()) -> Double { saved.uses[id].map { $0.count * Self.fade($0.last, now) } ?? 0 }
    /// Added to a match: picked before for these very letters counts most.
    func boost(_ id: String, query: String) -> Double {
        let w = weight(id)
        return (saved.picks[query] == id ? 0.3 : 0) + 0.12 * (w / (w + 4))
    }
    func top(_ n: Int) -> [String] { saved.uses.keys.sorted { weight($0) > weight($1) }.prefix(n).map { $0 } }
}

// MARK: - Items

struct LaunchItem: Identifiable {
    enum Icon { case file(String), symbol(String, NSColor) }
    enum After { case close, stay, confirm(String) }

    let id: String
    let title: String
    var subtitle = ""
    let icon: Icon
    /// The word at the end of the row.
    var kind = ""
    /// Other words it is found by.
    var words: [String] = []
    /// ⌘C copies this.
    var copy: String?
    /// ⌘↩ shows this in the Finder.
    var path: String?
    var big = false
    var after = After.close
    let run: () -> Void
}

extension LaunchItem {
    static var ink: NSColor { NSColor(Dawn.steel) }
    static var hot: NSColor { NSColor(Dawn.tangerine) }
    static var sky: NSColor { NSColor(Dawn.sky) }
    static var sun: NSColor { NSColor(Dawn.amber) }
    static var red: NSColor { NSColor(Dawn.red) }

    static func app(_ path: String, name: String) -> LaunchItem {
        LaunchItem(id: "app:" + path, title: name, icon: .file(path), kind: "App", words: [((path as NSString).lastPathComponent as NSString).deletingPathExtension], copy: path, path: path) {
            NSWorkspace.shared.openApplication(at: URL(fileURLWithPath: path), configuration: NSWorkspace.OpenConfiguration())
        }
    }
    static func file(_ path: String) -> LaunchItem {
        LaunchItem(id: "file:" + path, title: FileManager.default.displayName(atPath: path), subtitle: ((path as NSString).deletingLastPathComponent as NSString).abbreviatingWithTildeInPath, icon: .file(path), kind: "File", copy: path, path: path) {
            NSWorkspace.shared.open(URL(fileURLWithPath: path))
        }
    }
}

// MARK: - Everything that can be found by name

final class LaunchCatalog {
    static let shared = LaunchCatalog()

    private(set) var apps: [LaunchItem] = []
    private(set) var shortcuts: [LaunchItem] = []
    private var read = Date.distantPast
    private let queue = DispatchQueue(label: "tactile.launcher", qos: .userInitiated)

    /// Reads the app folders again when it has been a while.
    func refresh(force: Bool = false, then: (() -> Void)? = nil) {
        guard force || Date().timeIntervalSince(read) > 45 else { return }
        read = Date()
        queue.async {
            let apps = Self.findApps()
            DispatchQueue.main.async { self.apps = apps; then?() }
            let (code, out) = AwakeHelper.run("/usr/bin/shortcuts", ["list"])
            guard code == 0 else { return }
            let list = out.split(separator: "\n").map(String.init).filter { !$0.isEmpty }.map { n in
                LaunchItem(id: "shortcut:" + n, title: n, icon: .symbol("square.2.layers.3d.fill", LaunchItem.sky), kind: "Shortcut") { ActionRunner.run(PadAction(.runShortcut, n)) }
            }
            DispatchQueue.main.async { self.shortcuts = list; then?() }
        }
    }

    static func findApps() -> [LaunchItem] {
        let fm = FileManager.default
        var found: [String: String] = [:]
        func look(_ dir: String, _ depth: Int) {
            for n in (try? fm.contentsOfDirectory(atPath: dir)) ?? [] where !n.hasPrefix(".") {
                let p = dir + "/" + n
                if n.hasSuffix(".app") {
                    let name = fm.displayName(atPath: p)
                    found[p] = name.hasSuffix(".app") ? String(name.dropLast(4)) : name
                } else if depth > 0, !n.contains("."), (try? fm.attributesOfItem(atPath: p)[.type] as? FileAttributeType) == .typeDirectory { look(p, depth - 1) }
            }
        }
        for d in ["/Applications", "/System/Applications", NSHomeDirectory() + "/Applications"] { look(d, 1) }
        for p in ["/System/Library/CoreServices/Finder.app", "/System/Library/CoreServices/Applications/Archive Utility.app"] where fm.fileExists(atPath: p) { found[p] = String((p as NSString).lastPathComponent.dropLast(4)) }
        return found.map { LaunchItem.app($0.key, name: $0.value) }.sorted { $0.title < $1.title }
    }

    // MARK: System Settings

    private static let panes: [(String, String, String, String)] = [
        ("Wi‑Fi", "com.apple.wifi-settings-extension", "wifi", "wireless internet"), ("Bluetooth", "com.apple.BluetoothSettings", "dot.radiowaves.left.and.right", "headphones"),
        ("Network", "com.apple.Network-Settings.extension", "network", "ethernet dns proxy"), ("VPN", "com.apple.NetworkExtensionSettingsUI.NESettingsUIExtension", "lock.shield", ""),
        ("Notifications", "com.apple.Notifications-Settings.extension", "bell.badge", "alerts banners"), ("Sound", "com.apple.Sound-Settings.extension", "speaker.wave.2", "volume output input microphone"),
        ("Focus", "com.apple.Focus-Settings.extension", "moon", "do not disturb"), ("Screen Time", "com.apple.Screen-Time-Settings.extension", "hourglass", "limits"),
        ("General", "com.apple.systempreferences.GeneralSettings", "gear", ""), ("Appearance", "com.apple.Appearance-Settings.extension", "circle.lefthalf.filled", "dark mode light accent"),
        ("Accessibility", "com.apple.Accessibility-Settings.extension", "accessibility", "zoom voiceover"), ("Control Centre", "com.apple.ControlCenter-Settings.extension", "switch.2", "center menu bar"),
        ("Siri", "com.apple.Siri-Settings.extension", "mic", ""), ("Spotlight", "com.apple.Spotlight-Settings.extension", "magnifyingglass", "search"),
        ("Privacy & Security", "com.apple.settings.PrivacySecurity.extension", "hand.raised", "permissions camera microphone filevault"), ("Desktop & Dock", "com.apple.Desktop-Settings.extension", "dock.rectangle", "hot corners stage manager mission control"),
        ("Displays", "com.apple.Displays-Settings.extension", "display", "monitor resolution screen night shift"), ("Wallpaper", "com.apple.Wallpaper-Settings.extension", "photo", "background screen saver"),
        ("Battery", "com.apple.Battery-Settings.extension", "battery.75percent", "power low power mode charge"), ("Lock Screen", "com.apple.Lock-Screen-Settings.extension", "lock.display", "password sleep"),
        ("Touch ID & Password", "com.apple.Touch-ID-Settings.extension", "touchid", "fingerprint"), ("Users & Groups", "com.apple.Users-Groups-Settings.extension", "person.2", "account"),
        ("Internet Accounts", "com.apple.Internet-Accounts-Settings.extension", "at", "mail"), ("Keyboard", "com.apple.Keyboard-Settings.extension", "keyboard", "shortcuts input source dictation"),
        ("Trackpad", "com.apple.Trackpad-Settings.extension", "rectangle.and.hand.point.up.left", "gestures tap"), ("Mouse", "com.apple.Mouse-Settings.extension", "computermouse", "pointer"),
        ("Printers & Scanners", "com.apple.Print-Scan-Settings.extension", "printer", ""), ("Software Update", "com.apple.Software-Update-Settings.extension", "arrow.down.circle", "macos version"),
        ("Storage", "com.apple.settings.Storage", "internaldrive", "disk space"), ("Login Items", "com.apple.LoginItems-Settings.extension", "list.bullet", "startup extensions background"),
        ("AirDrop & Handoff", "com.apple.AirDrop-Handoff-Settings.extension", "airplayaudio", ""), ("Date & Time", "com.apple.Date-Time-Settings.extension", "calendar.badge.clock", "time zone"),
        ("Language & Region", "com.apple.Localization-Settings.extension", "globe", "format"), ("Sharing", "com.apple.Sharing-Settings.extension", "folder.badge.person.crop", "screen file remote login computer name"),
        ("Time Machine", "com.apple.Time-Machine-Settings.extension", "clock.arrow.circlepath", "backup"), ("About This Mac", "com.apple.SystemProfiler.AboutExtension", "info.circle", "serial version"),
    ]
    static let settings: [LaunchItem] = panes.map { (p: (String, String, String, String)) -> LaunchItem in
        let words: [String] = p.3.split(separator: " ").map(String.init) + ["settings"]
        return LaunchItem(id: "settings:" + p.1, title: p.0, icon: .symbol(p.2, LaunchItem.ink), kind: "Settings", words: words) {
            if let u = URL(string: "x-apple.systempreferences:" + p.1) { NSWorkspace.shared.open(u) }
        }
    }

    // MARK: Commands

    static func commands() -> [LaunchItem] {
        let c = ConfigStore.shared.config
        func cmd(_ id: String, _ t: String, _ s: String, _ w: String = "", _ color: NSColor = LaunchItem.hot, kind: String = "Command", after: LaunchItem.After = .close, _ run: @escaping () -> Void) -> LaunchItem {
            LaunchItem(id: "cmd:" + id, title: t, icon: .symbol(s, color), kind: kind, words: w.split(separator: " ").map(String.init), after: after, run: run)
        }
        func act(_ k: ActionKind, _ t: String, _ w: String = "") -> LaunchItem { cmd(k.rawValue, t, k.symbol, w) { ActionRunner.run(PadAction(k)) } }
        var l: [LaunchItem] = [
            act(.lockScreen, "Lock Screen"), act(.sleepDisplay, "Turn Display Off", "sleep screen"), act(.screenSaver, "Screen Saver"),
            act(.playPause, "Play or Pause", "music"), act(.nextTrack, "Next Track", "song skip"), act(.previousTrack, "Previous Track", "song"), act(.mute, "Mute", "volume sound"),
            act(.screenshot, "Screenshot an Area", "capture"), act(.screenshotTool, "Screenshot Toolbar", "capture record screen"), act(.missionControl, "Mission Control"), act(.showDesktop, "Show Desktop"),
            act(.toggleDarkMode, Appearance.isDark ? "Light Mode" : "Dark Mode", "dark light theme appearance"), act(.armAlarm, "Arm Theft Alarm"),
            cmd("ring", RingLight.shared.on ? "Ring Light Off" : "Ring Light On", "rectangle.inset.filled", "lamp selfie video call") { RingLight.shared.toggle() },
            cmd("wall", c.wallpaper.enabled ? "Live Wallpaper Off" : "Live Wallpaper On", "sparkles.tv.fill", "background desktop") { ConfigStore.shared.config.wallpaper.enabled.toggle() },
            cmd("wallnext", "Next Live Wallpaper", "forward.fill", "background desktop change", after: .stay) { WallpaperController.shared.next() },
            cmd("sleep", "Sleep", "moon.fill") { AwakeController.shared.sleepNow() },
            cmd("awake", AwakeController.shared.session == nil ? "Keep Awake" : "Stop Keeping Awake", "cup.and.saucer.fill", "caffeine sleep") { AwakeController.shared.toggleSession() },
            cmd("clipboard", "Clipboard History", "doc.on.clipboard.fill", "paste copy") { ClipboardPanel.shared.show() },
            cmd("logout", "Log Out…", "rectangle.portrait.and.arrow.right", "sign", LaunchItem.ink) { SystemPower.ask(.logOut) },
            cmd("restart", "Restart…", "arrow.clockwise", "reboot", LaunchItem.ink) { SystemPower.ask(.restart) },
            cmd("shutdown", "Shut Down…", "power", "turn off", LaunchItem.ink) { SystemPower.ask(.shutDown) },
            cmd("trash", "Empty Trash", "trash.fill", "bin delete", LaunchItem.red, after: .confirm("Deletes it for good. ↩ again to empty the Trash.")) { SystemPower.emptyTrash() },
        ]
        l += ActionKind.extras.map { act($0, $0.extra.label, $0 == .ejectAll ? "unmount usb disks" : $0 == .pickColour ? "color picker" : $0 == .captureText ? "ocr" : "") }
        if FocusTimer.shared.running { l.append(cmd("timerstop", "Stop Timer", "timer", "focus cancel") { FocusTimer.shared.cancel() }) }
        if ChargeController.shared.supported, c.charge.enabled {
            l.append(ChargeController.shared.brain.run == nil ? cmd("full", "Charge to 100% Once", "bolt.fill", "battery full") { ChargeController.shared.chargeFull() }
                     : cmd("full", "Back to the Charge Limit", "bolt.slash.fill", "battery cancel") { ChargeController.shared.cancelRun() })
        }
        if c.mixer.eqOn || MixerController.shared.permission == .granted { l.append(cmd("eq", c.mixer.eqOn ? "Equaliser Off" : "Equaliser On", "slider.vertical.3", "sound equalizer eq") { ConfigStore.shared.config.mixer.eqOn.toggle() }) }
        // The panel never takes the front app's place, so its window is still the one to move.
        l += WinAction.allCases.map { a in
            cmd("win." + a.rawValue, a.label, "macwindow", "window snap", LaunchItem.sky, kind: "Window") { DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { WindowManager.shared.perform(a) } }
        }
        l += Page.allCases.map { p in cmd("page." + p.rawValue, p.title, p.symbol, "tactile", NSColor(p.tint == Dawn.ink ? Dawn.steel : p.tint), kind: "Tactile") { MainWindow.shared.show(p) } }
        return l
    }
}

enum SystemPower {
    enum Ask { case logOut, restart, shutDown }
    /// macOS shows its own "Are you sure" window, and apps get to save.
    static func ask(_ a: Ask) {
        let code: AEEventID = a == .logOut ? 0x6C6F676F : a == .restart ? 0x72727374 : 0x7273646E      // 'logo' 'rrst' 'rsdn'
        let e = NSAppleEventDescriptor(eventClass: 0x61657674, eventID: code, targetDescriptor: NSAppleEventDescriptor(bundleIdentifier: "com.apple.loginwindow"), returnID: -1, transactionID: 0)
        DispatchQueue.global().async { _ = try? e.sendEvent(options: [.noReply], timeout: 5) }
    }
    static func emptyTrash() {
        DispatchQueue.global(qos: .userInitiated).async {
            var err: NSDictionary?
            NSAppleScript(source: "tell application \"Finder\" to if (count of items of trash) > 0 then empty trash")?.executeAndReturnError(&err)
            DispatchQueue.main.async { ActivityBus.shared.post(.toast(symbol: "trash", text: err == nil ? "Trash is empty" : "Couldn't empty the Trash")) }
        }
    }
    static func ejectAll() {
        let keys: [URLResourceKey] = [.volumeIsEjectableKey, .volumeIsRemovableKey, .volumeIsInternalKey]
        for u in FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: keys, options: .skipHiddenVolumes) ?? [] {
            let v = try? u.resourceValues(forKeys: Set(keys))
            if v?.volumeIsEjectable == true || v?.volumeIsRemovable == true { try? NSWorkspace.shared.unmountAndEjectDevice(at: u) }
        }
    }
}

// MARK: - Files, through Spotlight's index

final class FileFinder {
    private var query: NSMetadataQuery?
    private var token: NSObjectProtocol?
    private var wait: DispatchWorkItem?

    func stop() {
        wait?.cancel(); wait = nil
        query?.stop(); query = nil
        if let token { NotificationCenter.default.removeObserver(token) }
        token = nil
    }

    func find(_ text: String, limit: Int, done: @escaping ([String]) -> Void) {
        stop()
        let w = DispatchWorkItem { [weak self] in
            guard let self else { return }
            let q = NSMetadataQuery()
            let escaped = text.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "*", with: "\\*").replacingOccurrences(of: "?", with: "\\?")
            let words: [NSPredicate] = escaped.split(separator: " ").map { w in
                let pattern = "*" + String(w) + "*"
                return NSPredicate(format: "%K LIKE[cd] %@", NSMetadataItemFSNameKey, pattern)
            }
            guard let first = words.first else { done([]); return }
            q.predicate = words.count == 1 ? first : NSCompoundPredicate(andPredicateWithSubpredicates: words) // an "and" of one throws
            q.searchScopes = [NSMetadataQueryUserHomeScope]
            q.sortDescriptors = [NSSortDescriptor(key: "kMDItemLastUsedDate", ascending: false)]
            self.token = NotificationCenter.default.addObserver(forName: .NSMetadataQueryDidFinishGathering, object: q, queue: .main) { [weak self] _ in
                q.disableUpdates()
                var out: [(String, Double)] = []
                let library = NSHomeDirectory() + "/Library/", folded = Matcher.fold(text)
                for i in 0..<min(q.resultCount, 400) {
                    guard let p = (q.result(at: i) as? NSMetadataItem)?.value(forAttribute: NSMetadataItemPathKey) as? String, !p.hasPrefix(library), !p.contains("/node_modules/"), !p.contains("/."), !p.hasSuffix(".app") else { continue }
                    out.append((p, (Matcher.score(folded, Matcher.fold((p as NSString).lastPathComponent)) ?? 0.4) - Double(i) * 0.002))
                }
                self?.stop()
                done(out.sorted { $0.1 > $1.1 }.prefix(limit).map(\.0))
            }
            self.query = q
            q.start()
        }
        wait = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12, execute: w)
    }
}

// MARK: - The answer to what you typed

enum LaunchSearch {
    /// "yt lo-fi" → the link and "lo-fi".
    static func link(_ q: String, _ links: [QuickLink]) -> (QuickLink, String)? {
        let parts = q.split(separator: " ", maxSplits: 1).map(String.init)
        guard let k = parts.first?.lowercased(), let l = links.first(where: { !$0.keyword.isEmpty && $0.keyword.lowercased() == k }) else { return nil }
        let rest = parts.count > 1 ? parts[1].trimmingCharacters(in: .whitespaces) : ""
        return l.takesQuery && rest.isEmpty ? nil : (l, rest)
    }

    static func address(_ q: String) -> URL? {
        guard !q.contains(" ") else { return nil }
        if q.range(of: #"^(https?|mailto|tel|facetime)://?\S+$"#, options: [.regularExpression, .caseInsensitive]) != nil { return URL(string: q) }
        guard q.range(of: #"^(localhost(:\d+)?|([a-z0-9-]+\.)+(com|org|net|io|dev|app|ai|co|me|edu|gov|kh|uk|de|fr|jp|tv|gg|info|xyz|site|cloud|so))(:\d+)?(/\S*)?$"#, options: [.regularExpression, .caseInsensitive]) != nil else { return nil }
        return URL(string: (q.hasPrefix("localhost") ? "http://" : "https://") + q)
    }

    private static func after(_ words: [String], _ q: String) -> String? {
        for w in words where q.lowercased().hasPrefix(w + " ") { return String(q.dropFirst(w.count + 1)).trimmingCharacters(in: .whitespaces) }
        return nil
    }

    /// Everything but files, which arrive a moment later. nil files-only: a leading space or "find".
    static func filesOnly(_ raw: String) -> String? {
        if raw.hasPrefix(" ") { return raw.trimmingCharacters(in: .whitespaces) }
        return after(["find", "open"], raw)
    }

    static func results(_ raw: String, _ c: LauncherConfig, memory: LaunchMemory, now: Date = Date()) -> [LaunchItem] {
        let q = raw.trimmingCharacters(in: .whitespaces)
        let named = LaunchCatalog.shared.apps + LaunchCatalog.settings + LaunchCatalog.commands() + LaunchCatalog.shared.shortcuts + c.links.filter { !$0.takesQuery }.map(openLink)
        guard !q.isEmpty else {
            let byID = Dictionary(named.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
            return memory.top(20).compactMap { byID[$0] }.prefix(6).map { $0 }
        }
        if raw.hasPrefix(" ") { return [] }
        var top: [LaunchItem] = []

        // Things that start with a word
        if let t = after(["timer", "focus"], q), let m = Calculator.minutes(t) {
            let name = m < 1 ? "\(Int((m * 60).rounded())) seconds" : m == m.rounded() ? "\(Int(m)) minute\(m == 1 ? "" : "s")" : String(format: "%d min %d s", Int(m), Int((m * 60).rounded()) % 60)
            return [LaunchItem(id: "timer", title: "Timer for \(name)", subtitle: "Counts down in the notch", icon: .symbol("timer", LaunchItem.hot), kind: "Timer") { FocusTimer.shared.start(minutes: m) }]
        }
        if let t = after(["awake"], q), let m = Calculator.minutes(t), m >= 1 {
            return [LaunchItem(id: "awakefor", title: "Keep awake for \(Int(m)) minutes", icon: .symbol("cup.and.saucer.fill", LaunchItem.sun), kind: "Awake") { AwakeController.shared.startSession(minutes: Int(m)) }]
        }
        if q.lowercased() == "clip" || after(["clip"], q) != nil {
            return ClipboardHistory.shared.sorted(after(["clip"], q) ?? "").prefix(30).map { i in
                LaunchItem(id: "clip:" + i.id.uuidString, title: i.title, subtitle: i.app ?? "", icon: .symbol(i.symbol, LaunchItem.sky), kind: "Clipboard", copy: i.text) { ClipboardHistory.shared.paste(i) }
            }
        }
        if let w = after(["define", "def"], q), !w.isEmpty {
            guard let d = define(w) else { return [LaunchItem(id: "define", title: "No definition for “\(w)”", icon: .symbol("character.book.closed.fill", LaunchItem.ink), after: .stay) {}] }
            return [LaunchItem(id: "define", title: w, subtitle: d, icon: .symbol("character.book.closed.fill", LaunchItem.red), kind: "Dictionary", copy: d, big: true) {
                if let u = URL(string: "dict://" + (w.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? "")) { NSWorkspace.shared.open(u) }
            }]
        }
        if let n = after(["quit"], q) {
            let f = Matcher.fold(n)
            return NSWorkspace.shared.runningApplications.filter { $0.activationPolicy == .regular }.compactMap { a -> (LaunchItem, Double)? in
                guard let name = a.localizedName, let s = Matcher.score(f, Matcher.fold(name)) else { return nil }
                return (LaunchItem(id: "quit:" + (a.bundleIdentifier ?? name), title: "Quit \(name)", icon: a.bundleURL.map { .file($0.path) } ?? .symbol("xmark", LaunchItem.ink), kind: "App") { a.terminate() }, s)
            }.sorted { $0.1 > $1.1 }.map(\.0)
        }
        if filesOnly(raw) != nil, after(["find"], q) != nil { return [] }

        if let a = Calculator.answer(q, now: now) {
            top.append(LaunchItem(id: "answer", title: a.text, subtitle: a.detail, icon: .symbol("equal", LaunchItem.hot), kind: "Copy", copy: a.plain, big: true) { Paste.copy(a.plain) })
        }
        if let (l, rest) = link(q, c.links) { top.append(search(l, rest)) }
        if let u = address(q) { top.append(LaunchItem(id: "url", title: q, subtitle: "Open in your browser", icon: .symbol("globe", LaunchItem.sky), kind: "Web", copy: u.absoluteString) { NSWorkspace.shared.open(u) }) }

        let f = Matcher.fold(q)
        for s in c.snippets where !s.keyword.isEmpty && !s.text.isEmpty {
            if let v = Matcher.score(f, Matcher.fold(s.keyword)), v > 0.6 { let t = s; top.append(LaunchItem(id: "snippet:" + s.id.uuidString, title: s.keyword, subtitle: s.text.replacingOccurrences(of: "\n", with: " "), icon: .symbol("text.quote", LaunchItem.sun), kind: "Snippet", copy: s.text) { Paste.text(t.filled()) }) }
        }
        let ranked = named.compactMap { i -> (LaunchItem, Double)? in
            var best = Matcher.score(f, Matcher.fold(i.title))
            for w in i.words { if let s = Matcher.score(f, Matcher.fold(w)), s * 0.85 > best ?? 0 { best = s * 0.85 } }
            // "bluetooth settings": the words may come from both
            if best == nil, f.contains(" "), let s = Matcher.score(f, Matcher.fold(([i.title] + i.words).joined(separator: " "))) { best = s * 0.8 }
            guard var s = best else { return nil }
            if i.kind == "App" { s += 0.05 } else if i.kind == "Command" { s += 0.02 } else if i.kind == "Tactile" || i.kind == "Window" { s -= 0.04 }
            return (i, s + memory.boost(i.id, query: f))
        }.sorted { $0.1 != $1.1 ? $0.1 > $1.1 : $0.0.title < $1.0.title }
        return top + ranked.prefix(30).map(\.0)
    }

    /// Always there at the end, so no search is a dead end.
    static func fallback(_ raw: String, _ c: LauncherConfig) -> LaunchItem? {
        let q = raw.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty, !raw.hasPrefix(" "), let l = c.links.first(where: \.takesQuery) else { return nil }
        return search(l, q)
    }

    private static func search(_ l: QuickLink, _ q: String) -> LaunchItem {
        LaunchItem(id: "web:" + l.id.uuidString, title: q.isEmpty ? l.name : "Search \(l.name) for “\(q)”", icon: .symbol("magnifyingglass", LaunchItem.sky), kind: "Web", copy: l.resolved(q)?.absoluteString) { if let u = l.resolved(q) { NSWorkspace.shared.open(u) } }
    }
    private static func openLink(_ l: QuickLink) -> LaunchItem {
        LaunchItem(id: "link:" + l.id.uuidString, title: l.name, subtitle: l.url, icon: .symbol("link", LaunchItem.sky), kind: "Link", words: [l.keyword], copy: l.url) { if let u = l.resolved("") { NSWorkspace.shared.open(u) } }
    }

    static func define(_ w: String) -> String? {
        guard let d = DCSCopyTextDefinition(nil, w as CFString, CFRange(location: 0, length: (w as NSString).length))?.takeRetainedValue() as String? else { return nil }
        return d.replacingOccurrences(of: "\n", with: " ")
    }
}

/// Puts text into the front app without leaving it on the clipboard.
enum Paste {
    static func copy(_ s: String) { NSPasteboard.general.clearContents(); NSPasteboard.general.setString(s, forType: .string) }

    static func text(_ s: String) {
        guard AXIsProcessTrusted() else { copy(s); ActivityBus.shared.post(.toast(symbol: "doc.on.clipboard", text: "Copied")); return }
        let pb = NSPasteboard.general
        let before = (pb.pasteboardItems ?? []).map { i in i.types.compactMap { t in i.data(forType: t).map { (t, $0) } } }
        pb.declareTypes([.string, NSPasteboard.PasteboardType("org.nspasteboard.TransientType")], owner: nil)
        pb.setString(s, forType: .string)
        let mine = pb.changeCount
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { KeySender.press(9, flags: .maskCommand) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            guard pb.changeCount == mine else { return }      // something new was copied meanwhile
            pb.clearContents()
            pb.writeObjects(before.map { types in let i = NSPasteboardItem(); types.forEach { i.setData($0.1, forType: $0.0) }; return i })
        }
    }
}
