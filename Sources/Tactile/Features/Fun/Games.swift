import AppKit
import SwiftUI

struct Keys: OptionSet { let rawValue: Int; static let up = Keys(rawValue: 1), down = Keys(rawValue: 2), left = Keys(rawValue: 4), right = Keys(rawValue: 8), jump = Keys(rawValue: 16) }

// MARK: - The rules, without any drawing

/// Run and jump. The world is 100 wide and 40 high.
struct JumpGame {
    struct Block: Equatable { var x: Double, w: Double, h: Double }
    private(set) var y = 0.0, vy = 0.0, blocks: [Block] = [], score = 0.0, over = false, time = 0.0
    private var next = 60.0, r = SeededRandom(seed: 9)
    init(seed: UInt64 = 9) { r = SeededRandom(seed: seed) }
    var speed: Double { min(42 + score * 0.045, 88) }
    mutating func jump() { if y == 0 { vy = 78 } }
    mutating func step(_ dt: Double, held: Bool) {
        guard !over else { return }; time += dt
        if y > 0 || vy > 0 { vy -= (held && vy > 0 ? 175 : 300) * dt; y = max(0, y + vy * dt); if y == 0 { vy = 0 } }
        let d = speed * dt; for i in blocks.indices { blocks[i].x -= d }; blocks.removeAll { $0.x + $0.w < -5 }; next -= d; score += d * 0.25
        if next <= 0 { let tall = r.next(); blocks.append(Block(x: 104, w: 3 + r.next() * 5, h: 5 + tall * 6)); next = 42 + r.next() * 46 + speed * 0.25 }
        if blocks.contains(where: { $0.x < 15.6 && $0.x + $0.w > 11.4 && y < $0.h - 0.8 }) { over = true }
    }
}
/// Tennis against the notch, first to 7. The field is 100 by 45.
struct TennisGame {
    private(set) var ball = CGPoint(x: 50, y: 22), v = CGVector(dx: -46, dy: 14), me = 22.0, it = 22.0, score = (me: 0, it: 0), wait = 0.8
    let half = 5.5
    var over: Bool { max(score.me, score.it) >= 7 }
    mutating func step(_ dt: Double, _ k: Keys, aim: Double? = nil) {
        guard !over else { return }
        if let aim { me += min(max(aim - me, -90 * dt), 90 * dt) }; if k.contains(.up) { me -= 52 * dt }; if k.contains(.down) { me += 52 * dt }; me = min(max(me, half), 45 - half)
        let t = v.dx > 0 ? ball.y : 22.5; it += min(max(t - it, -29 * dt), 29 * dt); it = min(max(it, half), 45 - half)
        if wait > 0 { wait -= dt; return }
        ball.x += v.dx * dt; ball.y += v.dy * dt
        if ball.y < 1 { ball.y = 1; v.dy = abs(v.dy) } else if ball.y > 44 { ball.y = 44; v.dy = -abs(v.dy) }
        func hit(_ p: Double, _ s: Double) { let sp = min(hypot(v.dx, v.dy) * 1.05, 120), a = (ball.y - p) / half * 0.95; v = CGVector(dx: s * sp * cos(a), dy: sp * sin(a)) }
        if v.dx < 0, ball.x < 5, ball.x > 2, abs(ball.y - me) < half + 1 { ball.x = 5; hit(me, 1) }; if v.dx > 0, ball.x > 95, ball.x < 98, abs(ball.y - it) < half + 1 { ball.x = 95; hit(it, -1) }
        if ball.x < -2 { score.it += 1; serve(1) } else if ball.x > 102 { score.me += 1; serve(-1) }
    }
    private mutating func serve(_ s: Double) { ball = CGPoint(x: 50, y: 22); v = CGVector(dx: 46 * s, dy: score.me % 2 == 0 ? 17 : -13); wait = 0.8 }
}
/// A snake on a frame round the edge of the screen, four cells deep.
struct SnakeGame {
    struct Cell: Hashable { var x: Int, y: Int }
    let w: Int, h: Int, deep = 4
    private(set) var body: [Cell], food = Cell(x: 0, y: 0), over = false
    private var way = Cell(x: 1, y: 0), turns: [Cell] = [], r: SeededRandom, clock = 0.0
    init(w: Int, h: Int, seed: UInt64 = 4) { self.w = w; self.h = h; r = SeededRandom(seed: seed); body = (0..<6).map { Cell(x: 10 - $0, y: 1) }; place() }
    var score: Int { body.count - 6 }
    func free(_ c: Cell) -> Bool { c.x >= 0 && c.y >= 0 && c.x < w && c.y < h && (c.x < deep || c.y < deep || c.x >= w - deep || c.y >= h - deep) }
    private mutating func place() { for _ in 0..<4000 { let c = Cell(x: Int(r.next() * Double(w)), y: Int(r.next() * Double(h))); if free(c), !body.contains(c) { food = c; return } } }
    mutating func turn(_ k: Keys) { let d = k == .up ? Cell(x: 0, y: -1) : k == .down ? Cell(x: 0, y: 1) : k == .left ? Cell(x: -1, y: 0) : Cell(x: 1, y: 0), l = turns.last ?? way; if d.x != -l.x || d.y != -l.y, d != l, turns.count < 3 { turns.append(d) } }
    mutating func step(_ dt: Double) -> Bool { clock += dt; let every = max(0.055, 0.11 - Double(score) * 0.0015); var ate = false; while clock >= every, !over { clock -= every; if tick() { ate = true } }; return ate }
    mutating func tick() -> Bool {
        if !turns.isEmpty { way = turns.removeFirst() }
        let n = Cell(x: body[0].x + way.x, y: body[0].y + way.y); guard free(n), !body.dropLast().contains(n) else { over = true; return false }
        body.insert(n, at: 0); if n == food { place(); return true }; body.removeLast(); return false
    }
}
/// Air hockey: two fingers, one from each side. The table is 160 by 100.
struct HockeyGame {
    private(set) var puck = CGPoint(x: 80, y: 50), v = CGVector.zero, a = CGPoint(x: 25, y: 50), b = CGPoint(x: 135, y: 50), score = (a: 0, b: 0), hits = 0
    let W = 160.0, H = 100.0, rp = 6.0, rm = 9.0, goal = 34.0
    var over: Bool { max(score.a, score.b) >= 7 }
    /// Fingers as 0…1 across the pad, y up. Each side keeps to its half.
    mutating func step(_ dt: Double, _ f: [CGPoint]) {
        guard !over, dt > 0 else { return }
        func go(_ m: inout CGPoint, _ t: CGPoint?, _ lo: Double, _ hi: Double) -> CGVector { guard let t else { return .zero }; let o = m; m = CGPoint(x: min(max(t.x * W, lo + rm), hi - rm), y: min(max((1 - t.y) * H, rm), H - rm)); return CGVector(dx: (m.x - o.x) / dt, dy: (m.y - o.y) / dt) }
        let va = go(&a, f.filter { $0.x < 0.5 }.min { $0.x < $1.x }, 0, W / 2), vb = go(&b, f.filter { $0.x >= 0.5 }.max { $0.x < $1.x }, W / 2, W)
        for _ in 0..<4 {
            let h = dt / 4; puck.x += v.dx * h; puck.y += v.dy * h
            if puck.y < rp { puck.y = rp; v.dy = abs(v.dy) * 0.94 } else if puck.y > H - rp { puck.y = H - rp; v.dy = -abs(v.dy) * 0.94 }
            let open = abs(puck.y - H / 2) < goal / 2
            if puck.x < rp { if open { if puck.x < -rp { score.b += 1; reset(-1); return } } else { puck.x = rp; v.dx = abs(v.dx) * 0.94 } } else if puck.x > W - rp { if open { if puck.x > W + rp { score.a += 1; reset(1); return } } else { puck.x = W - rp; v.dx = -abs(v.dx) * 0.94 } }
            for (m, mv) in [(a, va), (b, vb)] { let dx = puck.x - m.x, dy = puck.y - m.y, d = hypot(dx, dy); guard d < rp + rm, d > 0.01 else { continue }
                let nx = dx / d, ny = dy / d; puck = CGPoint(x: m.x + nx * (rp + rm), y: m.y + ny * (rp + rm)); let rel = (v.dx - mv.dx) * nx + (v.dy - mv.dy) * ny; if rel < 0 { v.dx -= 1.9 * rel * nx; v.dy -= 1.9 * rel * ny; hits += 1 } }
            // squeezed against the edge it stays on the table; only the goals are open
            puck.y = min(max(puck.y, rp), H - rp); if abs(puck.y - H / 2) >= goal / 2 { puck.x = min(max(puck.x, rp), W - rp) }
        }
        let s = hypot(v.dx, v.dy), top = 330.0, k = s > top ? top / s : pow(0.72, dt); v.dx *= k; v.dy *= k
    }
    private mutating func reset(_ side: Double) { puck = CGPoint(x: W / 2 + side * 20, y: H / 2); v = .zero }
}

