import AppKit
import Carbon.HIToolbox
import Combine
import SwiftUI

// MARK: - Controller

final class LauncherController: NSObject, ObservableObject, NSWindowDelegate {
    static let shared = LauncherController()

    @Published var query = "" { didSet { if query != oldValue { search() } } }
    @Published private(set) var results: [LaunchItem] = []
    @Published var selection = 0
    /// The item whose actions are listed.
    @Published private(set) var inside: LaunchItem?
    @Published private(set) var confirming: String?

    static let size = NSSize(width: 700, height: 560)
    static let rowHeight: CGFloat = 46

    private(set) var panel: NSPanel?
    private var monitor: Any?
    private var hotKey: HotKey?
    private var cancellables = Set<AnyCancellable>()
    private let files = FileFinder()
    private var store: ConfigStore { .shared }

    var isVisible: Bool { panel?.isUp ?? false }

    func start() {
        if store.config.launcher.hotKey == .auto { store.config.launcher.hotKey = .optSpace }
        store.$config.map(\.launcher).map { ($0.enabled, $0.hotKey) }.removeDuplicates { $0 == $1 }.receive(on: RunLoop.main).sink { [weak self] on, key in
            self?.hotKey = nil
            KeyTap.shared.set("launcher", on && key == .cmdSpace ? { type, e in LauncherController.takes(type, e) } : nil)
            guard on else { self?.close(); return }
            LaunchCatalog.shared.refresh()
            if let m = key.carbonModifiers { self?.hotKey = HotKey(keyCode: UInt32(kVK_Space), modifiers: m, id: 2) { LauncherController.shared.toggle() } }
        }.store(in: &cancellables)
    }

    /// ⌘Space and nothing else held with it.
    static func takes(_ type: CGEventType, _ e: CGEvent, open: @escaping () -> Void = { LauncherController.shared.toggle() }) -> Bool {
        guard type == .keyDown, e.getIntegerValueField(.keyboardEventKeycode) == Int64(kVK_Space), e.flags.intersection([.maskCommand, .maskAlternate, .maskControl, .maskShift]) == .maskCommand else { return false }
        if e.getIntegerValueField(.keyboardEventAutorepeat) == 0 { DispatchQueue.main.async(execute: open) }
        return true
    }

    func toggle() { isVisible ? close() : show() }

    func show() {
        Haptics.play(.launcher)
        guard store.config.launcher.enabled else { return }
        inside = nil; confirming = nil
        query = ""; search()
        LaunchCatalog.shared.refresh { [weak self] in if self?.isVisible == true { self?.search(keep: true) } }
        let p = panel ?? makePanel()
        panel = p
        p.contentView = NSHostingView(rootView: LauncherView(launcher: self))    // fresh, so the field has the cursor
        let mouse = NSEvent.mouseLocation
        if let f = (NSScreen.screens.first { $0.frame.contains(mouse) } ?? NSScreen.main)?.visibleFrame {
            p.setFrame(NSRect(x: f.midX - Self.size.width / 2, y: f.maxY - f.height * 0.16 - Self.size.height, width: Self.size.width, height: Self.size.height), display: true)
        }
        p.makeKeyAndOrderFront(nil)
        Alive.shared.open(p)
        listen()
    }

    func close() {
        files.stop()
        if let monitor { NSEvent.removeMonitor(monitor) }
        monitor = nil
        if isVisible { panel?.leave() }
    }

    func windowDidResignKey(_ notification: Notification) { close() }

