import AppKit
import AVFoundation
import Combine
import CoreMediaIO
import SwiftUI

/// Hears the keys once and tells every keyboard feature.
final class KeyboardExtras: ObservableObject {
    static let shared = KeyboardExtras()
    @Published private(set) var pressed = Set<Int64>()
    /// The last few things pressed, for the chips.
    @Published private(set) var chips: [Chip] = []
    struct Chip: Identifiable, Equatable { let id = UUID(); var keys: [String]; var plain: Bool; var at: Double }
    private var bag = Set<AnyCancellable>(), mic = (busy: false, at: -10.0)
    private var c: KeyboardConfig { ConfigStore.shared.config.keyboard }

    func start() {
        ConfigStore.shared.$config.map(\.keyboard).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] _ in DispatchQueue.main.async { self?.apply() } }.store(in: &bag)
    }
    private func apply() {
        let k = c
        let want = k.sounds || k.lights || k.showKeys || k.board || k.force
        KeyTap.shared.watch("keyboard", want ? { [weak self] t, e in self?.saw(t, e) } : nil)
        KeyTap.shared.set("holdquit", k.holdQuit ? { t, e in HoldQuit.shared.key(t, e) } : nil)
        if !want { pressed = [] }; if k.sounds { KeySounds.shared.warm(k.pack) }
        KeyLights.shared.run(k.lights); TypingForce.shared.run(k.force)
        ChipsPanel.shared.set(k.showKeys); BoardPanel.shared.set(k.board)
    }
    func shutdown() { KeyLights.shared.run(false) }

    private func saw(_ t: CGEventType, _ e: CGEvent) {
        let code = e.getIntegerValueField(.keyboardEventKeycode), k = c, again = e.getIntegerValueField(.keyboardEventAutorepeat) != 0
        let down: Bool
        switch t { case .keyDown: down = true; case .keyUp: down = false; case .flagsChanged: down = KeyMap.modifierDown(code, e.flags); default: return }
        if k.board { if down { pressed.insert(code) } else { pressed.remove(code) } }
        guard !again else { return }
        if down { if k.force, t == .keyDown { TypingForce.shared.key() }; if k.lights { KeyLights.shared.key() } }
        if k.sounds, down || k.releases, !(k.quietOnCalls && micBusy()) { KeySounds.shared.play(code, down: down, pack: k.pack, volume: k.volume) }
        if k.showKeys, t == .keyDown { chip(code, e.flags) }
    }
    private func chip(_ code: Int64, _ f: CGEventFlags) {
        let mods = KeyMap.modifiers(f), plain = mods.isEmpty || mods == ["⇧"], now = CACurrentMediaTime()
        let special = [36, 48, 51, 53, 117, 123, 124, 125, 126].contains(code)
        if c.showOnlyShortcuts, plain, !special { return }
        withAnimation(.spring(duration: 0.25, bounce: 0.35)) {
            chips.removeAll { now - $0.at > 2.4 }
            if plain, !special, let l = chips.last, l.plain, now - l.at < 1, l.keys.count < 18 { chips[chips.count - 1].keys.append(KeyMap.name(code)); chips[chips.count - 1].at = now }
            else { chips.append(Chip(keys: mods + [KeyMap.name(code)], plain: plain && !special, at: now)); if chips.count > 4 { chips.removeFirst() } }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { withAnimation(.easeOut(duration: 0.3)) { self.chips.removeAll { CACurrentMediaTime() - $0.at > 2.4 } } }
    }
    func demo(_ p: Set<Int64>, _ l: [Chip]) { pressed = p; chips = l }
    /// Someone is recording, so stay quiet. Asked at most every two seconds.
    private func micBusy() -> Bool {
        let now = CACurrentMediaTime()
        if now - mic.at > 2 { mic = (AudioInput.busyElsewhere(), now) }
        return mic.busy
    }
}
enum AudioInput {
    static var current: AudioDeviceID? {
        var id = AudioDeviceID(0), z = UInt32(MemoryLayout<AudioDeviceID>.size), a = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDefaultInputDevice, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
        return AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &a, 0, nil, &z, &id) == noErr && id != 0 ? id : nil
    }
    static func busyElsewhere() -> Bool {
        guard let d = current, !MicMonitor.shared.running else { return false }
        var on: UInt32 = 0, z = UInt32(4), a = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyDeviceIsRunningSomewhere, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
        return AudioObjectGetPropertyData(d, &a, 0, nil, &z, &on) == noErr && on != 0
    }
}

