import AppKit
import Darwin
import SwiftUI

// MARK: - What an agent is and does

enum AgentKind: String, CaseIterable {
    case claude, codex, gemini, opencode, cursor, copilot, aider, amp, goose, qwen, crush, droid
    var name: String { switch self { case .opencode: return "OpenCode"; case .cursor: return "Cursor"; default: return rawValue.capitalized } }
    /// For those without a mark of their own in `AgentArt`.
    var symbol: String { switch self { case .aider: return "character.cursor.ibeam"; case .crush: return "heart.fill"; case .droid: return "gearshape.fill"; default: return "sparkle" } }
    /// The tile and the mark on it, in the agent's own colours.
    var colour: Color {
        switch self {
        case .claude: return Color(red: 0.851, green: 0.467, blue: 0.341)
        case .codex, .gemini, .goose: return .white
        case .opencode, .cursor, .copilot: return Color(white: 0.16)
        case .amp: return Color(red: 0.953, green: 0.306, blue: 0.247)
        case .qwen: return Color(red: 0.38, green: 0.36, blue: 0.93)
        case .aider: return Color(red: 0.16, green: 0.62, blue: 0.3)
        case .crush: return Color(red: 0.93, green: 0.36, blue: 0.66)
        case .droid: return Color(red: 0.88, green: 0.52, blue: 0.14)
        }
    }
    var ink: AnyShapeStyle {
        if self == .gemini { // its star runs through four colours
            let blue = Color(red: 0.192, green: 0.525, blue: 1), l: [Color] = [blue, blue, Color(red: 0.03, green: 0.725, blue: 0.384), Color(red: 0.98, green: 0.737, blue: 0.07), Color(red: 0.976, green: 0.27, blue: 0.263), blue]
            return AnyShapeStyle(AngularGradient(stops: zip(l, [0, 0.12, 0.27, 0.5, 0.74, 0.92]).map { .init(color: $0, location: $1) }, center: .center))
        }
        return AnyShapeStyle(self == .codex || self == .goose ? Color.black : .white)
    }
    /// The program's own name, or the script a runtime was given.
    static func of(program: String, script: String?) -> AgentKind? {
        func match(_ path: String) -> AgentKind? {
            var n = (path as NSString).lastPathComponent.lowercased()
            for e in [".js", ".mjs", ".cjs", ".py", ".exe"] where n.hasSuffix(e) { n = String(n.dropLast(e.count)) }
            if n == "cursor-agent" || path.contains("/cursor-agent/") { return .cursor }
            return n == "cursor" ? nil : AgentKind(rawValue: n)
        }
        let p = (program as NSString).lastPathComponent.lowercased()
        if ["node", "bun", "deno"].contains(p) || p.hasPrefix("python") { return script.flatMap(match) }
        return match(program)
    }
}

enum AgentState: Int { case waiting, working, idle
    var label: String { switch self { case .waiting: return "Needs you"; case .working: return "Working"; case .idle: return "Ready" } }
    var colour: Color { switch self { case .waiting: return Dawn.amber; case .working: return .green; case .idle: return .white.opacity(0.4) } } }

struct AgentStep: Equatable {
    var symbol = "ellipsis", verb = "Thinking", target = ""
    static let thinking = AgentStep()

    /// One tool call in plain words.
    static func tool(_ name: String, _ i: [String: Any]) -> AgentStep {
        func s(_ keys: String...) -> String { for k in keys { if let v = i[k] as? String, !v.isEmpty { return line(v) }; if let v = i[k] as? [String], !v.isEmpty { return line(v.joined(separator: " ")) } }; return "" }
        func file(_ keys: String...) -> String { for k in keys { if let v = i[k] as? String { return (v as NSString).lastPathComponent } }; return "" }
        switch name.lowercased() {
        case "bash", "shell", "exec_command", "local_shell", "shell_command", "run_shell_command", "container.exec": return AgentStep(symbol: "terminal.fill", verb: "Running", target: s("description", "command", "cmd"))
        case "read", "read_file", "view_image", "notebookread": return AgentStep(symbol: "eye.fill", verb: "Reading", target: file("file_path", "path", "absolute_path"))
        case "edit", "multiedit", "replace", "notebookedit": return AgentStep(symbol: "pencil", verb: "Editing", target: file("file_path", "path", "notebook_path"))
        case "write", "write_file": return AgentStep(symbol: "square.and.pencil", verb: "Writing", target: file("file_path", "path"))
        case "apply_patch": return AgentStep(symbol: "pencil", verb: "Editing", target: files(inPatch: i["input"] as? String ?? "").map { ($0 as NSString).lastPathComponent }.joined(separator: ", "))
        case "grep", "glob", "search_file_content", "toolsearch", "list_directory": return AgentStep(symbol: "magnifyingglass", verb: "Searching", target: s("pattern", "query", "path"))
        case "websearch", "web_search": return AgentStep(symbol: "globe", verb: "Searching the web", target: s("query"))
        case "webfetch", "web_fetch": return AgentStep(symbol: "globe", verb: "Opening", target: s("url"))
        case "task", "agent", "spawn_agent": return AgentStep(symbol: "person.2.fill", verb: "Sending a helper", target: s("description", "message"))
        case "todowrite", "update_plan", "taskcreate", "taskupdate": return AgentStep(symbol: "checklist", verb: "Planning", target: s("subject", "explanation"))
        case "skill": return AgentStep(symbol: "book.fill", verb: "Using", target: s("skill"))
        case "askuserquestion", "request_user_input": return AgentStep(symbol: "questionmark.bubble.fill", verb: "Has a question for you")
        case "exitplanmode": return AgentStep(symbol: "checklist", verb: "Has a plan for you to read")
        default:
            let parts = name.components(separatedBy: "__")
            return AgentStep(symbol: "puzzlepiece.extension.fill", verb: "Using", target: (parts.last ?? name).replacingOccurrences(of: "_", with: " "))
        }
    }
    static func asks(_ tool: String) -> Bool { ["askuserquestion", "exitplanmode", "request_user_input"].contains(tool.lowercased()) }
    static func edited(_ tool: String, _ i: [String: Any]) -> [String] {
        switch tool.lowercased() {
        case "edit", "multiedit", "write", "write_file", "replace", "notebookedit": return [(i["file_path"] ?? i["path"] ?? i["notebook_path"]) as? String].compactMap { $0 }
        case "apply_patch": return files(inPatch: i["input"] as? String ?? "")
        default: return []
        }
    }
    static func files(inPatch p: String) -> [String] {
        p.split(separator: "\n").compactMap { l in for k in ["*** Update File: ", "*** Add File: ", "*** Delete File: "] where l.hasPrefix(k) { return String(l.dropFirst(k.count)) }; return nil }
    }
    static func line(_ s: String) -> String { String(s.split(whereSeparator: \.isNewline).first.map(String.init)?.trimmingCharacters(in: .whitespaces).prefix(160) ?? "") }
}

