import AppKit
import SwiftUI

/// `--screenshots DIR --notch-looks`: every shape and finish of the notch over a made-up desktop. Only Tactile's own two windows are in the picture.
enum NotchShots {
    static let on = CommandLine.arguments.contains("--notch-looks")

    static func run(_ dir: URL) {
        let c = NotchController.shared, m = c.model
        NowPlaying.shared.loadDemo()
        guard let panel = c.panel else { print("no notch"); exit(1) }
        let f = panel.frame, rect = NSRect(x: f.minX, y: f.maxY - 420, width: f.width, height: 420)
        let desk = NSPanel(contentRect: rect, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        desk.level = NSWindow.Level(rawValue: panel.level.rawValue - 1); desk.ignoresMouseEvents = true; desk.isReleasedWhenClosed = false; desk.hasShadow = false
        desk.contentView = NSHostingView(rootView: Desk()); desk.orderFrontRegardless()

        func dress(_ form: NotchForm, _ finish: NotchFinish) { var n = ConfigStore.shared.config.notch; n.form = form; n.finish = finish; ConfigStore.shared.config.notch = n }
        let menu = m.notchSize
        func screen(real: Bool) { m.hasRealNotch = real; m.notchSize = real ? CGSize(width: 190, height: 38) : menu }
        func open(_ tab: String) { m.activity = nil; m.tab = tab; m.state = .open }
        func closed(_ a: Activity?) { m.state = .closed; m.activity = a }
        let pods = Activity.device("airpodspro", "AirPods Pro", [DeviceBattery(label: "Left", percent: 56), DeviceBattery(label: "Case", percent: 45)], true)

        var shots: [(String, () -> Void)] = []
        for x in NotchFinish.allCases { shots.append(("finish-\(x.rawValue)", { screen(real: false); dress(.island, x); open("home") })) }
        for (i, s) in NotchForm.allCases.enumerated() {
            shots.append(("form-\(i)-\(s.rawValue)-tactile", { screen(real: false); dress(s, .tactile); open("tools") }))
            shots.append(("form-\(i)-\(s.rawValue)-glass", { dress(s, .glass); open("home") }))
            shots.append(("real-\(i)-\(s.rawValue)-open", { screen(real: true); dress(s, .smoke); open("home") }))
            shots.append(("real-\(i)-\(s.rawValue)-shut", { closed(nil) }))
            shots.append(("shut-\(i)-\(s.rawValue)-music", { screen(real: false); dress(s, [.black, .smoke, .tactile, .pop, .neon, .cover][i]); closed(nil) }))
            shots.append(("shut-\(i)-\(s.rawValue)-pods", { closed(pods) }))
            shots.append(("shut-\(i)-\(s.rawValue)-volume", { closed(.hud(.volume, 0.62, false)) }))
        }
        let art = NSImage(size: NSSize(width: 300, height: 300), flipped: false) { r in
            NSGradient(colors: [.systemTeal, .systemPurple, .systemPink])?.draw(in: r, angle: 60); NSColor.systemYellow.setFill(); NSBezierPath(ovalIn: NSRect(x: 160, y: 150, width: 110, height: 110)).fill(); return true
        }
        shots.append(("cover-drops", { screen(real: false); NowPlaying.shared.loadDemo(art: art); dress(.drops, .cover); open("home") }))
        shots.append(("cover-shut", { dress(.island, .cover); closed(nil) }))
        shots.append(("shelf-boxes", { dress(.boxes, .night); open("shelf") }))
        shots.append(("agents-boxes", { AgentWatch.shared.loadDemo(); dress(.boxes, .paper); open("agents") }))
        shots.append(("idle-island", { NowPlaying.shared.quiet(); AgentWatch.shared.loadDemo(0); dress(.island, .black); closed(nil) }))

        func step(_ i: Int) {
            guard i < shots.count else { moving(); return }
            shots[i].1()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) { picture([panel, desk], rect, dir.appendingPathComponent(shots[i].0 + ".png")); step(i + 1) }
        }
        // opening and closing, moment by moment, then a pointer on every other screen
        func moving() {
            NowPlaying.shared.loadDemo(art: art); let start = CACurrentMediaTime()
            var at = 0.0
            for (form, finish) in CommandLine.arguments.contains("--two") ? [(NotchForm.notch, NotchFinish.black), (.island, .black)] : [(NotchForm.notch, NotchFinish.black), (.island, .black), (.boxes, .tactile), (.bubbles, .glass), (.drops, .paper)] {
                DispatchQueue.main.asyncAfter(deadline: .now() + at) { dress(form, finish); closed(nil) }; at += 0.6
                for way in ["opens", "shuts"] {
                    let t0 = at
                    DispatchQueue.main.asyncAfter(deadline: .now() + t0) { dress(form, finish); way == "opens" ? open("home") : closed(nil) }
                    for ms in [40, 90, 150, 200, 260, 400] { DispatchQueue.main.asyncAfter(deadline: .now() + t0 + Double(ms) / 1000) {
                        picture([panel, desk], rect, dir.appendingPathComponent("move-\(form.rawValue)-\(way)-\(String(format: "%03d", ms)).png"))
                    } }
                    at += 1.1
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + at) {
                print("moves took", Int(CACurrentMediaTime() - start)); closed(nil); ConfigStore.shared.config.notch.place = .pointer; follow(NSScreen.screens.count - 1)
            }
        }
        func follow(_ i: Int) {
            guard i >= 0 else { exit(0) }
            let s = NSScreen.screens[i]; NotchController.pointer = { NSPoint(x: s.frame.midX, y: s.frame.midY) }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { print("pointer on screen \(i): notch there", abs(panel.frame.midX - s.frame.midX) < 1 && abs(panel.frame.maxY - s.frame.maxY) < 1, "visible", panel.isVisible); follow(i - 1) }
        }
        CommandLine.arguments.contains("--moves-only") ? moving() : step(0)
    }

    private static func picture(_ w: [NSWindow], _ r: NSRect, _ url: URL) {
        guard let f = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "CGWindowListCreateImageFromArray"), let top = NSScreen.screens.first?.frame.maxY else { return }
        typealias Make = @convention(c) (CGRect, CFArray, UInt32) -> Unmanaged<CGImage>?
        var refs = w.map { UnsafeRawPointer(bitPattern: $0.windowNumber) }
        if let l = CFArrayCreate(nil, &refs, refs.count, nil), let i = unsafeBitCast(f, to: Make.self)(CGRect(x: r.minX, y: top - r.maxY, width: r.width, height: r.height), l, 1 << 0 | 1 << 3)?.takeRetainedValue() {
            try? NSBitmapImageRep(cgImage: i).representation(using: .png, properties: [:])?.write(to: url)
        }
    }

    private struct Desk: View {
        var body: some View {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 0.2, green: 0.42, blue: 0.78), Color(red: 0.62, green: 0.5, blue: 0.82), Color(red: 0.96, green: 0.66, blue: 0.5)], startPoint: .topLeading, endPoint: .bottomTrailing)
                HStack(spacing: 60) { ForEach(0..<7, id: \.self) { i in Circle().fill(.white.opacity(0.1 + Double(i % 3) * 0.12)).frame(width: 90 + CGFloat(i % 2) * 60) } }.padding(.top, 110)
                HStack { Text("Finder   File   Edit   View   Go   Window"); Spacer(); Text("Tue 29 Dec  11:28") }.font(.system(size: 13, weight: .medium)).foregroundStyle(.white).padding(.horizontal, 14).frame(height: 30).background(.black.opacity(0.12))
            }
        }
    }
}
