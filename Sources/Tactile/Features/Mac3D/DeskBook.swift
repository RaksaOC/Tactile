import AppKit
import Combine

/// One device that was connected to this Mac at some time.
struct DeskNote: Codable, Equatable, Identifiable {
    enum Kind: String, Codable, CaseIterable { case monitor, tablet, keyboard, mouse, trackpad, drive, gadget }
    var id: String, kind: Kind, name: String, symbol: String, first: Date, last: Date
    /// To put it on the desk while it is away.
    var display: MacDesk.Display?, gadget: MacGadget?, magic = false
    /// Its place on the desk.
    var node: String { switch kind { case .monitor, .tablet: "screen:" + name; case .gadget: "gadget:" + (gadget?.shape.rawValue ?? ""); default: kind.rawValue } }
}

/// Remembers every device this Mac has worked with. Names and kinds only, in a file of its own beside the settings; nothing leaves the Mac.
final class DeskBook: ObservableObject {
    static let shared = DeskBook()
    @Published private(set) var all: [DeskNote] = []
    /// What is on the desk now, already with its looks.
    @Published private(set) var desk = MacDesk()
    @Published private(set) var here: Set<String> = []
    private var file: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("devices.json") }
    private var bag = Set<AnyCancellable>(), clock: Timer?, eyes = 0, last = Date.distantPast

    private init() {
        if ConfigStore.pretend { let d = Self.mine ? MacDesk.now(plain: true) : .sample; take(d); return }
        if let d = try? Data(contentsOf: file), let a = try? JSONDecoder().decode([Lossy].self, from: d) { all = a.compactMap(\.note) }
    }
    private struct Lossy: Decodable { let note: DeskNote?; init(from d: Decoder) throws { note = try? DeskNote(from: d) } }
    private static var mine: Bool { CommandLine.arguments.contains("--my-desk") }

    func start() {
        NotificationCenter.default.publisher(for: NSApplication.didChangeScreenParametersNotification).debounce(for: 0.5, scheduler: RunLoop.main).sink { [weak self] _ in self?.scan() }.store(in: &bag)
        ConfigStore.shared.$config.map(\.desk).removeDuplicates().dropFirst().receive(on: RunLoop.main).sink { [weak self] _ in self?.dress() }.store(in: &bag)
        WindowSight.shared.$open.dropFirst().receive(on: RunLoop.main).sink { [weak self] o in self?.tick(); if o { self?.scan() } }.store(in: &bag)
        tick(); DispatchQueue.main.asyncAfter(deadline: .now() + 4) { [weak self] in self?.scan() }
    }
    /// Somebody looks at the desk: check more often what is there.
    func watch(_ yes: Bool) { eyes = max(eyes + (yes ? 1 : -1), 0); tick(); if yes { scan() } }
    private func tick() {
        let near = eyes > 0 && WindowSight.shared.open
        clock?.invalidate(); clock = Timer.scheduledTimer(withTimeInterval: near ? 5 : 60, repeats: true) { [weak self] _ in self?.scan() }; clock?.tolerance = near ? 1 : 15
    }
    func scan() {
        MacNearby.shared.scan { [weak self] in self?.look() }; look()
    }
    private func look() { take(ConfigStore.pretend && !Self.mine ? .sample : .now(plain: true)) }
    private var seen = MacDesk()
    /// An iPad is only "iPad" until it has said which one it is. One of the same size that was here before is the same one.
    static func known(_ d: MacDesk, _ all: [DeskNote]) -> MacDesk {
        var d = d; for i in d.displays.indices where d.displays[i].pad != nil && d.displays[i].name == plain {
            if let o = all.first(where: { $0.kind == .tablet && $0.name != plain && same($0.display, d.displays[i]) }) { d.displays[i].name = o.name; d.displays[i].pad = o.display?.pad ?? d.displays[i].pad } }
        return d
    }
    private static let plain = "iPad"
    private static func same(_ a: MacDesk.Display?, _ b: MacDesk.Display) -> Bool { guard let a = a?.cm else { return false }; return abs(max(a.width, a.height) - max(b.cm.width, b.cm.height)) < 0.2 }
    static func tidy(_ all: [DeskNote]) -> [DeskNote] { all.filter { n in !(n.kind == .tablet && n.name == plain && all.contains { $0.kind == .tablet && $0.name != plain && n.display != nil && same($0.display, n.display!) }) } }

    private func take(_ d: MacDesk) {
        let d = Self.known(d, all); seen = d; let now = Date(), notes = Self.notes(d, at: now); var a = all, ids = Set(notes.map(\.id))
        for n in notes { if let i = a.firstIndex(where: { $0.id == n.id }) { var m = n; m.first = a[i].first; a[i] = m } else { a.append(n) } }
        a = Self.tidy(a)
        // written down when something is new, and now and then for when it was last here
        let news = a.count != all.count || ids != here; if news || now.timeIntervalSince(last) > 900 { last = now; if a != all { all = a }; save() }
        if ids != here { swap(&ids, &here) }; dress()
    }
    /// The same devices with the looks and the places they were given.
    private func dress() { let d = Self.dressed(seen, ConfigStore.shared.config.desk, all, here); if d != desk { desk = d } }
    private func save() { guard !ConfigStore.pretend, !ConfigStore.scratch, let d = try? JSONEncoder().encode(all) else { return }; try? d.write(to: file, options: .atomic) }
    func forget(_ n: DeskNote) { all.removeAll { $0.id == n.id }; ConfigStore.shared.config.desk.looks[n.id] = nil; ConfigStore.shared.config.desk.kept.removeAll { $0 == n.id }; ConfigStore.shared.config.desk.hidden.removeAll { $0 == n.id }; save() }

    static func notes(_ d: MacDesk, at t: Date) -> [DeskNote] {
        func note(_ k: DeskNote.Kind, _ name: String, _ symbol: String) -> DeskNote { DeskNote(id: k.rawValue + ":" + name, kind: k, name: name, symbol: symbol, first: t, last: t) }
        var out: [DeskNote] = []
        for s in d.displays { var n = note(s.pad == nil ? .monitor : .tablet, s.name, s.pad != nil ? "ipad.landscape" : s.tall ? "rectangle.portrait" : "display"); n.display = s; out.append(n) }
        if d.keyboard != .none { var n = note(.keyboard, d.names["keyboard"] ?? "Keyboard", "keyboard.fill"); n.magic = d.keyboard == .magic; out.append(n) }
        if d.mouse != .none { var n = note(.mouse, d.names["mouse"] ?? "Mouse", d.mouse == .magic ? "magicmouse.fill" : "computermouse.fill"); n.magic = d.mouse == .magic; out.append(n) }
        if d.trackpad { out.append(note(.trackpad, d.names["trackpad"] ?? "Trackpad", "rectangle.and.hand.point.up.left.fill")) }
        if d.drive { out.append(note(.drive, "Drive", "externaldrive.fill")) }
        for g in d.gadgets { var n = note(.gadget, g.title, g.symbol); n.gadget = g; out.append(n) }
        // two monitors of the same make
        var seen: [String: Int] = [:]; for i in out.indices { let k = seen[out[i].id, default: 0]; seen[out[i].id] = k + 1; if k > 0 { out[i].id += " \(k + 1)" } }
        return out
    }

    static func dressed(_ d: MacDesk, _ c: DeskConfig, _ all: [DeskNote], _ here: Set<String>) -> MacDesk {
        var d = d; let now = notes(d, at: .distantPast); d.style = c; d.ids = [:]
        for n in now { d.ids[n.display.map { "screen:\($0.id)" } ?? n.node] = n.id }
        for n in now where c.hidden.contains(n.id) { switch n.kind {
            case .monitor, .tablet: if n.display?.main != true { d.displays.removeAll { $0.id == n.display?.id } }
            case .keyboard: d.keyboard = .none; d.numpad = false; case .mouse: d.mouse = .none; case .trackpad: d.trackpad = false; case .drive: d.drive = false
            case .gadget: d.gadgets.removeAll { $0 == n.gadget } } }
        // what is away but stays on the desk, where nothing else took its place
        for n in all where c.kept.contains(n.id) && !here.contains(n.id) {
            switch n.kind {
            case .monitor, .tablet: if var s = n.display { s.id = 0x7000_0000 + UInt32(d.displays.count); s.main = false; let edge = d.displays.map(\.frame.maxX).max() ?? 1500; s.frame.origin = CGPoint(x: edge, y: 0); d.displays.append(s); d.ids["screen:\(s.id)"] = n.id }
            case .keyboard: if d.keyboard == .none { d.keyboard = n.magic ? .magic : .plain; d.ids["keyboard"] = n.id }
            case .mouse: if d.mouse == .none { d.mouse = n.magic ? .magic : .plain; d.ids["mouse"] = n.id }
            case .trackpad: if !d.trackpad { d.trackpad = true; d.ids["trackpad"] = n.id }
            case .drive: d.drive = true; d.ids["drive"] = n.id
            case .gadget: if let g = n.gadget, !d.gadgets.contains(where: { $0.shape == g.shape }), g.shape != .charger { d.gadgets.append(g); d.ids[n.node] = n.id } }
        }
        // another monitor may lead now
        if let i = d.displays.firstIndex(where: { $0.pad == nil }), !d.displays.contains(where: { $0.main && $0.pad == nil }) { d.displays[i].main = true }
        return d
    }
}