// MARK: - Hold ⌘Q

final class HoldQuit: ObservableObject {
    static let shared = HoldQuit()
    @Published private(set) var part = 0.0
    @Published private(set) var name = ""
    @Published private(set) var icon: NSImage?
    private var since: Double?, timer: Timer?, panel: NSPanel?, fired = false

    static func skipped(_ list: String, _ app: String) -> Bool { list.split(separator: ",").contains { $0.trimmingCharacters(in: .whitespaces).caseInsensitiveCompare(app) == .orderedSame } }

    /// Keeps ⌘Q until it was held long enough, then sends the real one.
    func key(_ t: CGEventType, _ e: CGEvent) -> Bool {
        let f = e.flags, c = ConfigStore.shared.config.keyboard
        if t == .flagsChanged { if !f.contains(.maskCommand) { end() }; return false }
        guard e.getIntegerValueField(.keyboardEventKeycode) == 12, f.contains(.maskCommand), !f.contains(.maskAlternate), !f.contains(.maskControl), !f.contains(.maskShift), let a = NSWorkspace.shared.frontmostApplication else { return false }
        let app = a.localizedName ?? ""
        if Self.skipped(c.holdSkips, app) || a.processIdentifier == getpid() { return false }
        if e.getIntegerValueField(.keyboardEventAutorepeat) == 0 { begin(app, a.icon, c.holdSeconds) }
        return true
    }
    private func begin(_ app: String, _ i: NSImage?, _ seconds: Double) {
        name = app; icon = i; since = CACurrentMediaTime(); part = 0; fired = false
        if panel == nil, let s = NSScreen.main { let p = makeOverlayPanel(frame: NSRect(x: s.frame.midX - 110, y: s.frame.midY - 90, width: 220, height: 180), level: .popUpMenu); p.contentView = NSHostingView(rootView: HoldQuitView(model: self)); panel = p }
        if let s = NSScreen.main { panel?.setFrameOrigin(NSPoint(x: s.frame.midX - 110, y: s.frame.midY - 90)) }
        panel?.orderFrontRegardless(); timer?.invalidate()
        let t = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] _ in
            guard let self, let s = self.since else { return }
            guard CGEventSource.keyState(.combinedSessionState, key: 12) else { self.end(); return }
            self.part = min(1, (CACurrentMediaTime() - s) / seconds)
            if self.part >= 1, !self.fired { self.fired = true; Haptics.strong(); KeySender.press(12, flags: .maskCommand); self.end() }
        }
        RunLoop.main.add(t, forMode: .common); timer = t
    }
    private func end() { since = nil; timer?.invalidate(); timer = nil; panel?.orderOut(nil) }
    func demo(_ n: String, _ i: NSImage?, _ p: Double) { name = n; icon = i; part = p }
}
struct HoldQuitView: View {
    @ObservedObject var model: HoldQuit
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle().stroke(.white.opacity(0.15), lineWidth: 7)
                Circle().trim(from: 0, to: model.part).stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 7, lineCap: .round)).rotationEffect(.degrees(-90))
                if let i = model.icon { Image(nsImage: i).resizable().frame(width: 52, height: 52).scaleEffect(1 - model.part * 0.35).opacity(1 - model.part * 0.5) }
            }
            .frame(width: 88, height: 88)
            Text("Hold to quit \(model.name)").font(.system(size: 13, weight: .bold)).foregroundStyle(.white).lineLimit(1).frame(maxWidth: 190)
        }
        .frame(width: 220, height: 180).background(RoundedRectangle(cornerRadius: 26, style: .continuous).fill(Color(white: 0.09).opacity(0.95)))
    }
}

