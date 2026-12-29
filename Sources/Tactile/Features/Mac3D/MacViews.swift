import AppKit
import SceneKit

/// Where to stand for each part, on every kind of Mac. MacSpot holds the numbers for a 14-inch MacBook Pro; other MacBooks stretch them, desktop Macs have their own.
extension MacModel {
    private var kx: Double { (size["W"] ?? 31.26) / 31.26 }
    private var kz: Double { (size["D"] ?? 22.12) / 22.12 }
    private var kl: Double { (size["LH"] ?? 21.67) / 21.67 }
    private func fit(_ p: SIMD3<Double>, _ onLid: Bool) -> SIMD3<Double> { onLid ? [p.x * kx, p.y * kl, p.z] : [p.x * kx, p.y > 3 ? p.y * kl : p.y + (size["T"] ?? 1.02) - 1.02, p.z * kz] }

    /// The whole of it.
    var overall: MacSpot.View {
        if kind.laptop { return (28, 20, 99 * kx, fit([0, 9.6, -2], false), false) }
        if kind.body == .imac { return (26, 13, 116, [2, 18, -1], false) }
        let top = Double(lid.position.y) + screenSize.height, m = spots[.whole] ?? .zero, tower = kind.body == .tower
        return (tower ? -20 : 24, 15, max(top * 2.75, screenSize.width * 1.9) + (tower ? 34 : 6), [tower ? m.x * 0.35 : -2, top * 0.42, -1], false)
    }

    func view(_ s: MacSpot) -> MacSpot.View {
        var v = s.view
        if kind.laptop {
            v.at = fit(v.at, v.onLid); v.far *= s == .ports ? 1 : max(kx, kl)
            if s == .ports { v.at.z = (size["PORT"] ?? 2.73) + 1.6 - (size["D"] ?? 22) / 2 }
            // no grilles beside the keys: the sound comes from under the screen
            if s == .speakers, !kind.hasNotch || kind.body == .air13 || kind.body == .air15 { v.at.x *= 0.85 }
            return v
        }
        let m = spots[.whole] ?? .zero, half = spots[.inside] ?? [10, 5, 10], big = max(half.x, half.z, half.y / 2), W = screenSize.width, H = screenSize.height, chin = size["CHIN"] ?? 0, imac = kind.body == .imac
        switch s {
        case .notch: return (-16, 3, 34 + H * 0.35, [0, chin + H - 4, 0], true)
        case .screen: return (22, 7, max(H * 2.5, W * 1.55), [0, chin + H / 2, 0], true)
        case .keyboard: return (24, 38, 50, spots[.keyboard]!, false)
        case .trackpad: return (-24, 34, 36, spots[.trackpad]!, false)
        case .speakers: return imac ? (30, 9, 74, [10, 14, -8], false) : (32, 18, 40 + big * 2.4, m + [0, half.y / 2, half.z * 0.6], false)
        case .ports, .storage: return imac ? (204, 10, 74, [-4, 15, -10], false) : (kind.body == .tower ? 206 : 197, 15, 34 + big * 2, m + [0, 0, -half.z], false)
        case .inside: return imac ? (20, 7, 66, [0, 12, -8], false) : (kind.body == .tower ? 62 : 26, kind.body == .tower ? 14 : 34, 44 + big * 3.2, m + (kind.body == .tower ? [0, 2, 0] : [0, half.y * 0.6 + 2, 0]), false)
        case .lid, .whole: return imac ? (200, 14, 118, [0, 19, -8], false) : (34, 21, 52 + big * 3.4, m + [2, half.y * 0.3, 0], false)
        }
    }

