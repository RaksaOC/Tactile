import AppKit
import CMultitouch
import Foundation

// MARK: - Patterns

/// One tap of the trackpad's motor and the pause after it.
struct Pulse: Equatable {
    var id: Int32
    /// Milliseconds until the next one.
    var gap: Double
}

/// What a gesture or an action feels like. The first four names are stored in older settings files: keep them.
enum HapticPattern: String, Codable, CaseIterable, Identifiable {
    case off, light, medium, strong
    case double, triple, click, thud
    case buzz, longBuzz, purr, heartbeat
    case rise, fall, spring, gallop
    case ratchet, zipper, drumroll, ripple
    case knock, morse, tada, alarm
    case custom1, custom2, custom3
    var id: String { rawValue }

    var label: String {
        switch self {
        case .off: return "None"
        case .light: return "Light tap"
        case .medium: return "Tap"
        case .strong: return "Firm tap"
        case .double: return "Double"
        case .triple: return "Triple"
        case .click: return "Full click"
        case .thud: return "Thud"
        case .buzz: return "Buzz"
        case .longBuzz: return "Long buzz"
        case .purr: return "Purr"
        case .heartbeat: return "Heartbeat"
        case .rise: return "Rise"
        case .fall: return "Fall"
        case .spring: return "Spring"
        case .gallop: return "Gallop"
        case .ratchet: return "Ratchet"
        case .zipper: return "Zipper"
        case .drumroll: return "Drum roll"
        case .ripple: return "Ripple"
        case .knock: return "Knock knock"
        case .morse: return "SOS"
        case .tada: return "Ta‑da"
        case .alarm: return "Alarm"
        case .custom1: return "Mine 1"
        case .custom2: return "Mine 2"
        case .custom3: return "Mine 3"
        }
    }

    static let groups: [(String, [HapticPattern])] = [
        ("Taps", [.light, .medium, .strong, .double, .triple, .click, .thud]),
        ("Buzzes", [.buzz, .longBuzz, .purr, .heartbeat]),
        ("Moves", [.rise, .fall, .spring, .gallop, .ratchet, .zipper, .drumroll, .ripple]),
        ("Messages", [.knock, .morse, .tada, .alarm]),
        ("Mine", [.custom1, .custom2, .custom3]),
    ]

    var slot: Int? { switch self { case .custom1: return 0; case .custom2: return 1; case .custom3: return 2; default: return nil } }

    // The motor knows a few taps; these are the useful ones, weakest first.
    static let soft: Int32 = 3, tick: Int32 = 2, mid: Int32 = 4, firm: Int32 = 6