// MARK: - Key lights

final class KeyLights {
    static let shared = KeyLights()
    private var timer: Timer?, base = 0.5, was = 0.5, hit = -10.0, energy = 0.0, last = -1.0, on = false
    static func level(_ s: KeyLightStyle, since t: Double, energy e: Double, base b: Double) -> Double {
        switch s {
        case .ripple: return t < 1.2 ? min(1, max(0, b + (1 - b) * exp(-t * 4) * cos(t * 16))) : b
        case .glow: return 0.04 + min(e, 1) * 0.96
        case .beat: return b * 0.25 + (1 - b * 0.25) * exp(-t * 7)
        case .spark: return t < 0.05 ? 0 : t < 0.1 ? 1 : t < 0.14 ? 0.15 : t < 0.2 ? 0.9 : b
        }
    }
    func run(_ v: Bool) {
        guard v != on, !ConfigStore.pretend else { return }
        on = v
        if v { was = KeyboardBacklight.get() ?? 0.5; base = was; if base < 0.05 { base = 0.3 }; HUDFeed.shared.ignoreKeyboard = true } else { sleep(); KeyboardBacklight.set(was); DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { HUDFeed.shared.ignoreKeyboard = false } }
    }
    func key() {
        guard on else { return }
        hit = CACurrentMediaTime(); energy = min(1.1, energy + 0.14)
        guard timer == nil else { return }
        let t = Timer(timeInterval: 1.0 / 30, repeats: true) { [weak self] _ in
            guard let self else { return }
            let since = CACurrentMediaTime() - self.hit, s = ConfigStore.shared.config.keyboard.lightStyle
            self.energy *= 0.975
            let v = Self.level(s, since: since, energy: self.energy, base: self.base)
            if abs(v - self.last) > 0.01 { self.last = v; KeyboardBacklight.set(v) }
            if since > 4 { self.sleep(); KeyboardBacklight.set(s == .glow ? min(0.04, self.was) : self.was) } // nothing runs while nobody types
        }
        RunLoop.main.add(t, forMode: .common); timer = t
    }
    private func sleep() { timer?.invalidate(); timer = nil; energy = 0 }
}

// MARK: - Typing force

/// How hard the keys are hit, felt by the motion sensor in the body of the Mac.
final class TypingForce: ObservableObject {
    static let shared = TypingForce()
    @Published private(set) var average = 0.0      // 0…100
    @Published private(set) var recent: [Double] = []
    @Published private(set) var available = true
    private let lock = NSLock()
    private var g = Vec3(z: -1), peak = 0.0, until = 0.0, on = false, nudged = -1000.0, hard = 0

    /// Thousandths of a g felt in the body → 0…100. A light touch is near 15, a hammer near 100.
    static func score(_ mg: Double) -> Double { min(100, max(0, 100 * log(1 + mg / 12) / log(1 + 250 / 12))) }
    static func word(_ s: Double) -> String { s < 1 ? "Type something" : s < 30 ? "Feather" : s < 50 ? "Gentle" : s < 68 ? "Firm" : s < 85 ? "Heavy" : "Hammer" }

    func run(_ v: Bool) {
        guard v != on else { return }
        on = v
        guard v, !ConfigStore.pretend else { SPUStream.accelerometer.unsubscribe("typing"); return }
        available = SPUStream.accelerometer.available
        SPUStream.accelerometer.subscribe("typing") { [weak self] x, y, z, _ in
            guard let self else { return }
            let a = Vec3(x: x, y: y, z: z)
            self.lock.lock(); self.g = self.g * 0.96 + a * 0.04
            if CACurrentMediaTime() < self.until { self.peak = max(self.peak, (a - self.g).length * 1000) }
            self.lock.unlock()
        }
    }
    func key() {
        lock.lock(); let fresh = CACurrentMediaTime() >= until; if fresh { peak = 0; until = CACurrentMediaTime() + 0.07 }; lock.unlock()
        guard fresh else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.09) { [weak self] in guard let self else { return }; self.lock.lock(); let p = self.peak; self.lock.unlock(); self.add(Self.score(p)) }
    }
    func add(_ s: Double) {
        average = average == 0 ? s : average * 0.94 + s * 0.06
        recent.append(s); if recent.count > 80 { recent.removeFirst() }
        let limit = ConfigStore.shared.config.keyboard.forceLimit, now = CACurrentMediaTime()
        hard = average > limit ? hard + 1 : 0
        if hard > 40, now - nudged > 300 { nudged = now; hard = 0; toast("hand.raised.slash.fill", "Easy on the keys"); Haptics.weak() }
    }
    func demo(_ l: [Double]) { recent = l; average = l.reduce(0, +) / Double(max(l.count, 1)) }
}