    /// Where one sees what a place does. The part's own view where that shows it.
    func view(_ p: Place) -> MacSpot.View? {
        if p == .desk { return focus.flatMap(close) ?? (arranged ? front : table) }
        if p == .displays || p == .connections, !screens.childNodes.isEmpty || !things.isEmpty { return table }
        if p == .mouse, dock != nil, let n = movable["mouse"] ?? movable["trackpad"] { return (13, 30, 62, [Double(n.position.x) * 0.7, 2.5, Double(n.position.z) - 3], false) }
        if kind.laptop, [.mixer, .voice, .focus].contains(p), let g = seat(p, \.sounds) { return (20, 16, max(92 * kx, abs(g.x) * 2.4 + 40), [g.x * 0.45, 8, -4], false) }
        if kind.laptop, [.camera, .calls, .booth].contains(p), let g = seat(p, { $0.shape == .iphone }) { return (12, 9, 74 * kl, [g.x * 0.42, 12, -6], false) }
        if p == .mouse, gear.childNodes.contains(where: { $0.name == "mouse" }), kind.laptop { return (-24, 27, 80 * kx, fit([6, 5, 1], false), false) }
        if p == .storage, gear.childNodes.contains(where: { $0.name == "drive" }), kind.laptop { return (-30, 26, 84 * kx, fit([-7, 4, -1], false), false) }
        guard var v = p.view else { return nil }
        if kind.laptop { v.at = fit(v.at, v.onLid); v.far *= max(kx, kl); return v }
        let W = screenSize.width, H = screenSize.height, chin = size["CHIN"] ?? 0
        switch p {
        case .notch, .games, .connections: return (-11, 3, 40 + H * 0.75, [0, chin + H * 0.72, 0], true)
        case .camera, .booth, .calls, .windows, .switcher, .capture, .displays, .wallpaper, .launcher, .clipboard: return (v.turn, 6, max(H * 2.45, W * 1.5), [0, chin + H / 2, 0], true)
        case .keyboard, .pad, .fingers, .haptics, .mouse: return (v.turn, 22, max(H * 2.6, W * 1.6) + 18, [3, Double(lid.position.y) + H * 0.28, 4], false)
        case .fans, .battery, .stats, .files, .storage: let o = overall; return (o.turn, 20, o.far * 0.95, o.at, false)
        default: return overall
        }
    }

    /// One thing on the desk from near by, or the side with the stickers.
    private func close(_ name: String) -> MacSpot.View? {
        if name == "lid" {
            if kind.laptop { return opens(nil, .desk) && dock == nil ? (194, 8, back.width * 2.15, [0, back.height * 0.48, 0], true) : (180, 62, back.width * 2.1, [0, 1, 0], false) }
            if kind.body == .imac { return (196, 10, 100, [0, back.height / 2, 0], true) }; let m = spots[.whole] ?? .zero; return kind.body == .tower ? (-62, 12, 118, m, false) : (0, 64, 52, m, false)
        }
        guard let n = movable[name] ?? (screens.childNodes + gear.childNodes).first(where: { $0.name == name || $0.name?.hasSuffix(":" + (name.split(separator: ":").last ?? "·")) == true }), let e = extent[n.name ?? ""] ?? extent[name] else { return nil }
        let s = e.1 - e.0, c = (e.0 + e.1) / 2, a = Double(n.eulerAngles.y), at = P3(Double(n.position.x) + c.x * cos(a) + c.z * sin(a), Double(n.position.y) + c.y, Double(n.position.z) + c.z * cos(a) - c.x * sin(a)), flat = s.y < max(s.x, s.z) * 0.45, screen = name.hasPrefix("screen") || name.hasPrefix("tablet")
        let turn = arranged ? 0 : a * 180 / .pi + (screen ? 24 : 22), far = max(s.x * 1.75, s.y * (screen ? 2.3 : 2.7), s.z * 1.5) + 16; var up = flat ? 44.0 : screen ? 7 : 20
        // while the desk is arranged the camera stays back and high enough to see where something can go
        if arranged { return (0, screen ? 30 : 44, max(far * 1.15, 86), at, false) }
        // something taller stands in between: look over it
        if !screen { let t = turn * .pi / 180, me = max(s.x, s.z) / 2
            for (k, o) in movable where o !== n && k != "keyboard" { guard let q = extent[k] else { continue }; let d = P3(Double(o.position.x), 0, Double(o.position.z)) - at, along = d.x * sin(t) + d.z * cos(t), side = abs(d.x * cos(t) - d.z * sin(t)), r = max(q.1.x - q.0.x, q.1.z - q.0.z) / 2
                if along > 0, along < far + r, side < r + me * 0.6 { up = max(up, atan2(q.1.y - (at.y - s.y / 2) + 2, max(along - r * 0.4, 2)) * 180 / .pi) } } }
        return (turn, min(up, 64), far, at, false)
    }

    // MARK: With the lid closed

    /// Whether the whole desk is there. Everywhere else the Mac stands alone, and open.
    func among(_ p: Place?) -> Bool {
        switch p { case .desk, .displays, .connections: return true; case .mouse: return dock != nil && (movable["mouse"] ?? movable["trackpad"]) != nil; default: return false }
    }
    /// On the desk it is as it really is: closed, when it works with the lid shut.
    func opens(_ s: MacSpot?, _ p: Place?) -> Bool { dock == nil || !among(p) }

