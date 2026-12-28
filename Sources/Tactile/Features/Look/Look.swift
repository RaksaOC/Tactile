import AppKit
import Combine
import CoreGraphics
import ImageIO
import SwiftUI

/// Works out the colour the person asked for and hands it to the look.
final class LookController {
    static let shared = LookController()
    private var cancellables = Set<AnyCancellable>()
    private var observers: [NSObjectProtocol] = []
    private var later: DispatchWorkItem?
    /// The desktop picture's colour, remembered per file.
    private var picture: (path: String, date: Date?, tone: Tone)?

    var appearance: NSAppearance? { NSAppearance(named: LookBook.shared.dark ? .darkAqua : .aqua) }

    func start() {
        apply(ConfigStore.shared.config.look)
        ConfigStore.shared.$config.map(\.look).removeDuplicates().dropFirst().receive(on: RunLoop.main).sink { [weak self] in self?.apply($0) }.store(in: &cancellables)
        let again: (Notification) -> Void = { [weak self] _ in DispatchQueue.main.async { self?.apply(ConfigStore.shared.config.look) } }
        observers.append(NotificationCenter.default.addObserver(forName: NSColor.systemColorsDidChangeNotification, object: nil, queue: .main, using: again))
        observers.append(DistributedNotificationCenter.default().addObserver(forName: Notification.Name("AppleInterfaceThemeChangedNotification"), object: nil, queue: .main, using: again))
        observers.append(NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.activeSpaceDidChangeNotification, object: nil, queue: .main, using: again))
        observers.append(NotificationCenter.default.addObserver(forName: NSApplication.didBecomeActiveNotification, object: nil, queue: .main, using: again))
    }

    func apply(_ t: Theme) {
        let was = LookBook.shared.palette
        LookBook.shared.apply(t, tone: tone(t), dark: t.mode == .dark || (t.mode == .system && Appearance.isDark))
        MainWindow.shared.window?.appearance = appearance
        guard was != LookBook.shared.palette, !ConfigStore.pretend else { return }
        // a colour being dragged around should not redraw every widget each time
        later?.cancel(); let w = DispatchWorkItem { WidgetFeed.shared.lookChanged() }; later = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: w)
    }

    func tone(_ t: Theme) -> Tone {
        let dawn = Tone(hex: "#FF5A1F")!
        switch t.source {
        case .preset: return Theme.presets.first { $0.id == t.preset }.flatMap { Tone(hex: $0.hex) } ?? dawn
        case .custom: return Tone(hex: t.custom) ?? dawn
        case .system: return Tone(NSColor.controlAccentColor)
        case .wallpaper: return desktop() ?? dawn
        }
    }

    private func desktop() -> Tone? {
        guard let s = NSScreen.main ?? NSScreen.screens.first, let url = NSWorkspace.shared.desktopImageURL(for: s) else { return nil }
        let date = (try? url.resourceValues(forKeys: [.contentModificationDateKey]))?.contentModificationDate
        if let p = picture, p.path == url.path, p.date == date { return p.tone }
        guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
              let img = CGImageSourceCreateThumbnailAtIndex(src, 0, [kCGImageSourceCreateThumbnailFromImageAlways: true, kCGImageSourceThumbnailMaxPixelSize: 64] as CFDictionary),
              let tone = Self.strongest(img) else { return nil }
        picture = (url.path, date, tone)
        return tone
    }

    /// The colour a picture is remembered by: hues vote with how vivid they are.
    static func strongest(_ img: CGImage) -> Tone? {
        let w = min(img.width, 64), h = min(img.height, 64)
        guard w > 0, h > 0 else { return nil }
        var px = [UInt8](repeating: 0, count: w * h * 4)
        guard let c = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        c.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))
        var votes = [Double](repeating: 0, count: 24), sums = [(h: Double, s: Double, v: Double)](repeating: (0, 0, 0), count: 24), grey = 0.0
        for i in 0..<w * h {
            let t = Tone(Double(px[i * 4]) / 255, Double(px[i * 4 + 1]) / 255, Double(px[i * 4 + 2]) / 255).hsv
            let vote = t.s * t.s * t.v
            guard t.s > 0.18, t.v > 0.18 else { grey += 1; continue }
            let b = min(Int(t.h / 15), 23)
            votes[b] += vote; sums[b].h += t.h * vote; sums[b].s += t.s * vote; sums[b].v += t.v * vote
        }
        guard grey < Double(w * h) * 0.985, let b = votes.indices.max(by: { votes[$0] < votes[$1] }), votes[b] > 0 else { return Tone(hex: "#6C737C") }
        // dull pictures still deserve a colour that can carry a button
        return Tone(h: sums[b].h / votes[b], s: min(max(sums[b].s / votes[b] * 1.1, 0.55), 0.92), v: min(max(sums[b].v / votes[b] * 1.1, 0.62), 0.96))
    }

    /// A look nobody asked for, but every one of them reads well.
    static func surprise() -> Theme {
        var t = Theme()
        t.source = .custom
        t.custom = Tone(h: .random(in: 0..<360), s: .random(in: 0.6...0.92), v: .random(in: 0.7...0.98)).hex
        t.surface = Theme.Surface.allCases.randomElement()!
        t.corners = t.surface == .sharp ? 0.1 : [0.5, 0.8, 1, 1.25].randomElement()!
        t.mode = Bool.random() ? .dark : .bright
        t.ground = Theme.Ground.allCases.randomElement()!
        t.type = Theme.Lettering.allCases.randomElement()!
        t.oneColour = Int.random(in: 0..<4) == 0
        return t
    }
}