// MARK: - Keys on the screen

struct CapColours {
    let top: Color, side: Color, dark: Color, ink: Color, box: Color
    static func of(_ l: KeycapLook, accent: Bool) -> CapColours {
        func c(_ r: Double, _ g: Double, _ b: Double) -> Color { Color(red: r, green: g, blue: b) }
        if accent, l != .tangerine { return CapColours(top: c(1, 0.42, 0.17), side: c(0.86, 0.3, 0.08), dark: c(0.62, 0.19, 0.03), ink: .white, box: .clear) }
        switch l {
        case .cream: return CapColours(top: c(0.98, 0.955, 0.91), side: c(0.88, 0.85, 0.79), dark: c(0.7, 0.665, 0.6), ink: c(0.17, 0.15, 0.13), box: c(0.79, 0.755, 0.69))
        case .night: return CapColours(top: c(0.21, 0.215, 0.235), side: c(0.145, 0.15, 0.165), dark: c(0.075, 0.08, 0.09), ink: c(0.95, 0.95, 0.96), box: c(0.1, 0.105, 0.115))
        case .tangerine: return accent ? CapColours(top: c(0.2, 0.17, 0.15), side: c(0.13, 0.11, 0.1), dark: c(0.07, 0.06, 0.05), ink: .white, box: .clear) : CapColours(top: c(1, 0.56, 0.32), side: c(0.93, 0.42, 0.18), dark: c(0.7, 0.27, 0.08), ink: c(0.2, 0.08, 0.02), box: c(0.55, 0.2, 0.07))
        case .sky: return CapColours(top: c(0.76, 0.89, 0.98), side: c(0.59, 0.76, 0.89), dark: c(0.38, 0.56, 0.7), ink: c(0.07, 0.19, 0.29), box: c(0.36, 0.52, 0.65))
        case .slate: return CapColours(top: c(0.6, 0.64, 0.69), side: c(0.46, 0.5, 0.55), dark: c(0.3, 0.33, 0.38), ink: c(0.08, 0.1, 0.12), box: c(0.24, 0.27, 0.31))
        }
    }
}
/// One key: a slightly hollow cap with sloped walls lit from above, in a dark groove. Pressing sinks it.
struct Keycap: View {
    let face: String
    var top: String? = nil
    var look = KeycapLook.cream
    var accent = false, down = false
    var size: CGSize
    var depth: CGFloat = 1
    var body: some View {
        let c = CapColours.of(look, accent: accent), u = min(size.width, size.height), wall = u * 0.13, lift = u * 0.12 * depth * (down ? 0.15 : 1), r = u * 0.17
        ZStack {
            RoundedRectangle(cornerRadius: r, style: .continuous).fill(.black.opacity(0.42)).padding(-u * 0.025).offset(y: u * 0.02)
            // the four walls meet in mitred corners
            Canvas { g, s in
                let o = CGRect(origin: .zero, size: s), i = CGRect(x: wall, y: wall * 0.55, width: s.width - 2 * wall, height: s.height - wall * 1.9 - (lift > 0 ? 0 : 0))
                func quad(_ a: CGPoint, _ b: CGPoint, _ d: CGPoint, _ e: CGPoint, _ f: Color) { g.fill(Path { $0.move(to: a); $0.addLine(to: b); $0.addLine(to: d); $0.addLine(to: e); $0.closeSubpath() }, with: .color(f)) }
                let O = [CGPoint(x: o.minX, y: o.minY), CGPoint(x: o.maxX, y: o.minY), CGPoint(x: o.maxX, y: o.maxY), CGPoint(x: o.minX, y: o.maxY)], I = [CGPoint(x: i.minX, y: i.minY), CGPoint(x: i.maxX, y: i.minY), CGPoint(x: i.maxX, y: i.maxY), CGPoint(x: i.minX, y: i.maxY)]
                g.fill(Path(i.insetBy(dx: -1, dy: -1)), with: .linearGradient(Gradient(colors: [c.top, c.side]), startPoint: CGPoint(x: 0, y: i.minY), endPoint: CGPoint(x: 0, y: i.maxY)))
                quad(O[0], O[1], I[1], I[0], c.top); quad(O[1], O[2], I[2], I[1], c.side); quad(O[3], O[0], I[0], I[3], c.side); quad(O[2], O[3], I[3], I[2], c.dark)
            }
            .clipShape(RoundedRectangle(cornerRadius: r, style: .continuous))
            RoundedRectangle(cornerRadius: r * 0.8, style: .continuous).fill(LinearGradient(colors: [c.side.opacity(0.75), c.top, c.top], startPoint: .top, endPoint: .bottom))
                .overlay(RoundedRectangle(cornerRadius: r * 0.8, style: .continuous).strokeBorder(LinearGradient(colors: [.black.opacity(0.1), .white.opacity(0.6)], startPoint: .top, endPoint: .bottom), lineWidth: 1))
                .overlay { label(c.ink, u) }
                .padding(.horizontal, wall).padding(.top, wall * 0.55).padding(.bottom, wall * 1.35)
        }
        .frame(width: size.width, height: size.height)
        .offset(y: -lift).brightness(down ? -0.05 : 0)
        .shadow(color: down ? Dawn.tangerine.opacity(0.9) : .clear, radius: u * 0.18)
        .animation(.spring(duration: 0.12), value: down)
    }
    @ViewBuilder private func label(_ ink: Color, _ u: CGFloat) -> some View {
        if let top { VStack(spacing: -u * 0.02) { Text(top); Text(face) }.font(.system(size: u * 0.23, weight: .semibold)).foregroundStyle(ink) }
        else { Text(face).font(.system(size: face.count > 1 ? u * 0.2 : u * 0.34, weight: .bold)).foregroundStyle(ink).lineLimit(1).minimumScaleFactor(0.5).padding(2) }
    }
}

