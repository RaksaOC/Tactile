import AppKit
import Carbon.HIToolbox
import Combine
import SwiftUI
import UniformTypeIdentifiers

// MARK: - Config

enum ClipHotKey: String, Codable, CaseIterable, Identifiable {
    case cmdShiftV, optCmdV, ctrlOptV, none
    var id: String { rawValue }
    var label: String {
        switch self {
        case .cmdShiftV: return "⇧⌘V"
        case .optCmdV: return "⌥⌘V"
        case .ctrlOptV: return "⌃⌥V"
        case .none: return "None"
        }
    }
    var carbonModifiers: UInt32? {
        switch self {
        case .cmdShiftV: return UInt32(cmdKey | shiftKey)
        case .optCmdV: return UInt32(cmdKey | optionKey)
        case .ctrlOptV: return UInt32(controlKey | optionKey)
        case .none: return nil
        }
    }
}

struct ClipboardConfig: Codable, Equatable {
    var enabled = true
    var hotKey: ClipHotKey = .cmdShiftV
    var maxItems: Double = 200
    var keepImages = true
    var keepFiles = true
    /// Paste into the frontmost app after picking an item (otherwise just copy it).
    var pasteOnPick = true
    var excludedApps = "1Password, Bitwarden, Keychain Access, Passwords"
}

// MARK: - Global hot keys (Carbon; no Accessibility needed)

final class HotKey {
    private var ref: EventHotKeyRef?
    private let id: UInt32
    private static var handlers: [UInt32: () -> Void] = [:]
    private static var installed = false

    init?(keyCode: UInt32, modifiers: UInt32, id: UInt32, handler: @escaping () -> Void) {
        self.id = id
        Self.installHandler()
        let hotKeyID = EventHotKeyID(signature: OSType(0x5443_4C50), id: id)   // 'TCLP'
        guard RegisterEventHotKey(keyCode, modifiers, hotKeyID, GetApplicationEventTarget(), 0, &ref) == noErr else { return nil }
        Self.handlers[id] = handler
    }

    deinit {
        if let ref { UnregisterEventHotKey(ref) }
        Self.handlers[id] = nil
    }

    private static func installHandler() {
        guard !installed else { return }
        installed = true
        var spec = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
        InstallEventHandler(GetApplicationEventTarget(), { _, event, _ in
            var hk = EventHotKeyID()
            GetEventParameter(event, EventParamName(kEventParamDirectObject), EventParamType(typeEventHotKeyID), nil,
                              MemoryLayout<EventHotKeyID>.size, nil, &hk)
            let id = hk.id
            DispatchQueue.main.async { HotKey.handlers[id]?() }
            return noErr
        }, 1, &spec, nil, nil)
    }
}

// MARK: - Model

struct ClipItem: Codable, Identifiable, Equatable {
    enum Kind: String, Codable { case text, image, files }

    var id = UUID()
    var kind: Kind
    var text: String?
    var files: [String]?
    var imageFile: String?
    var imageWidth: Int?
    var imageHeight: Int?
    var app: String?
    var date = Date()
    var pinned = false

    var title: String {
        switch kind {
        case .text:
            let t = (text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            return t.replacingOccurrences(of: "\n", with: " ⏎ ")
        case .image:
            return "Image \(imageWidth ?? 0) × \(imageHeight ?? 0)"
        case .files:
            let names = (files ?? []).map { ($0 as NSString).lastPathComponent }
            return names.count == 1 ? names[0] : "\(names.count) files: " + names.prefix(3).joined(separator: ", ")
        }
    }

    var symbol: String {
        switch kind {
        case .text:
            if let t = text, t.hasPrefix("http://") || t.hasPrefix("https://") { return "link" }
            return "text.alignleft"
        case .image: return "photo"
        case .files: return (files?.count ?? 0) > 1 ? "doc.on.doc" : "doc"
        }
    }

    func matches(_ query: String) -> Bool {
        guard !query.isEmpty else { return true }
        let q = query.lowercased()
        return title.lowercased().contains(q) || (app?.lowercased().contains(q) ?? false)
            || (kind == .image && "image".contains(q)) || (kind == .files && (files ?? []).contains { $0.lowercased().contains(q) })
    }
}

final class ClipboardHistory: ObservableObject {
    static let shared = ClipboardHistory()

