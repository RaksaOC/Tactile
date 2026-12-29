import SwiftUI

/// One thing a page can do: a switch, a slider, a choice, a section or a line of help.
struct Setting: Identifiable, Equatable {
    enum Kind: String { case control = "c", section = "s", note = "n", option = "o", feature = "f" }
    let id: Int, page: Page, kind: Kind, section: String, name: String
    /// Folded words of its name, and of what stands around it.
    let words: [String], near: [String]
    var feature: Feature? { kind == .feature ? FeatureBoard.all.first { $0.page == page && $0.name == name } : nil }
    static func == (a: Setting, b: Setting) -> Bool { a.id == b.id }
}

/// Every setting of every page. `written` comes from the code itself (scripts/make_search_index.py); the names of choices come from their lists.
enum SettingIndex {
    static let all: [Setting] = {
        var out: [Setting] = []
        func add(_ p: Page, _ k: Setting.Kind, _ s: String, _ n: String) {
            out.append(Setting(id: out.count, page: p, kind: k, section: s, name: n, words: words(n), near: words([s, p.tab, p.title, p.place.title].joined(separator: " "))))
        }
        for f in FeatureBoard.all { add(f.page, .feature, "", f.name) }
        for l in written.split(separator: "\n") {
            let c = l.split(separator: "\t", omittingEmptySubsequences: false).map(String.init)
            if c.count == 4, let p = Page(rawValue: c[0]), let k = Setting.Kind(rawValue: c[1]) { add(p, k, c[2], c[3]) }
        }
        func options(_ p: Page, _ s: String, _ n: [String]) { n.forEach { add(p, .option, s, $0) } }
        options(.notch, "Shape", NotchForm.allCases.map(\.label)); options(.notch, "Finish", NotchFinish.allCases.map(\.label)); options(.notch, "Tabs", NotchBlock.allCases.map(\.label))
        options(.haptics, "Texture", HapticTexture.allCases.map(\.label)); options(.keyboard, "Typing sounds", KeySoundPack.allCases.map(\.label))
        options(.ambience, "Sounds", AmbientSound.allCases.map(\.label)); options(.weather, "Weather", SkyKind.allCases.map(\.label)); options(.voice, "Voice changer", VoiceEffect.allCases.map(\.label))
        options(.games, "Games", GameKind.allCases.map(\.label)); options(.wallpaper, "Scenes", WallScene.allCases.map(\.label)); options(.look, "Alive", AliveStyle.allCases.map(\.label))
        options(.mixer, "Equaliser", EQPreset.allCases.map(\.label)); options(.charge, "Low battery", LowBatteryLook.allCases.map(\.label)); options(.menuBar, "Stats", StatKind.allCases.map(\.label))
        options(.windows, "Shortcuts", WinAction.allCases.map(\.label)); options(.slap, "Slap sound", SoundPack.allCases.map(\.label))
        for t in Tweak.all { add(.tweaks, .option, t.group, t.title); add(.tweaks, .note, t.title, t.detail) }
        return out
    }()

    /// Lower case, no accents, one spelling.
    static func tidy(_ s: String) -> String {
        var t = Matcher.fold(s).replacingOccurrences(of: "\u{2011}", with: "-").replacingOccurrences(of: "\u{2019}", with: "'")
        for (a, b) in [("wi-fi", "wifi"), ("colour", "color"), ("equaliser", "equalizer"), ("minimis", "minimiz"), ("centre", "center"), ("usb-c", "usbc"), ("⌘q", "cmd q")] { t = t.replacingOccurrences(of: a, with: b) }
        return t
    }
    static func words(_ s: String) -> [String] { tidy(s).split { !$0.isLetter && !$0.isNumber }.map(String.init) }

    /// Other words people use.
    private static let also: [String: [String]] = [
        "mic": ["microphone"], "bt": ["bluetooth"], "screen": ["display", "monitor"], "monitor": ["display"], "display": ["screen", "monitor"], "temp": ["temperature", "hot"], "heat": ["hot", "warm"], "mute": ["quiet", "volume"],
        "music": ["playing"], "song": ["playing", "music"], "fast": ["speed", "quick"], "faster": ["speed", "fast"], "slow": ["speed", "slowly"], "speed": ["fast"], "delay": ["after"], "timeout": ["after", "delay"], "touchpad": ["trackpad"], "backlight": ["light", "lights"], "sleep": ["awake", "sleeps"],
        "password": ["touch", "lock"], "fingerprint": ["touch"], "hotkey": ["shortcut", "shortcuts"], "shortcut": ["shortcuts"], "startup": ["login"], "autostart": ["login"], "theme": ["look", "color"], "sensitivity": ["sensitive"], "gesture": ["gestures"], "webcam": ["camera"], "headphones": ["airpods"],
        "cpu": ["processor"], "loud": ["volume"], "loudness": ["volume"], "audio": ["sound", "volume"], "noise": ["sound"], "sound": ["sounds", "audio"], "transparent": ["clear", "glass"], "bigger": ["size"], "smaller": ["size"], "break": ["breaks"], "eject": ["eject"], "picture": ["photo"], "photo": ["picture"], "disk": ["drive", "drives"], "drive": ["disk"], "notification": ["alert", "tell"], "notify": ["tell", "alert", "warn"], "reminder": ["remind"],
    ]
    /// Too small to be looked for.
    private static let filler: Set<String> = ["the", "a", "an", "to", "of", "my", "when", "in", "on", "for", "is", "it", "how", "do", "i", "turn", "set", "change", "off", "and", "with"]

    static func ask(_ text: String) -> [String] { let w = words(text), k = w.filter { !filler.contains($0) }; return k.isEmpty ? w : k }