struct BoardView: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject var keys = KeyboardExtras.shared
    var unit: CGFloat = 54
    var press: (Int64) -> Void = { _ in }
    @State private var mouse: Int64?
    var body: some View {
        let c = store.config.keyboard, u = unit, box = CapColours.of(c.boardLook, accent: false).box
        ZStack(alignment: .topLeading) {
            ForEach(KeyMap.keys) { k in
                let accent = [53, 36].contains(k.code), down = keys.pressed.contains(k.code) || mouse == k.code
                Keycap(face: k.face, top: k.top, look: c.boardLook, accent: accent, down: down, size: CGSize(width: k.w * u - 5, height: k.h * u - 5), depth: 0.35 + c.boardTilt)
                    .gesture(DragGesture(minimumDistance: 0).onChanged { _ in if mouse != k.code { mouse = k.code; press(k.code) } }.onEnded { _ in mouse = nil })
                    .offset(x: k.x * u + 2.5, y: k.y * u + 2.5)
            }
        }
        .frame(width: KeyMap.width * u, height: 5.72 * u, alignment: .topLeading)
        .padding(u * 0.24)
        .background(RoundedRectangle(cornerRadius: u * 0.4, style: .continuous).fill(LinearGradient(colors: [box, box.opacity(0.88)], startPoint: .top, endPoint: .bottom))
            .overlay(RoundedRectangle(cornerRadius: u * 0.4, style: .continuous).strokeBorder(.white.opacity(0.25), lineWidth: 1)).background(RoundedRectangle(cornerRadius: u * 0.4, style: .continuous).fill(.black.opacity(0.5)).offset(y: u * 0.2 * c.boardTilt)))
        .rotation3DEffect(.degrees(c.boardTilt * 34), axis: (x: 1, y: 0, z: 0), anchor: .center, perspective: 0.45)
    }
}