    private func makePanel() -> NSPanel {
        let p = KeyablePanel(contentRect: NSRect(origin: .zero, size: Self.size), styleMask: [.nonactivatingPanel, .borderless], backing: .buffered, defer: false)
        p.isOpaque = false; p.backgroundColor = .clear; p.hasShadow = false
        p.level = .popUpMenu; p.hidesOnDeactivate = false; p.isReleasedWhenClosed = false
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .transient]
        p.delegate = self
        return p
    }

    // MARK: Searching

    private func search(keep: Bool = false) {
        files.stop()
        confirming = nil
        if inside != nil { inside = nil }
        let c = store.config.launcher, raw = query
        let main = LaunchSearch.results(raw, c, memory: .shared)
        let last = LaunchSearch.fallback(raw, c)
        func show(_ found: [LaunchItem], done: Bool) {
            // files go under the best matches, unless there is little else
            var l = Array(main.prefix(found.isEmpty ? 30 : 5)) + found + Array(main.dropFirst(5).prefix(found.isEmpty ? 0 : 12))
            if let last, !l.contains(where: { $0.id == last.id }), done || !l.isEmpty { l.append(last) }
            results = l
            selection = keep || !found.isEmpty ? min(selection, max(l.count - 1, 0)) : 0
        }
        let only = LaunchSearch.filesOnly(raw)
        let q = only ?? raw.trimmingCharacters(in: .whitespaces)
        let wants = c.files && q.count >= 2 && (only != nil || !["answer", "url", "timer", "define", "awakefor"].contains(main.first?.id ?? "")) && !raw.lowercased().hasPrefix("clip") && !raw.lowercased().hasPrefix("quit ")
        show([], done: !wants || only == nil)
        guard wants else { return }
        files.find(q, limit: only != nil ? 30 : 4) { [weak self] found in
            guard let self, self.query == raw, self.inside == nil else { return }
            show(found.map(LaunchItem.file), done: true)
        }
    }

    // MARK: Doing

    func run(_ i: LaunchItem) {
        switch i.after {
        case .confirm(let text) where confirming == nil: confirming = text; return
        case .stay: i.run(); return
        default: break
        }
        if !["answer", "define", "url", "timer", "awakefor"].contains(i.id), !["clip:", "quit:", "do:"].contains(where: i.id.hasPrefix) { LaunchMemory.shared.picked(i.id, for: query) }
        close()
        i.run()
    }

    /// Tab: what else can be done with it.
    func enter(_ i: LaunchItem) {
        var l: [LaunchItem] = []
        func add(_ t: String, _ s: String, _ c: NSColor = LaunchItem.ink, _ run: @escaping () -> Void) { l.append(LaunchItem(id: "do:" + t, title: t, icon: .symbol(s, c), run: run)) }
        add(i.path == nil ? "Run" : "Open", "arrow.up.forward.app.fill", LaunchItem.hot, i.run)
        if let p = i.path {
            add("Show in Finder", "folder.fill", LaunchItem.sky) { NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: p)]) }
            if i.kind == "File" { add("Copy File", "doc.on.doc.fill") { NSPasteboard.general.clearContents(); NSPasteboard.general.writeObjects([URL(fileURLWithPath: p) as NSURL]) } }
            add("Copy Path", "link") { Paste.copy(p) }
            if let a = NSWorkspace.shared.runningApplications.first(where: { $0.bundleURL?.path == p || $0.bundleURL?.resolvingSymlinksInPath().path == URL(fileURLWithPath: p).resolvingSymlinksInPath().path }) {
                add("Hide", "eye.slash.fill") { a.hide() }
                add("Quit", "xmark.circle.fill", LaunchItem.red) { a.terminate() }
            }
        } else if let c = i.copy {
            add("Copy", "doc.on.doc.fill") { Paste.copy(c) }
        }
        guard l.count > 1 else { return }
        files.stop()
        inside = i; results = l; selection = 0
    }
    private func leave() { inside = nil; search() }

    private func listen() {
        if let monitor { NSEvent.removeMonitor(monitor) }
        monitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] e in
            guard let self, self.isVisible, e.window === self.panel else { return e }
            return self.key(e) ? nil : e
        }
    }

    func key(_ e: NSEvent) -> Bool {
        let cmd = e.modifierFlags.contains(.command), ctrl = e.modifierFlags.contains(.control)
        // Let an input method finish its word first.
        if let t = panel?.firstResponder as? NSTextView, t.hasMarkedText() { return false }
        let item = results.indices.contains(selection) ? results[selection] : nil
        func move(_ d: Int) { confirming = nil; if !results.isEmpty { selection = (selection + d + results.count) % results.count } }
        switch Int(e.keyCode) {
        case kVK_Escape:
            if confirming != nil { confirming = nil } else if inside != nil { leave() } else if !query.isEmpty { query = "" } else { close() }
        case kVK_DownArrow: move(1)
        case kVK_UpArrow: move(-1)
        case kVK_ANSI_N where ctrl: move(1)
        case kVK_ANSI_P where ctrl: move(-1)
        case kVK_Tab: if inside != nil { leave() } else if let item { enter(item) }
        case kVK_Delete where inside != nil: leave()
        case kVK_Return, kVK_ANSI_KeypadEnter:
            guard let item else { return true }
            if cmd, let p = item.path { close(); NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: p)]) } else { run(item) }
        case kVK_ANSI_C where cmd:
            if let t = panel?.firstResponder as? NSTextView, t.selectedRange().length > 0 { return false }
            guard let c = item?.copy else { return true }
            Paste.copy(c); close()
            ActivityBus.shared.post(.toast(symbol: "doc.on.clipboard", text: "Copied"))
        case kVK_ANSI_Comma where cmd: close(); MainWindow.shared.show(.launcher)
        default:
            if cmd, let d = Int(e.charactersIgnoringModifiers ?? ""), (1...9).contains(d) { if results.count >= d { selection = d - 1; run(results[d - 1]) }; return true }
            return inside != nil && !cmd     // typing means nothing in the list of actions
        }
        return true
    }
}

