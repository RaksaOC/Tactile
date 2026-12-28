import AppKit
import QuickLook
import QuickLookThumbnailing
import SwiftUI

// MARK: - Model

final class StorageLab: ObservableObject {
    static let shared = StorageLab()

    @Published private(set) var free = 0.0
    @Published private(set) var total = 0.0
    @Published private(set) var scan: StorageScan?
    @Published private(set) var scanning = false
    @Published private(set) var status = ""
    @Published private(set) var bin: [Candidate] = []
    @Published private(set) var moved: [StorageBin.Moved] = []
    @Published var message: String?
    @Published private(set) var moving = false

    private struct Kept: Codable { var bytes: Double }
    private struct Saved: Codable { var scan: StorageScan?; var kept: [String: Double] }
    private var kept: [String: Double] = [:]
    private var history: [(Candidate, Bool)] = []
    private var scanner: StorageScanner?
    private var timer: Timer?
    private var demo = false
    private var file: URL { ConfigStore.shared.fileURL.deletingLastPathComponent().appendingPathComponent("storage.json") }

    func start() {
        if let d = try? Data(contentsOf: file), let s = try? JSONDecoder().decode(Saved.self, from: d) { scan = s.scan; kept = s.kept }
        refreshFree()
        timer = Timer.scheduledTimer(withTimeInterval: 120, repeats: true) { [weak self] _ in self?.refreshFree() }
    }