    /// `mine` holds the patterns drawn by hand: 16 steps, each 0…3.
    func pulses(_ mine: [[Int]] = []) -> [Pulse] {
        let s = Self.soft, t = Self.tick, m = Self.mid, f = Self.firm
        func run(_ id: Int32, _ n: Int, _ gap: Double) -> [Pulse] { Array(repeating: Pulse(id: id, gap: gap), count: n) }
        func each(_ l: [(Int32, Double)]) -> [Pulse] { l.map { Pulse(id: $0.0, gap: $0.1) } }
        switch self {
        case .off: return []
        case .light: return run(t, 1, 0)
        case .medium: return run(m, 1, 0)
        case .strong: return run(f, 1, 0)
        case .double: return run(f, 2, 90)
        case .triple: return run(f, 3, 80)
        case .click: return each([(f, 14), (f, 14), (m, 0)])
        case .thud: return each([(f, 10), (f, 10), (f, 22), (m, 34), (t, 0)])
        case .buzz: return run(m, 14, 14)
        case .longBuzz: return run(f, 42, 14)
        case .purr: return (0..<5).flatMap { _ in each([(t, 18), (t, 18), (m, 18), (t, 18), (t, 46)]) }
        case .heartbeat: return each([(f, 130), (m, 520), (f, 130), (m, 0)])
        case .rise: return each([(s, 70), (t, 62), (t, 54), (m, 46), (m, 38), (f, 30), (f, 0)])
        case .fall: return each([(f, 30), (f, 38), (m, 46), (m, 54), (t, 62), (t, 70), (s, 0)])
        case .spring: return each([(f, 120), (f, 88), (m, 64), (m, 46), (t, 34), (t, 26), (t, 0)])
        case .gallop: return (0..<3).flatMap { _ in each([(m, 70), (m, 70), (f, 170)]) }
        case .ratchet: return run(f, 6, 42)
        case .zipper: return (0..<16).map { Pulse(id: $0 < 10 ? t : m, gap: 34 - Double($0) * 1.5) }
        case .drumroll: return run(t, 18, 26) + each([(t, 60), (f, 0)])
        case .ripple: return each([(f, 60), (m, 90), (t, 120), (s, 150), (s, 0)])
        case .knock: return each([(f, 110), (f, 320), (f, 110), (f, 0)])
        case .morse: return each([(t, 90), (t, 90), (t, 220), (f, 180), (f, 180), (f, 300), (t, 90), (t, 90), (t, 0)])
        case .tada: return each([(m, 80), (m, 80), (m, 160), (f, 14), (f, 14), (f, 0)])
        case .alarm: return (0..<4).flatMap { _ in run(f, 6, 16) + [Pulse(id: f, gap: 130)] }
        case .custom1, .custom2, .custom3:
            guard let i = slot, i < mine.count else { return [] }
            var out: [Pulse] = [], rest = 0.0
            for step in mine[i].prefix(16) {
                if step > 0 { if !out.isEmpty { out[out.count - 1].gap += rest }; rest = 0; out.append(Pulse(id: [t, m, f][min(step, 3) - 1], gap: 45)) } else if !out.isEmpty { rest += 45 }
            }
            return out
        }
    }
    static func length(_ p: [Pulse]) -> Double { p.dropLast().reduce(0) { $0 + $1.gap } }
}

/// What the pad feels like while a finger slides over it.
enum HapticTexture: String, Codable, CaseIterable, Identifiable {
    case off, silk, grain, ribs, gravel, zip, sand, corduroy, bubbleWrap, rope, stairs, grid, cobble, engine, hum, pulse
    var id: String { rawValue }
    var label: String {
        switch self {
        case .off: return "Smooth"
        case .hum: return "Constant hum"
        case .pulse: return "Slow pulse"
        case .bubbleWrap: return "Bubble wrap"
        default: return rawValue.capitalized
        }
    }
    var blurb: String {
        switch self {
        case .off: return "Nothing, as Apple made it"
        case .silk: return "Barely there, very fine"
        case .grain: return "Like fine wood"
        case .ribs: return "Even ridges"
        case .gravel: return "Uneven little stones"
        case .zip: return "Teeth, close and even, with a catch"
        case .sand: return "Fine, and never twice the same"
        case .corduroy: return "Two soft ribs, then a gap"
        case .bubbleWrap: return "Pops where you don't expect them"
        case .rope: return "A thick twist, over and over"
        case .stairs: return "One firm step at a time"
        case .grid: return "A click at every line of a grid"
        case .cobble: return "Big, slow bumps"
        case .engine: return "Rougher the faster you go"
        case .hum: return "Vibrates all the time you touch it"
        case .pulse: return "A soft beat while you rest a finger"
        }
    }
    /// Those that go on while the finger rests.
    var beat: Double? { self == .hum ? 18 : self == .pulse ? 620 : nil }
}

/// Decides when a sliding finger should feel a bump. Distances are parts of the pad's height.
struct TextureWalker {
    private var last: CGPoint?, walked = 0.0, next = 0.0, cell: (Int, Int)?, count = 0
    private var seed: UInt64 = 88172645463325252