// MARK: - The box

struct LauncherView: View {
    @ObservedObject var launcher: LauncherController
    @FocusState private var focused: Bool

    var body: some View {
        let list = launcher.results
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                if let i = launcher.inside { LaunchIcon(icon: i.icon, size: 32) } else { Image(systemName: "magnifyingglass").font(.system(size: 22, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 32) }
                ZStack(alignment: .leading) {
                    TextField("Apps, files, sums…", text: Binding(get: { launcher.query }, set: { launcher.query = $0 })).textFieldStyle(.plain).focused($focused)
                        .opacity(launcher.inside == nil ? 1 : 0)
                    if let i = launcher.inside { Text(i.title).lineLimit(1) }
                }
                .font(.system(size: 25, weight: .semibold))
            }
            .padding(.horizontal, 22).frame(height: 68)
            if !list.isEmpty {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 2) {
                            ForEach(Array(list.enumerated()), id: \.element.id) { n, i in
                                LaunchRow(item: i, number: n, on: n == launcher.selection, note: n == launcher.selection ? launcher.confirming : nil)
                                    .onTapGesture { launcher.selection = n; launcher.run(i) }
                            }
                        }
                        .padding(.horizontal, 10).padding(.bottom, 10)
                    }
                    .scrollIndicators(.never)
                    .frame(height: height(list))
                    .onChange(of: launcher.selection) { if list.indices.contains(launcher.selection) { proxy.scrollTo(list[launcher.selection].id) } }
                }
            }
        }
        .frame(width: LauncherController.size.width - 40)
        .panelGlass(28)
        .shadow(color: .black.opacity(0.28), radius: 18, y: 8)
        .frame(width: LauncherController.size.width, height: LauncherController.size.height, alignment: .top)
        .onAppear { focused = true }
    }

    private func height(_ l: [LaunchItem]) -> CGFloat {
        let all = l.reduce(CGFloat(10)) { $0 + LaunchRow.height($1) + 2 }
        return min(all, 8.5 * (LauncherController.rowHeight + 2) + 10)
    }
}

struct LaunchIcon: View {
    let icon: LaunchItem.Icon
    let size: CGFloat
    /// Safari in Applications is a link; its icon should not say so.
    static func image(_ path: String) -> NSImage { NSWorkspace.shared.icon(forFile: path.hasSuffix(".app") ? (path as NSString).resolvingSymlinksInPath : path) }
    var body: some View {
        switch icon {
        case .file(let p): Image(nsImage: Self.image(p)).resizable().frame(width: size, height: size)
        case .symbol(let s, let c):
            Image(systemName: s).font(.system(size: size * 0.44, weight: .bold)).foregroundStyle(Dawn.on(Color(nsColor: c)))
                .frame(width: size * 0.88, height: size * 0.88).background(RoundedRectangle(cornerRadius: corner(size * 0.26), style: .continuous).fill(Color(nsColor: c))).frame(width: size, height: size)
        }
    }
}

private struct LaunchRow: View {
    let item: LaunchItem
    let number: Int
    let on: Bool
    let note: String?
    static func height(_ i: LaunchItem) -> CGFloat { i.big ? 74 : LauncherController.rowHeight }

    var body: some View {
        HStack(spacing: 14) {
            LaunchIcon(icon: item.icon, size: 32)
            VStack(alignment: .leading, spacing: 1) {
                Text(item.title).font(item.big ? .giant(24) : .system(size: 15, weight: .semibold)).lineLimit(1)
                if let s = note ?? (item.subtitle.isEmpty ? nil : item.subtitle) { Text(s).font(.system(size: 11.5)).foregroundStyle(note == nil ? AnyShapeStyle(.secondary) : AnyShapeStyle(Dawn.red)).lineLimit(item.big ? 2 : 1).truncationMode(item.kind == "File" ? .middle : .tail) }
            }
            Spacer(minLength: 8)
            Text(item.kind).font(.system(size: 11.5, weight: .medium)).foregroundStyle(.secondary)
            Text(on ? "↩" : number < 9 ? "⌘\(number + 1)" : "").font(.system(size: 11, weight: .semibold, design: .rounded)).foregroundStyle(.secondary).frame(width: 26, alignment: .trailing)
        }
        .padding(.horizontal, 12).frame(height: Self.height(item))
        .background(RoundedRectangle(cornerRadius: corner(16), style: .continuous).fill(on ? Dawn.tangerine.opacity(0.35) : .clear))
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine).accessibilityAddTraits(on ? [.isButton, .isSelected] : .isButton)
    }
}