    /// Straight from the front and a little from above: how the desk is arranged.
    private var front: MacSpot.View { let (half, near, back) = bench; return (0, 40, half * 3.6, [0, 13, (near + back) / 2 + 2], false) }

    /// Everything on the desk.
    private var table: MacSpot.View {
        var v = wide, lo = v.at.x - (v.far - 24) / 3.44, hi = v.at.x + (v.far - 24) / 3.44
        let all = seats(.ports, .connections); for g in line.all { if let x = all[g.name] { lo = min(lo, x - g.w / 2); hi = max(hi, x + g.w / 2) } }; for n in gear.childNodes where line.all.contains(where: { $0.name == n.name }) == false { let r = min(extent[n.name ?? ""].map { ($0.1.x - $0.0.x) / 2 } ?? 5, 20); lo = min(lo, Double(n.position.x) - r - 3); hi = max(hi, Double(n.position.x) + r + 3) }; if things.values.contains(where: { $0.shape == .charger }) { lo = min(lo, -(size["W"] ?? 31) / 2 - 14) }
        v.far = max(v.far, (hi - lo) * 1.5 + 20); v.at.x = (lo + hi) / 2; if screens.childNodes.isEmpty { v.at.z = -4; v.up = 17 } else { v.up = 15; v.at.z = -10 }
        return v
    }

    /// All screens on the desk at once.
    private var wide: MacSpot.View {
        var lo = SIMD2(-(kind.laptop ? 16.0 : screenSize.width / 2), 0.0), hi = SIMD2(-lo.x, Double(lid.position.y) + (size["LH"] ?? 21))
        for n in screens.childNodes { let b = n.boundingBox, w = Double(b.max.x - b.min.x) / 2, x = Double(n.position.x); lo = pointwiseMin(lo, [x - w, 0]); hi = pointwiseMax(hi, [x + w, Double(n.position.y + b.max.y)]) }
        let c = (lo + hi) / 2, s = hi - lo
        return (kind.laptop ? 8 : 6, 12, max(s.y * 2.35, s.x * 1.72) + 24, [c.x, c.y * 0.94, -14], false)
    }

    func pin(_ s: MacSpot) -> (at: SIMD3<Double>, onLid: Bool) {
        if kind.laptop { let p = s.pin; if s == .ports { return ([-(size["W"] ?? 31) / 2, 0.6, (size["PORT"] ?? 2.7) + 1.6 - (size["D"] ?? 22) / 2], false) }; return (fit(p.at, p.onLid), p.onLid) }
        let m = spots[.whole] ?? .zero, half = spots[.inside] ?? [10, 5, 10], H = screenSize.height, W = screenSize.width, chin = size["CHIN"] ?? 0, imac = kind.body == .imac
        switch s {
        case .notch: return ([0, chin + H + (imac ? 0.6 : -0.6), 0.1], true)
        case .screen: return ([W * 0.26, chin + H * 0.62, 0.1], true)
        case .keyboard: return (spots[.keyboard]! + [-7, 0.4, -1], false)
        case .trackpad: return (spots[.trackpad]! + [0, 0.6, 1], false)
        case .speakers: return imac ? ([W * 0.36, 1.2, 0.1], true) : (m + [half.x, half.y * 0.1, half.z * 0.3], false)
        case .ports, .storage: return imac ? ([W * 0.33, 4.4, 0], true) : (m + [-half.x, 0, -half.z * 0.7], false)
        case .inside: return imac ? ([-W * 0.2, chin * 0.45, 0.1], true) : (m + [half.x * 0.2, half.y / 2, half.z * 0.1], false)
        case .lid, .whole: return imac ? ([-2, 0.6, 6], false) : (m + [-half.x * 0.5, 0, half.z], false)
        }
    }