    private mutating func random() -> Double { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; return Double(seed % 10_000) / 10_000 }
    mutating func lift() { last = nil; walked = 0; next = 0; cell = nil }

    /// `strength` 0…1. Returns the taps this move earned (never more than one).
    mutating func move(to p: CGPoint, dt: Double, texture: HapticTexture, spacing: Double, strength: Double) -> Int32? {
        defer { last = p }
        guard let l = last else { return nil }
        let d = hypot(Double(p.x - l.x), Double(p.y - l.y))
        func tap(_ weight: Double) -> Int32 { let w = weight * 0.5 + strength * 0.75; return w > 0.85 ? HapticPattern.firm : w > 0.5 ? HapticPattern.mid : HapticPattern.tick }
        walked += d
        switch texture {
        case .off, .hum, .pulse: return nil
        case .grid:
            let s = 0.12 * spacing, c = (Int((Double(p.x) / s).rounded(.down)), Int((Double(p.y) / s).rounded(.down)))
            defer { cell = c }
            guard let old = cell, old != c else { return nil }
            return tap(0.9)
        case .engine:
            guard d > 0.0008 else { return nil }
            let speed = min(d / max(dt, 0.004) / 2.5, 1)
            guard walked > (0.05 - 0.035 * speed) * spacing else { return nil }
            walked = 0; return tap(speed)
        default:
            let base = [HapticTexture.silk: 0.014, .grain: 0.026, .ribs: 0.05, .gravel: 0.045, .cobble: 0.15, .zip: 0.02, .sand: 0.018, .corduroy: 0.022, .bubbleWrap: 0.12, .rope: 0.055, .stairs: 0.2][texture]! * spacing
            if next == 0 { next = base }
            guard walked >= next else { return nil }
            walked = 0; count += 1
            switch texture {
            case .zip: next = base; return tap(count % 12 == 0 ? 1 : 0.25)
            case .sand: next = base * (0.4 + random() * 1.3); return tap(random() * 0.3)
            case .corduroy: next = count % 2 == 0 ? base * 2.4 : base; return tap(0.35)
            case .bubbleWrap: next = base * (0.3 + random() * 1.7); return tap(random() > 0.25 ? 1 : 0.4)
            case .rope: next = count % 3 == 0 ? base * 1.7 : base * 0.5; return tap(count % 3 == 1 ? 0.8 : 0.2)
            case .stairs: next = base; return tap(1)
            default: break
            }
            next = texture == .gravel ? base * (0.35 + random() * 1.4) : texture == .grain ? base * (0.8 + random() * 0.4) : base
            return tap(texture == .silk ? 0 : texture == .cobble ? 1 : texture == .gravel ? random() : 0.4)
        }
    }
}

// MARK: - What can have a pattern

/// Everything that can be felt. The raw value is stored in the settings.
enum HapticEvent: String, CaseIterable, Identifiable {
    // the trackpad itself
    case press, release, rightClick, touch, twoTouch, threeTap, dragStart, dragDrop
    case swipeUp, swipeDown, swipeLeft, swipeRight, pinch, spread, scroll
    // the Mac
    case space, app, volume, plugIn, unplug
    // Tactile
    case padButton, padEdge, padShape, notchHover, notchOpen, slap, snap, switcher, launcher, paste, detent
    var id: String { rawValue }