// MARK: - Playing

enum GameKind: String, CaseIterable, Identifiable { case jump, tennis, snake, hockey
    var id: String { rawValue }
    var label: String { switch self { case .jump: return "Jump"; case .tennis: return "Tennis"; case .snake: return "Edge Snake"; case .hockey: return "Air Hockey" } }
    var symbol: String { switch self { case .jump: return "figure.run"; case .tennis: return "tennis.racket"; case .snake: return "point.bottomleft.forward.to.point.topright.scurvepath.fill"; case .hockey: return "hockey.puck.fill" } }
    var how: String { switch self { case .jump: return "Space or click to jump. Hold for a higher one."; case .tennis: return "↑ ↓ or a finger on the trackpad. First to 7."; case .snake: return "Arrow keys, round the edge of your screen."; case .hockey: return "Two players, one finger each on the trackpad. First to 7." } }
}
final class Arcade: ObservableObject {
    static let shared = Arcade()
    @Published private(set) var game: GameKind?
    @Published private(set) var paused = false
    @Published private(set) var frame = 0
    private(set) var jump = JumpGame(), tennis = TennisGame(), snake = SnakeGame(w: 60, h: 40), hockey = HockeyGame()
    private var keys: Keys = [], fingers: [CGPoint] = [], timer: Timer?, last = 0.0, panel: NSPanel?, hits = 0, counted = false
    func best(_ g: GameKind) -> Int { UserDefaults.standard.integer(forKey: "game.\(g.rawValue)") }
    private func record(_ g: GameKind, _ n: Int) { if n > best(g), !ConfigStore.pretend { UserDefaults.standard.set(n, forKey: "game.\(g.rawValue)") } }
    var over: Bool { switch game { case .jump: return jump.over; case .tennis: return tennis.over; case .snake: return snake.over; case .hockey: return hockey.over; case nil: return false } }