    @Published private(set) var items: [ClipItem] = []

    private var config: ClipboardConfig { ConfigStore.shared.config.clipboard }
    /// The general pasteboard; the self-test swaps in a private one.
    var pasteboard = NSPasteboard.general
    private lazy var lastChange = pasteboard.changeCount
    private var timer: Timer?
    private var hotKey: HotKey?
    private var cancellables = Set<AnyCancellable>()
    private var saveWork: DispatchWorkItem?

    static let folder: URL = {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Tactile/Clipboard", isDirectory: true)
        try? FileManager.default.createDirectory(at: base, withIntermediateDirectories: true)
        return base
    }()
    private static var indexURL: URL { folder.appendingPathComponent("history.json") }

    /// Pasteboard types that mark passwords and other content apps ask managers not to record.
    private static let privateTypes: Set<String> = [
        "org.nspasteboard.ConcealedType", "org.nspasteboard.TransientType", "org.nspasteboard.AutoGeneratedType",
        "com.agilebits.onepassword", "de.petermaurer.TransientPasteboardType", "com.typeit4me.clipping",
        "Pasteboard generator type", "com.nspasteboard.ConcealedType",
    ]

    func start() {
        load()
        ConfigStore.shared.$config.map(\.clipboard).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.apply(c)
        }.store(in: &cancellables)
    }