    func refreshFree() {
        guard !demo, let v = try? URL(fileURLWithPath: "/").resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey, .volumeTotalCapacityKey]) else { return }
        let f = Double(v.volumeAvailableCapacityForImportantUsage ?? 0), t = Double(v.volumeTotalCapacity ?? 0)
        if abs(f - free) > 1e8 || t != total { free = f; total = t }
    }

    /// Everything the scan could not name is macOS, snapshots and protected folders.
    var groups: [StorageGroup] {
        guard let g = scan?.groups else { return [] }
        let rest = total - free - g.reduce(0) { $0 + $1.bytes }
        return (g + (rest > 1e9 ? [StorageGroup(name: "macOS & hidden", symbol: "gearshape.fill", bytes: rest)] : [])).sorted { $0.bytes > $1.bytes }
    }

    func pile(_ k: PileKind) -> [Candidate] {
        let out = Set(bin.map(\.path))
        return (scan?.piles ?? []).filter { $0.kind == k && !out.contains($0.path) && kept[$0.path] != $0.bytes }
    }
    var binBytes: Double { bin.reduce(0) { $0 + $1.bytes } }
    var canUndo: Bool { !history.isEmpty }

    func startScan() {
        guard !scanning else { return }
        scanning = true; status = "Looking around"; message = nil; moved = []; bin = []; history = []
        let s = StorageScanner()
        scanner = s
        var last = Date.distantPast
        let lock = NSLock()
        s.progress = { [weak self] place, n in
            let go = lock.withLock { () -> Bool in guard Date().timeIntervalSince(last) > 0.15 else { return false }; last = Date(); return true }
            if go { DispatchQueue.main.async { self?.status = "\(place) · \(n.formatted()) files" } }
        }
        DispatchQueue.global(qos: .userInitiated).async {
            let r = s.run()
            DispatchQueue.main.async {
                self.scanning = false; self.scanner = nil
                if let r { self.scan = r; self.refreshFree(); self.save() }
            }
        }
    }
    func cancel() { scanner?.cancel() }

    /// A swipe only decides. Nothing moves until the bin is emptied into the Trash.
    func decide(_ c: Candidate, keep: Bool) {
        if keep { kept[c.path] = c.bytes; save() } else { bin.append(c) }
        history.append((c, keep))
        Haptics.tick()
    }
    func undo() {
        guard let (c, keep) = history.popLast() else { return }
        if keep { kept[c.path] = nil; save() } else { bin.removeAll { $0.path == c.path } }
    }
    func unbin(_ c: Candidate) { bin.removeAll { $0.path == c.path }; history.removeAll { $0.0.path == c.path } }
    func forgetKept() { kept = [:]; save(); objectWillChange.send() }
    var keptCount: Int { kept.count }

    func emptyBin() {
        guard !moving, !bin.isEmpty, !demo else { return }
        let list = bin
        moving = true
        DispatchQueue.global(qos: .userInitiated).async {
            let r = StorageBin.trash(list)
            DispatchQueue.main.async {
                self.moving = false; self.moved = r.moved; self.bin = []; self.history = []
                let gone = Set(r.moved.map(\.candidate.path))
                self.scan?.piles.removeAll { gone.contains($0.path) }
                self.message = r.refused.isEmpty ? nil : r.refused.count == 1 ? "\(r.refused[0].0.name) stayed. \(r.refused[0].1)." : "\(r.refused.count) items stayed. \(r.refused[0].1)."
                self.save()
            }
        }
    }
    func putBack() {
        let list = moved
        let stuck = StorageBin.putBack(list), failed = Set(stuck.map(\.candidate.path))
        scan?.piles.append(contentsOf: list.map(\.candidate).filter { !failed.contains($0.path) })
        moved = []
        message = stuck.isEmpty ? "Everything is back where it was." : "\(stuck.count) could not go back. They are still in the Trash."
        save()
    }
    func dismissResult() { moved = []; message = nil }

    private func save() {
        guard !demo, let d = try? JSONEncoder().encode(Saved(scan: scan, kept: kept)) else { return }
        try? d.write(to: file, options: .atomic)
        try? FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: file.path)
    }

    /// Made-up files, for screenshots.
    func loadDemo() {
        demo = true; timer?.invalidate(); kept = [:]; history = []; moved = []; message = nil
        let s = WidgetSnapshot.sample, home = NSHomeDirectory(), day = 86400.0
        total = s.total; free = s.free
        func c(_ p: String, _ k: PileKind, _ gb: Double, _ days: Double, _ o: String? = nil) -> Candidate { Candidate(path: home + "/" + p, kind: k, bytes: gb * 1e9, length: 1, folder: false, modified: Date().addingTimeInterval(-days * day), opened: Date().addingTimeInterval(-days * day), original: o.map { home + "/" + $0 }) }
        scan = StorageScan(date: Date(), groups: s.groups.filter { $0.name != "macOS" }.map { g in StorageGroup(name: g.name, symbol: ["Apps": "square.grid.3x3.fill", "Movies": "film.fill", "Developer": "hammer.fill", "Documents": "doc.fill", "Pictures": "photo.fill", "Downloads": "arrow.down.circle.fill"][g.name] ?? "shippingbox.fill", bytes: g.bytes) }, piles: [
            c("Movies/Holiday 4K.mov", .large, 14.2, 412), c("Documents/Old backup.zip", .large, 9.1, 730), c("Downloads/Windows.iso", .large, 6.3, 240), c("Movies/Screen test.mov", .large, 3.8, 95), c("Documents/Archive 2019.zip", .large, 2.2, 900),
            c("Downloads/Portfolio (1).pdf", .duplicates, 0.42, 60, "Documents/Portfolio.pdf"), c("Desktop/Logo copy.psd", .duplicates, 0.31, 30, "Pictures/Logo.psd"),
            c("Downloads/Installer.dmg", .downloads, 1.4, 180), c("Downloads/Fonts.zip", .downloads, 0.6, 200), c("Projects/old-site/node_modules", .leftovers, 1.1, 300), c("Library/Caches/Some app", .leftovers, 2.6, 20),
        ], skipped: 0, fullAccess: true)
        bin = [c("Movies/Raw takes.mov", .large, 7.7, 300), c("Downloads/Old installer.dmg", .downloads, 1.9, 400)]
    }
}

// MARK: - Page

struct StoragePage: View {
    @ObservedObject private var lab = StorageLab.shared
    @ObservedObject private var nav = StorageNav.shared

    var body: some View {
        ZStack {
            if nav.review { BinReview(close: { nav.review = false }).transition(.move(edge: .trailing).combined(with: .opacity)) }
            else if let k = nav.pile { SwipeDeck(kind: k, close: { nav.pile = nil }, review: { nav.review = true }).id(k).transition(.scale(scale: 0.96).combined(with: .opacity)) }
            else { overview.transition(.opacity) }
        }
        .animation(.spring(duration: 0.35), value: nav.pile)
        .animation(.spring(duration: 0.35), value: nav.review)
        .onAppear { lab.refreshFree() }
    }