struct AgentRun: Identifiable, Equatable {
    var id: String
    var pid: Int32
    var kind: AgentKind
    var folder = ""
    var project = ""
    var branch: String?
    var title: String?
    var state = AgentState.idle
    /// When this piece of work began, or when it ended.
    var since: Date?
    var step: AgentStep?
    var said = ""
    var model: String?
    var context = 0
    var files = 0
    var steps = 0
    var helpers = 0
    /// The app its terminal is in.
    var host: Int32?
    var active: Bool { state != .idle }

    static func clock(_ s: TimeInterval) -> String {
        let s = max(Int(s), 0)
        return s < 3600 ? String(format: "%d:%02d", s / 60, s % 60) : String(format: "%d:%02d:%02d", s / 3600, s / 60 % 60, s % 60)
    }
    static func order(_ a: AgentRun, _ b: AgentRun) -> Bool {
        a.state != b.state ? a.state.rawValue < b.state.rawValue : (a.since ?? .distantPast) != (b.since ?? .distantPast) ? (a.since ?? .distantPast) > (b.since ?? .distantPast) : a.id < b.id
    }
}

// MARK: - Reading their logs

/// Follows the end of a file that only grows. Logs can be a gigabyte, so the start is never read.
final class LogTail {
    let url: URL
    private var at: UInt64 = 0, begun = false, skipping = false
    private var rest = Data()
    static let first: UInt64 = 2_000_000, most = 6_000_000
    init(_ url: URL) { self.url = url }

    func lines() -> [Data] {
        guard let h = try? FileHandle(forReadingFrom: url), let end = try? h.seekToEnd() else { return [] }
        defer { try? h.close() }
        if end < at { at = 0; rest = Data(); skipping = false }
        if !begun { begun = true; at = end > Self.first ? end - Self.first : 0; skipping = at > 0 }
        else if end - at > UInt64(Self.most) { at = end - Self.first; rest = Data(); skipping = true }
        guard end > at, (try? h.seek(toOffset: at)) != nil, let new = try? h.read(upToCount: Int(end - at)) else { return [] }
        at += UInt64(new.count)
        var parts = (rest + new).split(separator: 10, omittingEmptySubsequences: false)
        rest = parts.popLast().map { Data($0) } ?? Data()
        if skipping { if parts.isEmpty { rest = Data(); return [] }; parts.removeFirst(); skipping = false }
        if rest.count > Self.most { rest = Data(); skipping = true }
        return parts.filter { !$0.isEmpty }.map { Data($0) }
    }
}

/// What a log says so far. One for each session; knows no files.
struct AgentLog {
    private(set) var step: AgentStep?
    private(set) var said = "", title: String?, model: String?, folder: String?, branch: String?
    private(set) var context = 0, steps = 0
    private(set) var files = Set<String>()
    private(set) var asking = false
    /// Codex says itself when it starts and stops.
    private(set) var busy: Bool?
    private(set) var since: Date?
    private var open: [String: Bool] = [:]
    private var named = false

