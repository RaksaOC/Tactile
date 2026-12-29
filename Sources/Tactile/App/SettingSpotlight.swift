import AppKit
import SwiftUI

/// Brings one setting of the open page into view and lights it up. It finds the row the way VoiceOver does, by its name.
enum SettingSpotlight {
    private static var turn = 0

    static func show(_ s: Setting) {
        let goal = s.kind == .feature ? SettingIndex.closest(s.name, on: s.page) ?? s : s
        turn += 1; let mine = turn; if goal.page == .desk { DeskEditor.shared.reveal(goal.section, goal.name) }
        func attempt(_ n: Int) {
            guard mine == turn, let w = MainWindow.shared.window, MainWindow.shared.model.page == s.page else { return }
            if let r = place([goal.name], w, wide: goal.kind == .control) ?? (n > 5 ? place([goal.section], w) : nil) { light(r, w); return }
            if n < 9 { DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { attempt(n + 1) } }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { attempt(0) } // the page before it has faded by then
    }

    struct Spot { let scroll: NSScrollView?, frame: NSRect } // in the window

    /// Where a name stands on the page, scrolled into view or not.
    static func place(_ names: [String], _ w: NSWindow, wide: Bool = false) -> Spot? {
        let want = names.map(SettingIndex.tidy).filter { !$0.isEmpty }; guard !want.isEmpty, let v = w.contentView else { return nil }
        var best: (frame: NSRect, off: Int, scroll: NSScrollView?)?, all: [(NSRect, NSScrollView?)] = []
        let s0 = (MainWindow.shared.model.page ?? .overview).place.width(w.frame.width) + 12
        // SwiftUI's own nodes answer these questions without saying that they are accessibility elements
        func ask(_ o: NSObject, _ k: String) -> Any? { o.responds(to: Selector((k))) ? o.value(forKey: k) : nil }
        func look(_ e: Any, _ depth: Int, _ scroll: NSScrollView?) {
            guard depth < 60, let o = e as? NSObject else { return }
            let sv = o as? NSScrollView ?? scroll
            // only what is in the panel
            if let f = (ask(o, "accessibilityFrame") as? NSValue)?.rectValue, f.width > 0, f.height > 0, f.minX - w.frame.minX > w.frame.width - s0 {
                if f.height < 60 { all.append((f, sv)) }
                for k in ["accessibilityLabel", "accessibilityTitle", "accessibilityValue"] {
                    guard let t = ask(o, k) as? String, !t.isEmpty, t.count < 400 else { continue }
                    let x = SettingIndex.tidy(t)
                    for y in want where x.hasPrefix(y) && x.count - y.count < best?.off ?? .max { best = (f, x.count - y.count, sv) }
                }
            }
            for c in ask(o, "accessibilityChildren") as? [Any] ?? [] { look(c, depth + 1, sv) }
        }
        look(v, 0, nil)
        guard let b = best else { return nil }
        // the whole row, up to its switch or slider
        let row = !wide ? b.frame : all.filter { $0.1 === b.scroll && abs($0.0.midY - b.frame.midY) < 7 }.reduce(b.frame) { $0.union($1.0) }
        return Spot(scroll: b.scroll, frame: w.convertFromScreen(row))
    }

    private static func light(_ s: Spot, _ w: NSWindow) {
        guard let sv = s.scroll, let doc = sv.documentView else { flash(s.frame, in: w.contentView!, w); return }
        let r = doc.convert(s.frame, from: nil), clip = sv.contentView, room = max(doc.frame.height - clip.bounds.height, 0)
        let y = min(max(r.midY - clip.bounds.height * 0.42, 0), room + sv.contentInsets.bottom)
        if doc.frame.height > clip.bounds.height, !clip.bounds.insetBy(dx: 0, dy: 60).contains(NSPoint(x: clip.bounds.midX, y: r.midY)) {
            NSAnimationContext.runAnimationGroup { c in
                c.duration = NSWorkspace.shared.accessibilityDisplayShouldReduceMotion ? 0 : 0.45; c.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
                clip.animator().setBoundsOrigin(NSPoint(x: clip.bounds.minX, y: y))
            } completionHandler: { sv.reflectScrolledClipView(clip) }
        }
        flash(r, in: doc, w)
    }

    private static func flash(_ r: NSRect, in v: NSView, _ w: NSWindow) {
        final class Glow: NSView { override func hitTest(_ p: NSPoint) -> NSView? { nil }; override var isFlipped: Bool { true } }
        let g = Glow(frame: r.insetBy(dx: -12, dy: -9)); g.wantsLayer = true; g.setAccessibilityElement(false)
        let c = NSColor(Dawn.tangerine), l = CALayer(); l.frame = g.bounds; l.cornerRadius = corner(11); l.cornerCurve = .continuous; l.borderWidth = 2.5; l.borderColor = c.cgColor; l.backgroundColor = c.withAlphaComponent(0.2).cgColor; l.opacity = 0
        g.layer?.addSublayer(l); v.addSubview(g)
        let a = CAKeyframeAnimation(keyPath: "opacity"); a.values = [0, 1, 0.45, 1, 1, 0]; a.keyTimes = [0, 0.14, 0.28, 0.42, 0.75, 1]; a.duration = 2.4; l.add(a, forKey: "glow")
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.45) { g.removeFromSuperview() }
    }
}