// MARK: - Page

struct LookPage: View {
    @ObservedObject var store: ConfigStore
    private var look: Binding<Theme> { $store.config.look }

    var body: some View {
        let t = store.config.look
        PageForm {
            VStack(alignment: .leading, spacing: 18) {
                HStack(spacing: 10) {
                    ForEach(Theme.presets, id: \.id) { p in
                        swatch(p.name, Tone(hex: p.hex)!, on: t.source == .preset && t.preset == p.id) { store.config.look.source = .preset; store.config.look.preset = p.id }
                    }
                }
                HStack(spacing: 10) {
                    source("Mac", "macwindow", .system)
                    source("Desktop", "photo", .wallpaper)
                    source("Custom", "eyedropper", .custom)
                    if t.source == .custom {
                        ColorPicker("Colour", selection: Binding(get: { (Tone(hex: t.custom) ?? Tone(1, 0.35, 0.12)).color }, set: { store.config.look.custom = Tone($0).hex }), supportsOpacity: false).labelsHidden()
                    }
                    Spacer()
                    Button { withAnimation(.spring(duration: 0.4)) { store.config.look = LookController.surprise() } } label: { Label("Surprise", systemImage: "dice.fill") }
                        .buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark))
                }
            }
            .padding(6)
        } content: {
            Section {
                HStack(spacing: 14) { ForEach(Theme.Surface.allCases) { surface($0) } }.padding(.vertical, 6)
                SliderRow(title: "Corners", value: look.corners, range: 0...1.5) { $0 < 0.06 ? "Square" : "\(Int(($0 * 100).rounded()))%" }
            } header: { Text("Shape") }
            AliveSection(store: store)
            Section("Light") {
                choice("Brightness", look.mode)
                choice("Contrast", look.contrast)
                choice("Floor", look.ground)
            }
            Section("Details") {
                Picker("Big letters", selection: look.type) { ForEach(Theme.Lettering.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                Toggle("One colour for every tool", isOn: look.oneColour)
                Toggle("Compact sidebar", isOn: look.compact)
                if t != Theme() { Button("Back to Tactile's own look") { withAnimation { store.config.look = Theme() } } }
            }
        }
    }

    private func choice<T: CaseIterable & Identifiable & Hashable & RawRepresentable>(_ title: String, _ b: Binding<T>) -> some View where T.AllCases: RandomAccessCollection, T.RawValue == String {
        Picker(title, selection: b) { ForEach(T.allCases) { Text($0.rawValue == "system" ? "Like the Mac" : $0.rawValue.capitalized).tag($0) } }.pickerStyle(.segmented)
    }

    private func swatch(_ name: String, _ tone: Tone, on: Bool, _ pick: @escaping () -> Void) -> some View {
        let p = Palette(tone)
        return Button(action: pick) {
            VStack(spacing: 7) {
                ZStack {
                    p.main
                    Circle().fill(p.second).frame(width: 34).offset(x: -16, y: 20)
                    Circle().fill(p.third).frame(width: 22).offset(x: 20, y: -18)
                }
                .frame(maxWidth: .infinity).frame(height: 54)
                .clipShape(RoundedRectangle(cornerRadius: corner(14), style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: corner(17), style: .continuous).strokeBorder(.white, lineWidth: on ? 2.5 : 0).padding(-4))
                Text(name).font(.system(size: 11, weight: on ? .bold : .medium)).foregroundStyle(.white.faint(on ? 1 : 0.65)).lineLimit(1)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }

    private func source(_ name: String, _ symbol: String, _ s: Theme.Source) -> some View {
        let on = store.config.look.source == s
        return Button { store.config.look.source = s } label: { Label(name, systemImage: symbol) }
            .buttonStyle(InkPill(fill: on ? Dawn.cream : .white.opacity(0.12), text: on ? Dawn.ink : .white)).accessibilityAddTraits(on ? .isSelected : [])
    }

    private func surface(_ s: Theme.Surface) -> some View {
        let on = store.config.look.surface == s, r: CGFloat = s == .sharp ? 2 : 13
        return Button {
            withAnimation(.spring(duration: 0.35)) {
                // sharp goes with square corners, the others with round ones, until the slider says otherwise
                if s == .sharp, store.config.look.corners > 0.3 { store.config.look.corners = 0.1 }
                if s != .sharp, store.config.look.surface == .sharp, store.config.look.corners < 0.3 { store.config.look.corners = 1 }
                store.config.look.surface = s
            }
        } label: {
            VStack(spacing: 8) {
                ZStack {
                    LinearGradient(colors: [Dawn.tangerine, Dawn.amber, Dawn.sky], startPoint: .topLeading, endPoint: .bottomTrailing)
                    let shape = RoundedRectangle(cornerRadius: r, style: .continuous)
                    ZStack {
                        if s == .sharp { shape.fill(Dawn.ink.opacity(0.35)).offset(x: 5, y: 5) }
                        shape.fill(Dawn.ink.opacity(s == .glass ? 0.45 : 1))
                        if s == .glass { shape.strokeBorder(LinearGradient(colors: [.white.opacity(0.9), .white.opacity(0.1), .white.opacity(0.4)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1.4) }
                        Text("Aa").font(.giant(24)).foregroundStyle(.white)
                    }
                    .padding(20)
                }
                .frame(height: 108).clipShape(RoundedRectangle(cornerRadius: corner(14), style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: corner(17), style: .continuous).strokeBorder(Dawn.text, lineWidth: on ? 2.5 : 0).padding(-4))
                Text(s.label).font(.system(size: 12, weight: on ? .bold : .medium))
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }
}