    private func apply(_ c: ClipboardConfig) {
        if c.enabled {
            if timer == nil {
                lastChange = pasteboard.changeCount
                timer = Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) { [weak self] _ in self?.poll() }
            }
        } else {
            timer?.invalidate()
            timer = nil
        }
        hotKey = nil
        if c.enabled, let mods = c.hotKey.carbonModifiers {
            hotKey = HotKey(keyCode: UInt32(kVK_ANSI_V), modifiers: mods, id: 1) { ClipboardPanel.shared.toggle() }
        }
        trim()
    }

    // MARK: Capture

    func poll() {
        let pb = pasteboard
        guard pb.changeCount != lastChange else { return }
        lastChange = pb.changeCount
        let types = Set((pb.types ?? []).map(\.rawValue))
        if !types.isDisjoint(with: Self.privateTypes) { return }
        let app = NSWorkspace.shared.frontmostApplication?.localizedName
        if let app, MouseController.listContains(config.excludedApps, app) { return }

        if let urls = pb.readObjects(forClasses: [NSURL.self], options: [.urlReadingFileURLsOnly: true]) as? [URL], !urls.isEmpty {
            guard config.keepFiles else { return }
            add(ClipItem(kind: .files, files: urls.map(\.path), app: app))
            return
        }
        let string = pb.string(forType: .string)
        let hasImage = types.contains(NSPasteboard.PasteboardType.png.rawValue) || types.contains(NSPasteboard.PasteboardType.tiff.rawValue)
        let stringIsJustURL = string.map { URL(string: $0.trimmingCharacters(in: .whitespacesAndNewlines))?.scheme != nil && !$0.contains(" ") } ?? true
        if hasImage, stringIsJustURL, config.keepImages, let image = NSImage(pasteboard: pb), let item = saveImage(image, app: app) {
            add(item)
            return
        }
        if let s = string, !s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            add(ClipItem(kind: .text, text: s, app: app))
        }
    }

    private func saveImage(_ image: NSImage, app: String?) -> ClipItem? {
        guard let tiff = image.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
              let png = rep.representation(using: .png, properties: [:]), png.count < 40_000_000 else { return nil }
        let name = UUID().uuidString + ".png"
        do { try png.write(to: Self.folder.appendingPathComponent(name)) } catch { return nil }
        return ClipItem(kind: .image, imageFile: name, imageWidth: rep.pixelsWide, imageHeight: rep.pixelsHigh, app: app)
    }

    private func add(_ item: ClipItem) {
        // The same thing copied again moves to the top instead of repeating.
        if let i = items.firstIndex(where: { same($0, item) }) {
            var existing = items.remove(at: i)
            existing.date = Date()
            if item.kind == .image, let f = item.imageFile { try? FileManager.default.removeItem(at: Self.folder.appendingPathComponent(f)) }
            items.insert(existing, at: 0)
        } else {
            items.insert(item, at: 0)
        }
        trim()
        scheduleSave()
    }

    private func same(_ a: ClipItem, _ b: ClipItem) -> Bool {
        guard a.kind == b.kind else { return false }
        switch a.kind {
        case .text: return a.text == b.text
        case .files: return a.files == b.files
        case .image:
            guard a.imageWidth == b.imageWidth, a.imageHeight == b.imageHeight, let fa = a.imageFile, let fb = b.imageFile else { return false }
            let da = try? Data(contentsOf: Self.folder.appendingPathComponent(fa)), db = try? Data(contentsOf: Self.folder.appendingPathComponent(fb))
            return da != nil && da == db
        }
    }

    private func trim() {
        let limit = Int(config.maxItems)
        var unpinned = 0
        var keep: [ClipItem] = []
        for item in items {
            if item.pinned { keep.append(item); continue }
            unpinned += 1
            if unpinned <= limit { keep.append(item) } else { deleteFiles(item) }
        }
        if keep.count != items.count { items = keep }
    }

    private func deleteFiles(_ item: ClipItem) {
        if let f = item.imageFile { try? FileManager.default.removeItem(at: Self.folder.appendingPathComponent(f)) }
    }

    // MARK: Actions

    func image(for item: ClipItem) -> NSImage? {
        item.imageFile.flatMap { NSImage(contentsOf: Self.folder.appendingPathComponent($0)) }
    }

    /// Puts the item back on the clipboard and moves it to the top.
    func copy(_ item: ClipItem, plainText: Bool = false) {
        let pb = pasteboard
        pb.clearContents()
        switch item.kind {
        case .text: pb.setString(item.text ?? "", forType: .string)
        case .image: if let img = image(for: item) { pb.writeObjects([img]) }
        case .files: pb.writeObjects((item.files ?? []).map { URL(fileURLWithPath: $0) as NSURL })
        }
        lastChange = pb.changeCount
        if let i = items.firstIndex(where: { $0.id == item.id }), !items[i].pinned {
            var moved = items.remove(at: i)
            moved.date = Date()
            items.insert(moved, at: 0)
        }
        scheduleSave()
    }

    func paste(_ item: ClipItem) {
        copy(item)
        guard config.pasteOnPick else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { KeySender.press(9, flags: .maskCommand) }   // ⌘V
    }

    func togglePin(_ item: ClipItem) {
        guard let i = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[i].pinned.toggle()
        scheduleSave()
    }

    func delete(_ item: ClipItem) {
        guard let i = items.firstIndex(where: { $0.id == item.id }) else { return }
        deleteFiles(items.remove(at: i))
        scheduleSave()
    }

    func clear(keepPinned: Bool = true) {
        let (keep, drop) = (items.filter { keepPinned && $0.pinned }, items.filter { !(keepPinned && $0.pinned) })
        drop.forEach(deleteFiles)
        items = keep
        scheduleSave()
    }

    /// Pinned first, then most recent.
    func sorted(_ query: String = "") -> [ClipItem] {
        let m = items.filter { $0.matches(query) }
        return m.filter(\.pinned) + m.filter { !$0.pinned }
    }

    /// Sample history for screenshots (in memory only, never saved).
    func loadDemo() {
        saveWork?.cancel()
        timer?.invalidate(); timer = nil
        let now = Date()
        var demo: [ClipItem] = [
            ClipItem(kind: .text, text: "https://github.com/RaksaOC/Tactile", app: "Safari", date: now.addingTimeInterval(-20)),
            ClipItem(kind: .files, files: ["/System/Applications/Calculator.app", "/System/Applications/Notes.app"], app: "Finder", date: now.addingTimeInterval(-95)),
            ClipItem(kind: .text, text: "Meeting moved to 3:30 — same room, bring the prototype.", app: "Messages", date: now.addingTimeInterval(-300)),
            ClipItem(kind: .text, text: "func greet(_ name: String) -> String {\n    \"Hello, \\(name)!\"\n}", app: "Xcode", date: now.addingTimeInterval(-900)),
            ClipItem(kind: .text, text: "Tactile turns your MacBook's sensors into tools.", app: "Notes", date: now.addingTimeInterval(-3600), pinned: true),
        ]
        let img = NSImage(size: NSSize(width: 160, height: 120), flipped: false) { r in
            NSGradient(colors: [.systemPurple, .systemBlue])?.draw(in: r, angle: 45)
            return true
        }
        if let item = saveImage(img, app: "Preview") {
            var i = item; i.date = now.addingTimeInterval(-60)
            demo.insert(i, at: 1)
        }
        items = demo
    }

    /// Deletes the sample image files written by loadDemo().
    func removeDemoFiles() { items.forEach(deleteFiles) }

    // MARK: Persistence

    private func load() {
        guard let data = try? Data(contentsOf: Self.indexURL),
              let saved = try? JSONDecoder().decode([ClipItem].self, from: data) else { return }
        items = saved
    }

    private func scheduleSave() {
        saveWork?.cancel()
        let snapshot = items
        let w = DispatchWorkItem {
            if let data = try? JSONEncoder().encode(snapshot) { try? data.write(to: Self.indexURL, options: .atomic) }
        }
        saveWork = w
        DispatchQueue.global(qos: .utility).asyncAfter(deadline: .now() + 1, execute: w)
    }

    func saveNow() {
        saveWork?.cancel()
        if let data = try? JSONEncoder().encode(items) { try? data.write(to: Self.indexURL, options: .atomic) }
    }
}