// MARK: - Page

struct LauncherPage: View {
    @ObservedObject var store: ConfigStore

    private let tries: [(String, String, String)] = [
        ("app.fill", "saf", "Apps"), ("doc.fill", "find invoice", "Files"), ("equal", "18% of 240", "Sums"), ("ruler", "5 km in miles", "Units"), ("clock.fill", "time in tokyo", "World time"),
        ("timer", "timer 10", "Timers"), ("macwindow", "left half", "Windows"), ("character.book.closed.fill", "define hinge", "Dictionary"), ("doc.on.clipboard.fill", "clip", "Clipboard"),
    ]

    var body: some View {
        PageForm(heroHeight: 178) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text(store.config.launcher.hotKey == .none ? "Pick a shortcut" : store.config.launcher.hotKey.label).font(.giant(34))
                    Spacer()
                    Button("Open") { LauncherController.shared.show() }.buttonStyle(.borderedProminent).controlSize(.large).disabled(!store.config.launcher.enabled)
                }
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                    ForEach(tries, id: \.1) { s, q, name in
                        Button { LauncherController.shared.show(); LauncherController.shared.query = q } label: {
                            HStack(spacing: 8) {
                                Image(systemName: s).foregroundStyle(Dawn.amber).frame(width: 18)
                                Text(q).fontWeight(.semibold).lineLimit(1)
                                Spacer(minLength: 0)
                                Text(name).font(.system(size: 11)).foregroundStyle(.white.faint(0.5))
                            }
                            .font(.system(size: 12.5)).padding(.horizontal, 12).frame(height: 32).background(Pill().fill(.white.opacity(0.1))).contentShape(Pill())
                        }
                        .buttonStyle(.plain).disabled(!store.config.launcher.enabled)
                    }
                }
            }
            .padding(.horizontal, 8)
        } content: {
            Section {
                Toggle("Launcher", isOn: $store.config.launcher.enabled)
                Picker("Shortcut", selection: $store.config.launcher.hotKey) { ForEach(LaunchHotKey.choices) { Text($0.label).tag($0) } }
                Toggle("Find files", isOn: $store.config.launcher.files)
                LabeledContent("What you pick moves up") { Button("Forget") { LaunchMemory.shared.clear() } }
            } footer: { Footnote("Tab shows more actions, ⌘↩ shows a file in the Finder, ⌘C copies.") }
            Section {
                ForEach($store.config.launcher.links) { $l in
                    HStack(spacing: 10) {
                        TextField("Keyword", text: $l.keyword).frame(width: 80)
                        TextField("Name", text: $l.name).frame(width: 130)
                        TextField("Address", text: $l.url)
                        remove { store.config.launcher.links.removeAll { $0.id == l.id } }
                    }
                    .textFieldStyle(.roundedBorder).labelsHidden()
                }
                Button { store.config.launcher.links.append(QuickLink(keyword: "", name: "", url: "https://")) } label: { Label("Add link", systemImage: "plus") }
            } header: { Text("Links") } footer: { Footnote("Type the keyword, then your search. {query} is where it goes; without it the link just opens. The first one also catches what nothing else matches.") }
            Section {
                ForEach($store.config.launcher.snippets) { $s in
                    HStack(alignment: .top, spacing: 10) {
                        TextField("Keyword", text: $s.keyword).frame(width: 130)
                        TextField("Text", text: $s.text, axis: .vertical).lineLimit(1...6)
                        remove { store.config.launcher.snippets.removeAll { $0.id == s.id } }
                    }
                    .textFieldStyle(.roundedBorder).labelsHidden()
                }
                Button { store.config.launcher.snippets.append(Snippet(keyword: "", text: "")) } label: { Label("Add snippet", systemImage: "plus") }
            } header: { Text("Snippets") } footer: { Footnote("Type the keyword to paste the text where you are. {date}, {time} and {clipboard} are filled in.") }
        }
    }

    private func remove(_ run: @escaping () -> Void) -> some View {
        Button(action: run) { Image(systemName: "trash") }.buttonStyle(.borderless).help("Delete").accessibilityLabel("Delete")
    }
}
