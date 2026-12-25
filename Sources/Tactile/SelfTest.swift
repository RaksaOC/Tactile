import CoreGraphics
import Foundation

/// `HoldPad --selftest`: run the shape recognizer against synthetic, noisy strokes.
enum SelfTest {
    static func run() -> Int32 {
        var rng = SystemRandomNumberGenerator()
        func jitter(_ pts: [CGPoint], _ amt: CGFloat) -> [CGPoint] {
            pts.map { CGPoint(x: $0.x + .random(in: -amt...amt, using: &rng), y: $0.y + .random(in: -amt...amt, using: &rng)) }
        }
        func dense(_ verts: [CGPoint], _ n: Int = 15) -> [CGPoint] {
            var out: [CGPoint] = []
            for i in 1..<verts.count {
                for k in 0..<n {
                    let t = CGFloat(k) / CGFloat(n)
                    out.append(CGPoint(x: verts[i-1].x + (verts[i].x - verts[i-1].x) * t, y: verts[i-1].y + (verts[i].y - verts[i-1].y) * t))
                }
            }
            out.append(verts.last!)
            return out
        }
        func circle(start: Double, dir: Double, sweep: Double = 2.1 * .pi, rx: CGFloat = 0.3, ry: CGFloat = 0.25) -> [CGPoint] {
            (0...60).map { i in let a = start + dir * sweep * Double(i) / 60; return CGPoint(x: 0.8 + rx * cos(a), y: 0.5 + ry * sin(a)) }
        }
        let s: CGFloat = 0.4
        let cases: [(ShapeKind, [CGPoint])] = [
            (.circle, circle(start: 0.4, dir: 1)), (.circle, circle(start: 2.0, dir: -1)), (.circle, circle(start: 4.4, dir: 1, sweep: 1.9 * .pi)),
            (.square, dense([CGPoint(x: 0, y: 0), CGPoint(x: 0, y: s), CGPoint(x: s, y: s), CGPoint(x: s, y: 0), CGPoint(x: 0, y: 0)])),
            (.square, dense([CGPoint(x: s, y: s), CGPoint(x: 0, y: s), CGPoint(x: 0, y: 0), CGPoint(x: s, y: 0), CGPoint(x: s, y: s)])),
            (.triangle, dense([CGPoint(x: 0.5, y: 0.8), CGPoint(x: 0.2, y: 0.3), CGPoint(x: 0.8, y: 0.3), CGPoint(x: 0.5, y: 0.8)])),
            (.triangle, dense([CGPoint(x: 0.2, y: 0.3), CGPoint(x: 0.5, y: 0.8), CGPoint(x: 0.8, y: 0.3), CGPoint(x: 0.2, y: 0.3)])),
            (.check, dense([CGPoint(x: 0.3, y: 0.5), CGPoint(x: 0.45, y: 0.3), CGPoint(x: 0.8, y: 0.8)])),
            (.caret, dense([CGPoint(x: 0.2, y: 0.3), CGPoint(x: 0.45, y: 0.75), CGPoint(x: 0.7, y: 0.3)])),
            (.zigzag, dense([CGPoint(x: 0.2, y: 0.7), CGPoint(x: 0.7, y: 0.7), CGPoint(x: 0.2, y: 0.3), CGPoint(x: 0.7, y: 0.3)])),
            (.swipeRight, dense([CGPoint(x: 0.2, y: 0.5), CGPoint(x: 0.8, y: 0.52)])),
            (.swipeUp, dense([CGPoint(x: 0.5, y: 0.2), CGPoint(x: 0.49, y: 0.8)])),
        ]
        var fails = 0
        let trials = 40
        for (expected, pts) in cases {
            var ok = 0, scores: [Double] = []
            for _ in 0..<trials {
                let r = ShapeRecognizer.recognize(jitter(pts, 0.012))
                if let r, r.shape == expected, r.score >= ShapeRecognizer.minimumScore { ok += 1 }
                scores.append(r?.score ?? 0)
            }
            let line = String(format: "%-11@ %2d/%d  mean score %.2f", expected.rawValue as NSString, ok, trials, scores.reduce(0, +) / Double(trials))
            print(line)
            if ok < trials * 9 / 10 { fails += 1 }
        }
        // Scribbles should mostly be rejected.
        var rejected = 0
        for _ in 0..<40 {
            let pts = (0..<40).map { _ in CGPoint(x: .random(in: 0.2...0.8, using: &rng), y: .random(in: 0.2...0.8, using: &rng)) }
            if (ShapeRecognizer.recognize(pts)?.score ?? 0) < ShapeRecognizer.minimumScore { rejected += 1 }
        }
        print("random scribbles rejected: \(rejected)/40")
        print(fails == 0 ? "PASS" : "FAIL (\(fails) shapes below 90%)")
        return fails == 0 ? 0 : 1
    }
}