    private static let stamps: ISO8601DateFormatter = { let f = ISO8601DateFormatter(); f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]; return f }()
    private static func json(_ d: Data) -> [String: Any]? { d.count > 1_500_000 ? nil : (try? JSONSerialization.jsonObject(with: d)) as? [String: Any] }

    private mutating func begin(_ at: Date?) { files = []; steps = 0; said = ""; step = .thinking; open = [:]; asking = false; since = at }
    private mutating func use(_ id: String, _ name: String, _ input: [String: Any]) {
        steps += 1; step = .tool(name, input); files.formUnion(AgentStep.edited(name, input))
        open[id] = AgentStep.asks(name); asking = open.values.contains(true)
    }
    private mutating func answer(_ id: String) { guard open.removeValue(forKey: id) != nil else { return }; asking = open.values.contains(true); if open.isEmpty { step = .thinking } }

    mutating func claude(_ d: Data) {
        guard let j = Self.json(d), let type = j["type"] as? String, j["isSidechain"] as? Bool != true else { return }
        let m = j["message"] as? [String: Any], parts = m?["content"] as? [[String: Any]]
        switch type {
        case "custom-title": if let t = j["customTitle"] as? String, !t.isEmpty { title = t; named = true }
        case "ai-title": if !named, let t = j["aiTitle"] as? String, !t.isEmpty { title = t }
        case "assistant":
            if let n = m?["model"] as? String, !n.hasPrefix("<") { model = n }
            if let u = m?["usage"] as? [String: Any] { let n = ["input_tokens", "cache_creation_input_tokens", "cache_read_input_tokens"].reduce(0) { $0 + (u[$1] as? Int ?? 0) }; if n > 0 { context = n } }
            if let b = j["gitBranch"] as? String, !b.isEmpty { branch = b }
            for p in parts ?? [] {
                if p["type"] as? String == "text", let t = p["text"] as? String, !t.isEmpty { said = Self.plain(t) }
                if p["type"] as? String == "tool_use", let id = p["id"] as? String { use(id, p["name"] as? String ?? "", p["input"] as? [String: Any] ?? [:]) }
            }
        case "user":
            let results = (parts ?? []).filter { $0["type"] as? String == "tool_result" }
            if !results.isEmpty { results.forEach { answer($0["tool_use_id"] as? String ?? "") } }
            else if m != nil, j["isMeta"] as? Bool != true { begin((j["timestamp"] as? String).flatMap(Self.stamps.date)) }
        default: break
        }
    }

    mutating func codex(_ d: Data) {
        guard let j = Self.json(d) else { return }
        let p = j["payload"] as? [String: Any] ?? j, at = (j["timestamp"] as? String).flatMap(Self.stamps.date)
        switch j["type"] as? String ?? "" {
        case "session_meta":
            folder = p["cwd"] as? String ?? folder
            if let g = (p["git"] ?? j["git"]) as? [String: Any] { branch = g["branch"] as? String }
        case "turn_context": folder = p["cwd"] as? String ?? folder; model = p["model"] as? String ?? model
        case "event_msg":
            switch p["type"] as? String ?? "" {
            case "task_started", "turn_started": begin(at); busy = true
            case "task_complete", "turn_complete": busy = false; step = nil; open = [:]; asking = false; since = at; if let t = p["last_agent_message"] as? String { said = Self.plain(t) }
            case "turn_aborted": busy = false; step = nil; open = [:]; asking = false; since = at
            case "agent_message": if let t = p["message"] as? String { said = Self.plain(t) }
            case "user_message": if title == nil, let t = p["message"] as? String { title = AgentStep.line(t) }
            case "token_count": if let i = p["info"] as? [String: Any], let u = i["last_token_usage"] as? [String: Any], let n = u["input_tokens"] as? Int, n > 0 { context = n }
            default: break
            }
        case "response_item":
            let id = p["call_id"] as? String ?? ""
            switch p["type"] as? String ?? "" {
            case "function_call": use(id, p["name"] as? String ?? "", (p["arguments"] as? String).flatMap { Self.json(Data($0.utf8)) } ?? [:])
            case "custom_tool_call": use(id, p["name"] as? String ?? "", ["input": p["input"] as? String ?? ""])
            case "local_shell_call": use(id, "shell", p["action"] as? [String: Any] ?? [:])
            case "web_search_call": steps += 1; step = .tool("web_search", p["action"] as? [String: Any] ?? [:])
            case "function_call_output", "custom_tool_call_output": answer(id)
            default: break
            }
        default: break
        }
    }

    /// Markdown signs only get in the way in one line.
    static func plain(_ t: String) -> String {
        String(t.replacingOccurrences(of: "[*`#]+", with: "", options: .regularExpression).split(whereSeparator: \.isWhitespace).joined(separator: " ").prefix(400))
    }
    /// "claude-sonnet-4-5-20250929" → "Sonnet 4.5"
    static func nice(_ model: String?) -> String? {
        guard let m = model, !m.isEmpty else { return nil }
        guard m.hasPrefix("claude-") else { return m }
        let p = m.components(separatedBy: "[")[0].split(separator: "-").dropFirst().filter { !($0.count == 8 && Int($0) != nil) }
        let words = p.filter { Int($0) == nil }.map { $0.capitalized }, numbers = p.filter { Int($0) != nil }
        return (words + [numbers.joined(separator: ".")]).filter { !$0.isEmpty }.joined(separator: " ")
    }
}

// MARK: - Finding them

/// Looks at the user's own processes and at the files agents keep in the home folder. Sends nothing anywhere.
final class AgentWatch: ObservableObject {
    static let shared = AgentWatch()
    @Published private(set) var runs: [AgentRun] = []
    /// A run that just finished, or that needs you.
    var onNews: ((AgentRun, AgentState) -> Void)?
    var busy: [AgentRun] { runs.filter(\.active) }

    private let queue = DispatchQueue(label: "Tactile.agents", qos: .utility)
    private var timer: DispatchSourceTimer?
    // all of this lives on `queue`
    private var found: [Process] = [], lastFind = 0.0
    private var tails: [String: (tail: LogTail, log: AgentLog)] = [:]
    private var paths: [String: URL] = [:]
    private var pulse: [Int32: (cpu: UInt64, at: Double, busyAt: Double, began: Date?)] = [:]
    private var demo = false
    private static let home = FileManager.default.homeDirectoryForCurrentUser
    private var config: AgentConfig { ConfigStore.shared.config.agents }

    struct Process: Equatable { var pid: Int32, parent: Int32, kind: AgentKind, terminal: Bool, folder: String }

    /// Someone who never used an agent doesn't need a tab for them.
    static var used: Bool { [".claude", ".codex", ".gemini", ".local/share/opencode", ".cursor/cli-config.json", ".copilot", ".aider", ".local/share/amp", ".config/goose", ".qwen", ".local/share/crush", ".factory"].contains { FileManager.default.fileExists(atPath: home.appendingPathComponent($0).path) } }