final class BoardPanel {
    static let shared = BoardPanel()
    private var panel: KeyPanel?, held: CGEventFlags = []
    func set(_ on: Bool) {
        guard on, !ConfigStore.pretend else { panel?.orderOut(nil); panel = nil; return }
        let u = 54 * ConfigStore.shared.config.keyboard.boardScale, size = NSSize(width: u * 15.6, height: u * 6.8), s = NSScreen.main?.visibleFrame ?? .zero
        if let p = panel { if abs(p.frame.width - size.width) > 1 { p.setFrame(NSRect(x: p.frame.midX - size.width / 2, y: p.frame.minY, width: size.width, height: size.height), display: true); p.contentView = view(u) }; return }
        let p = KeyPanel.make(NSRect(x: s.midX - size.width / 2, y: s.minY + 14, width: size.width, height: size.height), level: .popUpMenu)
        p.becomesKeyOnlyIfNeeded = true; p.isMovableByWindowBackground = true; p.contentView = view(u); p.orderFrontRegardless(); panel = p
    }
    private func view(_ u: CGFloat) -> NSView {
        NSHostingView(rootView: ZStack(alignment: .topTrailing) {
            BoardView(store: .shared, unit: u, press: { [weak self] in self?.press($0) }).frame(maxWidth: .infinity, maxHeight: .infinity)
            Button { ConfigStore.shared.config.keyboard.board = false } label: { Image(systemName: "xmark").font(.system(size: 11, weight: .black)).foregroundStyle(.white).frame(width: 26, height: 26).background(Circle().fill(.black.opacity(0.7))) }.buttonStyle(.plain).accessibilityLabel("Close the keyboard")
        })
    }
    /// Clicked modifiers stay down for one key.
    private func press(_ code: Int64) {
        let mod: [Int64: CGEventFlags] = [56: .maskShift, 60: .maskShift, 59: .maskControl, 58: .maskAlternate, 61: .maskAlternate, 55: .maskCommand, 54: .maskCommand]
        if let m = mod[code] { if held.contains(m) { held.remove(m) } else { held.insert(m) }; return }
        guard code != 63, code != 57 else { return }
        KeySender.press(CGKeyCode(code), flags: held); held = []
        if ConfigStore.shared.config.keyboard.sounds { KeySounds.shared.play(code, down: true, pack: ConfigStore.shared.config.keyboard.pack, volume: ConfigStore.shared.config.keyboard.volume) }
    }
}

