import SwiftUI

/// A small moving picture for the search: a glass that wanders over keys while nothing is typed yet, and one that looks around in vain.
struct SearchArt: View {
    let lost: Bool
    @Environment(\.accessibilityReduceMotion) private var calm
    private static let signs = ["speaker.wave.2.fill", "keyboard.fill", "battery.75percent", "macwindow", "wand.and.stars"]

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 40, paused: calm)) { t in
            let now = calm ? 1.1 : t.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 10_000)
            Canvas { g, s in if lost { Self.vain(&g, s, now) } else { Self.wander(&g, s, now) } }
        }
        .frame(height: 124).accessibilityHidden(true)
    }

    /// A key from the front: a cap on a darker foot.
    private static func key(_ g: inout GraphicsContext, _ at: CGPoint, _ size: CGFloat, _ k: Double) {
        let r = CGRect(x: at.x - size / 2, y: at.y - size / 2, width: size, height: size), c = size * 0.28
        g.fill(Path(roundedRect: r.offsetBy(dx: 0, dy: size * 0.13), cornerRadius: c, style: .continuous), with: .color(.white.opacity(0.07 * (1 - k))))
        g.fill(Path(roundedRect: r.offsetBy(dx: 0, dy: size * 0.13), cornerRadius: c, style: .continuous), with: .color(Dawn.deep.opacity(k)))
        g.fill(Path(roundedRect: r, cornerRadius: c, style: .continuous), with: .color(Color(white: 0.27).opacity(1 - k)))
        g.fill(Path(roundedRect: r, cornerRadius: c, style: .continuous), with: .linearGradient(Gradient(colors: [Dawn.amber.opacity(k), Dawn.tangerine.opacity(k)]), startPoint: r.origin, endPoint: CGPoint(x: r.midX, y: r.maxY)))
    }
    private static func glass(_ g: inout GraphicsContext, _ at: CGPoint, _ r: CGFloat, tilt: Double) {
        g.drawLayer { l in
            l.translateBy(x: at.x, y: at.y); l.rotate(by: .radians(tilt))
            l.stroke(Path { $0.move(to: CGPoint(x: r * 0.8, y: r * 0.8)); $0.addLine(to: CGPoint(x: r * 1.55, y: r * 1.55)) }, with: .color(Dawn.tangerine), style: StrokeStyle(lineWidth: r * 0.34, lineCap: .round))
            let o = Path(ellipseIn: CGRect(x: -r, y: -r, width: 2 * r, height: 2 * r)); l.fill(o, with: .color(.white.opacity(0.1))); l.stroke(o, with: .color(Dawn.cream), lineWidth: r * 0.17)
            l.stroke(Path { $0.addArc(center: .zero, radius: r * 0.7, startAngle: .degrees(195), endAngle: .degrees(250), clockwise: false) }, with: .color(.white.opacity(0.7)), style: StrokeStyle(lineWidth: r * 0.1, lineCap: .round))
        }
    }

    private static func wander(_ g: inout GraphicsContext, _ s: CGSize, _ t: Double) {
        let n = signs.count, step = min(s.width / CGFloat(n), 54), y = s.height * 0.5, x0 = s.width / 2 - step * CGFloat(n - 1) / 2, lens = CGPoint(x: s.width / 2 + sin(t * 0.85) * step * 2, y: y - 6 + sin(t * 1.7) * 5)
        for i in 0..<n {
            let x = x0 + CGFloat(i) * step, a = max(0, 1 - abs(x - lens.x) / (step * 0.95)), k = Double(a * a * (3 - 2 * a)), at = CGPoint(x: x, y: y - 6 * k + sin(t * 1.3 + Double(i)) * 1.6), size = 36 * (1 + 0.24 * k)
            key(&g, at, size, k)
            var i2 = g.resolve(Image(systemName: signs[i])); i2.shading = .color(k > 0.5 ? Dawn.ink : .white.opacity(0.75)); let z = i2.size, f = size * 0.44 / max(z.width, z.height)
            g.draw(i2, in: CGRect(x: at.x - z.width * f / 2, y: at.y - z.height * f / 2, width: z.width * f, height: z.height * f))
        }
        glass(&g, lens, 29, tilt: sin(t * 0.85) * 0.14)
    }

    private static func vain(_ g: inout GraphicsContext, _ s: CGSize, _ t: Double) {
        let c = CGPoint(x: s.width / 2 + sin(t * 0.9) * 9, y: s.height * 0.45 + sin(t * 1.8) * 2.5), look = sin(t * 0.9), r: CGFloat = 32
        for (i, q) in [(-104.0, 8.0), (-64, -26), (70, -30), (106, 4)].enumerated() {
            let up = sin(t * 1.2 + Double(i) * 1.7), a = CGPoint(x: s.width / 2 + q.0, y: s.height * 0.5 + q.1 + up * 4), z = i % 2 == 0 ? 30.0 : 22
            g.stroke(Path(roundedRect: CGRect(x: a.x - z / 2, y: a.y - z / 2, width: z, height: z), cornerRadius: z * 0.28, style: .continuous), with: .color([Dawn.tangerine, Dawn.amber, Dawn.sky, Dawn.amber][i].opacity(0.5 + 0.25 * up)), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [5, 5], dashPhase: t * 7))
            g.draw(Text("?").font(.system(size: z * 0.5, weight: .heavy)).foregroundStyle(.white.opacity(0.55 + 0.2 * up)), at: a)
        }
        glass(&g, c, r, tilt: look * 0.12)
        // it looks left, looks right, blinks, and is not pleased
        let blink = t.truncatingRemainder(dividingBy: 3.1) < 0.14 ? 0.12 : 1.0
        for x in [-1.0, 1] { let w = 6.0, h = 12 * blink; g.fill(Path(roundedRect: CGRect(x: c.x + x * 9 + look * 6 - w / 2, y: c.y - 5 - h / 2, width: w, height: h), cornerRadius: 3), with: .color(Dawn.cream)) }
        g.stroke(Path { $0.move(to: CGPoint(x: c.x + look * 6 - 7, y: c.y + 13)); $0.addQuadCurve(to: CGPoint(x: c.x + look * 6 + 7, y: c.y + 13), control: CGPoint(x: c.x + look * 6, y: c.y + 8 + sin(t * 1.8) * 1.5)) }, with: .color(Dawn.cream), style: StrokeStyle(lineWidth: 2.6, lineCap: .round))
    }
}
