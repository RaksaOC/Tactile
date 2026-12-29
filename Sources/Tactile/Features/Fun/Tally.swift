import AppKit
import Combine
import SwiftUI

/// Counts, never contents: how many keys, not which.
enum Tallied: String, CaseIterable, Codable {
    case keys, clicks, scrolled, travelled, slaps, screenshots, converted, strips, faces, wins, focus, lids, nights, texts, colours, petted, plugs
    var label: String {
        switch self {
        case .keys: return "keys pressed"; case .clicks: return "clicks"; case .scrolled: return "metres scrolled"; case .travelled: return "metres by pointer"; case .slaps: return "slaps"; case .screenshots: return "screenshots"; case .converted: return "files converted"; case .strips: return "photo strips"
        case .faces: return "daily faces"; case .wins: return "games won"; case .focus: return "minutes of focus"; case .lids: return "times opened"; case .nights: return "late nights"; case .texts: return "texts copied"; case .colours: return "colours grabbed"; case .petted: return "pats for the pet"; case .plugs: return "times plugged in"
        }
    }
    var symbol: String {
        switch self {
        case .keys: return "keyboard.fill"; case .clicks: return "cursorarrow.click.2"; case .scrolled: return "scroll.fill"; case .travelled: return "figure.walk"; case .slaps: return "hand.raised.fill"; case .screenshots: return "camera.viewfinder"; case .converted: return "arrow.triangle.2.circlepath"; case .strips: return "photo.stack.fill"
        case .faces: return "face.smiling.inverse"; case .wins: return "trophy.fill"; case .focus: return "timer"; case .lids: return "laptopcomputer"; case .nights: return "moon.stars.fill"; case .texts: return "text.viewfinder"; case .colours: return "eyedropper.halffull"; case .petted: return "heart.fill"; case .plugs: return "bolt.fill"
        }
    }
}
struct Award: Identifiable {
    let id: String, title: String, need: String, symbol: String, what: Tallied, goal: Double
    static let all: [Award] = [
        Award(id: "slap10", title: "Rough love", need: "Slap your Mac 10 times", symbol: "hand.raised.fill", what: .slaps, goal: 10), Award(id: "slap100", title: "It had it coming", need: "Slap your Mac 100 times", symbol: "hand.raised.fingers.spread.fill", what: .slaps, goal: 100),
        Award(id: "scroll", title: "Marathon thumb", need: "Scroll 42 kilometres", symbol: "scroll.fill", what: .scrolled, goal: 42_195), Award(id: "tower", title: "Up the tower", need: "Scroll 330 metres", symbol: "building.fill", what: .scrolled, goal: 330), Award(id: "walk", title: "Mouse on a stroll", need: "Move the pointer 5 kilometres", symbol: "figure.walk", what: .travelled, goal: 5000),
        Award(id: "keys", title: "Novelist", need: "Press 500,000 keys", symbol: "book.fill", what: .keys, goal: 500_000), Award(id: "shots", title: "Paparazzi", need: "Take 50 screenshots", symbol: "camera.fill", what: .screenshots, goal: 50), Award(id: "convert", title: "Alchemist", need: "Convert 25 files", symbol: "testtube.2", what: .converted, goal: 25),
        Award(id: "focus", title: "Deep water", need: "Focus for 10 hours", symbol: "drop.fill", what: .focus, goal: 600), Award(id: "night", title: "Night owl", need: "Still here after 2 am, 5 times", symbol: "moon.stars.fill", what: .nights, goal: 5), Award(id: "faces", title: "Thirty faces", need: "30 daily pictures", symbol: "face.smiling.inverse", what: .faces, goal: 30),
        Award(id: "strip", title: "Say cheese", need: "Make a photo strip", symbol: "photo.stack.fill", what: .strips, goal: 1), Award(id: "wins", title: "Champion of the notch", need: "Win 10 games", symbol: "trophy.fill", what: .wins, goal: 10), Award(id: "pet", title: "Best friends", need: "Pat your pet 100 times", symbol: "heart.fill", what: .petted, goal: 100), Award(id: "colour", title: "Good eye", need: "Grab 20 colours", symbol: "eyedropper.full", what: .colours, goal: 20),
    ]
}
struct TallyBook: Codable, Equatable {
    var days: [String: [String: Double]] = [:]
    var apps: [String: [String: Double]] = [:]   // month → app → minutes in front
    var hours: [String: [Double]] = [:]          // month → 24 hours of the day, minutes
    var won: [String: Date] = [:]
    mutating func add(_ t: Tallied, _ n: Double, _ day: String) { days[day, default: [:]][t.rawValue, default: 0] += n }
    func total(_ t: Tallied, _ prefix: String = "") -> Double { days.reduce(0) { $1.key.hasPrefix(prefix) ? $0 + ($1.value[t.rawValue] ?? 0) : $0 } }
    /// Newly earned ones.
    mutating func earn(_ now: Date) -> [Award] { let l = Award.all.filter { won[$0.id] == nil && total($0.what) >= $0.goal }; l.forEach { won[$0.id] = now }; return l }
    func top(_ prefix: String) -> [(String, Double)] { var s: [String: Double] = [:]; for (m, a) in apps where m.hasPrefix(prefix) { for (k, v) in a { s[k, default: 0] += v } }; return s.sorted { $0.value > $1.value }.map { ($0.key, $0.value) } }
    func day(_ prefix: String) -> [Double] { hours.filter { $0.key.hasPrefix(prefix) }.values.reduce([Double](repeating: 0, count: 24)) { a, b in zip(a, b).map { $0 + $1 } } }
}
final class Tally: ObservableObject {
    static let shared = Tally()
    @Published private(set) var book = TallyBook()
    private var live = TallyBook(), monitors: [Any] = [], timer: Timer?, bag = Set<AnyCancellable>(), last: CGPoint?, dirty = false, late = "", shut = false
    private var file: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("tally.json") }
    /// Pixels to metres on an ordinary screen.
    static let metre = 5000.0

    func start() {
        guard !ConfigStore.pretend else { return }
        if let d = try? Data(contentsOf: file), let b = try? JSONDecoder().decode(TallyBook.self, from: d) { live = b; book = b }
        ConfigStore.shared.$config.map { [$0.fun.tally, $0.fun.tally && $0.fun.tallyKeys] }.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] v in self?.run(v[0], v[1]) }.store(in: &bag)
        ActivityBus.shared.handlers.append { [weak self] e in switch e { case .slap: self?.add(.slaps); case .port: self?.add(.plugs); default: break } }
        FocusTimer.shared.$running.removeDuplicates().sink { [weak self] on in self?.focusing = on }.store(in: &bag)
    }
    private var focusing = false
    private func run(_ on: Bool, _ keys: Bool) {
        monitors.forEach(NSEvent.removeMonitor); monitors = []; timer?.invalidate(); timer = nil; LidAngleSensor.shared.unobserve("tally")
        KeyTap.shared.watch("tally", keys ? { [weak self] t, e in if t == .keyDown, e.getIntegerValueField(.keyboardEventAutorepeat) == 0 { self?.add(.keys) } } : nil)
        guard on else { return }
        let put = { (m: NSEvent.EventTypeMask, f: @escaping (NSEvent) -> Void) in if let x = NSEvent.addGlobalMonitorForEvents(matching: m, handler: f) { self.monitors.append(x) } }
        put([.leftMouseDown, .rightMouseDown]) { [weak self] _ in self?.add(.clicks) }
        put(.scrollWheel) { [weak self] e in if e.momentumPhase == [] { self?.add(.scrolled, Double(abs(e.scrollingDeltaY) * (e.hasPreciseScrollingDeltas ? 1 : 10)) / Self.metre) } }
        put([.mouseMoved, .leftMouseDragged]) { [weak self] _ in guard let self else { return }; let p = NSEvent.mouseLocation; if let l = self.last { let d = hypot(p.x - l.x, p.y - l.y); if d < 900 { self.add(.travelled, d / Self.metre) } }; self.last = p }
        LidAngleSensor.shared.observe("tally") { [weak self] a in DispatchQueue.main.async { guard let self else { return }; if a < 15 { self.shut = true } else if a > 40, self.shut { self.shut = false; self.add(.lids) } } }
        let t = Timer(timeInterval: 60, repeats: true) { [weak self] _ in self?.minute() }; RunLoop.main.add(t, forMode: .common); timer = t
    }
    static func day(_ d: Date = Date()) -> String { DailyPhoto.name(d) }
    func add(_ t: Tallied, _ n: Int) { add(t, Double(n)) }
    func add(_ t: Tallied, _ n: Double = 1) { guard ConfigStore.shared.config.fun.tally, !ConfigStore.pretend else { return }; if today.at < CACurrentMediaTime() - 30 || today.name.isEmpty { today = (Self.day(), CACurrentMediaTime()) }; live.add(t, n, today.name); dirty = true }
    private var today = (name: "", at: -100.0)
    private func minute() {
        let now = Date(), h = Calendar.current.component(.hour, from: now), m = String(Self.day(now).prefix(7)), t = CACurrentMediaTime()
        if t - max(InputActivity.lastKeyTime, InputActivity.lastClickTime) < 120 || CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: .mouseMoved) < 120 {
            if let a = NSWorkspace.shared.frontmostApplication?.localizedName { live.apps[m, default: [:]][a, default: 0] += 1 }
            live.hours[m, default: [Double](repeating: 0, count: 24)][h] += 1; if focusing { live.add(.focus, 1, Self.day(now)) }
            if h >= 2, h < 5, late != Self.day(now) { late = Self.day(now); live.add(.nights, 1, late) }; dirty = true
        }
        let new = live.earn(now); if let a = new.first, ConfigStore.shared.config.fun.achievementNews { toast("trophy.fill", new.count == 1 ? "Achievement: \(a.title)" : "\(new.count) achievements"); Haptics.play(.tada) }
        if dirty { save() }
    }
    func save() { guard !ConfigStore.pretend, dirty else { return }; dirty = false; book = live; if let d = try? JSONEncoder().encode(live) { try? d.write(to: file, options: .atomic) } }
    func refresh() { if !ConfigStore.pretend { book = live } }
    func forget() { live = TallyBook(); book = live; dirty = false; if !ConfigStore.pretend { try? FileManager.default.removeItem(at: file) } }
    func demo() {
        var b = TallyBook(); let y = String(Self.day().prefix(4))
        for (t, n) in [(Tallied.keys, 1_284_000.0), (.clicks, 212_400), (.scrolled, 18_300), (.travelled, 6_120), (.slaps, 143), (.screenshots, 87), (.converted, 31), (.strips, 6), (.faces, 22), (.wins, 14), (.focus, 3120), (.lids, 604), (.nights, 9), (.colours, 12), (.petted, 64)] { b.add(t, n, y + "-06-10") }
        b.apps[y + "-06"] = ["Safari": 9800, "Notes": 5400, "Music": 3100, "Mail": 1900, "Preview": 700]; b.hours[y + "-06"] = [20, 12, 6, 0, 0, 0, 10, 60, 240, 420, 510, 470, 300, 380, 460, 440, 350, 280, 190, 260, 420, 460, 310, 120]; _ = b.earn(Date()); book = b; live = b
    }
}
struct WrappedCard: View {
    let book: TallyBook, year: String
    var body: some View {
        let top = book.top(year).prefix(3), h = book.day(year), peak = h.indices.max { h[$0] < h[$1] } ?? 0, big = h.max() ?? 1
        VStack(alignment: .leading, spacing: 18) {
            HStack { Text("Tactile Wrapped").font(.system(size: 15, weight: .heavy)); Spacer(); Text(year).font(.system(size: 15, weight: .heavy)) }.foregroundStyle(Dawn.mark)
            Text("\(Int(h.reduce(0, +) / 60)) hours together").font(.giant(44)).foregroundStyle(Dawn.mark).minimumScaleFactor(0.6).lineLimit(1)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12, alignment: .leading), count: 3), alignment: .leading, spacing: 14) {
                ForEach([Tallied.clicks, .scrolled, .travelled, .slaps, .focus, .screenshots], id: \.self) { t in VStack(alignment: .leading, spacing: 0) { Text(book.total(t, year).formatted(.number.notation(.compactName).precision(.significantDigits(1...3)))).font(.giant(26)); Text(t.label).font(.system(size: 11.5, weight: .bold)).opacity(0.75) } }
            }
            .foregroundStyle(Dawn.mark)
            HStack(alignment: .bottom, spacing: 18) {
                VStack(alignment: .leading, spacing: 5) { Text("Busiest at \(peak):00").font(.system(size: 13, weight: .heavy)); HStack(alignment: .bottom, spacing: 3) { ForEach(h.indices, id: \.self) { i in RoundedRectangle(cornerRadius: 2).fill(Dawn.mark.opacity(i == peak ? 1 : 0.35)).frame(width: 7, height: max(3, 56 * h[i] / max(big, 1))) } } }
                Spacer(minLength: 0)
                VStack(alignment: .leading, spacing: 3) { ForEach(Array(top.enumerated()), id: \.offset) { i, a in Text("\(i + 1)  \(a.0)").font(.system(size: 15, weight: .heavy)).lineLimit(1) } }
            }
            .foregroundStyle(Dawn.mark)
        }
        .padding(26).background(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .topLeading, endPoint: .bottomTrailing)).clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }
}
struct WrappedPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var t = Tally.shared
    private var year: String { String(Tally.day().prefix(4)) }
    var body: some View {
        PageForm(heroHeight: 330) { WrappedCard(book: t.book, year: year).frame(maxWidth: 560) } content: {
            Section { HStack { Text("Your year so far"); Spacer(); Button("Copy") { copy() }; Button("Save…") { save() } } }
            Section("Achievements · \(t.book.won.count) of \(Award.all.count)") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 170), spacing: 10)], spacing: 10) {
                    ForEach(Award.all) { a in
                        let done = t.book.won[a.id] != nil, p = min(t.book.total(a.what) / a.goal, 1)
                        VStack(spacing: 7) {
                            Image(systemName: a.symbol).font(.system(size: 22, weight: .bold)).frame(width: 52, height: 52).background(Circle().fill(done ? Dawn.tangerine : Dawn.text.opacity(0.08))).foregroundStyle(done ? Dawn.mark : Dawn.text.opacity(0.4))
                            Text(a.title).font(.system(size: 13, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8); Text(a.need).font(.system(size: 11)).foregroundStyle(.secondary).multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
                            MeterBar(value: p, color: Dawn.tangerine, track: Dawn.text.opacity(0.1)).frame(height: 5)
                        }
                        .padding(12).frame(maxWidth: .infinity).background(RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(Dawn.text.opacity(0.05)))
                    }
                }
                .padding(.vertical, 6)
            }
            Section {
                Toggle("Keep count", isOn: $store.config.fun.tally); Toggle("Count key presses too", isOn: $store.config.fun.tallyKeys).disabled(!store.config.fun.tally); Toggle("Tell me about new achievements", isOn: $store.config.fun.achievementNews)
                Button("Forget everything") { t.forget() }
            }
        }
        .onAppear { t.refresh() }
    }
    @MainActor private func image() -> NSImage? { let r = ImageRenderer(content: WrappedCard(book: t.book, year: year).frame(width: 560).padding(24)); r.scale = 2; return r.nsImage }
    private func copy() { if let i = image() { NSPasteboard.general.clearContents(); NSPasteboard.general.writeObjects([i]); toast("doc.on.clipboard.fill", "Copied") } }
    private func save() { let p = NSSavePanel(); p.nameFieldStringValue = "Tactile Wrapped \(year).png"; p.allowedContentTypes = [.png]; if p.runModal() == .OK, let u = p.url, let d = image()?.tiffRepresentation.flatMap(NSBitmapImageRep.init(data:))?.representation(using: .png, properties: [:]) { try? d.write(to: u) } }
}