// MARK: - Popup panel (like Windows' clipboard)

final class ClipboardPanel: NSObject, NSWindowDelegate {
    static let shared = ClipboardPanel()

    final class Model: ObservableObject {
        @Published var query = ""
        @Published var selection = 0
    }

    private var panel: NSPanel?
    private var monitor: Any?
    let model = Model()

    var isVisible: Bool { panel?.isVisible ?? false }

    func toggle() { isVisible ? close() : show() }

    func show() {
        model.query = ""
        model.selection = 0
        if panel == nil {
            let p = KeyablePanel(contentRect: NSRect(x: 0, y: 0, width: 440, height: 520),
                                 styleMask: [.nonactivatingPanel, .titled, .fullSizeContentView], backing: .buffered, defer: false)
            p.titleVisibility = .hidden
            p.titlebarAppearsTransparent = true
            p.isMovableByWindowBackground = true
            p.level = .popUpMenu
            p.hidesOnDeactivate = false
            p.isReleasedWhenClosed = false
            p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .transient]
            p.standardWindowButton(.closeButton)?.isHidden = true
            p.standardWindowButton(.miniaturizeButton)?.isHidden = true
            p.standardWindowButton(.zoomButton)?.isHidden = true
            p.delegate = self
            p.contentView = NSHostingView(rootView: ClipboardPopup(model: model, history: .shared, pick: { [weak self] in self?.pick($0) }))
            panel = p
        }
        guard let panel else { return }
        // Open near the pointer, kept on screen.
        let mouse = NSEvent.mouseLocation
        let screen = NSScreen.screens.first { $0.frame.contains(mouse) } ?? NSScreen.main
        var origin = NSPoint(x: mouse.x - 220, y: mouse.y - 540)
        if let vf = screen?.visibleFrame {
            origin.x = min(max(origin.x, vf.minX + 8), vf.maxX - 448)
            origin.y = min(max(origin.y, vf.minY + 8), vf.maxY - 528)
        }
        panel.setFrameOrigin(origin)
        panel.makeKeyAndOrderFront(nil)
        installMonitor()
    }

    func close() {
        removeMonitor()
        panel?.orderOut(nil)
    }

    func windowDidResignKey(_ notification: Notification) { close() }

    private func pick(_ item: ClipItem, plain: Bool = false) {
        close()
        ClipboardHistory.shared.paste(item)
    }

    private var visible: [ClipItem] { ClipboardHistory.shared.sorted(model.query) }

    private func installMonitor() {
        removeMonitor()
        monitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] e in
            guard let self, self.isVisible else { return e }
            let list = self.visible
            let cmd = e.modifierFlags.contains(.command)
            switch Int(e.keyCode) {
            case kVK_Escape: self.close(); return nil
            case kVK_DownArrow: self.model.selection = min(self.model.selection + 1, max(list.count - 1, 0)); return nil
            case kVK_UpArrow: self.model.selection = max(self.model.selection - 1, 0); return nil
            case kVK_Return, kVK_ANSI_KeypadEnter:
                if list.indices.contains(self.model.selection) {
                    let item = list[self.model.selection]
                    if cmd { ClipboardHistory.shared.copy(item); self.close() } else { self.pick(item) }
                }
                return nil
            case kVK_Delete where cmd:
                if list.indices.contains(self.model.selection) { ClipboardHistory.shared.delete(list[self.model.selection]) }
                return nil
            case kVK_ANSI_P where cmd:
                if list.indices.contains(self.model.selection) { ClipboardHistory.shared.togglePin(list[self.model.selection]) }
                return nil
            default:
                if cmd, let d = Int(e.charactersIgnoringModifiers ?? ""), (1...9).contains(d), list.count >= d {
                    self.pick(list[d - 1])
                    return nil
                }
                return e
            }
        }
    }

    private func removeMonitor() {
        if let monitor { NSEvent.removeMonitor(monitor) }
        monitor = nil
    }
}