    private var overview: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                hero
                if !lab.moved.isEmpty || lab.message != nil { result }
                if lab.scan != nil {
                    HStack(alignment: .firstTextBaseline) {
                        Text("Swipe to clean").font(.system(size: 20, weight: .heavy).width(.expanded))
                        Spacer()
                        if !lab.bin.isEmpty { Button("Review \(lab.bin.count) in the bin · \(Bytes.text(lab.binBytes))") { nav.review = true }.buttonStyle(InkPill()) }
                    }
                    .padding(.top, 6)
                    HStack(spacing: 12) { ForEach(PileKind.allCases) { k in PileCard(kind: k, list: lab.pile(k)) { nav.pile = k } } }
                    if let s = lab.scan, !s.fullAccess {
                        HStack(spacing: 12) {
                            Image(systemName: "lock.fill")
                            Text("Mail, Messages, Photos and app containers are not counted. They need Full Disk Access.").frame(maxWidth: .infinity, alignment: .leading)
                            Button("Allow…") { if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") { NSWorkspace.shared.open(u) } }
                        }
                        .font(.system(size: 13, weight: .medium)).padding(14).background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(Dawn.row))
                    }
                    if lab.keptCount > 0 { Button("Show the \(lab.keptCount) I kept again") { lab.forgetKept() }.buttonStyle(.link).font(.system(size: 12)) }
                }
            }
            .padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 24)
        }
    }

    private var hero: some View {
        let f = Bytes.split(lab.free)
        return VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .firstTextBaseline, spacing: 8) { Text(f.0).font(.giant(92)).tracking(-3); Text("\(f.1) free").font(.system(size: 24, weight: .heavy).width(.expanded)) }
                    Text("of \(Bytes.text(lab.total))").font(.system(size: 14, weight: .semibold)).foregroundStyle(.white.faint(0.6))
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 8) {
                    if lab.scanning { Text(lab.status).font(.system(size: 13, weight: .medium)).monospacedDigit().foregroundStyle(.white.faint(0.7)).lineLimit(1); Button("Stop") { lab.cancel() }.buttonStyle(InkPill(fill: .white.opacity(0.16), text: .white)) }
                    else {
                        if let d = lab.scan?.date { Text("Scanned \(d.formatted(.relative(presentation: .named)))").font(.system(size: 13, weight: .medium)).foregroundStyle(.white.faint(0.6)) }
                        Button(lab.scan == nil ? "Scan" : "Scan again") { lab.startScan() }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark))
                    }
                }
            }
            StorageBar(groups: lab.groups, free: lab.free, total: lab.total, busy: lab.scanning).frame(height: 38)
            if lab.scan == nil, !lab.scanning {
                Text("The scan stays on this Mac and only reads. macOS may ask to let Tactile look into a few folders.").font(.system(size: 13, weight: .medium)).foregroundStyle(.white.faint(0.7))
            } else {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 18)], alignment: .leading, spacing: 10) {
                    ForEach(Array(lab.groups.enumerated()), id: \.element.id) { i, g in GroupRow(group: g, color: StorageBar.color(i)) }
                }
            }
        }
        .padding(26)
        .foregroundStyle(.white)
        .slab(30)
        .environment(\.colorScheme, .dark)
    }

    private var result: some View {
        HStack(spacing: 14) {
            if !lab.moved.isEmpty {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(Bytes.text(lab.moved.reduce(0) { $0 + $1.candidate.bytes })) in the Trash").font(.system(size: 20, weight: .heavy).width(.expanded))
                    Text("The space is yours once you empty the Trash.").font(.system(size: 13, weight: .medium))
                    if let m = lab.message { Text(m).font(.system(size: 13, weight: .medium)) }
                }
                Spacer()
                Button("Put back") { lab.putBack() }.buttonStyle(InkPill(fill: Dawn.ink.opacity(0.14), text: Dawn.ink))
                Button("Open Trash") { NSWorkspace.shared.open(URL(fileURLWithPath: NSHomeDirectory() + "/.Trash")) }.buttonStyle(InkPill())
            } else { Text(lab.message ?? "").font(.system(size: 14, weight: .semibold)); Spacer() }
            Button { lab.dismissResult() } label: { Image(systemName: "xmark").font(.system(size: 12, weight: .bold)).frame(width: 28, height: 28).contentShape(Rectangle()) }.buttonStyle(.plain).accessibilityLabel("Dismiss")
        }
        .foregroundStyle(Dawn.ink).padding(18).background(RoundedRectangle(cornerRadius: corner(24), style: .continuous).fill(Dawn.amber))
    }
}