struct ChipsView: View {
    @ObservedObject var keys = KeyboardExtras.shared
    @ObservedObject var store = ConfigStore.shared
    var body: some View {
        HStack(spacing: 18) {
            ForEach(keys.chips) { c in
                HStack(spacing: c.plain ? 0 : 5) {
                    if c.plain { Text(c.keys.map { $0 == "space" ? " " : $0.lowercased() }.joined()).font(.system(size: 26, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 18).frame(height: 60).background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.black.opacity(0.75))) }
                    else { ForEach(Array(c.keys.enumerated()), id: \.offset) { i, k in Keycap(face: k, look: store.config.keyboard.boardLook, accent: i == c.keys.count - 1, size: CGSize(width: k.count > 2 ? 104 : 62, height: 62)) } }
                }
                .transition(.scale(scale: 0.6).combined(with: .opacity))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
final class ChipsPanel {
    static let shared = ChipsPanel()
    private var panel: NSPanel?
    func set(_ on: Bool) {
        guard on, !ConfigStore.pretend, let s = NSScreen.main else { panel?.orderOut(nil); panel = nil; return }
        guard panel == nil else { return }
        let p = makeOverlayPanel(frame: NSRect(x: s.frame.minX, y: s.visibleFrame.minY + 30, width: s.frame.width, height: 110), level: .popUpMenu); p.contentView = NSHostingView(rootView: ChipsView()); p.orderFrontRegardless(); panel = p
    }
}

// MARK: - Page

struct KeyboardPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var force = TypingForce.shared
    @ObservedObject private var kb = KeyboardFX.shared
    var body: some View {
        PageForm(heroHeight: 250, wide: 560) { BoardView(store: store, unit: 34, press: { c in KeySounds.shared.play(c, down: true, pack: store.config.keyboard.pack, volume: store.config.keyboard.volume) }).frame(maxWidth: .infinity) } content: {
            Section("Typing sounds") {
                Toggle("Every key makes a sound", isOn: $store.config.keyboard.sounds)
                PickGrid(items: KeySoundPack.allCases, pick: $store.config.keyboard.pack, title: \.label, symbol: \.symbol, tried: { KeySounds.shared.taste($0, store.config.keyboard.volume) }, key: \.keyboard.pack)
                SliderRow(title: "Volume", value: $store.config.keyboard.volume, range: 0.05...1) { "\(Int($0 * 100))%" }
                Toggle("Also when a key comes up", isOn: $store.config.keyboard.releases)
                Toggle("Quiet while the microphone is on", isOn: $store.config.keyboard.quietOnCalls)
            }
            Section("Key light show") {
                Toggle("The key lights play along while you type", isOn: $store.config.keyboard.lights)
                ChipPicker("Style", KeyLightStyle.allCases, \.keyboard.lightStyle, store, name: \.label)
            }
            Section {
                Toggle("Flash on events (slaps, ports, devices, notifications from Tactile)", isOn: $store.config.effects.keyboardFlash)
                Toggle("Pulse to the music (uses system audio capture)", isOn: $store.config.effects.keyboardMusicPulse)
                HStack {
                    LabeledContent("Now", value: kb.mode)
                    Spacer()
                    Button("Test flash") { kb.flash(duration: 0.3) }
                }
            } header: { Text("Keyboard backlight") }
            Section("Hold ⌘Q to quit") {
                Toggle("Quit only when ⌘Q is held", isOn: $store.config.keyboard.holdQuit)
                SliderRow(title: "Hold for", value: $store.config.keyboard.holdSeconds, range: 0.4...3) { String(format: "%.1f s", $0) }
                TextField("Not for", text: $store.config.keyboard.holdSkips, prompt: Text("Finder, Notes"))
            }
            Section("Show my keys") {
                Toggle("Show what I press at the bottom of the screen", isOn: $store.config.keyboard.showKeys)
                Toggle("Only shortcuts", isOn: $store.config.keyboard.showOnlyShortcuts)
            }
            Section("On-screen keyboard") {
                Toggle("Show the keyboard", isOn: $store.config.keyboard.board)
                Picker("Keys", selection: $store.config.keyboard.boardLook) { ForEach(KeycapLook.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                SliderRow(title: "Flat to 3D", value: $store.config.keyboard.boardTilt, range: 0...1) { $0 < 0.03 ? "2D" : "\(Int($0 * 100))%" }
                SliderRow(title: "Size", value: $store.config.keyboard.boardScale, range: 0.6...1.6) { "\(Int($0 * 100))%" }
            }
            Section("Typing force") {
                Toggle("Feel how hard I type", isOn: $store.config.keyboard.force)
                HStack(spacing: 18) {
                    BigValue(value: "\(Int(force.average))", unit: "", caption: TypingForce.word(force.average)).frame(width: 130, alignment: .leading)
                    Sparkline(values: force.recent.count > 1 ? force.recent : [0, 0], range: 0...100).frame(height: 64)
                }
                SliderRow(title: "Tell me to relax over", value: $store.config.keyboard.forceLimit, range: 30...95)
                if !force.available { Footnote("This Mac has no motion sensor.") }
            }
        }
    }
}