    func start() {
        guard !demo, !ConfigStore.pretend else { return }
        NotchConfig.agentsTab = Self.used
        set(config.enabled)
    }
    func set(_ on: Bool) {
        if !on { timer?.cancel(); timer = nil; if !runs.isEmpty { runs = [] }; return }
        guard timer == nil, !demo, !ConfigStore.pretend else { return }
        let t = DispatchSource.makeTimerSource(queue: queue)
        t.schedule(deadline: .now() + 1, repeating: 1, leeway: .milliseconds(300))
        t.setEventHandler { [weak self] in self?.look() }
        t.resume(); timer = t
    }

    private func look() {
        let now = CACurrentMediaTime()
        if now - lastFind > (found.isEmpty ? 4 : 2.5) { lastFind = now; found = Self.processes() }
        var l: [AgentRun] = []
        for p in found where kill(p.pid, 0) == 0 {
            switch p.kind {
            case .claude: if let r = claude(p) { l.append(r) }
            case .codex: l += codex(p)
            default: if p.terminal { l.append(plain(p, now)) }
            }
        }
        for i in l.indices {
            let g = Self.git(l[i].folder); l[i].project = ((g.root ?? l[i].folder) as NSString).lastPathComponent
            l[i].branch = g.branch ?? l[i].branch; l[i].host = Self.host(l[i].pid)
        }
        let keep = Set(l.map(\.id)); tails = tails.filter { keep.contains($0.key) }; pulse = pulse.filter { k, _ in l.contains { $0.pid == k } }
        l.sort(by: AgentRun.order)
        if timer == nil { lastSeen = l } // only the probe looks without a timer
        DispatchQueue.main.async { self.take(l) }
    }

