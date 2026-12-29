import AppKit
import SwiftUI
import Vision

/// `--extras-only`: the panels and notch blocks of the newer features, filled with made-up things. Nothing here is real.
enum ExtrasShots {
    static let on = CommandLine.arguments.contains("--extras-only") || CommandLine.arguments.contains("--demo-extras")

    /// A little landscape to draw on, so no real screen or face is ever in a picture.
    static func scene(_ w: Int, _ h: Int, _ hue: Double = 0.07) -> CGImage {
        let v = ZStack(alignment: .bottom) {
            LinearGradient(colors: [Color(hue: hue, saturation: 0.45, brightness: 1), Color(hue: hue + 0.06, saturation: 0.25, brightness: 1)], startPoint: .top, endPoint: .bottom)
            Circle().fill(.white.opacity(0.85)).frame(width: CGFloat(h) * 0.24).offset(x: CGFloat(w) * 0.2, y: -CGFloat(h) * 0.5)
            Ellipse().fill(Color(hue: hue + 0.3, saturation: 0.35, brightness: 0.62)).frame(width: CGFloat(w) * 1.1, height: CGFloat(h) * 0.7).offset(x: -CGFloat(w) * 0.3, y: CGFloat(h) * 0.32)
            Ellipse().fill(Color(hue: hue + 0.33, saturation: 0.45, brightness: 0.45)).frame(width: CGFloat(w) * 1.2, height: CGFloat(h) * 0.6).offset(x: CGFloat(w) * 0.35, y: CGFloat(h) * 0.34)
        }.frame(width: CGFloat(w), height: CGFloat(h)).clipped()
        return MainActor.assumeIsolated { ImageRenderer(content: v).cgImage! }
    }
    /// A drawn person, for the photo booth.
    static func person(_ i: Int) -> CGImage {
        let skin = [Color(red: 0.95, green: 0.78, blue: 0.62), Color(red: 0.62, green: 0.43, blue: 0.3)][i % 2]
        let v = ZStack {
            Color(hue: Double(i) * 0.21, saturation: 0.3, brightness: 0.95)
            Capsule().fill(Color(hue: Double(i) * 0.21 + 0.5, saturation: 0.55, brightness: 0.7)).frame(width: 330, height: 330).offset(y: 270)
            Circle().fill(Color(white: 0.2)).frame(width: 215).offset(y: -22)
            Ellipse().fill(skin).frame(width: 178, height: 210)
            HStack(spacing: 48) { ForEach(0..<2) { k in if i == 2, k == 1 { Capsule().frame(width: 24, height: 5) } else { Circle().frame(width: 17) } } }.foregroundStyle(Color(white: 0.15)).offset(y: -16)
            Circle().trim(from: 0.05, to: 0.45).stroke(Color(white: 0.2), style: StrokeStyle(lineWidth: 8, lineCap: .round)).frame(width: 72).offset(y: 22 + CGFloat(i % 3) * 3).rotationEffect(.degrees(Double(i % 3 - 1) * 5))
        }.frame(width: 640, height: 480).clipped()
        return MainActor.assumeIsolated { ImageRenderer(content: v).cgImage! }
    }
    static func prepare() {
        let s = ConfigStore.shared
        s.config.capture = CaptureConfig(shortcuts: true, toClipboard: true, toFolder: true, colourFormat: .hex, colours: ["#FF7A3D", "#4C7DF0", "#35B36B", "#F2C14E", "#B065E0", "#2A2A32"])
        s.config.keyboard.sounds = true; s.config.keyboard.lights = true; s.config.keyboard.holdQuit = true; s.config.keyboard.showKeys = true; s.config.keyboard.force = true
        s.config.voice.dictation = true; s.config.ambience.levels = ["rain": 0.7, "fire": 0.4, "waves": 0.25]
        s.config.body.drops = true; s.config.body.bumpy = true
        s.config.fingers.squeeze = true; s.config.fingers.wheel = true; s.config.fingers.compass = true
        s.config.fingers.wheelApps = ["/System/Applications/Notes.app", "/System/Applications/Music.app", "/System/Applications/Maps.app", "/System/Applications/Photos.app", "/System/Applications/Calendar.app", "/System/Applications/Mail.app", "/System/Applications/Podcasts.app", "/System/Applications/Weather.app"]
        s.config.tools.lockedApps = ["com.apple.Notes", "com.apple.Photos"]; s.config.tools.lock = true; s.config.tools.dockPreviews = true; s.config.tools.greenButton = true
        s.config.fun.pet = true; s.config.fun.weather = true; s.config.fun.sky = .snow; s.config.prompter.text = "Good morning everyone, and thank you for coming.\n\nToday I want to show you three small things that make a long day at the computer feel lighter.\n\nThe first one is under your fingers."
        BodyLab.shared.demo(); HeadControl.shared.demo(); FaceWatch.shared.demo(38, 1); Drives.shared.demo(); HomeNetwork.shared.demo(); AppTraffic.shared.demo(); PodFinder.shared.demo()
        Uninstaller.shared.demo(); PrivacyCheck.shared.demo(); Tally.shared.demo(); PetModel.shared.demo(.happy); FanMusic.shared.demo("Ode to Joy", 4); AppWheel.shared.load(); 
        var force: [Double] = []; for i in 0..<60 { force.append(34 + 16 * sin(Double(i) * 0.4) + Double(i % 7) * 2) }; TypingForce.shared.demo(force)
        let built = Monitors.Monitor(id: 1, name: "Built-in Display", builtIn: true, brightness: 0.62, volume: nil), one = Monitors.Monitor(id: 2, name: "Desk Monitor", builtIn: false, brightness: 0.45, volume: 0.3)
        Monitors.shared.demo([built, one, Monitors.Monitor(id: 3, name: "Side Monitor", builtIn: false, brightness: 0.7, volume: nil, software: true)])
        Handwriting.shared.demo(Self.hello, "hello"); CodeReader.shared.codes = [FoundCode(text: "WIFI:T:WPA;S:Guest Lounge;P:warm-tea-42;;", kind: "QR"), FoundCode(text: "https://example.com/menu", kind: "QR")]; CodeReader.shared.from = "a picture"
        Scanner.shared.pages = [Scanner.Sheet(raw: paper("Letter")), Scanner.Sheet(raw: paper("Receipt"), ink: .blackAndWhite)]
        let d = FileManager.default.temporaryDirectory.appendingPathComponent("Tactile demo"); try? FileManager.default.createDirectory(at: d, withIntermediateDirectories: true)
        var days: [URL] = []
        for i in 0..<9 { let u = d.appendingPathComponent("2026-12-\(String(format: "%02d", 18 + i)).jpg"); try? NSBitmapImageRep(cgImage: person(i)).representation(using: .jpeg, properties: [:])?.write(to: u); days.append(u) }
        DailyPhoto.shared.demo(days)
        let png = d.appendingPathComponent("Holiday.png"), mov = d.appendingPathComponent("Clip.mov"); try? NSBitmapImageRep(cgImage: scene(900, 600)).representation(using: .png, properties: [:])?.write(to: png); try? Data(count: 9).write(to: mov)
        ConvertModel.shared.demo([png])
        Booth.shared.demo(person(0), [person(0), person(1)], strip: nil, count: 0)
    }
    static func paper(_ t: String) -> CGImage {
        let v = VStack(alignment: .leading, spacing: 13) {
            Text(t).font(.system(size: 34, weight: .bold, design: .serif))
            ForEach(0..<14, id: \.self) { i in Capsule().fill(.black.opacity(0.32)).frame(width: i % 5 == 4 ? 210 : 420 - CGFloat(i * 37 % 60), height: 7) }
        }.padding(44).frame(width: 520, height: 700, alignment: .topLeading).background(.white)
        return MainActor.assumeIsolated { ImageRenderer(content: v).cgImage! }
    }
    static var hello: [[CGPoint]] {
        func loop(_ x: Double) -> [CGPoint] { (0...20).map { let a = Double($0) / 20 * 2 * .pi; return CGPoint(x: x + 0.055 * cos(a), y: 0.6 + 0.11 * sin(a)) } }
        func arch(_ x: Double) -> [CGPoint] { (0...12).map { let a = .pi + Double($0) / 12 * .pi; return CGPoint(x: x + 0.05 + 0.05 * cos(a), y: 0.56 + 0.07 * sin(a)) } + [CGPoint(x: x + 0.1, y: 0.71)] }
        let e: [CGPoint] = (0...20).map { let a = -Double($0) / 20 * 1.7 * .pi; return CGPoint(x: 0.61 + 0.055 * cos(a), y: 0.6 + 0.11 * sin(a)) }
        return [[CGPoint(x: 0.35, y: 0.3), CGPoint(x: 0.35, y: 0.71)], arch(0.35), [CGPoint(x: 0.555, y: 0.6), CGPoint(x: 0.665, y: 0.6)] + e, [CGPoint(x: 0.76, y: 0.3), CGPoint(x: 0.76, y: 0.71)], [CGPoint(x: 0.86, y: 0.3), CGPoint(x: 0.86, y: 0.71)], loop(1.0)]
    }