    /// Whether the Mac itself stands between the eye and a point of it: seen from behind, the keyboard has no name.
    func hides(_ p: SIMD3<Double>, _ eye: SIMD3<Double>, _ angle: Double, _ s: MacSpot) -> Bool {
        /// Whether a straight line meets a box, and not only right at its end.
        func meets(_ a: SIMD3<Double>, _ b: SIMD3<Double>, _ lo: SIMD3<Double>, _ hi: SIMD3<Double>) -> Bool {
            var t0 = 0.0, t1 = 0.985; let d = b - a
            for i in 0..<3 { if abs(d[i]) < 1e-9 { if a[i] < lo[i] || a[i] > hi[i] { return false }; continue }; let u = (lo[i] - a[i]) / d[i], v = (hi[i] - a[i]) / d[i]; t0 = max(t0, min(u, v)); t1 = min(t1, max(u, v)) }
            return t0 < t1
        }
        let W = size["W"] ?? screenSize.width + 2, H = (size["CHIN"] ?? 0) + screenSize.height + 0.6, r = (90 - angle) * .pi / 180, h = SIMD3<Double>(Double(lid.position.x), Double(lid.position.y), Double(lid.position.z))
        func inLid(_ q: SIMD3<Double>) -> SIMD3<Double> { let d = q - h; return [d.x, d.y * cos(r) + d.z * sin(r), d.z * cos(r) - d.y * sin(r)] }
        // the screen, a little thinner than it is, so its own points on both sides stay free
        if meets(inLid(eye), inLid(p), [-W / 2 + 0.2, 0.3, -0.35], [W / 2 - 0.2, H, -0.05]) { return true }
        if s == .screen || s == .notch { return inLid(eye).z < 0 }
        guard kind.laptop else { let m = spots[.whole] ?? .zero, q = (spots[.inside] ?? [10, 5, 10]) * 0.94; return kind.body != .imac && meets(eye, p, m - q, m + q) }
        let D = size["D"] ?? 22, T = size["T"] ?? 1.02
        return meets(eye, p, [-W / 2 + 0.15, 0.05, -D / 2 + 0.15], [W / 2 - 0.15, T - 0.1, D / 2 - 0.15])
    }

    /// The part at a point of the scene.
    func part(_ n: SCNNode, _ w: SCNVector3) -> MacSpot? {
        var k: SCNNode? = n, onLid = false, thing: String?
        while let q = k, q !== root { if q === lid { onLid = true }; if q.parent === gear { thing = q.name }; if q === screens { return .screen }; if q === inside { return .inside }; k = q.parent }
        if let g = thing.flatMap({ things[$0] }) { return g.sounds ? .speakers : g.shape == .iphone ? .notch : g.shape == .charger || g.shape == .superDrive || g.shape == .adapter ? .ports : .whole }
        if thing?.hasPrefix("extra:") == true { return nil }
        if let thing { return thing == "keyboard" ? .keyboard : thing == "drive" ? .storage : .trackpad }
        if onLid {
            let q = lid.convertPosition(w, from: nil), x = Double(q.x), y = Double(q.y), chin = size["CHIN"] ?? 1.32, top = chin + screenSize.height
            if q.z < -0.1 { return kind.laptop ? .whole : kind.body == .imac && y < 8 && x > 12 ? .ports : .screen }
            if abs(x) < 3 * max(screenSize.width / 30, 1), y > top - 1.5 { return .notch }
            if kind.body == .imac, y < 7 { return abs(x) > 19 ? .speakers : .inside }
            return abs(x) < screenSize.width / 2 + 0.3 && y > chin - 0.1 ? .screen : kind.laptop ? .lid : .screen
        }
        let x = Double(w.x), y = Double(w.y), z = Double(w.z)
        if !kind.laptop { if let b = spots[.keyboard], abs(x - b.x) < 15, abs(z - b.z) < 7.5, y < 4 { return .keyboard }; if let m = spots[.whole], let h = spots[.inside], kind.body != .imac, z < m.z - h.z + 0.3 { return .ports }; return .whole }
        if y < (size["T"] ?? 1.02) - 0.12, x < -(size["W"] ?? 31.26) / 2 + 0.3 { return .ports }
        if z < 1.6 * kz { return abs(x) < 13.9 ? .keyboard : .speakers }
        return abs(x) < 7.6 * kx ? .trackpad : .whole
    }
}

extension MacSpot {
    static func of(_ p: Place) -> MacSpot? { around.first { $0.places.contains(p) } }
    /// The part the camera goes to for a place: the lid and the ports are parts of the body that are seen from elsewhere.
    static func look(_ p: Place) -> MacSpot? { p == .lid && MacKind.here.laptop ? .lid : p == .connections ? .ports : of(p) }
    /// The group it is in.
    var home: MacSpot { self == .lid || self == .ports ? .whole : self }
}
