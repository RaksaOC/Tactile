#if DEBUG
import AppKit
import SwiftUI

/// Shows each floating panel over a striped window and saves what the window server made of the two.
@MainActor enum GlassTest {
    static func run(_ dir: URL) {
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)
        let size = NSSize(width: 700, height: 560), vf = NSScreen.main!.visibleFrame
        let frame = NSRect(x: vf.midX - 350, y: vf.midY - 280, width: size.width, height: size.height)
        let back = NSPanel(contentRect: frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        back.level = .popUpMenu
        back.contentView = NSHostingView(rootView: ZStack {
            PageFloor(tint: Dawn.tangerine)
            VStack(spacing: 14) { ForEach(0..<14, id: \.self) { i in Text("TACTILE GLASS TEST \(i)").font(.giant(34)).foregroundStyle(i % 2 == 0 ? Dawn.ink : Dawn.sky) } }
        })
        let hud = HUDModel()
        hud.prepare(config: Config(), aspect: 1.625, values: [.left: 0.7, .right: 0.4])
        hud.touches = [CGPoint(x: 0.5, y: 0.62)]
        let hinge = HingeModel(); hinge.angle = 104
        let items: [(String, NSView, Bool)] = [
            ("pad", NSHostingView(rootView: HUDRoot(model: hud).frame(width: 560, height: 383)), true),
            ("clipboard", NSHostingView(rootView: ClipboardPopup(model: .init(), history: .shared, pick: { _ in })), false),
            ("angle", NSHostingView(rootView: AngleCard(model: hinge)), true),
            ("snapbar", NSHostingView(rootView: SnapBarView(model: SnapLayoutsBar.shared.model, pick: { _, _ in })), true),
        ]
        func next(_ n: Int) {
            guard n < items.count else { exit(0) }
            let (name, view, dark) = items[n], s = view.fittingSize
            let p = NSPanel(contentRect: NSRect(x: frame.midX - s.width / 2, y: frame.midY - s.height / 2, width: s.width, height: s.height), styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
            p.isOpaque = false; p.backgroundColor = .clear; p.level = .screenSaver
            if dark { p.appearance = NSAppearance(named: .darkAqua) }
            p.contentView = view
            back.orderFrontRegardless(); p.orderFrontRegardless()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                save([p.windowNumber, back.windowNumber], frame, dir.appendingPathComponent(name + ".png"))
                p.orderOut(nil); next(n + 1)
            }
        }
        DispatchQueue.main.async { next(0) }
        app.run()
    }

    private static func save(_ ids: [Int], _ frame: NSRect, _ url: URL) {
        typealias Make = @convention(c) (CGRect, CFArray, UInt32) -> Unmanaged<CGImage>?
        guard let f = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "CGWindowListCreateImageFromArray") else { print("no capture"); return }
        var refs = ids.map { UnsafeRawPointer(bitPattern: $0) }
        let list = CFArrayCreate(nil, &refs, refs.count, nil)!
        let h = NSScreen.screens[0].frame.height
        let r = CGRect(x: frame.minX, y: h - frame.maxY, width: frame.width, height: frame.height)
        guard let img = unsafeBitCast(f, to: Make.self)(r, list, 0)?.takeRetainedValue() else { print("nothing captured"); return }
        try? NSBitmapImageRep(cgImage: img).representation(using: .png, properties: [:])?.write(to: url)
        print("saved", url.lastPathComponent, img.width, img.height)
    }
}
#endif