private final class KeyablePanel: NSPanel {
    override var canBecomeKey: Bool { true }
}

struct ClipboardPopup: View {
    @ObservedObject var model: ClipboardPanel.Model
    @ObservedObject var history: ClipboardHistory
    let pick: (ClipItem) -> Void
    @FocusState private var searchFocused: Bool

    var body: some View {
        let list = history.sorted(model.query)
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                TextField("Search clipboard", text: $model.query)
                    .textFieldStyle(.plain).font(.system(size: 15))
                    .focused($searchFocused)
                    .onChange(of: model.query) { model.selection = 0 }
                Text("\(list.count)").font(.caption).foregroundStyle(.secondary)
            }
            .padding(.horizontal, 14).padding(.top, 30).padding(.bottom, 10)
            Divider()
            if list.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "doc.on.clipboard").font(.system(size: 30)).foregroundStyle(.secondary)
                    Text(history.items.isEmpty ? "Copy something and it shows up here" : "No matches").foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 2) {
                            ForEach(Array(list.enumerated()), id: \.element.id) { i, item in
                                ClipRow(item: item, index: i, selected: i == model.selection)
                                    .id(item.id)
                                    .onTapGesture { pick(item) }
                                    .contextMenu {
                                        Button("Paste") { pick(item) }
                                        Button("Copy") { history.copy(item) }
                                        Button(item.pinned ? "Unpin" : "Pin") { history.togglePin(item) }
                                        Button("Delete", role: .destructive) { history.delete(item) }
                                    }
                            }
                        }
                        .padding(6)
                    }
                    .onChange(of: model.selection) {
                        if list.indices.contains(model.selection) { proxy.scrollTo(list[model.selection].id) }
                    }
                }
            }
            Divider()
            HStack(spacing: 12) {
                hint("↩", "Paste"); hint("⌘↩", "Copy"); hint("⌘P", "Pin"); hint("⌘⌫", "Delete"); hint("⌘1–9", "Quick")
            }
            .padding(8)
        }
        .frame(width: 440, height: 520)
        .background(.regularMaterial)
        .onAppear { searchFocused = true }
    }

    private func hint(_ key: String, _ label: String) -> some View {
        HStack(spacing: 3) {
            Text(key).font(.system(size: 10, weight: .semibold, design: .rounded))
                .padding(.horizontal, 4).padding(.vertical, 1)
                .background(RoundedRectangle(cornerRadius: 4).fill(Color.secondary.opacity(0.2)))
            Text(label).font(.system(size: 10)).foregroundStyle(.secondary)
        }
    }
}