/// Where the storage page stands, so a widget can open a pile straight away.
final class StorageNav: ObservableObject {
    static let shared = StorageNav()
    @Published var pile: PileKind?
    @Published var review = false
}

struct InkPill: ButtonStyle {
    var fill: Color = Dawn.ink, text: Color = .white
    /// Ink on a dark floor would vanish.
    private var own: Bool { fill == Dawn.ink && LookBook.shared.dark }
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(.system(size: 14, weight: .bold)).foregroundStyle(own ? Dawn.ink : text).lineLimit(1).padding(.horizontal, 18).frame(height: 38)
            .background(Pill().fill(own ? Dawn.cream : fill)).scaleEffect(configuration.isPressed ? 0.95 : 1).animation(.spring(duration: 0.2), value: configuration.isPressed).contentShape(Pill())
    }
}

struct StorageBar: View {
    let groups: [StorageGroup], free: Double, total: Double
    var busy = false
    static func color(_ i: Int) -> Color { Dawn.slice(i) }
    var body: some View {
        GeometryReader { g in
            HStack(spacing: 3) {
                if groups.isEmpty { Rectangle().fill(Dawn.tangerine).frame(width: total > 0 ? g.size.width * (total - free) / total : 0) }
                ForEach(Array(groups.enumerated()), id: \.element.id) { i, x in Rectangle().fill(Self.color(i)).frame(width: max(2, g.size.width * x.bytes / max(total, 1) - 3)).help("\(x.name): \(Bytes.text(x.bytes))") }
                Rectangle().fill(.white.opacity(0.13))
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: corner(12), style: .continuous))
        .opacity(busy ? 0.5 : 1)
        .accessibilityElement().accessibilityLabel("\(Bytes.text(free)) free of \(Bytes.text(total))")
    }
}

private struct GroupRow: View {
    let group: StorageGroup, color: Color
    @State private var open = false
    var body: some View {
        Button { open = !group.top.isEmpty } label: {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: corner(4)).fill(color).frame(width: 14, height: 14)
                Text(group.name).font(.system(size: 14, weight: .semibold)).lineLimit(1)
                Spacer(minLength: 4)
                Text(Bytes.text(group.bytes)).font(.system(size: 14, weight: .heavy)).monospacedDigit().fixedSize()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .popover(isPresented: $open) {
            VStack(alignment: .leading, spacing: 8) {
                Text(group.name).font(.headline)
                ForEach(group.top, id: \.path) { t in
                    Button { NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: t.path)]) } label: { HStack { Text(t.name).lineLimit(1).truncationMode(.middle); Spacer(minLength: 16); Text(Bytes.text(t.bytes)).foregroundStyle(.secondary).monospacedDigit() }.contentShape(Rectangle()) }.buttonStyle(.plain).help("Show in Finder")
                }
            }
            .padding(16).frame(width: 320)
        }
    }
}