    private func take(_ l: [AgentRun]) {
        guard timer != nil else { return }
        let old = Dictionary(runs.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        if runs != l { runs = l }
        for r in l { if let was = old[r.id], let n = Self.news(was, r) { onNews?(r.active ? r : was, n) } }
    }
    /// A quick answer is not worth a notice; being stuck always is.
    static func news(_ was: AgentRun, _ now: AgentRun, at: Date = Date()) -> AgentState? {
        if now.state == .waiting, was.state != .waiting { return .waiting }
        if now.state == .idle, was.state == .working, let s = was.since, at.timeIntervalSince(s) > 15 { return .idle }
        return nil
    }

    private func follow(_ id: String, _ url: URL, _ read: (inout AgentLog, Data) -> Void) -> AgentLog {
        var t = tails[id].flatMap { $0.tail.url == url ? $0 : nil } ?? (tail: LogTail(url), log: AgentLog())
        for d in t.tail.lines() { read(&t.log, d) }
        tails[id] = t
        return t.log
    }

    // MARK: Claude Code: a small file for every running session, and a log

    private func claude(_ p: Process) -> AgentRun? {
        let f = Self.home.appendingPathComponent(".claude/sessions/\(p.pid).json")
        guard let d = try? Data(contentsOf: f), let j = (try? JSONSerialization.jsonObject(with: d)) as? [String: Any], let session = j["sessionId"] as? String else { return nil }
        var r = AgentRun(id: "claude-\(p.pid)", pid: p.pid, kind: .claude, folder: j["cwd"] as? String ?? p.folder)
        func date(_ k: String) -> Date? { (j[k] as? Double).map { Date(timeIntervalSince1970: $0 / 1000) } }
        var log = AgentLog()
        if let u = claudeLog(session) {
            log = follow(r.id, u) { $0.claude($1) }
            let helpers = u.deletingPathExtension().appendingPathComponent("subagents")
            r.helpers = ((try? FileManager.default.contentsOfDirectory(at: helpers, includingPropertiesForKeys: [.contentModificationDateKey])) ?? []).filter { $0.pathExtension == "jsonl" && ((try? $0.resourceValues(forKeys: [.contentModificationDateKey]))?.contentModificationDate ?? .distantPast).timeIntervalSinceNow > -45 }.count
        }
        r.state = Self.state(claude: j["status"] as? String, asking: log.asking)
        r.since = r.state == .idle ? date("statusUpdatedAt") : date("promptedAt") ?? log.since ?? date("statusUpdatedAt")
        fill(&r, log); r.title = log.title ?? j["name"] as? String
        return r
    }
    static func state(claude s: String?, asking: Bool) -> AgentState {
        switch s ?? "" { case "busy", "running", "working": return asking ? .waiting : .working; case "idle", "": return .idle; default: return .waiting }
    }
    private func claudeLog(_ session: String) -> URL? {
        if let u = paths[session] { return u }
        let root = Self.home.appendingPathComponent(".claude/projects")
        for d in (try? FileManager.default.contentsOfDirectory(at: root, includingPropertiesForKeys: nil)) ?? [] {
            let u = d.appendingPathComponent(session + ".jsonl")
            if FileManager.default.fileExists(atPath: u.path) { paths[session] = u; return u }
        }
        return nil
    }
    private func fill(_ r: inout AgentRun, _ l: AgentLog) {
        r.step = r.active ? l.step : nil; r.said = l.said; r.model = AgentLog.nice(l.model); r.context = l.context; r.files = l.files.count; r.steps = l.steps; r.branch = l.branch
    }

    // MARK: Codex: the logs it holds open

    private func codex(_ p: Process) -> [AgentRun] {
        let logs = Self.openFiles(p.pid).filter { $0.contains("/rollout-") && $0.hasSuffix(".jsonl") }
        if logs.isEmpty { return p.terminal ? [plain(p, CACurrentMediaTime())] : [] }
        return Set(logs).compactMap { path in
            let u = URL(fileURLWithPath: path), id = "codex-" + u.lastPathComponent
            if tails[id] == nil, let h = try? FileHandle(forReadingFrom: u) { // the first line says where it works
                var log = AgentLog(); if let d = try? h.read(upToCount: 1_000_000), let line = d.split(separator: 10).first { log.codex(Data(line)) }
                try? h.close(); tails[id] = (LogTail(u), log)
            }
            let log = follow(id, u) { $0.codex($1) }
            guard p.terminal || log.busy == true else { return nil }
            var r = AgentRun(id: id, pid: p.pid, kind: .codex, folder: log.folder ?? p.folder)
            r.state = log.busy == true ? (log.asking ? .waiting : .working) : .idle; r.since = log.since; fill(&r, log); r.title = log.title
            return r
        }
    }

    // MARK: The others: only whether they are busy

    private func plain(_ p: Process, _ now: Double) -> AgentRun {
        var r = AgentRun(id: "\(p.kind.rawValue)-\(p.pid)", pid: p.pid, kind: p.kind, folder: p.folder)
        let cpu = Self.cpu(p.pid); var s = pulse[p.pid] ?? (cpu, now, -100, nil)
        if now - s.at > 0.5 {
            let share = Double(cpu &- min(cpu, s.cpu)) / 1e9 / (now - s.at)
            if share > 0.03 { s.busyAt = now }
            let busy = now - s.busyAt < 6
            if busy, s.began == nil { s.began = Date() }; if !busy { s.began = nil }
            s.cpu = cpu; s.at = now
        }
        pulse[p.pid] = s; r.state = s.began == nil ? .idle : .working; r.since = s.began
        return r
    }

    // MARK: The system

    private static func processes() -> [Process] {
        var mib = [CTL_KERN, KERN_PROC, KERN_PROC_UID, Int32(getuid())], size = 0
        guard sysctl(&mib, 4, nil, &size, nil, 0) == 0 else { return [] }
        var l = [kinfo_proc](repeating: kinfo_proc(), count: size / MemoryLayout<kinfo_proc>.stride + 16); size = l.count * MemoryLayout<kinfo_proc>.stride
        guard sysctl(&mib, 4, &l, &size, nil, 0) == 0 else { return [] }
        var out: [Process] = []
        for k in l.prefix(size / MemoryLayout<kinfo_proc>.stride) {
            let pid = k.kp_proc.p_pid; var c = k.kp_proc.p_comm
            let comm = withUnsafeBytes(of: &c) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) }
            let runtime = ["node", "bun", "deno"].contains(comm) || comm.lowercased().hasPrefix("python")
            var b = [CChar](repeating: 0, count: 4096); let path = proc_pidpath(pid, &b, 4096) > 0 ? String(cString: b) : comm
            guard let kind = AgentKind.of(program: comm, script: runtime ? script(pid) : nil) ?? (runtime ? nil : AgentKind.of(program: path, script: nil)) else { continue }
            out.append(Process(pid: pid, parent: k.kp_eproc.e_ppid, kind: kind, terminal: k.kp_eproc.e_tdev != -1, folder: folder(pid)))
        }
        // a launcher script and the program it starts are one agent
        return out.filter { p in !out.contains { $0.parent == p.pid && $0.kind == p.kind && p.kind != .claude } }
    }
    private static func script(_ pid: Int32) -> String? {
        var mib = [CTL_KERN, KERN_PROCARGS2, pid], size = 0
        guard sysctl(&mib, 3, nil, &size, nil, 0) == 0, size > 4 else { return nil }
        var b = [UInt8](repeating: 0, count: size); guard sysctl(&mib, 3, &b, &size, nil, 0) == 0 else { return nil }
        return firstScript(Array(b.prefix(size)))
    }
    /// The arguments as the system lays them out: a count, the program, padding, then each one.
    static func firstScript(_ b: [UInt8]) -> String? {
        guard b.count > 4 else { return nil }
        let count = Int(b[0]) | Int(b[1]) << 8, body = b.dropFirst(4)
        let words = body.drop { $0 != 0 }.drop { $0 == 0 }.split(separator: 0, omittingEmptySubsequences: false).prefix(count).map { String(decoding: $0, as: UTF8.self) }
        return words.dropFirst().first { !$0.hasPrefix("-") }
    }
    private static func folder(_ pid: Int32) -> String {
        var i = proc_vnodepathinfo(); let n = Int32(MemoryLayout<proc_vnodepathinfo>.size)
        guard proc_pidinfo(pid, PROC_PIDVNODEPATHINFO, 0, &i, n) == n else { return "" }
        return withUnsafeBytes(of: &i.pvi_cdir.vip_path) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) }
    }
    private static func openFiles(_ pid: Int32) -> [String] {
        let n = proc_pidinfo(pid, PROC_PIDLISTFDS, 0, nil, 0); guard n > 0 else { return [] }
        var l = [proc_fdinfo](repeating: proc_fdinfo(), count: Int(n) / MemoryLayout<proc_fdinfo>.stride + 8)
        let got = proc_pidinfo(pid, PROC_PIDLISTFDS, 0, &l, Int32(l.count * MemoryLayout<proc_fdinfo>.stride)); guard got > 0 else { return [] }
        return l.prefix(Int(got) / MemoryLayout<proc_fdinfo>.stride).compactMap { f in
            guard f.proc_fdtype == UInt32(PROX_FDTYPE_VNODE) else { return nil }
            var v = vnode_fdinfowithpath(); let s = Int32(MemoryLayout<vnode_fdinfowithpath>.size)
            guard proc_pidfdinfo(pid, f.proc_fd, PROC_PIDFDVNODEPATHINFO, &v, s) == s else { return nil }
            return withUnsafeBytes(of: &v.pvip.vip_path) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) }
        }
    }
    private static let tick: Double = { var t = mach_timebase_info(); mach_timebase_info(&t); return Double(t.numer) / Double(max(t.denom, 1)) }()
    private static func cpu(_ pid: Int32) -> UInt64 {
        var i = proc_taskinfo(); let n = Int32(MemoryLayout<proc_taskinfo>.size)
        return proc_pidinfo(pid, PROC_PIDTASKINFO, 0, &i, n) == n ? UInt64(Double(i.pti_total_user + i.pti_total_system) * tick) : 0
    }
    /// The app the terminal belongs to, found by going up from child to parent.
    private static func host(_ pid: Int32) -> Int32? {
        var p = pid, app: Int32?
        for _ in 0..<12 {
            var i = proc_bsdinfo(); let n = Int32(MemoryLayout<proc_bsdinfo>.size)
            guard proc_pidinfo(p, PROC_PIDTBSDINFO, 0, &i, n) == n, i.pbi_ppid > 1 else { break }
            p = Int32(i.pbi_ppid); var b = [CChar](repeating: 0, count: 4096)
            if proc_pidpath(p, &b, 4096) > 0, String(cString: b).contains(".app/Contents/MacOS/") { app = p }
        }
        return app
    }
    /// The project's top folder and branch, read from the folder itself.
    static func git(_ folder: String) -> (root: String?, branch: String?) {
        var d = folder
        while d.count > 1 {
            let g = d + "/.git"; var dir: ObjCBool = false
            if FileManager.default.fileExists(atPath: g, isDirectory: &dir) {
                var place = g
                if !dir.boolValue, let s = try? String(contentsOfFile: g, encoding: .utf8), s.hasPrefix("gitdir: ") { let t = s.dropFirst(8).trimmingCharacters(in: .whitespacesAndNewlines); place = t.hasPrefix("/") ? t : d + "/" + t }
                let head = (try? String(contentsOfFile: place + "/HEAD", encoding: .utf8))?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                return (d, head.hasPrefix("ref: refs/heads/") ? String(head.dropFirst(16)) : nil)
            }
            d = (d as NSString).deletingLastPathComponent
        }
        return (nil, nil)
    }

    static func show(_ r: AgentRun) {
        guard let h = r.host, let a = NSRunningApplication(processIdentifier: h) else { return }
        a.activate(options: [.activateAllWindows])
    }

    /// For a look from the terminal: counts and states, no words from any chat.
    func probe(_ seconds: Int) {
        var spent = 0.0
        for i in 0..<seconds {
            let t = CACurrentMediaTime(); queue.sync { look() }; if i > 0 { spent = max(spent, CACurrentMediaTime() - t) } else { print(String(format: "first look %.0f ms", (CACurrentMediaTime() - t) * 1000)) }
            usleep(900_000)
        }
        let l = queue.sync { () -> [(String, Bool, Bool)] in tails.map { ($0.key, $0.value.log.step != nil, $0.value.log.title != nil) } }
        print(String(format: "later looks at most %.0f ms", spent * 1000), "· logs followed", l.count)
        RunLoop.main.run(until: Date().addingTimeInterval(0.2)); lastSeen.forEach { print($0.kind.name, $0.state.label, "· step", $0.step != nil, "· title", $0.title != nil, "· model", $0.model ?? "-", "· context", $0.context, "· files", $0.files, "· steps", $0.steps, "· helpers", $0.helpers, "· host", $0.host != nil, "· branch", $0.branch != nil, "· since", $0.since.map { Int(-$0.timeIntervalSinceNow) } ?? -1) }
    }
    private var lastSeen: [AgentRun] = []

    /// For the pictures.
    func loadDemo(_ n: Int = 3) {
        demo = true; NotchConfig.agentsTab = true
        runs = [
            AgentRun(id: "1", pid: 1, kind: .claude, folder: "/weather-app", project: "weather-app", branch: "radar-map", title: "Add a rain radar to the map", state: .working, since: Date(timeIntervalSinceNow: -252), step: AgentStep(symbol: "pencil", verb: "Editing", target: "RadarLayer.swift"), said: "The tiles load now. Next I'm fading the old frame out so the rain moves smoothly instead of jumping.", model: "Opus 5.6", context: 142_000, files: 6, steps: 23, helpers: 2, host: 1),
            AgentRun(id: "2", pid: 2, kind: .codex, folder: "/shop", project: "shop", branch: "main", title: "Fix the failing checkout tests", state: .waiting, since: Date(timeIntervalSinceNow: -71), step: AgentStep(symbol: "questionmark.bubble.fill", verb: "Has a question for you"), said: "Two tests disagree about how discounts are rounded.", model: "gpt-5-codex", context: 58_000, files: 2, steps: 9, host: 1),
            AgentRun(id: "3", pid: 3, kind: .gemini, folder: "/notes", project: "notes", branch: "docs", state: .idle),
        ].prefix(n).sorted(by: AgentRun.order)
    }
}

