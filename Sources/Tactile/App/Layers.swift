import AppKit
import SwiftUI

/// A gauge that Core Animation moves by itself. In SwiftUI every step of it would lay out the whole window again.
struct GaugeLayer: NSViewRepresentable {
    let value: Double, width: CGFloat, tint: Color
    func makeNSView(context: Context) -> Ring { Ring() }
    func updateNSView(_ v: Ring, context: Context) { v.effectiveAppearance.performAsCurrentDrawingAppearance { v.set(value, width, NSColor(tint).cgColor, LookBook.shared.theme.surface == .sharp ? .butt : .round) } }

    final class Ring: NSView {
        private let back = CAShapeLayer(), front = CAShapeLayer()
        override init(frame: NSRect) { super.init(frame: frame); wantsLayer = true; for l in [back, front] { l.fillColor = nil; layer?.addSublayer(l) }; back.strokeColor = CGColor(gray: 1, alpha: 0.11); front.strokeEnd = 0.004 }
        required init?(coder: NSCoder) { fatalError() }
        override func hitTest(_ p: NSPoint) -> NSView? { nil }
        func set(_ v: Double, _ w: CGFloat, _ c: CGColor, _ cap: CAShapeLayerLineCap) {
            CATransaction.begin(); CATransaction.setAnimationDuration(0.5); CATransaction.setAnimationTimingFunction(CAMediaTimingFunction(name: .easeOut))
            front.strokeEnd = min(max(v, 0.004), 1); CATransaction.commit()
            if front.lineWidth != w || front.strokeColor != c { CATransaction.begin(); CATransaction.setDisableActions(true); back.lineWidth = w; front.lineWidth = w; front.strokeColor = c; front.lineCap = cap; CATransaction.commit() }
        }
        override func layout() {
            super.layout(); CATransaction.begin(); CATransaction.setDisableActions(true); let r = min(bounds.width, bounds.height) / 2, p = CGMutablePath()
            // from the top, clockwise
            p.addArc(center: CGPoint(x: bounds.midX, y: bounds.midY), radius: r, startAngle: .pi / 2, endAngle: .pi / 2 - 2 * .pi, clockwise: true)
            for l in [back, front] { l.frame = bounds; l.path = p }; CATransaction.commit()
        }
    }
}

/// The blades of a fan. They turn on the graphics chip: the app has nothing to do while they do.
struct FanLayer: NSViewRepresentable {
    let rpm: Double, faint: Bool
    func makeNSView(context: Context) -> Fan { Fan() }
    func updateNSView(_ v: Fan, context: Context) { v.effectiveAppearance.performAsCurrentDrawingAppearance { v.set(rpm, NSColor(Dawn.cream.opacity(faint ? 0.35 : 0.9)).cgColor, NSColor(Dawn.tangerine).cgColor) } }

    final class Fan: NSView {
        private let wheel = CALayer(), blades = CAShapeLayer(), hub = CAShapeLayer(); private var pace = -1.0
        override init(frame: NSRect) { super.init(frame: frame); wantsLayer = true; layer?.addSublayer(wheel); wheel.addSublayer(blades); wheel.addSublayer(hub) }
        required init?(coder: NSCoder) { fatalError() }
        override func hitTest(_ p: NSPoint) -> NSView? { nil }
        override func viewDidMoveToWindow() { super.viewDidMoveToWindow(); let p = pace; pace = -1; turn(p) }
        func set(_ rpm: Double, _ c: CGColor, _ h: CGColor) { CATransaction.begin(); CATransaction.setDisableActions(true); blades.fillColor = c; hub.fillColor = h; CATransaction.commit(); turn(rpm) }
        /// Slower than real, so the eye can follow it. A new speed goes on from where it stands; tiny changes do not count.
        private func turn(_ rpm: Double) {
            guard pace < 0 || abs(rpm - pace) > max(pace * 0.04, 30) || (rpm < 1) != (pace < 1) else { return }; pace = max(rpm, 0)
            let at = (wheel.presentation()?.value(forKeyPath: "transform.rotation.z") as? Double) ?? 0; wheel.removeAnimation(forKey: "turn"); guard pace >= 1 else { return }
            let a = CABasicAnimation(keyPath: "transform.rotation.z"); a.fromValue = at; a.toValue = at - 2 * .pi; a.duration = 360 * 14 / pace; a.repeatCount = .infinity; a.isRemovedOnCompletion = false; wheel.add(a, forKey: "turn")
        }
        override func layout() {
            super.layout(); CATransaction.begin(); CATransaction.setDisableActions(true); let r = min(bounds.width, bounds.height) / 2, all = CGMutablePath(), p = CGMutablePath()
            p.move(to: CGPoint(x: 0, y: r * 0.2)); p.addQuadCurve(to: CGPoint(x: r * 0.5, y: r * 0.84), control: CGPoint(x: -r * 0.05, y: r * 0.75)); p.addQuadCurve(to: CGPoint(x: r * 0.18, y: r * 0.1), control: CGPoint(x: r * 0.42, y: r * 0.35)); p.closeSubpath()
            for i in 0..<7 { all.addPath(p, transform: CGAffineTransform(rotationAngle: Double(i) / 7 * 2 * .pi)) }
            blades.path = all; hub.path = CGPath(ellipseIn: CGRect(x: -r * 0.2, y: -r * 0.2, width: r * 0.4, height: r * 0.4), transform: nil); wheel.position = CGPoint(x: bounds.midX, y: bounds.midY); CATransaction.commit()
        }
    }
}