    func play(_ g: GameKind) {
        stop(); game = g; counted = false; keys = []; fingers = []; hits = 0
        switch g { case .jump: jump = JumpGame(seed: UInt64.random(in: 1...9999)); case .tennis: tennis = TennisGame(); case .hockey: hockey = HockeyGame(); case .snake: snake = SnakeGame(w: 60, h: 40) }
        guard !ConfigStore.pretend else { return }
        if g == .snake, let s = NSScreen.main {
            let cell = 24.0; snake = SnakeGame(w: Int(s.frame.width / cell), h: Int(s.frame.height / cell), seed: UInt64.random(in: 1...9999)); NotchController.shared.close()
            let p = makeOverlayPanel(frame: s.frame, level: .screenSaver); p.contentView = NSHostingView(rootView: SnakeView(arcade: self)); p.orderFrontRegardless(); panel = p
        }
        if g == .hockey { CGAssociateMouseAndMouseCursorPosition(0) }
        KeyTap.shared.set("games") { [weak self] t, e in self?.key(t, e) ?? false }
        if g == .hockey || g == .tennis { MultitouchMonitor.shared.listen("games") { [weak self] l in self?.fingers = l.filter(\.isDown).map { CGPoint(x: $0.x, y: $0.y) } } }
        last = CACurrentMediaTime(); let t = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] _ in self?.step() }; RunLoop.main.add(t, forMode: .common); timer = t
    }
    func stop() { timer?.invalidate(); timer = nil; KeyTap.shared.set("games", nil); MultitouchMonitor.shared.listen("games", nil); if game == .hockey, !ConfigStore.pretend { CGAssociateMouseAndMouseCursorPosition(1) }; panel?.orderOut(nil); panel = nil; game = nil }
    func press(_ on: Bool) { if on { keys.insert(.jump); jump.jump() } else { keys.remove(.jump) } }
    private func key(_ t: CGEventType, _ e: CGEvent) -> Bool {
        guard t == .keyDown || t == .keyUp, let g = game else { return false }
        let k: Keys; switch e.getIntegerValueField(.keyboardEventKeycode) { case 126: k = .up; case 125: k = .down; case 123: k = .left; case 124: k = .right; case 49: k = .jump
        case 53: if t == .keyDown { let s = g == .snake; stop(); if s { toast("flag.checkered", "Snake over") } }; return true
        case 36: if t == .keyDown, over { play(g) }; return true
        default: return false }
        if e.flags.contains(.maskCommand) { return false }
        if t == .keyDown { if over, k == .jump { play(g); return true }; if e.getIntegerValueField(.keyboardEventAutorepeat) == 0 { if g == .snake, k != .jump { snake.turn(k) }; if g == .jump, k == .jump || k == .up { jump.jump() } }; keys.insert(k) } else { keys.remove(k) }
        return true
    }
    private func step() {
        let now = CACurrentMediaTime(), dt = min(now - last, 0.05); last = now
        switch game {
        case .jump: jump.step(dt, held: !keys.isDisjoint(with: [.jump, .up]))
        case .tennis: let was = tennis.v.dx; tennis.step(dt, keys, aim: fingers.first.map { (1 - $0.y) * 45 }); if was != tennis.v.dx, tennis.wait <= 0 { Haptics.weak(); SoundEngine.shared.tone(tennis.v.dx > 0 ? 520 : 390, seconds: 0.03, volume: 0.15) }
        case .snake: if snake.step(dt) { Haptics.medium(); SoundEngine.shared.tone(700 + Double(snake.score) * 12, seconds: 0.05, volume: 0.18) }
        case .hockey: hockey.step(dt, fingers); if hockey.hits != hits { hits = hockey.hits; Haptics.strong(); SoundEngine.shared.tone(300, seconds: 0.03, volume: 0.2) }
        case nil: return
        }
        frame &+= 1
        if over, !counted { counted = true; Haptics.strong(); switch game { case .jump: record(.jump, Int(jump.score)); case .snake: record(.snake, snake.score); if snake.score >= 20 { Tally.shared.add(.wins) }; case .tennis: if tennis.score.me >= 7 { record(.tennis, best(.tennis) + 1); Tally.shared.add(.wins) }; default: break } }
    }
    func demo(_ g: GameKind) {
        game = g
        switch g { case .jump: jump = JumpGame(seed: 5); jump.step(0.001, held: false); for i in 0..<400 { if jump.blocks.contains(where: { $0.x > 15 && $0.x < 27 }) { jump.jump() }; jump.step(1 / 60, held: true); if i > 180, jump.y > 9 { break } }
        case .tennis: tennis = TennisGame(); for _ in 0..<460 { tennis.step(1 / 60, [], aim: tennis.ball.y) }
        case .snake: snake = SnakeGame(w: 60, h: 38, seed: 7); for i in 0..<330 { let b = snake.body[0], f = snake.food; _ = i; if b.y != f.y, b.x == f.x { snake.turn(f.y > b.y ? .down : .up) } else if b.x >= 57, b.y < 34 { snake.turn(.down) } else if b.y >= 35, b.x >= 57 { snake.turn(.left) } else if b.x <= 2, b.y > 3 { snake.turn(.up) } else if b.x <= 2, b.y <= 2 { snake.turn(.right) }; let was = snake; _ = snake.tick(); if snake.over { snake = was; break } }
        case .hockey: hockey = HockeyGame(); for i in 0..<140 { let k = Double(i) / 60; hockey.step(1 / 60, [CGPoint(x: 0.16 + min(k * 0.35, 0.28), y: 0.5 - sin(k * 3) * 0.12), CGPoint(x: 0.86 - sin(k * 2) * 0.05, y: 0.5 + sin(k * 4) * 0.2)]) } }
    }
}
struct GameField: View {
    @ObservedObject var arcade: Arcade
    var body: some View {
        let _ = arcade.frame
        Canvas { c, s in
            switch arcade.game {
            case .jump: jump(&c, s, arcade.jump); case .tennis: tennis(&c, s, arcade.tennis); case .hockey: hockey(&c, s, arcade.hockey); default: break
            }
        }
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.white.opacity(0.06))).clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
    private func text(_ c: GraphicsContext, _ t: String, _ z: Double, _ p: CGPoint, _ a: Double = 1) { c.draw(Text(t).font(.system(size: z, weight: .black, design: .rounded)).foregroundColor(.white.opacity(a)), at: p) }
    private func jump(_ c: inout GraphicsContext, _ s: CGSize, _ g: JumpGame) {
        let k = s.width / 100, floor = s.height - 26
        for i in 0..<14 { let x = (Double(i) * 9 - (g.score * 1.2).truncatingRemainder(dividingBy: 9)) * k; c.fill(Path(roundedRect: CGRect(x: x, y: floor + 10, width: 5 * k, height: 3), cornerRadius: 1.5), with: .color(.white.opacity(0.2))) }
        for i in 0..<5 { let x = (Double(i) * 28 - (g.score * 0.35).truncatingRemainder(dividingBy: 28)) * k; c.fill(Path(ellipseIn: CGRect(x: x, y: 24 + Double(i % 3) * 18, width: 12 * k, height: 12)), with: .color(.white.opacity(0.06))) }
        c.fill(Path(CGRect(x: 0, y: floor, width: s.width, height: 3)), with: .color(.white.opacity(0.4)))
        for b in g.blocks { let r = CGRect(x: b.x * k, y: floor - b.h * k, width: b.w * k, height: b.h * k); c.fill(Path(roundedRect: r, cornerRadius: 5), with: .color(Dawn.sky)); c.fill(Path(roundedRect: CGRect(x: r.minX + 3, y: r.minY + 2, width: r.width - 6, height: r.height * 0.55), cornerRadius: 4), with: .color(.white.opacity(0.35))) }
        var p = c; let u = 12 * k * 0.8; p.translateBy(x: 13.5 * k - u * 0.6, y: floor - g.y * k - u); PetFace.draw(&p, CGSize(width: u * 1.2, height: u), g.over ? .hungry : .dancing, g.over ? 0 : g.time)
        text(c, "\(Int(g.score))", 24, CGPoint(x: s.width - 44, y: 26)); if g.over { text(c, "Ouch!  Space to try again", 21, CGPoint(x: s.width / 2, y: s.height * 0.4)) }
    }
    private func tennis(_ c: inout GraphicsContext, _ s: CGSize, _ g: TennisGame) {
        let k = s.width / 100, j = s.height / 45
        for i in 0..<12 { c.fill(Path(roundedRect: CGRect(x: s.width / 2 - 1.5, y: Double(i) * s.height / 12 + 5, width: 3, height: s.height / 24), cornerRadius: 1.5), with: .color(.white.opacity(0.18))) }
        for (x, y, q) in [(2.4, g.me, Dawn.tangerine), (96.0, g.it, Color.white)] { c.fill(Path(roundedRect: CGRect(x: x * k, y: (y - g.half) * j, width: 1.6 * k, height: g.half * 2 * j), cornerRadius: 5), with: .color(q)) }
        c.fill(Path(ellipseIn: CGRect(x: g.ball.x * k - 7, y: g.ball.y * j - 7, width: 14, height: 14)), with: .color(Dawn.amber)); text(c, "\(g.score.me)", 40, CGPoint(x: s.width * 0.38, y: 34), 0.55); text(c, "\(g.score.it)", 40, CGPoint(x: s.width * 0.62, y: 34), 0.55)
        if g.over { text(c, g.score.me > g.score.it ? "You win!  Space to play again" : "The notch wins.  Space to try again", 21, CGPoint(x: s.width / 2, y: s.height / 2)) }
    }
    private func hockey(_ c: inout GraphicsContext, _ s: CGSize, _ g: HockeyGame) {
        let k = min(s.width / g.W, s.height / g.H), ox = (s.width - g.W * k) / 2, oy = (s.height - g.H * k) / 2; func at(_ p: CGPoint) -> CGPoint { CGPoint(x: ox + p.x * k, y: oy + p.y * k) }
        func disc(_ p: CGPoint, _ r: Double, _ f: Color) { let q = at(p); c.fill(Path(ellipseIn: CGRect(x: q.x - r * k, y: q.y - r * k, width: r * 2 * k, height: r * 2 * k)), with: .color(f)) }
        c.fill(Path(roundedRect: CGRect(x: ox, y: oy, width: g.W * k, height: g.H * k), cornerRadius: 14), with: .color(Color(red: 0.86, green: 0.94, blue: 0.98)))
        c.fill(Path(CGRect(x: ox + g.W * k / 2 - 1, y: oy, width: 2, height: g.H * k)), with: .color(Dawn.red.opacity(0.6))); let m = at(CGPoint(x: g.W / 2, y: g.H / 2)); c.stroke(Path(ellipseIn: CGRect(x: m.x - 15 * k, y: m.y - 15 * k, width: 30 * k, height: 30 * k)), with: .color(Dawn.red.opacity(0.6)), lineWidth: 2)
        for x in [ox - 1, ox + g.W * k - 5] { c.fill(Path(roundedRect: CGRect(x: x, y: oy + (g.H - g.goal) / 2 * k, width: 6, height: g.goal * k), cornerRadius: 3), with: .color(.black)) }
        disc(g.puck, g.rp, .black); for (p, f) in [(g.a, Dawn.tangerine), (g.b, Color(red: 0.1, green: 0.45, blue: 0.85))] { disc(p, g.rm, f); disc(p, g.rm * 0.5, .white.opacity(0.45)) }
        text(c, "\(g.score.a)", 34, CGPoint(x: ox / 2, y: s.height / 2)); text(c, "\(g.score.b)", 34, CGPoint(x: s.width - ox / 2, y: s.height / 2)); if g.over { c.draw(Text(g.score.a > g.score.b ? "Orange wins!" : "Blue wins!").font(.system(size: 26, weight: .black, design: .rounded)).foregroundColor(.black), at: m) }
    }
}
struct SnakeView: View {
    @ObservedObject var arcade: Arcade
    var body: some View {
        let _ = arcade.frame
        ZStack {
            Canvas { c, s in
                let g = arcade.snake, k = min(s.width / Double(g.w), s.height / Double(g.h)), ox = (s.width - k * Double(g.w)) / 2, oy = (s.height - k * Double(g.h)) / 2
                func r(_ x: SnakeGame.Cell, _ i: Double = 1.5) -> CGRect { CGRect(x: ox + Double(x.x) * k + i, y: oy + Double(x.y) * k + i, width: k - 2 * i, height: k - 2 * i) }
                var ring = Path(CGRect(origin: .zero, size: s)); ring.addRoundedRect(in: CGRect(x: ox + Double(g.deep) * k, y: oy + Double(g.deep) * k, width: Double(g.w - 2 * g.deep) * k, height: Double(g.h - 2 * g.deep) * k), cornerSize: CGSize(width: 18, height: 18)); c.fill(ring, with: .color(.black.opacity(0.72)), style: FillStyle(eoFill: true))
                for (i, b) in g.body.enumerated().reversed() { c.fill(Path(roundedRect: r(b, i == 0 ? 0 : 1.5), cornerRadius: k * 0.35), with: .color(i % 2 == 0 ? Dawn.tangerine : Dawn.amber)) }
                if let h = g.body.first { let q = r(h); for x in [0.3, 0.7] { c.fill(Path(ellipseIn: CGRect(x: q.minX + q.width * x - 2.5, y: q.midY - 5, width: 5, height: 6)), with: .color(.black)) } }
                c.fill(Path(ellipseIn: r(g.food, 3)), with: .color(Dawn.red))
            }
            VStack(spacing: 6) { Text("\(arcade.snake.score)").font(.system(size: 46, weight: .black, design: .rounded)); Text(arcade.snake.over ? "Space to try again, esc to stop" : "esc to stop").font(.system(size: 14, weight: .bold)).opacity(0.75) }.foregroundStyle(.white).padding(.horizontal, 26).padding(.vertical, 14).background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(.black.opacity(0.7)))
        }
    }
}
struct GamesBlock: View {
    @ObservedObject private var a = Arcade.shared
    var body: some View {
        Group {
            if a.game != nil, a.game != .snake {
                GameField(arcade: a).gesture(DragGesture(minimumDistance: 0).onChanged { _ in if a.game == .jump { if a.over { a.play(.jump) } else { a.press(true) } } }.onEnded { _ in a.press(false) })
                    .overlay(alignment: .topLeading) { Button { a.stop() } label: { Image(systemName: "chevron.left").font(.system(size: 12, weight: .black)).frame(width: 28, height: 28).background(Circle().fill(.black.opacity(0.4))) }.buttonStyle(.plain).padding(8).accessibilityLabel("Back") }
            } else {
                HStack(spacing: 10) { ForEach(GameKind.allCases) { g in Button { a.play(g) } label: { VStack(spacing: 7) { Image(systemName: g.symbol).font(.system(size: 24, weight: .bold)).frame(height: 30); Text(g.label).font(.system(size: 12.5, weight: .bold)); let b = a.best(g); Text(b > 0 ? (g == .tennis ? "\(b) won" : "Best \(b)") : " ").font(.system(size: 10.5, weight: .semibold)).opacity(0.6) }.frame(maxWidth: .infinity, maxHeight: .infinity).background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.white.opacity(0.1))) }.buttonStyle(PressableButtonStyle()) } }
            }
        }
        .foregroundStyle(.white).onDisappear { if a.game != .snake { a.stop() } }
    }
}
struct GamesPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var pet = PetModel.shared
    var body: some View {
        PageForm(heroHeight: 190) { PetBlock().padding(.horizontal, 30) } content: {
            Section("Notch pet") {
                Toggle("Keep a pet in the notch", isOn: $store.config.fun.pet); TextField("Name", text: $store.config.fun.petName)
            }
            Section("Games") {
                ForEach(GameKind.allCases) { g in HStack(spacing: 14) { Image(systemName: g.symbol).font(.system(size: 19, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 30); VStack(alignment: .leading, spacing: 2) { Text(g.label).fontWeight(.semibold); Text(g.how).font(.caption).foregroundStyle(.secondary) }; Spacer(); Button("Play") { if g != .snake { Stage.show(.games) }; Arcade.shared.play(g) } } }
                HStack(spacing: 14) { Image(systemName: "hand.raised.fingers.spread.fill").font(.system(size: 19, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 30); VStack(alignment: .leading, spacing: 2) { Text("Rock Paper Scissors").fontWeight(.semibold); Text("Your hand in front of the camera.").font(.caption).foregroundStyle(.secondary) }; Spacer(); Button("Play") { Stage.show(.hands) } }
            }
        }
    }
}