    var label: String {
        switch self {
        case .press: return "Press"
        case .release: return "Let go"
        case .rightClick: return "Right-click"
        case .touch: return "A finger lands"
        case .twoTouch: return "Two fingers land"
        case .threeTap: return "Tap with three fingers"
        case .dragStart: return "Start dragging"
        case .dragDrop: return "Drop"
        case .swipeUp: return "Swipe up (Mission Control)"
        case .swipeDown: return "Swipe down (app windows)"
        case .swipeLeft: return "Swipe left"
        case .swipeRight: return "Swipe right"
        case .pinch: return "Pinch with four fingers (Apps)"
        case .spread: return "Spread four fingers (desktop)"
        case .scroll: return "Scroll ticks"
        case .space: return "Space changed"
        case .app: return "Another app comes to the front"
        case .volume: return "Volume or brightness step"
        case .plugIn: return "Charger connected"
        case .unplug: return "Charger removed"
        case .padButton: return "Control pad button"
        case .padEdge: return "Control pad edge"
        case .padShape: return "Drawn shape"
        case .notchHover: return "Over the notch"
        case .notchOpen: return "Notch opens"
        case .slap: return "Slap"
        case .snap: return "Window snaps"
        case .switcher: return "Switcher step"
        case .launcher: return "Launcher opens"
        case .paste: return "Paste from history"
        case .detent: return "Slider stops"
        }
    }
    var symbol: String {
        switch self {
        case .press: return "cursorarrow.click"
        case .release: return "cursorarrow"
        case .rightClick: return "contextualmenu.and.cursorarrow"
        case .touch: return "hand.point.up.left"
        case .twoTouch, .threeTap: return "hand.tap"
        case .dragStart: return "hand.draw"
        case .dragDrop: return "tray.and.arrow.down"
        case .swipeUp: return "arrow.up"
        case .swipeDown: return "arrow.down"
        case .swipeLeft: return "arrow.left"
        case .swipeRight: return "arrow.right"
        case .pinch: return "arrow.down.right.and.arrow.up.left"
        case .spread: return "arrow.up.left.and.arrow.down.right"
        case .scroll: return "arrow.up.and.down"
        case .space: return "rectangle.split.3x1"
        case .app: return "macwindow"
        case .volume: return "speaker.wave.2"
        case .plugIn: return "bolt.fill"
        case .unplug: return "bolt.slash"
        case .padButton: return "square.grid.3x2"
        case .padEdge: return "slider.horizontal.below.rectangle"
        case .padShape: return "scribble"
        case .notchHover, .notchOpen: return "rectangle.topthird.inset.filled"
        case .slap: return "hand.raised"
        case .snap: return "rectangle.split.2x2"
        case .switcher: return "macwindow.on.rectangle"
        case .launcher: return "text.magnifyingglass"
        case .paste: return "doc.on.clipboard"
        case .detent: return "slider.horizontal.3"
        }
    }
    /// As Tactile always felt; the rest starts silent.
    var usual: HapticPattern {
        switch self {
        case .padButton, .padShape, .notchOpen, .slap: return .strong
        case .padEdge, .notchHover, .detent: return .light
        case .swipeUp, .swipeDown, .swipeLeft, .swipeRight, .pinch, .spread: return .medium
        default: return .off
        }
    }
    static let pad: [HapticEvent] = [.press, .release, .rightClick, .touch, .twoTouch, .threeTap, .dragStart, .dragDrop]
    static let gestures: [HapticEvent] = [.swipeUp, .swipeDown, .swipeLeft, .swipeRight, .pinch, .spread, .scroll]
    static let mac: [HapticEvent] = [.space, .app, .volume, .plugIn, .unplug]
    static let tactile: [HapticEvent] = [.padButton, .padEdge, .padShape, .notchHover, .notchOpen, .slap, .snap, .switcher, .launcher, .paste, .detent]
    /// These need the gesture switch on; the others belong to tools that have their own.
    var needsSwitch: Bool { !Self.tactile.contains(self) }
}

struct GestureHapticsConfig: Codable, Equatable {
    var enabled = false
    // Before every event could have a pattern, these did. They are read once and then left alone.
    var swipeUp: HapticPattern = .medium
    var swipeDown: HapticPattern = .medium
    var swipeSideways: HapticPattern = .medium
    var pinch: HapticPattern = .medium
    var spread: HapticPattern = .medium
    var spaceChanged: HapticPattern = .off
    var appSwitched: HapticPattern = .off
    var scrollTicks: HapticPattern = .off