struct ClipRow: View {
    let item: ClipItem
    var index: Int? = nil
    var selected = false

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            preview.frame(width: 44, height: 44)
            VStack(alignment: .leading, spacing: 3) {
                Text(item.title).lineLimit(2).font(.system(size: 12.5))
                HStack(spacing: 6) {
                    if item.pinned { Image(systemName: "pin.fill").foregroundStyle(.orange) }
                    Text(item.app ?? "").lineLimit(1)
                    Text(item.date, style: .relative)
                }
                .font(.system(size: 10.5)).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            if let index, index < 9 {
                Text("⌘\(index + 1)").font(.system(size: 10, weight: .medium, design: .rounded)).foregroundStyle(.secondary)
            }
        }
        .padding(8)
        .background(RoundedRectangle(cornerRadius: 8).fill(selected ? Color.accentColor.opacity(0.35) : Color.clear))
        .contentShape(Rectangle())
    }

    @ViewBuilder private var preview: some View {
        switch item.kind {
        case .image:
            if let img = ClipboardHistory.shared.image(for: item) {
                Image(nsImage: img).resizable().aspectRatio(contentMode: .fill)
                    .frame(width: 44, height: 44).clipShape(RoundedRectangle(cornerRadius: 6))
            } else { icon("photo") }
        case .files:
            if let first = item.files?.first {
                Image(nsImage: NSWorkspace.shared.icon(forFile: first)).resizable().aspectRatio(contentMode: .fit)
            } else { icon("doc") }
        case .text:
            icon(item.symbol)
        }
    }

    private func icon(_ name: String) -> some View {
        RoundedRectangle(cornerRadius: 8).fill(Color.secondary.opacity(0.15))
            .overlay(Image(systemName: name).font(.system(size: 16)).foregroundStyle(.secondary))
    }
}

// MARK: - Page

struct ClipboardPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var history = ClipboardHistory.shared
    @State private var query = ""

    var body: some View {
        PageForm(heroHeight: 96) {
            HStack(spacing: 28) {
                stat("\(history.items.count)", "items")
                stat("\(history.items.filter { $0.kind == .image }.count)", "images")
                stat("\(history.items.filter { $0.kind == .files }.count)", "files")
                stat("\(history.items.filter(\.pinned).count)", "pinned")
                Spacer()
                VStack(alignment: .trailing, spacing: 6) {
                    Button("Open (\(store.config.clipboard.hotKey.label))") { ClipboardPanel.shared.show() }
                        .buttonStyle(.borderedProminent)
                    Text("Text, images and files you copy").font(.caption).foregroundStyle(.white.opacity(0.6))
                }
            }
            .padding(.horizontal, 8)
        } content: {
            Section {
                Toggle("Keep clipboard history", isOn: $store.config.clipboard.enabled)
                Picker("Shortcut", selection: $store.config.clipboard.hotKey) {
                    ForEach(ClipHotKey.allCases) { Text($0.label).tag($0) }
                }
                Toggle("Paste right away when I pick an item", isOn: $store.config.clipboard.pasteOnPick)
                Toggle("Keep images", isOn: $store.config.clipboard.keepImages)
                Toggle("Keep copied files", isOn: $store.config.clipboard.keepFiles)
                SliderRow(title: "Remember", value: $store.config.clipboard.maxItems, range: 20...1000) { "\(Int($0)) items" }
                LabeledContent("Never record from") {
                    TextField("", text: $store.config.clipboard.excludedApps).textFieldStyle(.roundedBorder).frame(maxWidth: 360)
                }
            } header: { Text("Settings") } footer: {
                Footnote("Passwords copied from password managers are skipped: they mark them as private, and Tactile honours that. History stays on this Mac in ~/Library/Application Support/Tactile/Clipboard. ⇧⌘V is also Paste and Match Style in some apps; pick another shortcut if you use that.")
            }
            Section {
                TextField("Search", text: $query).textFieldStyle(.roundedBorder)
                ForEach(history.sorted(query).prefix(150)) { item in
                    HStack {
                        ClipRow(item: item)
                        Button { history.copy(item) } label: { Image(systemName: "doc.on.doc") }.buttonStyle(.borderless).help("Copy")
                        Button { history.togglePin(item) } label: { Image(systemName: item.pinned ? "pin.slash" : "pin") }.buttonStyle(.borderless).help("Pin")
                        Button { history.delete(item) } label: { Image(systemName: "trash") }.buttonStyle(.borderless).help("Delete")
                    }
                }
                HStack {
                    Spacer()
                    Button("Clear history (keeps pinned)") { history.clear() }
                }
            } header: { Text("History") }
        }
    }

    private func stat(_ value: String, _ label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(.system(size: 30, weight: .bold, design: .rounded)).foregroundStyle(.white).monospacedDigit()
            Text(label).font(.caption).foregroundStyle(.white.opacity(0.6))
        }
    }
}