struct AgentConfig: Codable, Equatable {
    var enabled = true
    var closed = true
    var notices = true
    var haptic = true
    /// Off hides what is being worked on, for shared screens.
    var details = true
}

// MARK: - Drawing

/// Fades its colour over the mark and away again. The system runs it, so the app itself doesn't redraw.
private struct Breath: NSViewRepresentable {
    let colour: NSColor
    final class Layer: NSView {
        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            layer?.removeAllAnimations()
            guard window != nil, !NSWorkspace.shared.accessibilityDisplayShouldReduceMotion else { return }
            let a = CABasicAnimation(keyPath: "opacity"); a.fromValue = 0; a.toValue = 0.6; a.duration = 0.9; a.autoreverses = true; a.repeatCount = .infinity
            a.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut); a.isRemovedOnCompletion = false; layer?.add(a, forKey: "breath")
        }
    }
    func makeNSView(context: Context) -> Layer { let v = Layer(); v.wantsLayer = true; v.layer?.opacity = 0; v.layer?.backgroundColor = colour.cgColor; return v }
    func updateNSView(_ v: Layer, context: Context) {}
}

struct AgentMark: View {
    let run: AgentRun
    var size: CGFloat = 20
    /// A dot in the project's own colour tells two of the same agent apart.
    var dot = false
    var body: some View {
        RoundedRectangle(cornerRadius: size * 0.3, style: .continuous).fill(run.kind.colour)
            .frame(width: size, height: size)
            .overlay {
                if let i = AgentArt.image(run.kind) { Image(nsImage: i).resizable().aspectRatio(contentMode: .fit).frame(width: size * 0.66, height: size * 0.66).foregroundStyle(run.kind.ink) }
                else { Image(systemName: run.kind.symbol).font(.system(size: size * 0.5, weight: .heavy)).foregroundStyle(.white) }
            }
            .overlay { if run.state == .working { Breath(colour: NSColor(run.kind.colour)).clipShape(RoundedRectangle(cornerRadius: size * 0.3, style: .continuous)).allowsHitTesting(false) } }
            .overlay(alignment: .bottomTrailing) {
                if dot || run.state == .waiting { Circle().fill(run.state == .waiting ? Dawn.amber : Self.colour(run.project)).frame(width: size * 0.36, height: size * 0.36).overlay(Circle().strokeBorder(.black, lineWidth: 1.5).padding(-1.5)).offset(x: 2, y: 2) }
            }
            .accessibilityLabel("\(run.kind.name), \(run.project), \(run.state.label)")
    }
    static func colour(_ project: String) -> Color { Color(hue: Double(project.utf8.reduce(UInt32(5381)) { $0 &* 33 &+ UInt32($1) } % 360) / 360, saturation: 0.65, brightness: 1) }
}