    var scrollTickSpacing: Double = 0.08
    var swipeDistance: Double = 0.16
    var events: [String: HapticPattern] = [:]
    var texture = HapticTexture.off
    var textureStrength = 0.4
    var textureSpacing = 1.0
    var textureTwoFingers = false
    var mine: [[Int]] = [[3, 0, 0, 1, 0, 1, 0, 0, 3, 0, 0, 1, 0, 1, 0, 0], [1, 1, 2, 2, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [3, 0, 3, 0, 0, 0, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0]]

    subscript(_ e: HapticEvent) -> HapticPattern {
        get {
            if let p = events[e.rawValue] { return p }
            switch e {
            case .swipeUp: return swipeUp
            case .swipeDown: return swipeDown
            case .swipeLeft, .swipeRight: return swipeSideways
            case .pinch: return pinch
            case .spread: return spread
            case .space: return spaceChanged
            case .app: return appSwitched
            case .scroll: return scrollTicks
            default: return e.usual
            }
        }
        set { events[e.rawValue] = newValue }
    }
}

// MARK: - Player

/// Plays patterns with steady timing on a thread of its own. A new pattern cuts off the one before; a texture gives way to patterns.
final class HapticPlayer {
    static let shared = HapticPlayer()
    private let queue = DispatchQueue(label: "Tactile.haptics", qos: .userInteractive)
    private let lock = NSLock()
    private var turn = 0
    private var busyUntil = 0.0
    private var lastBump = 0.0
    private var beat: DispatchSourceTimer?
    private var broken = false
    /// Tests listen here instead of moving the motor.
    var probe: ((Int32) -> Void)?

    private func tap(_ id: Int32) {
        if let probe { probe(id); return }
        InputActivity.lastHapticTime = CACurrentMediaTime()
        if !broken, hp_haptic(id) == 0 { return }
        broken = true
        DispatchQueue.main.async { NSHapticFeedbackManager.defaultPerformer.perform(id == HapticPattern.firm ? .levelChange : id == HapticPattern.mid ? .generic : .alignment, performanceTime: .now) }
    }

    func play(_ pulses: [Pulse]) {
        guard !pulses.isEmpty else { return }
        lock.lock(); turn += 1; let mine = turn; busyUntil = CACurrentMediaTime() + HapticPattern.length(pulses) / 1000 + 0.03; lock.unlock()
        queue.async { [self] in
            var due = CACurrentMediaTime()
            for (i, p) in pulses.enumerated() {
                lock.lock(); let stale = mine != turn; lock.unlock()
                if stale { return }
                tap(p.id)
                guard i < pulses.count - 1 else { return }
                due += p.gap / 1000
                let wait = due - CACurrentMediaTime()
                if wait > 0 { Thread.sleep(forTimeInterval: wait) }
            }
        }
    }

    /// One bump of a texture. Bumps closer than the motor can follow are dropped.
    func bump(_ id: Int32) {
        lock.lock()
        let now = CACurrentMediaTime(), ok = now > busyUntil && now - lastBump > 0.011
        if ok { lastBump = now }
        lock.unlock()
        if ok { queue.async { [self] in tap(id) } }
    }

    /// Taps on and on, for as long as a finger rests. `nil` stops.
    func keepBeat(_ ms: Double?, _ id: Int32 = 2) {
        guard let ms else { beat?.cancel(); beat = nil; return }
        guard beat == nil else { return }
        let t = DispatchSource.makeTimerSource(flags: .strict, queue: DispatchQueue.global(qos: .userInteractive))
        t.schedule(deadline: .now(), repeating: ms / 1000, leeway: .milliseconds(1))
        t.setEventHandler { [weak self] in self?.bump(id) }
        t.resume(); beat = t
    }

    func stop() { lock.lock(); turn += 1; busyUntil = 0; lock.unlock(); keepBeat(nil) }
}