    /// 0…1. Every word has to be somewhere: in the name, its section or its page; and at least one in the name itself.
    static func score(_ q: [String], _ s: Setting) -> Double? {
        var sum = 0.0, named = 0
        for w in q {
            let a = fit(w, s.words), b = (also[w] ?? []).map { fit($0, s.words) * 0.8 }.max() ?? 0, n = max(a, b), r = max(fit(w, s.near), (also[w] ?? []).map { fit($0, s.near) * 0.8 }.max() ?? 0) * 0.72
            guard max(n, r) > 0 else { return nil }
            if n > 0 { named += 1 }; sum += max(n, r)
        }
        guard named > 0 else { return nil }
        let kind: Double = switch s.kind { case .feature: 1; case .control: 0.99; case .section: 0.96; case .option: 0.93; case .note: 0.66 }
        return (sum / Double(q.count) * 0.84 + 0.12 * min(Double(named) / Double(max(s.words.count, 1)), 1)) * kind
    }
    private static func fit(_ w: String, _ l: [String]) -> Double {
        var best = 0.0
        for x in l {
            if x == w { return 1 }
            if w.count > 1, x.hasPrefix(w) { best = max(best, 0.94) } else if w.count > 3, x.contains(w) { best = max(best, 0.6) }
            else if w.count > 3, x.count > 3, w.hasPrefix(x) { best = max(best, 0.8) } // plural, -ing
            else if w.count > 4, near(w, x) { best = max(best, 0.7) }
        }
        return best
    }
    /// One letter wrong, missing, too many, or two swapped; the start of a longer word counts too.
    static func near(_ a: String, _ b: String) -> Bool {
        let x = Array(a), y = Array(b); guard x.first == y.first else { return false }
        func same(_ y: ArraySlice<Character>) -> Bool {
            guard abs(x.count - y.count) < 2 else { return false }
            let y = Array(y), i = zip(x, y).prefix { $0 == $1 }.count
            if i + 1 < x.count, i + 1 < y.count, x.count == y.count, x[i] == y[i + 1], x[i + 1] == y[i], x[(i + 2)...] == y[(i + 2)...] { return true }
            return x.dropFirst(i + (x.count >= y.count ? 1 : 0)) == y.dropFirst(i + (y.count >= x.count ? 1 : 0))
        }
        return same(y[...]) || (y.count > x.count && (same(y.prefix(x.count)) || same(y.prefix(x.count + 1))))
    }

    static func find(_ text: String) -> [(Setting, Double)] {
        let q = ask(text); guard q.contains(where: { $0.count > 1 }) else { return [] }
        return all.compactMap { s in score(q, s).map { (s, $0) } }.sorted { $0.1 == $1.1 ? $0.0.id < $1.0.id : $0.1 > $1.1 }
    }
    /// The setting of a page that is closest to a name. For features, whose switch may read differently there.
    static func closest(_ name: String, on p: Page) -> Setting? {
        let q = ask(name)
        return all.filter { $0.page == p && $0.kind != .feature && $0.kind != .note }.compactMap { s -> (Setting, Double)? in let n = q.map { fit($0, s.words) }.reduce(0, +), round = q.map { w in fit(w, s.words) > 0 ? 0 : fit(w, words(s.section)) * 0.6 }.reduce(0, +); return n > 0 ? (s, n + round - Double(s.words.count) * 0.01) : nil }.max { $0.1 < $1.1 }?.0
    }
}

/// Finds a page by its name, and everything on it.
enum PageSearch {
    struct Hit: Equatable, Identifiable {
        let page: Page
        /// The setting that matched, when the name of the page didn't.
        let setting: String?
        /// What was found on the page, best first.
        var items: [Setting] = []
        /// The first of them says more than the page.
        var deep = false
        var id: Page { page }
        static func == (a: Hit, b: Hit) -> Bool { a.page == b.page && a.setting == b.setting }
    }

    static func find(_ text: String) -> [Hit] {
        let q = Matcher.fold(text.trimmingCharacters(in: .whitespacesAndNewlines))
        guard !q.isEmpty else { return [] }
        let found = Dictionary(grouping: SettingIndex.find(text), by: \.0.page)
        var hits: [(Hit, Double, Int)] = []
        for (n, p) in Page.sections.flatMap(\.1).enumerated() {
            let name = max(Matcher.score(q, Matcher.fold(p.title)) ?? 0, (Matcher.score(q, Matcher.fold(p.place.title)) ?? 0) * (p == p.place.parts[0] ? 0.97 : 0.8))
            // letters picked out of a long name find too much there: a setting has to hold what was typed
            let word = p.settings.compactMap { s in Matcher.score(q, Matcher.fold(s)).flatMap { $0 >= 0.55 ? (s, $0 * 0.93) : nil } }.max { $0.1 < $1.1 }
            var seen = Set<String>(); let all = (found[p] ?? []).filter { seen.insert(SettingIndex.tidy($0.0.name)).inserted }
            // weak ones only fill up
            let best = all.first?.1 ?? 0, items = all.filter { $0.1 > max(0.4, best - 0.3) }.map(\.0)
            guard max(name, word?.1 ?? 0) > 0 || !items.isEmpty else { continue }
            let shallow = max(name, word?.1 ?? 0), named = name > 0 && (name >= (word?.1 ?? 0) || name >= 0.6)
            hits.append((Hit(page: p, setting: named ? nil : word?.0 ?? items.first?.name, items: items, deep: best * 0.92 > name && !items.isEmpty), max(shallow, best * 0.92), n))
        }
        return hits.sorted { $0.1 == $1.1 ? $0.2 < $1.2 : $0.1 > $1.1 }.map(\.0)
    }
}