private struct PileCard: View {
    let kind: PileKind, list: [Candidate], open: () -> Void
    @State private var hover = false
    var body: some View {
        let b = Bytes.split(list.reduce(0) { $0 + $1.bytes })
        Button(action: open) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .bottomLeading) {
                    ForEach(0..<3) { i in
                        RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(i == 2 ? Dawn.tangerine : i == 1 ? Dawn.amber : Dawn.sky)
                            .frame(width: 64, height: 78).rotationEffect(.degrees((Double(i) - 1) * (hover ? 17 : 9)), anchor: .bottom)
                    }
                    Image(systemName: kind.symbol).font(.system(size: 24, weight: .bold)).foregroundStyle(Dawn.ink).frame(width: 64, height: 78).rotationEffect(.degrees(hover ? 17 : 9), anchor: .bottom)
                }
                .padding(.leading, 18).opacity(list.isEmpty ? 0.35 : 1)
                Spacer(minLength: 14)
                HStack(alignment: .firstTextBaseline, spacing: 4) { Text(b.0).font(.giant(34)).tracking(-1); Text(b.1).font(.system(size: 15, weight: .bold)) }
                Text(kind.label).font(.system(size: 15, weight: .heavy))
                Text(list.isEmpty ? "All clear" : "\(list.count) to swipe").font(.system(size: 12, weight: .medium)).opacity(0.7)
            }
            .foregroundStyle(Dawn.text)
            .padding(18).frame(maxWidth: .infinity, alignment: .leading).frame(height: 214)
            .background(RoundedRectangle(cornerRadius: corner(26), style: .continuous).fill(Dawn.row).overlay(RoundedRectangle(cornerRadius: corner(26), style: .continuous).fill(Dawn.row.opacity(hover ? 1 : 0))))
            .contentShape(RoundedRectangle(cornerRadius: corner(26)))
        }
        .buttonStyle(.plain).disabled(list.isEmpty)
        .onHover { h in withAnimation(.spring(duration: 0.3, bounce: 0.4)) { hover = h && !list.isEmpty } }
        .help(kind.blurb)
    }
}

// MARK: - The deck

private struct SwipeDeck: View {
    let kind: PileKind, close: () -> Void, review: () -> Void
    @ObservedObject private var lab = StorageLab.shared
    @State private var drag: CGSize = .zero
    @State private var leaving: (Candidate, Bool)?
    @State private var look: URL?
    @State private var monitor: Any?
    @State private var twoFinger: CGFloat = 0
    @FocusState private var focused: Bool
    private let far: CGFloat = 130