/// Beside the closed notch: who is at it, and for how long.
struct AgentWings: View {
    let notch: CGSize, wing: CGFloat
    let art: AnyView?
    @ObservedObject private var watch = AgentWatch.shared
    var body: some View {
        let l = watch.busy, waiting = l.filter { $0.state == .waiting }.count
        Wings(notch: notch, wing: wing) { if let art { art } else { marks(l) } } right: {
            if art != nil { marks(l) }
            else if waiting > 0 { Label("\(waiting)", systemImage: "hand.raised.fill").labelStyle(.titleAndIcon).foregroundStyle(Dawn.amber).font(.system(size: 11.5, weight: .bold, design: .rounded)) }
            else if l.count > 1 { Text("\(l.count) busy").font(.system(size: 11.5, weight: .semibold, design: .rounded)) }
            else if let s = l.first?.since { AgentClock(since: s).font(.system(size: 11.5, weight: .semibold, design: .rounded)) }
        }
    }
    private func marks(_ l: [AgentRun]) -> some View {
        HStack(spacing: l.count > 2 ? -3 : 4) {
            ForEach(l.prefix(3)) { AgentMark(run: $0, size: min(notch.height - 12, 20), dot: Set(l.map(\.project)).count > 1) }
            if l.count > 3 { Text("+\(l.count - 3)").font(.system(size: 10, weight: .bold, design: .rounded)).padding(.leading, 6) }
        }
    }
}

struct AgentClock: View {
    let since: Date
    var body: some View { TimelineView(.periodic(from: since, by: 1)) { Text(AgentRun.clock($0.date.timeIntervalSince(since))).monospacedDigit() } }
}

/// "Claude is done" under the notch.
struct AgentNotice: View {
    let run: AgentRun, state: AgentState
    var body: some View {
        HStack(spacing: 11) {
            AgentMark(run: run, size: 26)
            VStack(alignment: .leading, spacing: 1) {
                Text(state == .waiting ? "\(run.kind.name) needs you" : "\(run.kind.name) is done").font(.system(size: 13, weight: .bold, design: .rounded))
                Text(run.project).font(.system(size: 11, weight: .medium)).foregroundStyle(.white.faint(0.6)).lineLimit(1)
            }
            Spacer(minLength: 0)
            if state == .waiting { Image(systemName: "hand.raised.fill").foregroundStyle(Dawn.amber) }
            else { Image(systemName: "checkmark.circle.fill").foregroundStyle(.green); if let s = run.since { Text(AgentRun.clock(Date().timeIntervalSince(s))).font(.system(size: 12, weight: .semibold, design: .rounded)).monospacedDigit() } }
        }
        .padding(.horizontal, 18)
    }
}

/// The notch tab: everyone on the left, the chosen one in full on the right.
struct AgentsBlock: View {
    var tight = false
    @ObservedObject private var watch = AgentWatch.shared
    @ObservedObject private var store = ConfigStore.shared
    @State private var chosen: String?

