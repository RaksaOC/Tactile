import CoreGraphics
import Foundation

/// A unistroke recognizer in the spirit of the $1 recognizer, but with bounded rotation
/// (so ^ and ✓ keep their orientation) and many start points per closed template.
/// Points are expected in a y-up coordinate space with roughly physical proportions.
enum ShapeRecognizer {
    struct Result {
        let shape: ShapeKind
        let score: Double
    }

    private struct Template {
        let shape: ShapeKind
        let points: [CGPoint]
    }

    private static let sampleCount = 48
    static let minimumScore = 0.74

    private static let templates: [Template] = buildTemplates()

    static func recognize(_ raw: [CGPoint]) -> Result? {
        guard raw.count >= 4 else { return nil }
        let length = pathLength(raw)
        guard length > 0.08 else { return nil }

        // Straight strokes are handled geometrically: $1 handles 1-D shapes poorly.
        let chord = distance(raw.first!, raw.last!)
        if chord / length > 0.86 {
            let dx = raw.last!.x - raw.first!.x
            let dy = raw.last!.y - raw.first!.y
            let shape: ShapeKind = abs(dx) > abs(dy) ? (dx > 0 ? .swipeRight : .swipeLeft) : (dy > 0 ? .swipeUp : .swipeDown)
            return Result(shape: shape, score: Double(chord / length))
        }

        let candidate = normalize(raw)
        var best = Double.infinity
        var bestShape: ShapeKind?
        let angles: [CGFloat] = [-0.35, -0.18, 0, 0.18, 0.35]
        for t in templates {
            for a in angles {
                let d = pathDistance(rotate(candidate, by: a), t.points)
                if d < best { best = d; bestShape = t.shape }
            }
        }
        guard let shape = bestShape else { return nil }
        let score = 1 - best / (0.5 * sqrt(2.0))
        return Result(shape: shape, score: score)
    }

    // MARK: Templates

    private static func buildTemplates() -> [Template] {
        var out: [Template] = []
        func add(_ s: ShapeKind, _ pts: [CGPoint]) { out.append(Template(shape: s, points: normalize(pts))) }

        // Circles: 12 start angles × 2 directions.
        for k in 0..<12 {
            let start = Double(k) / 12 * 2 * .pi
            for dir in [1.0, -1.0] {
                let pts = (0...64).map { i -> CGPoint in
                    let a = start + dir * Double(i) / 64 * 2 * .pi
                    return CGPoint(x: cos(a), y: sin(a))
                }
                add(.circle, pts)
            }
        }

        // Closed polygons: every start vertex × both directions.
        func closed(_ s: ShapeKind, _ verts: [CGPoint]) {
            let n = verts.count
            for start in 0..<n {
                for dir in [1, -1] {
                    var pts: [CGPoint] = []
                    for i in 0...n { pts.append(verts[((start + dir * i) % n + n) % n]) }
                    add(s, pts)
                }
            }
        }
        closed(.square, [CGPoint(x: 0, y: 0), CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1), CGPoint(x: 1, y: 0)])
        closed(.triangle, [CGPoint(x: 0, y: 0), CGPoint(x: 0.5, y: 0.87), CGPoint(x: 1, y: 0)])

        add(.check, [CGPoint(x: 0, y: 0.45), CGPoint(x: 0.3, y: 0), CGPoint(x: 1, y: 1)])
        add(.check, [CGPoint(x: 0, y: 0.6), CGPoint(x: 0.35, y: 0), CGPoint(x: 1, y: 1.1)])
        add(.check, [CGPoint(x: 0, y: 0.3), CGPoint(x: 0.25, y: 0), CGPoint(x: 1, y: 0.8)])

        add(.caret, [CGPoint(x: 0, y: 0), CGPoint(x: 0.5, y: 1), CGPoint(x: 1, y: 0)])
        add(.caret, [CGPoint(x: 1, y: 0), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0)])

        add(.zigzag, [CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1), CGPoint(x: 0, y: 0), CGPoint(x: 1, y: 0)])
        add(.zigzag, [CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1), CGPoint(x: 0.1, y: 0.05), CGPoint(x: 1, y: 0)])
        return out
    }

    // MARK: Geometry

    static func pathLength(_ pts: [CGPoint]) -> CGFloat {
        var d: CGFloat = 0
        for i in 1..<max(pts.count, 1) { d += distance(pts[i - 1], pts[i]) }
        return d
    }

    private static func distance(_ a: CGPoint, _ b: CGPoint) -> CGFloat { hypot(a.x - b.x, a.y - b.y) }

    private static func normalize(_ pts: [CGPoint]) -> [CGPoint] {
        var p = resample(pts, sampleCount)
        // Scale into a unit box; keep aspect for thin shapes so they don't get stretched.
        let xs = p.map(\.x), ys = p.map(\.y)
        let w = (xs.max()! - xs.min()!), h = (ys.max()! - ys.min()!)
        let m = max(w, h, 0.0001)
        let sx: CGFloat, sy: CGFloat
        if w > 0.3 * m && h > 0.3 * m { sx = 1 / max(w, 0.0001); sy = 1 / max(h, 0.0001) } else { sx = 1 / m; sy = 1 / m }
        p = p.map { CGPoint(x: $0.x * sx, y: $0.y * sy) }
        let cx = p.map(\.x).reduce(0, +) / CGFloat(p.count)
        let cy = p.map(\.y).reduce(0, +) / CGFloat(p.count)
        return p.map { CGPoint(x: $0.x - cx, y: $0.y - cy) }
    }

    private static func resample(_ pts: [CGPoint], _ n: Int) -> [CGPoint] {
        let interval = pathLength(pts) / CGFloat(n - 1)
        guard interval > 0 else { return Array(repeating: pts[0], count: n) }
        var src = pts
        var out: [CGPoint] = [src[0]]
        var acc: CGFloat = 0
        var i = 1
        while i < src.count {
            let d = distance(src[i - 1], src[i])
            if acc + d >= interval, d > 0 {
                let t = (interval - acc) / d
                let q = CGPoint(x: src[i - 1].x + t * (src[i].x - src[i - 1].x),
                                y: src[i - 1].y + t * (src[i].y - src[i - 1].y))
                out.append(q)
                src.insert(q, at: i)
                acc = 0
            } else {
                acc += d
            }
            i += 1
        }
        while out.count < n { out.append(src.last!) }
        return Array(out.prefix(n))
    }

    private static func rotate(_ pts: [CGPoint], by a: CGFloat) -> [CGPoint] {
        guard a != 0 else { return pts }
        let c = cos(a), s = sin(a)
        return pts.map { CGPoint(x: $0.x * c - $0.y * s, y: $0.x * s + $0.y * c) }
    }

    private static func pathDistance(_ a: [CGPoint], _ b: [CGPoint]) -> Double {
        var d: CGFloat = 0
        for i in 0..<min(a.count, b.count) { d += distance(a[i], b[i]) }
        return Double(d / CGFloat(a.count))
    }
}