    var body: some View {
        let cards = lab.pile(kind)
        VStack(spacing: 16) {
            HStack {
                Button(action: close) { Label("Storage", systemImage: "chevron.left") }.buttonStyle(InkPill(fill: Dawn.row, text: Dawn.text))
                Spacer()
                VStack(spacing: 0) { Text(kind.label).font(.system(size: 20, weight: .heavy).width(.expanded)); Text(cards.isEmpty ? "Done" : "\(cards.count) left · \(kind.blurb)").font(.system(size: 13, weight: .medium)).opacity(0.7) }
                Spacer()
                Button(action: review) { Text(lab.bin.isEmpty ? "Bin is empty" : "Bin \(lab.bin.count) · \(Bytes.text(lab.binBytes))") }.buttonStyle(InkPill()).disabled(lab.bin.isEmpty).opacity(lab.bin.isEmpty ? 0.4 : 1)
            }
            GeometryReader { g in
                let w = min(g.size.width * 0.62, 520), h = min(g.size.height - 24, 520)
                ZStack {
                    if cards.isEmpty {
                        VStack(spacing: 14) {
                            Text("CLEAR").font(.giant(110)).tracking(-4)
                            HStack { Button("Back to storage", action: close).buttonStyle(InkPill(fill: Dawn.row, text: Dawn.text)); if !lab.bin.isEmpty { Button("Review the bin", action: review).buttonStyle(InkPill()) } }
                        }
                    }
                    ForEach(Array(cards.prefix(4).enumerated()).reversed(), id: \.element.id) { i, c in
                        let top = i == 0, x = top ? drag.width : 0, near = min(abs(drag.width) / far, 1), depth = CGFloat(i) - (i > 0 ? near : 0)
                        FileCard(item: c, lean: top ? x / far : 0, front: top || near > 0)
                            .frame(width: w, height: h)
                            .scaleEffect(1 - depth * 0.05).offset(y: depth * 20)
                            .rotationEffect(.degrees(top ? Double(x) / 22 : Double(i % 2 == 0 ? i : -i) * 1.2), anchor: .bottom)
                            .offset(x: x, y: top ? drag.height * 0.25 : 0)
                            .opacity(i == 3 ? 0.6 : 1)
                            .gesture(top ? DragGesture().onChanged { drag = $0.translation }.onEnded { v in settle(v.translation.width, v.predictedEndTranslation.width, c) } : nil)
                            .allowsHitTesting(top)
                            .accessibilityHidden(!top)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            if let c = cards.first {
                HStack(spacing: 14) {
                    round("arrow.uturn.backward", "Undo", Dawn.row, 46) { lab.undo() }.disabled(!lab.canUndo).opacity(lab.canUndo ? 1 : 0.4)
                    round("trash.fill", "Bin it (←)", Dawn.tangerine, 68) { fly(c, keep: false) }
                    round("checkmark", "Keep it (→)", Dawn.sky, 68) { fly(c, keep: true) }
                    round("eye.fill", "Look inside (space)", Dawn.row, 46) { look = URL(fileURLWithPath: c.path) }
                }
            }
        }
        .foregroundStyle(Dawn.text)
        .padding(20)
        .quickLookPreview($look)
        .focusable().focusEffectDisabled().focused($focused)
        .onKeyPress(.leftArrow) { if let c = cards.first { fly(c, keep: false) }; return .handled }
        .onKeyPress(.rightArrow) { if let c = cards.first { fly(c, keep: true) }; return .handled }
        .onKeyPress(.space) { if let c = cards.first { look = URL(fileURLWithPath: c.path) }; return .handled }
        .onKeyPress(.escape) { close(); return .handled }
        .onKeyPress(characters: .init(charactersIn: "z")) { _ in lab.undo(); return .handled }
        .onAppear { focused = true; listen() }
        .onDisappear { if let monitor { NSEvent.removeMonitor(monitor) }; monitor = nil }
    }

    private func round(_ s: String, _ help: String, _ c: Color, _ z: CGFloat, _ act: @escaping () -> Void) -> some View {
        Button(action: act) { Image(systemName: s).font(.system(size: z * 0.36, weight: .black)).foregroundStyle(c == Dawn.row ? Dawn.text : Dawn.ink).frame(width: z, height: z).background(Circle().fill(c)).contentShape(Circle()) }.buttonStyle(.plain).help(help).accessibilityLabel(help)
    }

    private func settle(_ x: CGFloat, _ predicted: CGFloat, _ c: Candidate) {
        if abs(x) > far || (abs(predicted) > far * 2.2 && x * predicted > 0) { fly(c, keep: x > 0) } else { withAnimation(.spring(duration: 0.4, bounce: 0.4)) { drag = .zero } }
    }
    private func fly(_ c: Candidate, keep: Bool) {
        guard leaving == nil else { return }
        leaving = (c, keep)
        withAnimation(.easeIn(duration: 0.2)) { drag = CGSize(width: keep ? 1100 : -1100, height: drag.height) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { lab.decide(c, keep: keep); drag = .zero; leaving = nil }
    }
    /// Two fingers on the trackpad swipe the card too.
    private func listen() {
        guard monitor == nil else { return }
        monitor = NSEvent.addLocalMonitorForEvents(matching: .scrollWheel) { e in
            guard e.window === MainWindow.shared.window, e.hasPreciseScrollingDeltas, e.momentumPhase.isEmpty, leaving == nil, let c = lab.pile(kind).first else { return e }
            if e.phase == .began { twoFinger = 0 }
            if e.phase == .changed { twoFinger += e.scrollingDeltaX; drag = CGSize(width: twoFinger, height: 0) }
            if e.phase == .ended || e.phase == .cancelled { settle(twoFinger, twoFinger, c); twoFinger = 0 }
            return e
        }
    }
}

private struct FileCard: View {
    let item: Candidate, lean: CGFloat, front: Bool
    @State private var thumb: NSImage?
    var body: some View {
        let b = Bytes.split(item.bytes)
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                Rectangle().fill(LinearGradient(colors: item.kind == .duplicates ? [Dawn.sky, Color(red: 0.75, green: 0.9, blue: 1)] : item.kind == .leftovers ? [Dawn.amber, Dawn.cream] : [Dawn.tangerine, Dawn.amber], startPoint: .topTrailing, endPoint: .bottomLeading))
                if let thumb { Image(nsImage: thumb).resizable().interpolation(.high).scaledToFit().clipShape(RoundedRectangle(cornerRadius: corner(10))).padding(24).shadow(color: .black.opacity(0.25), radius: 14, y: 8) }
            }
            .overlay(alignment: lean < 0 ? .topTrailing : .topLeading) {
                Text(lean < 0 ? "BIN" : "KEEP").font(.giant(44)).tracking(-1).padding(.horizontal, 14).padding(.vertical, 2).foregroundStyle(lean < 0 ? .white : Dawn.ink)
                    .background(RoundedRectangle(cornerRadius: corner(12)).fill(lean < 0 ? Dawn.ink : .white)).rotationEffect(.degrees(lean < 0 ? 10 : -10)).padding(24).opacity(min(abs(Double(lean)) * 1.3, 1))
            }
            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .firstTextBaseline, spacing: 6) { Text(b.0).font(.giant(56)).tracking(-2); Text(b.1).font(.system(size: 20, weight: .heavy)) }
                Text(item.name).font(.system(size: 18, weight: .bold)).lineLimit(1).truncationMode(.middle)
                Text(item.place).font(.system(size: 13, weight: .medium)).foregroundStyle(Dawn.ink.opacity(0.65)).lineLimit(1).truncationMode(.middle)
                Text(line).font(.system(size: 13, weight: .semibold)).lineLimit(2)
            }
            .padding(20).frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(Dawn.ink).opacity(front ? 1 : 0)
        }
        .background(Color(red: 1, green: 0.985, blue: 0.96))
        .clipShape(RoundedRectangle(cornerRadius: corner(34), style: .continuous))
        .shadow(color: Dawn.ink.opacity(0.18), radius: 22, y: 12)
        .contextMenu { Button("Show in Finder") { NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: item.path)]) } }
        .task(id: item.path) { thumb = await Self.picture(item.path) }
        .accessibilityElement(children: .combine)
    }
    private var line: String {
        var s: String
        switch item.kind {
        case .duplicates: s = "Same as \(((item.original ?? "") as NSString).abbreviatingWithTildeInPath), which stays"
        case .leftovers: s = item.name == "node_modules" || item.path.contains("DerivedData") || item.name == ".build" ? "Comes back when you build the project" : "The app makes it again when it needs it"
        default: s = item.opened.map { "Last opened \($0.formatted(.relative(presentation: .named)))" } ?? "Changed \(item.modified.formatted(.relative(presentation: .named)))"
        }
        return item.cloud ? s + ". In iCloud, so it leaves your other devices too" : s
    }
    static func picture(_ path: String) async -> NSImage? {
        let u = URL(fileURLWithPath: path)
        if FileManager.default.fileExists(atPath: path), let r = try? await QLThumbnailGenerator.shared.generateBestRepresentation(for: .init(fileAt: u, size: CGSize(width: 480, height: 320), scale: 2, representationTypes: .all)) { return r.nsImage }
        return NSWorkspace.shared.icon(for: .init(filenameExtension: u.pathExtension) ?? .data)
    }
}