    var body: some View {
        let l = watch.runs, run = l.first { $0.id == chosen } ?? l.first
        if let run {
            if tight { list(l, run) } else {
                HStack(alignment: .top, spacing: 14) {
                    if l.count > 1 { list(l, run).frame(width: 176) }
                    detail(run).id(run.id).transition(.opacity)
                }
            }
        } else {
            VStack(spacing: 8) {
                Image(systemName: "moon.zzz.fill").font(.system(size: 24)).foregroundStyle(.white.faint(0.4))
                Text(store.config.agents.enabled ? "No agents running" : "Agents are off").font(.system(size: 12.5, weight: .semibold)).foregroundStyle(.white.faint(0.6))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func list(_ l: [AgentRun], _ run: AgentRun) -> some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 4) {
                ForEach(l) { r in
                    Button { withAnimation(.easeOut(duration: 0.15)) { chosen = r.id }; if tight { AgentWatch.show(r) } } label: {
                        HStack(spacing: 9) {
                            AgentMark(run: r, size: 24, dot: l.count > 1)
                            VStack(alignment: .leading, spacing: 0) {
                                Text(r.project).font(.system(size: 12, weight: .semibold)).lineLimit(1)
                                Text(r.state == .working && store.config.agents.details ? r.step?.verb ?? r.state.label : r.state.label).font(.system(size: 10.5)).foregroundStyle(r.state == .waiting ? Dawn.amber : .white.opacity(0.5)).lineLimit(1)
                            }
                            Spacer(minLength: 0)
                            if r.active, let s = r.since { AgentClock(since: s).font(.system(size: 10, weight: .medium, design: .rounded)).foregroundStyle(.white.faint(0.5)) }
                        }
                        .padding(.horizontal, 7).padding(.vertical, 6)
                        .background(RoundedRectangle(cornerRadius: corner(11), style: .continuous).fill(.white.opacity(r.id == run.id && !tight ? 0.14 : 0.04))).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func detail(_ r: AgentRun) -> some View {
        let full = store.config.agents.details
        return VStack(alignment: .leading, spacing: 7) {
            HStack(spacing: 9) {
                if watch.runs.count == 1 { AgentMark(run: r, size: 28) }
                VStack(alignment: .leading, spacing: 1) {
                    Text(full ? r.title ?? r.project : r.project).font(.system(size: 14, weight: .bold)).lineLimit(1)
                    Text([r.kind.name, r.project, r.branch, r.model].compactMap { $0 }.joined(separator: "  ·  ")).font(.system(size: 10.5, weight: .medium)).foregroundStyle(.white.faint(0.55)).lineLimit(1)
                }
                Spacer(minLength: 4)
                HStack(spacing: 5) {
                    Circle().fill(r.state.colour).frame(width: 6, height: 6)
                    if r.active, let s = r.since { AgentClock(since: s) } else { Text(r.state.label) }
                }
                .font(.system(size: 11.5, weight: .semibold, design: .rounded)).fixedSize()
            }
            if full, let s = r.step {
                HStack(spacing: 7) {
                    Image(systemName: s.symbol).font(.system(size: 10.5, weight: .bold)).foregroundStyle(r.state == .waiting ? Dawn.amber : Dawn.tangerine).frame(width: 14)
                    Text(s.verb).font(.system(size: 11.5, weight: .semibold)).fixedSize()
                    Text(s.target).font(.system(size: 11, design: .monospaced)).foregroundStyle(.white.faint(0.7)).lineLimit(1).truncationMode(.middle)
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 9).padding(.vertical, 6).background(RoundedRectangle(cornerRadius: corner(9), style: .continuous).fill(.white.opacity(0.08)))
            }
            if full, !r.said.isEmpty { Text(r.said).font(.system(size: 11.5)).foregroundStyle(.white.faint(0.75)).lineLimit(r.step == nil ? 4 : 2).frame(maxWidth: .infinity, alignment: .leading) }
            Spacer(minLength: 0)
            HStack(spacing: 12) {
                if r.context > 0 { fact("brain", r.context < 1000 ? "\(r.context)" : "\(r.context / 1000)K", "Tokens it has in mind") }
                if r.files > 0 { fact("doc.fill", "\(r.files)", "Files changed") }
                if r.steps > 0 { fact("hammer.fill", "\(r.steps)", "Steps so far") }
                if r.helpers > 0 { fact("person.2.fill", "\(r.helpers)", "Helpers at work") }
                Spacer(minLength: 0)
                if r.host != nil { Button { AgentWatch.show(r) } label: { Label("Go to it", systemImage: "arrow.up.forward").font(.system(size: 11, weight: .semibold)).padding(.horizontal, 11).padding(.vertical, 5).background(Pill().fill(.white.opacity(0.14))) }.buttonStyle(PressableButtonStyle()) }
            }
        }
    }
    private func fact(_ symbol: String, _ text: String, _ help: String) -> some View {
        HStack(spacing: 4) { Image(systemName: symbol).font(.system(size: 9.5)).foregroundStyle(.white.faint(0.45)); Text(text).monospacedDigit() }.font(.system(size: 11, weight: .semibold, design: .rounded)).help(help).accessibilityLabel("\(help): \(text)")
    }
}

struct AgentSettings: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        Section {
            Toggle("Watch AI agents", isOn: $store.config.agents.enabled)
            if store.config.agents.enabled {
                Toggle("Show them beside the closed notch", isOn: $store.config.agents.closed)
                Toggle("Tell me when one is done or needs me", isOn: $store.config.agents.notices)
                Toggle("With a tap on the trackpad", isOn: $store.config.agents.haptic).disabled(!store.config.agents.notices)
                Toggle("Show what they are doing", isOn: $store.config.agents.details)
            }
        } header: { Text("AI agents") } footer: { Footnote("Full details for Claude Code and Codex. Gemini, Copilot, Cursor, OpenCode, Aider and others show their project and whether they are busy. Nothing leaves this Mac.") }
    }
}