    static func run(_ dir: URL) {
        let store = ConfigStore.shared, a = Arcade.shared
        func dark(_ v: some View, _ w: CGFloat = 440, _ h: CGFloat = 170) -> AnyView { AnyView(v.frame(width: w, height: h).padding(20).background(.black, in: RoundedRectangle(cornerRadius: 30, style: .continuous)).foregroundStyle(.white).environment(\.colorScheme, .dark)) }
        func page(_ b: NotchBlock, _ w: CGFloat = 470, _ h: CGFloat = 170) -> AnyView { dark(NotchStageView(block: b), w, h) }
        let desk = scene(1440, 900), strip = MainActor.assumeIsolated { ImageRenderer(content: StripView(shots: (0..<4).map(person), caption: "29 December")).nsImage }
        let studio = Studio(desk, scale: 2)
        studio.marks = [Mark(tool: .arrow, a: CGPoint(x: 210, y: 330), b: CGPoint(x: 440, y: 170)), Mark(tool: .box, a: CGPoint(x: 460, y: 90), b: CGPoint(x: 590, y: 220), colour: Dawn.sky), Mark(tool: .blur, a: CGPoint(x: 40, y: 40), b: CGPoint(x: 210, y: 120)), Mark(tool: .number, a: CGPoint(x: 190, y: 345), b: CGPoint(x: 190, y: 345)), Mark(tool: .text, a: CGPoint(x: 90, y: 375), b: CGPoint(x: 90, y: 375), text: "Look at the sun")]
        let wins = Array(SwitcherController.demo().prefix(3))
        var steps: [(String, () -> AnyView)] = [
            ("shot-studio", { AnyView(StudioView(studio: studio).frame(width: 1010, height: 680)) }),
            ("shot-pin", { AnyView(PinView(image: scene(600, 400), over: true).frame(width: 300, height: 200)) }),
            ("shot-ruler", { AnyView(RulerView(tall: false).frame(width: 760, height: 62)) }),
            ("shot-measure", { AnyView(MeasureView(image: blocks(), grid: PixelGrid(blocks())!, scale: 1, at: CGPoint(x: 330, y: 190)).frame(width: 720, height: 420)) }),
            ("prompter", { Prompter.shared.offset = 24; return AnyView(PrompterView(store: store).frame(width: 560, height: 190)) }),
            ("dock-previews", { WindowPreviews.shared.demo(SwitcherController.demoPictures()); DockPreviews.shared.demo(wins); return AnyView(DockPreviewView(model: .shared)) }),
            ("keys-board", { KeyboardExtras.shared.demo([55, 1, 56], []); return AnyView(BoardView(store: store)) }),
            ("keys-board-night", { store.config.keyboard.boardLook = .night; store.config.keyboard.boardTilt = 0; return AnyView(BoardView(store: store)) }),
            ("keys-chips", { KeyboardExtras.shared.demo([], [KeyboardExtras.Chip(keys: ["⌘", "⇧", "4"], plain: false, at: 0), KeyboardExtras.Chip(keys: ["⌘", "C"], plain: false, at: 0)]); return AnyView(ChipsView()) }),
            ("keys-quit", { HoldQuit.shared.demo("Photos", NSWorkspace.shared.icon(forFile: "/System/Applications/Photos.app"), 0.62); return AnyView(HoldQuitView(model: .shared)) }),
            ("dictation", { Dictation.shared.demo("Let's meet at the café on Tuesday", 0.7); return AnyView(DictationView(model: .shared)) }),
            ("handwriting", { AnyView(HandwritingView(model: .shared).frame(width: 420, height: 260)) }),
            ("wheel", { AnyView(AppWheelView(model: .shared).frame(width: 420, height: 420)) }),
            ("bright", { AnyView(HStack(spacing: 24) { ForEach(0..<2) { i in Image(decorative: scene(420, 270), scale: 1).brightness(i == 0 ? -0.22 : 0.1).clipShape(RoundedRectangle(cornerRadius: 14)).overlay(alignment: .bottomLeading) { Text(i == 0 ? "As bright as macOS goes" : "Extra bright").font(.system(size: 13, weight: .bold)).foregroundStyle(.white).padding(10).shadow(radius: 4) } } }) }),
            ("squeeze", { AnyView(SqueezeDots(pattern: [false, true, true, false], ink: .black)) }),
            ("compass", { AnyView(ZStack { RoundedRectangle(cornerRadius: 10).fill(.white).frame(width: 220, height: 170).position(x: 170, y: 150); RoundedRectangle(cornerRadius: 10).fill(.white).frame(width: 220, height: 130).position(x: 420, y: 130); LinesView(lines: [.init(vertical: false, at: 65), .init(vertical: true, at: 310)], screen: CGRect(x: 0, y: 0, width: 600, height: 300)) }.frame(width: 600, height: 300)) }),
            ("air-drawing", { AirDraw.shared.demo([stroke(0), stroke(1)], CGPoint(x: 0.8, y: 0.42)); return AnyView(AirDrawView(model: .shared).frame(width: 640, height: 360)) }),
            ("app-lock", { AppLock.shared.demo(NSRunningApplication.runningApplications(withBundleIdentifier: "com.apple.finder").first); return AnyView(LockView(lock: .shared, main: true).frame(width: 640, height: 400)) }),
            ("wrapped-card", { AnyView(WrappedCard(book: Tally.shared.book, year: "2026").frame(width: 520)) }),
            ("booth-strip", { AnyView(StripView(shots: (0..<4).map(person), caption: "29 December")) }),
            ("notch-booth", { Booth.shared.demo(person(2), [person(0), person(1)], strip: nil, count: 2); return page(.booth) }),
            ("notch-booth-done", { Booth.shared.demo(person(2), [], strip: strip, count: 0); return page(.booth) }),
            ("notch-hands", { HandsGame.shared.demo(); return page(.hands) }),
            ("notch-sounds", { page(.sounds) }), ("notch-convert", { page(.convert) }), ("notch-games", { page(.games) }),
        ]
        for m in [Mood.happy, .eating, .hungry, .dancing, .sleepy, .loved, .hot] { steps.append(("pet-\(m)", { PetModel.shared.demo(m); return page(.pet) })) }
        steps += [("game-jump", { a.demo(.jump); return dark(GameField(arcade: a), 520, 170) }), ("game-tennis", { a.demo(.tennis); return dark(GameField(arcade: a), 520, 170) }), ("game-hockey", { a.demo(.hockey); return dark(GameField(arcade: a), 520, 260) }),
                  ("game-snake", { a.demo(.snake); return AnyView(SnakeView(arcade: a).frame(width: 768, height: 486)) })]
        for k in SkyKind.allCases { steps.append(("sky-\(k)", { AnyView(sky(k)) })) }
        next(0, steps, dir)
    }
    private static func stroke(_ n: Int) -> [CGPoint] { (0...40).map { i in let t = Double(i) / 40; return n == 0 ? CGPoint(x: 0.2 + 0.13 * sin(t * 2 * .pi), y: 0.45 - 0.2 * cos(t * 2 * .pi)) : CGPoint(x: 0.45 + t * 0.35, y: 0.42 + 0.14 * sin(t * 12)) } }
    private static func blocks() -> CGImage {
        let v = ZStack(alignment: .topLeading) { Color(white: 0.97); ForEach(0..<6, id: \.self) { i in RoundedRectangle(cornerRadius: 12).fill([Dawn.tangerine, Dawn.sky, Dawn.amber][i % 3]).frame(width: 180, height: 130).offset(x: 40 + CGFloat(i % 3) * 230, y: 40 + CGFloat(i / 3) * 200) } }.frame(width: 720, height: 420)
        return MainActor.assumeIsolated { ImageRenderer(content: v).cgImage! }
    }
    private static func sky(_ k: SkyKind) -> some View {
        let size = CGSize(width: 900, height: 520), w = [CGRect(x: 90, y: 170, width: 330, height: 220), CGRect(x: 500, y: 260, width: 300, height: 190)]
        var s = SkySim(size: size); s.stand(w.enumerated().map { (UInt32($0.offset + 1), $0.element) }, k); for _ in 0..<1500 { s.step(1 / 30, k, amount: 0.7, piles: true) }
        return ZStack(alignment: .topLeading) {
            Image(decorative: scene(900, 520, 0.58), scale: 1)
            if k == .rain || k == .storm { Color(red: 0.06, green: 0.1, blue: 0.2).opacity(0.62) }
            ForEach(w, id: \.minX) { r in VStack(spacing: 0) { HStack(spacing: 6) { ForEach([Color.red, .yellow, .green], id: \.self) { Circle().fill($0).frame(width: 10) }; Spacer() }.padding(9); Spacer() }.frame(width: r.width, height: r.height).background(.white, in: RoundedRectangle(cornerRadius: 11)).offset(x: r.minX, y: r.minY) }
            if let i = SkyPainter.shared.still(s, k) { Image(decorative: i, scale: 2) }
        }.frame(width: size.width, height: size.height).clipped()
    }
    private static func next(_ n: Int, _ l: [(String, () -> AnyView)], _ dir: URL) {
        guard n < l.count else { exit(0) }
        let v = NSHostingView(rootView: l[n].1().padding(36).background(LinearGradient(colors: [Color(red: 0.98, green: 0.9, blue: 0.82), Color(red: 0.86, green: 0.89, blue: 0.97)], startPoint: .topLeading, endPoint: .bottomTrailing)).tint(Dawn.tangerine))
        v.frame.size = v.fittingSize
        let w = NSWindow(contentRect: v.frame, styleMask: .borderless, backing: .buffered, defer: false)
        w.contentView = v; w.isReleasedWhenClosed = false; w.appearance = NSAppearance(named: .aqua); w.orderFront(nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) { Screenshotter.save(w, dir.appendingPathComponent("\(l[n].0).png"), sharp: true); w.close(); next(n + 1, l, dir) }
    }
}