// MARK: - The bin

private struct BinReview: View {
    let close: () -> Void
    @ObservedObject private var lab = StorageLab.shared
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Button(action: close) { Label("Back", systemImage: "chevron.left") }.buttonStyle(InkPill(fill: Dawn.row, text: Dawn.text))
                Spacer()
                Button { lab.emptyBin(); StorageNav.shared.pile = nil; close() } label: { Text("Move \(lab.bin.count) to the Trash · \(Bytes.text(lab.binBytes))") }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark)).disabled(lab.bin.isEmpty || lab.moving)
            }
            ScrollView {
                LazyVStack(spacing: 6) {
                    ForEach(lab.bin) { c in
                        HStack(spacing: 12) {
                            Image(systemName: c.kind.symbol).font(.system(size: 15, weight: .bold)).frame(width: 36, height: 36).background(RoundedRectangle(cornerRadius: corner(11), style: .continuous).fill(Dawn.amber))
                            VStack(alignment: .leading, spacing: 1) { Text(c.name).font(.system(size: 14, weight: .bold)); Text(c.place).font(.system(size: 12)).opacity(0.65) }.lineLimit(1).truncationMode(.middle)
                            Spacer()
                            Text(Bytes.text(c.bytes)).font(.system(size: 15, weight: .heavy)).monospacedDigit()
                            Button("Keep") { lab.unbin(c) }
                        }
                        .padding(10).background(RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(Dawn.row))
                    }
                }
            }
            Text("Everything goes to the Trash, and you can put it back.").font(.system(size: 13, weight: .medium)).opacity(0.7)
        }
        .foregroundStyle(Dawn.text).padding(20)
    }
}
