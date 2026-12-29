import SwiftUI

/// What the real Mac is doing, for the small one's screen.
struct MacLive: Equatable {
    /// What is connected right now.
    struct Near: Equatable, Identifiable { var symbol: String, title: String, detail: String; var id: String { symbol + title } }
    var near: [Near] = []
    var battery = 72.0, rpm = [2300.0, 2300], cpu = 0.34, memory = 0.6, free = 0.42, freeText = "", angle = 108.0, minutes = 25.0, share = 0.0, timing = false, ring = false, heat = 46.0
}

/// The small Mac's screen: what a place does with the settings as they are, 916 by 595.
struct MacDemo: View {
    let place: Place, c: Config, t: Double, live: MacLive
    /// As wide as the screen it is for.
    var size = CGSize(width: 916, height: 595)
    /// The setting that was just changed, and how many seconds it is on and still stays.
    var moment: MacMoment?, since = 0.0, left = 9.0
    static func size(_ s: CGSize) -> CGSize { let a = s.width / max(s.height, 1); return a > 1.5 ? CGSize(width: (595 * a).rounded(), height: 595) : CGSize(width: 916, height: (916 / max(a, 0.4)).rounded()) }
    /// Moves by itself.
    static func moves(_ p: Place, _ c: Config) -> Bool {
        switch p {
        case .wallpaper, .mouse, .voice, .motion, .games, .fans, .slap, .pad, .fingers, .lid: return true
        case .mixer: return c.mixer.eqOn
        case .haptics: return c.gestures.texture != .off
        case .security: return c.motion.alarmEnabled
        case .keyboard: return c.keyboard.showKeys
        case .focus: return true
        case .calls: return c.ring.motion != .still
        default: return false
        }
    }

    private var dark: Bool { LookBook.shared.dark }
    private var ink: Color { dark ? Dawn.cream : Dawn.ink }

    /// For the pictures in the README: what it does, also when it is off.
    private static let shown = CommandLine.arguments.contains("--readme")
    var body: some View {
        let off = place != .capture && !Self.shown && place.main.map { !$0.get(c) } ?? false // the shortcuts of Capture can be off, the rest of it works
        let act = moment.flatMap { $0.act(c) }, k = act == nil ? 0 : { (x: Double) in x * x * (3 - 2 * x) }(min(max(min(since / 0.28, left / 0.32), 0), 1))
        ZStack {
            back
            Group { shown }.opacity((off ? 0.28 : 1) * (1 - k)).saturation(off ? 0 : 1).scaleEffect(1 - 0.05 * k)
            if let act, let moment, k > 0 { MacMomentView(m: moment, act: act, c: c, t: since, live: live).frame(width: size.width, height: size.height).opacity(k).scaleEffect(0.94 + 0.06 * k, anchor: .top) }
            if off, k < 0.5 { Text("Off").font(.giant(40)).foregroundStyle(.white).padding(.horizontal, 34).padding(.vertical, 14).background(Capsule().fill(.black.opacity(0.72))) }
        }
        .frame(width: size.width, height: size.height).clipped()
    }

    @ViewBuilder private var back: some View {
        if place == .wallpaper, let i = WallPainter.shared.still(c.wallpaper.scene, 687, 446, palette: c.wallpaper.palette, time: Float(20 + t * c.wallpaper.speed)) {
            Image(decorative: i, scale: 1).resizable().overlay(Color.black.opacity(c.wallpaper.dim))
        } else { PageFloor(tint: place.tint == Dawn.ink ? Dawn.tangerine : place.tint) }
    }

    @ViewBuilder private var shown: some View {
        switch place {
        case .notch, .games, .connections, .camera, .calls, .booth: top
        case .windows, .switcher, .capture, .displays, .wallpaper, .launcher, .clipboard: desk
        case .keyboard, .pad, .fingers, .haptics, .mouse: touch
        case .mixer, .voice, .focus, .lid: hear
        case .look, .menuWidgets, .general, .mac, .desk: own
        default: rest
        }
    }

    // MARK: Tactile's own pages

    @ViewBuilder private var own: some View {
        switch place {
        case .mac:
            HStack(spacing: 34) { gauge("cpu.fill", live.cpu, "\(Int(live.cpu * 100))%"); gauge("memorychip.fill", live.memory, "\(Int(live.memory * 100))%"); gauge("battery.75percent", live.battery / 100, "\(Int(live.battery))%") }
        case .menuWidgets:
            VStack(spacing: 0) {
                HStack(spacing: 24) { Text("Tactile").fontWeight(.heavy); Text("File"); Text("Edit"); Spacer(); ForEach(c.menuBar.stats.prefix(4)) { k in stat(k) }; Text("9:41") }.font(.system(size: 19, weight: .semibold)).foregroundStyle(ink).padding(.horizontal, 26).frame(height: 44).background(.white.opacity(dark ? 0.1 : 0.45))
                Spacer()
                HStack(spacing: 26) {
                    card { Image(systemName: "battery.75percent").font(.system(size: 56)).foregroundStyle(Dawn.tangerine); Text("\(Int(live.battery))%").font(.giant(40)) }
                    card { Image(systemName: "timer").font(.system(size: 56)).foregroundStyle(Dawn.amber); Text("25:00").font(.giant(40)) }
                }
                Spacer()
            }
        default: Text("TACTILE").font(.giant(150)).tracking(-5).foregroundStyle(ink)
        }
    }
    private func gauge(_ i: String, _ v: Double, _ t: String) -> some View {
        ZStack { Circle().stroke(ink.opacity(0.13), lineWidth: 24); Circle().trim(from: 0, to: min(max(v, 0.01), 1)).stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 24, lineCap: .round)).rotationEffect(.degrees(-90)); VStack(spacing: 6) { Image(systemName: i).font(.system(size: 34, weight: .bold)); Text(t).font(.giant(42)) }.foregroundStyle(ink) }.frame(width: 220, height: 220)
    }

    // MARK: Around the notch

    @ViewBuilder private var top: some View {
        switch place {
        case .notch:
            NotchMini(form: c.notch.form, finish: c.notch.finish, rich: c.notch.musicActivity ? .music : c.notch.hud ? .volume : .plain).frame(width: 104, height: 76).scaleEffect(x: 4.4 * c.notch.openWidth / 600, y: 4.4, anchor: .top).frame(maxHeight: .infinity, alignment: .top)
        case .games:
            HStack(spacing: 26) {
                Canvas { g, s in PetFace.draw(&g, s, .happy, t) }.frame(width: 132, height: 110)
                VStack(alignment: .leading, spacing: 4) { Text(c.fun.petName).font(.giant(38)); Text("Lives in your notch").font(.system(size: 21, weight: .medium)).opacity(0.65) }
            }
            .foregroundStyle(.white).padding(.horizontal, 44).padding(.top, 34).padding(.bottom, 22).background(UnevenRoundedRectangle(bottomLeadingRadius: 44, bottomTrailingRadius: 44, style: .continuous).fill(.black)).frame(maxHeight: .infinity, alignment: .top)
        case .connections:
            VStack(spacing: 14) {
                ForEach(live.near.prefix(4)) { n in toast(n.symbol, n.title, n.detail) }
                if live.near.isEmpty, c.ports.announce { toast("cable.connector", "Drive plugged in", "USB-C, 10 Gb/s") }
                if live.near.isEmpty, c.bluetooth.connectActivity { toast("airpods.pro", "AirPods connected", "84%") }
                if c.tools.watchWifi { toast("wifi.exclamationmark", "Someone new on your Wi‑Fi", "A phone, just now") }
                if c.network.speedInNotch { toast("arrow.up.arrow.down", "12 MB/s", "Network speed") }
            }
            .padding(.top, 34).frame(maxHeight: .infinity, alignment: .top)
        case .camera:
            HStack(spacing: 22) {
                if c.camera.gestures { gesture("✋", c.camera.palmAction); gesture("✌️", c.camera.peaceAction) }
                if c.face.distance { card { Image(systemName: "eye.fill").font(.system(size: 64)).frame(height: 90); Text("\(Int(c.face.nearest)) cm").font(.giant(34)); Text("Closest").font(.system(size: 19, weight: .medium)).opacity(0.6) } }
                if c.face.behind { card { Image(systemName: "person.2.fill").font(.system(size: 60)).frame(height: 90); Text("Look out").font(.giant(27)); Text("Someone's behind you").font(.system(size: 17, weight: .medium)).opacity(0.6) } }
                if !c.camera.gestures, !c.face.distance, !c.face.behind { Text("Camera off").font(.giant(46)).foregroundStyle(ink) }
            }
        case .calls: ring
        default:
            HStack(spacing: 16) { ForEach(0..<4, id: \.self) { i in portrait(i) } }.padding(22).background(RoundedRectangle(cornerRadius: 10).fill(.white))
                .overlay(alignment: .bottomTrailing) { if c.booth.caption { Text("29 Dec").font(.system(size: 20, weight: .semibold, design: .rounded)).foregroundStyle(.black.opacity(0.6)).padding(.trailing, 26).offset(y: 28) } }.rotationEffect(.degrees(-3))
        }
    }
    private func toast(_ i: String, _ a: String, _ b: String) -> some View {
        HStack(spacing: 18) { Image(systemName: i).font(.system(size: 30, weight: .semibold)).foregroundStyle(Dawn.tangerine).frame(width: 46); Text(a).font(.system(size: 27, weight: .bold)); Spacer(); Text(b).font(.system(size: 22, weight: .medium)).opacity(0.6) }
            .foregroundStyle(.white).padding(.horizontal, 28).frame(width: 580, height: 74).background(Capsule().fill(.black))
    }
    private func gesture(_ i: String, _ a: PadAction) -> some View { card { Text(i).font(.system(size: 78)).frame(height: 90); Image(systemName: a.kind.symbol).font(.system(size: 30, weight: .bold)); Text(a.kind.label).font(.system(size: 20, weight: .bold)).lineLimit(2).multilineTextAlignment(.center) } }
    private func card<V: View>(@ViewBuilder _ v: () -> V) -> some View { VStack(spacing: 12) { v() }.foregroundStyle(.white).padding(18).frame(width: 206, height: 250).background(RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.84))) }
    private func portrait(_ i: Int) -> some View {
        let f = c.booth.filter, grey = f == .mono || f == .noir
        return ZStack {
            LinearGradient(colors: [Dawn.sky, Dawn.amber], startPoint: .top, endPoint: .bottom)
            Image(systemName: ["face.smiling.inverse", "face.dashed.fill", "theatermasks.fill", "heart.fill"][i]).font(.system(size: 84)).foregroundStyle(Dawn.cream)
            if f == .warm { Color.orange.opacity(0.28) }; if f == .instant { Color.yellow.opacity(0.18) }
        }
        .frame(width: 176, height: 230).saturation(grey ? 0 : f == .instant ? 0.7 : 1).contrast(f == .noir ? 1.6 : 1).brightness(c.booth.light ? 0.05 : -0.12)
    }
    @ViewBuilder private var ring: some View {
        let r = c.ring, w = 30 + 70 * r.thickness
        let warm = min(max((r.kelvin - 2700) / 3800, 0), 1), white = Color(red: 1, green: 0.72 + 0.26 * warm, blue: 0.42 + 0.58 * warm)
        let own = Color(nsColor: NSColor(Tone(hex: r.colour).map { Color(red: Double($0.r), green: Double($0.g), blue: Double($0.b)) } ?? .pink)), other = Color(nsColor: NSColor(Tone(hex: r.second).map { Color(red: Double($0.r), green: Double($0.g), blue: Double($0.b)) } ?? .blue))
        let paint: AnyShapeStyle = switch r.tone { case .white: AnyShapeStyle(white); case .colour: AnyShapeStyle(own); case .two: AnyShapeStyle(LinearGradient(colors: [own, other], startPoint: .leading, endPoint: .trailing)); case .rainbow: AnyShapeStyle(AngularGradient(colors: [.red, .orange, .yellow, .green, .cyan, .blue, .purple, .red], center: .center)) }
        ZStack {
            Color.black.opacity(0.45 + 0.45 * r.dim)
            Group {
                switch r.shape {
                case .edge: RoundedRectangle(cornerRadius: 40 + 160 * r.corners, style: .continuous).strokeBorder(paint, lineWidth: w)
                case .circle: Circle().strokeBorder(paint, lineWidth: w).frame(width: 540)
                case .heart: Image(systemName: "heart").resizable().scaledToFit().fontWeight(.black).foregroundStyle(paint).frame(height: 460)
                case .star: Image(systemName: "star").resizable().scaledToFit().fontWeight(.black).foregroundStyle(paint).frame(height: 480)
                case .sides: HStack { Capsule().fill(paint).frame(width: w * 1.5); Spacer(); Capsule().fill(paint).frame(width: w * 1.5) }.padding(20)
                }
            }
            .scaleEffect(r.shape == .edge || r.shape == .sides ? 0.35 + 0.65 * min(r.size / 0.94, 1) : 0.6 + 0.5 * r.size).rotationEffect(.degrees(r.motion == .turn && r.shape != .edge ? t * 40 : 0)).hueRotation(.degrees(r.motion == .turn && r.tone != .white ? t * 60 : 0)).blur(radius: 16 * r.softness)
            .opacity((0.25 + 0.75 * r.level) * (r.motion == .breathe ? 0.65 + 0.35 * sin(t * 1.6) : 1)).shadow(color: .white.opacity(0.5 * r.level), radius: 34)
            Text(live.ring ? "On" : "Off").font(.giant(38)).foregroundStyle(.white.opacity(0.85))
        }
    }

    // MARK: The desktop

    @ViewBuilder private var desk: some View {
        switch place {
        case .windows:
            let g = c.windows.gap * 1.6
            HStack(spacing: g) { window("Notes", Dawn.amber); VStack(spacing: g) { window("Mail", Dawn.sky); window("Music", Dawn.tangerine) } }.padding(g).padding(.top, 26).padding(.bottom, c.tools.dockPreviews ? 0 : 0)
                .overlay(alignment: .bottom) { if c.tools.dockPreviews { VStack(spacing: 10) { HStack(spacing: 12) { ForEach(0..<2, id: \.self) { _ in RoundedRectangle(cornerRadius: 9).fill(.white).frame(width: 128, height: 84).overlay(alignment: .top) { bar(9) } } }.padding(12).background(RoundedRectangle(cornerRadius: 18).fill(.black.opacity(0.8))); dock }.padding(.bottom, 12) } }
        case .switcher:
            VStack(spacing: 22) {
                HStack(spacing: 18) {
                    ForEach(0..<(c.switcher.minimized ? 4 : 3), id: \.self) { i in
                        VStack(spacing: 12) {
                            if c.switcher.previews { RoundedRectangle(cornerRadius: 10).fill(.white).frame(width: 164, height: 112).overlay(alignment: .top) { bar(11) }.overlay { lines([Dawn.sky, Dawn.amber, Dawn.tangerine, Dawn.sky][i]).padding(20).padding(.top, 14) }.opacity(i == 3 ? 0.55 : 1) }
                            else { Image(systemName: ["note.text", "envelope.fill", "music.note", "photo.fill"][i]).font(.system(size: 46, weight: .bold)).foregroundStyle(.white).frame(width: 96, height: 96).background(RoundedRectangle(cornerRadius: 24).fill([Dawn.amber, Dawn.sky, Dawn.tangerine, Dawn.deep][i])) }
                            Text(["Notes", "Mail", "Music", "Photos"][i]).font(.system(size: 21, weight: .bold))
                        }
                        .padding(14).background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(.white.opacity(i == 1 ? 0.24 : 0)))
                    }
                }
                Text(c.switcher.key == .none ? "No shortcut" : "Hold \(c.switcher.key.label)").font(.system(size: 20, weight: .semibold)).opacity(0.65)
            }
            .foregroundStyle(.white).padding(26).background(RoundedRectangle(cornerRadius: 40, style: .continuous).fill(.black.opacity(0.82)))
        case .capture:
            ZStack {
                window("Photos", Dawn.sky).padding(70)
                RoundedRectangle(cornerRadius: 4).strokeBorder(.white, style: StrokeStyle(lineWidth: 5, dash: [16, 10])).background(Dawn.amber.opacity(0.22)).frame(width: 440, height: 270)
                HStack(spacing: 14) { if c.capture.toClipboard { tag("doc.on.clipboard.fill", "Copied") }; if c.capture.toFolder { tag("folder.fill", "Saved in Pictures") } }.offset(y: 190)
            }
        case .displays:
            HStack(spacing: 40) {
                window("Reading", Dawn.amber, night: c.light.autoDark).frame(width: 420, height: 300)
                VStack(alignment: .leading, spacing: 18) { tag(c.light.autoDark ? "moon.stars.fill" : "sun.max.fill", c.light.autoDark ? "Dark below \(Int(c.light.darkLux)) lux" : "Always the same"); if c.monitors.keys { tag("display.2", c.monitors.together ? "Keys dim every monitor" : "Keys dim this monitor") } }
            }
        case .wallpaper: if c.fun.weather { sky }
        case .launcher:
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 18) { Image(systemName: "magnifyingglass").font(.system(size: 32, weight: .bold)).opacity(0.6); Text("mus").font(.system(size: 40, weight: .semibold)); Spacer(); Text(c.launcher.hotKey == .none ? "" : c.launcher.hotKey.label).font(.system(size: 20, weight: .bold)).lineLimit(1).opacity(0.5) }.padding(26)
                Rectangle().fill(.white.opacity(0.14)).frame(height: 2)
                VStack(spacing: 6) { result("music.note", "Music", "App", true); result("play.fill", "Play music", "Action", false); if c.launcher.files { result("doc.fill", "Museum tickets.pdf", "Documents", false) } }.padding(14)
            }
            .foregroundStyle(.white).frame(width: 640).background(RoundedRectangle(cornerRadius: 36, style: .continuous).fill(.black.opacity(0.84)))
        default:
            VStack(alignment: .leading, spacing: 8) {
                HStack { Text("Clipboard").font(.giant(27)); Spacer(); Text("\(Int(c.clipboard.maxItems)) items").font(.system(size: 20, weight: .semibold)).opacity(0.55) }.padding(.horizontal, 12).padding(.bottom, 6)
                result("text.alignleft", "See you at eight?", c.clipboard.pasteOnPick ? "↩ pastes" : "↩ copies", true); result("link", "tactile.app", "Link", false)
                if c.clipboard.keepImages { HStack(spacing: 18) { RoundedRectangle(cornerRadius: 10).fill(LinearGradient(colors: [Dawn.sky, Dawn.amber], startPoint: .top, endPoint: .bottom)).frame(width: 92, height: 60); Text("Picture").font(.system(size: 25, weight: .semibold)) }.padding(.horizontal, 14).padding(.vertical, 6) }
                if c.clipboard.keepFiles { result("doc.fill", "Plan.pdf", "File", false) }
            }
            .foregroundStyle(.white).padding(20).frame(width: 560).background(RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.84)))
        }
    }
    private func result(_ i: String, _ a: String, _ b: String, _ on: Bool) -> some View {
        HStack(spacing: 18) { Image(systemName: i).font(.system(size: 24, weight: .bold)).frame(width: 40); Text(a).font(.system(size: 26, weight: .semibold)); Spacer(); Text(b).font(.system(size: 19, weight: .medium)).opacity(0.6) }
            .foregroundStyle(on ? Dawn.mark : .white).padding(.horizontal, 16).frame(height: 62).background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(on ? Dawn.tangerine : .clear))
    }
    private func tag(_ i: String, _ t: String) -> some View { HStack(spacing: 12) { Image(systemName: i).foregroundStyle(Dawn.amber); Text(t) }.font(.system(size: 25, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 24).frame(height: 62).background(Capsule().fill(.black.opacity(0.84))) }
    private func bar(_ s: CGFloat) -> some View { HStack(spacing: s * 0.6) { ForEach([Color.red, .yellow, .green], id: \.self) { Circle().fill($0).frame(width: s, height: s) }; Spacer() }.padding(s) }
    private func lines(_ tint: Color, _ on: Color = .black) -> some View { VStack(alignment: .leading, spacing: 11) { Capsule().fill(tint).frame(width: 90, height: 14); ForEach([1.0, 0.85, 0.6], id: \.self) { w in Capsule().fill(on.opacity(0.14)).frame(height: 9).scaleEffect(x: w, anchor: .leading) }; Spacer(minLength: 0) } }
    private func window(_ name: String, _ tint: Color, night: Bool = false) -> some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous).fill(night ? Color(white: 0.12) : .white).overlay(alignment: .top) { bar(15) }
            .overlay { lines(tint, night ? .white : .black).padding(28).padding(.top, 30) }.shadow(color: .black.opacity(0.18), radius: 14, y: 6)
    }
    private var dock: some View { HStack(spacing: 10) { ForEach([Place.launcher, .switcher, .mixer, .clipboard, .capture, .stats]) { p in Image(systemName: p.symbol).font(.system(size: 20, weight: .bold)).foregroundStyle(Dawn.on(p.tint)).frame(width: 46, height: 46).background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(p.tint)) } }.padding(10).background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(.white.opacity(0.4))) }
    var sky: some View {
        let k = c.fun.sky
        return Canvas { g, s in
            for i in 0..<Int(30 + 90 * c.fun.skyAmount) {
                let a = Double((i &* 7919) % 1000) / 1000, b = Double((i &* 104729) % 1000) / 1000, fast = k == .rain || k == .storm ? 1.5 : 0.22
                let y = ((b + t * fast * (0.7 + a * 0.6)).truncatingRemainder(dividingBy: 1)) * (s.height + 60) - 30, x = a * s.width + (fast > 1 ? 0 : sin(t * 1.4 + a * 9) * 26)
                switch k {
                case .rain, .storm: var p = Path(); p.move(to: CGPoint(x: x, y: y)); p.addLine(to: CGPoint(x: x - 5, y: y + 30)); g.stroke(p, with: .color(.white.opacity(0.65)), lineWidth: 3)
                case .snow: g.fill(Path(ellipseIn: CGRect(x: x, y: y, width: 6 + a * 9, height: 6 + a * 9)), with: .color(.white.opacity(0.9)))
                default: var h = g; h.translateBy(x: x, y: y); h.rotate(by: .degrees(t * 60 + a * 360)); h.fill(Path(ellipseIn: CGRect(x: -11, y: -6, width: 22, height: 12)), with: .color(k == .petals ? Color(red: 1, green: 0.7, blue: 0.8) : Dawn.tangerine))
                }
            }
        }
    }

    // MARK: Keys and trackpad

    @ViewBuilder private var touch: some View {
        switch place {
        case .keyboard:
            VStack(spacing: 30) {
                if c.keyboard.showKeys { let k = ["⌘ K", "⇧ ⌘ 4", "⌥ Space", "⌘ Z"][Int(t / 1.4) % 4]; HStack(spacing: 16) { ForEach(k.split(separator: " ").map(String.init), id: \.self) { s in Text(s).font(.system(size: 62, weight: .bold)).foregroundStyle(.white).padding(.horizontal, 30).frame(height: 120).background(RoundedRectangle(cornerRadius: 28, style: .continuous).fill(.black.opacity(0.84))) } } }
                HStack(spacing: 16) { if c.keyboard.sounds { tag("speaker.wave.2.fill", c.keyboard.pack.label) }; if c.keyboard.lights { tag("light.max", c.keyboard.lightStyle.label) }; if c.keyboard.holdQuit { tag("hand.tap.fill", "Hold ⌘Q") } }
                if !c.keyboard.showKeys, !c.keyboard.sounds, !c.keyboard.lights, !c.keyboard.holdQuit { Text("Just a keyboard").font(.giant(46)).foregroundStyle(ink) }
            }
        case .pad: pad
        case .fingers:
            ZStack {
                if c.fingers.wheel { ForEach(0..<6, id: \.self) { i in let a = Double(i) * .pi / 3 - .pi / 2, on = Int(t) % 6 == i; Image(systemName: ["safari.fill", "envelope.fill", "music.note", "photo.fill", "calendar", "note.text"][i]).font(.system(size: 42, weight: .bold)).foregroundStyle(on ? Dawn.mark : .white).frame(width: 96, height: 96).background(Circle().fill(on ? Dawn.tangerine : .black.opacity(0.84))).offset(x: cos(a) * 170, y: sin(a) * 170) } }
                if c.fingers.squeeze { tag("hand.pinch.fill", c.fingers.squeezeAction.kind.label) } else if c.fingers.compass { tag("ruler.fill", "Edges you can feel") } else if !c.fingers.wheel { Text("No tricks yet").font(.giant(46)).foregroundStyle(ink) }
            }
        case .haptics:
            VStack(spacing: 20) {
                TextureSwatch(texture: c.gestures.texture).foregroundStyle(ink.opacity(0.35 + 0.65 * c.gestures.textureStrength)).frame(width: 200, height: 78).scaleEffect(3.1).frame(width: 640, height: 250)
                Text(c.gestures.texture == .off ? "No texture" : c.gestures.texture.label).font(.giant(50)).foregroundStyle(ink)
            }
        default:
            let back = c.mouse.wheelReverseVertical, fast = c.mouse.wheelMode == .lines ? c.mouse.wheelLines / 3 : 1.0, raw = t * 90 * fast, y = c.mouse.wheelMode == .smooth ? raw : (raw / 40).rounded(.down) * 40, off = y.truncatingRemainder(dividingBy: 200) * (back ? 1 : -1)
            HStack(spacing: 46) {
                RoundedRectangle(cornerRadius: 18, style: .continuous).fill(.white).frame(width: 480, height: 420).overlay { VStack(spacing: 24) { ForEach(0..<9, id: \.self) { i in lines([Dawn.tangerine, Dawn.sky][i % 2]).frame(height: 76) } }.padding(28).offset(y: off) }.clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                VStack(spacing: 16) { Image(systemName: back ? "arrow.down" : "arrow.up").font(.system(size: 80, weight: .black)).foregroundStyle(ink); Text(c.mouse.wheelMode.label).font(.system(size: 24, weight: .bold)).foregroundStyle(ink).multilineTextAlignment(.center).frame(width: 210) }
            }
        }
    }
    private var pad: some View {
        let on = Int(t / 0.9) % max(c.columns * c.rows, 1)
        return HStack(spacing: 14) {
            edge(c.leftEdge)
            VStack(spacing: 10) { ForEach(0..<max(c.rows, 1), id: \.self) { r in HStack(spacing: 10) { ForEach(0..<max(c.columns, 1), id: \.self) { k in
                let i = r * c.columns + k, a = c.buttons.indices.contains(i) ? c.buttons[i] : PadAction(.none)
                VStack(spacing: 8) { Image(systemName: a.kind.symbol).font(.system(size: 28, weight: .bold)); Text(a.displayName).font(.system(size: 15, weight: .semibold)).lineLimit(1).minimumScaleFactor(0.6) }
                    .foregroundStyle(i == on ? Dawn.mark : .white).padding(6).frame(maxWidth: .infinity, maxHeight: .infinity).background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(i == on ? Dawn.tangerine : .white.opacity(0.13)))
            } } } }
            edge(c.rightEdge)
        }
        .padding(16).frame(width: 540, height: 330).background(RoundedRectangle(cornerRadius: 38, style: .continuous).fill(.black.opacity(0.86))).scaleEffect(c.hudScale * 0.95, anchor: c.hudPosition == .bottom ? .bottom : .center)
        .frame(maxHeight: .infinity, alignment: c.hudPosition == .bottom ? .bottom : .center).padding(.bottom, c.hudPosition == .bottom ? 24 : 0)
    }
    private func edge(_ e: EdgeFunction) -> some View { ZStack(alignment: .bottom) { Capsule().fill(.white.opacity(0.13)); Capsule().fill(Dawn.tangerine).frame(height: 130 + 50 * sin(t * 0.9)); Image(systemName: e.symbol).font(.system(size: 20, weight: .bold)).foregroundStyle(.white).padding(.bottom, 14) }.frame(width: 46) }

    // MARK: Sound and lid

    @ViewBuilder private var hear: some View {
        switch place {
        case .mixer:
            HStack(alignment: .center, spacing: 20) {
                ForEach(c.mixer.gains.indices, id: \.self) { i in
                    let g = c.mixer.gains[i], beat = c.mixer.eqOn ? 0.5 + 0.5 * sin(t * (3 + Double(i % 4)) + Double(i) * 1.7) : 0.4
                    RoundedRectangle(cornerRadius: 16, style: .continuous).fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)).frame(width: 46, height: max(30, 190 + g * 15 + beat * (60 + g * 4)))
                }
            }
            .frame(width: 800, height: 420).background(RoundedRectangle(cornerRadius: 44, style: .continuous).fill(.black.opacity(0.84)))
        case .voice:
            VStack(spacing: 34) {
                HStack(spacing: 11) { ForEach(0..<28, id: \.self) { i in let a = abs(sin(t * 5 + Double(i) * (c.voice.changer ? 0.35 + Double(VoiceEffect.allCases.firstIndex(of: c.voice.effect) ?? 0) * 0.28 : 0.5))) ; Capsule().fill(c.voice.changer ? Dawn.tangerine : ink).frame(width: 13, height: 20 + a * (60 + 160 * (c.voice.changer ? c.voice.amount : 0.4))) } }.frame(height: 240)
                HStack(spacing: 16) { if c.voice.changer { tag("waveform.and.mic", c.voice.effect.label) }; if c.voice.dictation { tag("text.cursor", String("Hello, how are you?".prefix(Int(t * 7) % 26))) }; if c.audio.micEnabled { tag("hands.clap.fill", c.audio.clapAction.kind.label) } }.frame(height: 62)
            }
        case .focus:
            HStack(spacing: 60) {
                ZStack {
                    Circle().stroke(ink.opacity(0.13), lineWidth: 34); Circle().trim(from: 0, to: live.timing ? max(1 - live.share, 0.01) : 1).stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 34, lineCap: .round)).rotationEffect(.degrees(-90))
                    VStack(spacing: 0) { Text(live.timing ? String(format: "%d:%02d", Int(live.minutes * 60) / 60, Int(live.minutes * 60) % 60) : "25:00").font(.giant(74)).monospacedDigit(); Text(live.timing ? "to go" : "ready").font(.system(size: 24, weight: .semibold)).opacity(0.6) }.foregroundStyle(ink)
                }
                .frame(width: 380, height: 380)
                if c.ambience.on { VStack(alignment: .leading, spacing: 18) { ForEach([AmbientSound.rain, .fire, .waves, .cafe]) { s in let v = c.ambience.levels[s.rawValue] ?? 0; HStack(spacing: 16) { Image(systemName: s.symbol).font(.system(size: 30, weight: .bold)).frame(width: 44); Capsule().fill(ink.opacity(0.14)).frame(width: 170, height: 14).overlay(alignment: .leading) { Capsule().fill(Dawn.tangerine).frame(width: 170 * v * (0.9 + 0.1 * sin(t * 6))) } }.foregroundStyle(ink).opacity(v > 0.01 ? 1 : 0.35) } } }
            }
        default:
            VStack(spacing: 6) {
                if c.hinge.angleOverlay { VStack(spacing: 0) { Text("\(Int(live.angle))°").font(.giant(150)).monospacedDigit(); Text("Lid").font(.system(size: 28, weight: .bold)).opacity(0.6) }.foregroundStyle(.white).padding(.horizontal, 70).padding(.vertical, 26).background(RoundedRectangle(cornerRadius: 60, style: .continuous).fill(.black.opacity(0.84))) } else { Text("TACTILE").font(.giant(140)).tracking(-5).foregroundStyle(ink) }
                HStack(spacing: 14) { if c.hinge.creak { tag("door.left.hand.open", "Creak") }; if c.hinge.pauseMediaOnClose { tag("pause.fill", "Pauses music") }; if c.awake.closedLid { tag("cup.and.saucer.fill", "Works when shut") } }.padding(.top, 20)
            }
        }
    }

    // MARK: The rest

    @ViewBuilder private var rest: some View {
        switch place {
        case .slap:
            let beat = (t + 1.1).truncatingRemainder(dividingBy: 2.4), hit = exp(-beat * 3)
            ZStack {
                ForEach(0..<3, id: \.self) { i in Circle().stroke(Dawn.tangerine.opacity(max(0, 0.8 - beat * 0.7 - Double(i) * 0.15)), lineWidth: 12).frame(width: 220 + beat * 320 + Double(i) * 90) }
                Image(systemName: "hand.raised.fill").font(.system(size: 170)).foregroundStyle(ink).scaleEffect(1 + hit * 0.25)
                HStack(spacing: 14) { tag("speaker.wave.2.fill", c.slap.sound.label); if c.slap.double.kind != .none { tag(c.slap.double.kind.symbol, "2× \(c.slap.double.kind.label)") } }.offset(y: 220)
            }
        case .motion:
            let a = sin(t * 0.9), off = c.motion.tiltScroll ? a * 90 * c.motion.tiltSensitivity : 0
            HStack(spacing: 50) {
                RoundedRectangle(cornerRadius: 18, style: .continuous).fill(.white).frame(width: 440, height: 420).overlay { VStack(spacing: 24) { ForEach(0..<11, id: \.self) { i in lines([Dawn.tangerine, Dawn.sky][i % 2]).frame(height: 76) } }.padding(28).offset(y: off) }.clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                if c.motion.lidDial { ZStack { Circle().stroke(ink.opacity(0.14), lineWidth: 26); Circle().trim(from: 0, to: 0.5 + a * 0.4).stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 26, lineCap: .round)).rotationEffect(.degrees(-90)); Image(systemName: c.motion.lidDialFunction.symbol).font(.system(size: 64, weight: .bold)).foregroundStyle(ink) }.frame(width: 230, height: 230) }
            }
        case .security:
            ZStack {
                if c.motion.alarmEnabled { Rectangle().strokeBorder(Color.red.opacity(0.45 + 0.45 * sin(t * 5)), lineWidth: 46) }
                VStack(spacing: 24) {
                    Image(systemName: c.motion.alarmEnabled ? "lock.shield.fill" : "lock.open.fill").font(.system(size: 150)).foregroundStyle(ink)
                    HStack(spacing: 14) { if c.motion.alarmEnabled { tag("light.beacon.max.fill", "Alarm") }; if c.camera.presence { tag("figure.walk", c.camera.awayAction.label) }; if c.tools.lock { tag("app.badge.checkmark.fill", "App lock") } }
                }
            }
        case .wrapped:
            HStack(spacing: 24) { ForEach([("trophy.fill", "First slap"), ("flame.fill", "7 days"), ("moon.stars.fill", "Night owl")], id: \.0) { i, n in card { Image(systemName: i).font(.system(size: 80)).foregroundStyle(Dawn.amber).frame(height: 110); Text(n).font(.giant(26)) } } }
        case .storage:
            HStack(spacing: 60) {
                ZStack { Circle().stroke(ink.opacity(0.13), lineWidth: 46); Circle().trim(from: 0, to: 1 - live.free).stroke(Dawn.tangerine, lineWidth: 46).rotationEffect(.degrees(-90)); VStack(spacing: 0) { Text(live.freeText).font(.giant(50)).lineLimit(1).minimumScaleFactor(0.5); Text("free").font(.system(size: 26, weight: .semibold)).opacity(0.6) }.foregroundStyle(ink).padding(60) }.frame(width: 360, height: 360)
                VStack(alignment: .leading, spacing: 18) { if c.tools.ejectOnLid { tag("eject.fill", "Ejects with the lid") }; if c.tools.ejectOnSleep { tag("moon.zzz.fill", "Ejects before sleep") }; if c.disks.notchLED { tag("internaldrive.fill", "Disk light") } }
            }
        case .battery:
            VStack(spacing: 30) {
                HStack(alignment: .firstTextBaseline, spacing: 4) { Text("\(Int(live.battery))").font(.giant(150)).monospacedDigit(); Text("%").font(.giant(60)) }.foregroundStyle(ink)
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.black.opacity(0.84))
                    RoundedRectangle(cornerRadius: 26, style: .continuous).fill(LinearGradient(colors: [Dawn.tangerine, Dawn.amber], startPoint: .leading, endPoint: .trailing)).frame(width: 684 * live.battery / 100).padding(8)
                    if c.charge.enabled { Rectangle().fill(.white).frame(width: 7, height: 150).offset(x: 8 + 684 * c.charge.limit / 100).overlay(alignment: .topLeading) { Text("\(Int(c.charge.limit))").font(.giant(27)).foregroundStyle(.black).padding(.horizontal, 14).background(Capsule().fill(.white)).fixedSize().offset(x: 684 * c.charge.limit / 100 - 20, y: -32) } }
                }
                .frame(width: 700, height: 130)
            }
        case .fans:
            HStack(spacing: 70) { ForEach(0..<max(min(live.rpm.count, 2), 1), id: \.self) { i in let r = live.rpm.indices.contains(i) ? live.rpm[i] : 0; VStack(spacing: 18) { Image(systemName: "fan.fill").font(.system(size: 210)).foregroundStyle(ink).rotationEffect(.degrees(t * 90 * MacDemo.spin(c))); Text(r < 1 ? "Off" : "\(Int(r)) rpm").font(.giant(42)).monospacedDigit().foregroundStyle(ink) } } }
        case .stats:
            VStack(spacing: 60) {
                HStack(spacing: 22) { Spacer(); ForEach(c.menuBar.stats) { k in stat(k) }; if c.menuBar.stats.isEmpty { Text("Nothing in the menu bar").opacity(0.6) }; Text("9:41").fontWeight(.bold) }.font(.system(size: 21, weight: .semibold)).foregroundStyle(.white).padding(.horizontal, 26).frame(height: 54).background(.black.opacity(0.8)).lineLimit(1)
                HStack(spacing: 46) { dial("CPU", live.cpu, Dawn.tangerine); dial("Memory", live.memory, Dawn.amber); dial("Heat", live.heat / 100, Dawn.sky) }
                Spacer()
            }
        default:
            HStack(spacing: 34) {
                card { Image(systemName: "photo.fill").font(.system(size: 80)).foregroundStyle(Dawn.sky).frame(height: 110); Text("Holiday.heic").font(.system(size: 22, weight: .bold)) }
                Image(systemName: "arrow.right").font(.system(size: 60, weight: .black)).foregroundStyle(ink)
                card { Image(systemName: "photo.fill").font(.system(size: 80)).foregroundStyle(Dawn.amber).frame(height: 110).blur(radius: (1 - c.tools.convertQuality) * 6); Text("Holiday.jpg").font(.system(size: 22, weight: .bold)); Text(String(format: "%.1f MB", 0.6 + 3.8 * c.tools.convertQuality)).font(.system(size: 20, weight: .medium)).opacity(0.6) }
            }
        }
    }
    private func dial(_ n: String, _ v: Double, _ k: Color) -> some View { ZStack { Circle().stroke(ink.opacity(0.13), lineWidth: 26); Circle().trim(from: 0, to: min(max(v, 0.01), 1)).stroke(k, style: StrokeStyle(lineWidth: 26, lineCap: .round)).rotationEffect(.degrees(-90)); VStack(spacing: 0) { Text("\(Int(v * 100))").font(.giant(52)).monospacedDigit(); Text(n).font(.system(size: 20, weight: .bold)).opacity(0.6) }.foregroundStyle(ink) }.frame(width: 210, height: 210) }
    @ViewBuilder private func stat(_ k: StatKind) -> some View {
        let v: Double = k == .cpu ? live.cpu : k == .memory ? live.memory : k == .temperature ? live.heat / 100 : 0.45, tint: Color = c.menuBar.colour == .mono ? .white : c.menuBar.colour == .main ? Dawn.tangerine : v > 0.7 ? .red : v > 0.4 ? .yellow : .green
        HStack(spacing: 7) {
            switch c.menuBar.style {
            case .text: Text("\(k.label.prefix(3).uppercased()) \(Int(v * 100))")
            case .icon: Image(systemName: k.symbol); Text("\(Int(v * 100))")
            case .graph: HStack(alignment: .bottom, spacing: 3) { ForEach(0..<7, id: \.self) { i in Rectangle().fill(tint).frame(width: 5, height: 8 + 22 * abs(sin(Double(i) * 1.3 + v * 4))) } }
            case .bar: ZStack(alignment: .bottom) { RoundedRectangle(cornerRadius: 3).fill(.white.opacity(0.25)); RoundedRectangle(cornerRadius: 3).fill(tint).frame(height: 30 * v) }.frame(width: 13, height: 30)
            case .ring: ZStack { Circle().stroke(.white.opacity(0.25), lineWidth: 5); Circle().trim(from: 0, to: v).stroke(tint, lineWidth: 5).rotationEffect(.degrees(-90)) }.frame(width: 25, height: 25)
            }
        }
        .foregroundStyle(tint)
    }
    /// How fast the small fans turn.
    static func spin(_ c: Config) -> Double { switch c.fans.mode { case .auto: return 2; case .curve: return 3; case .steady: return 0.8 + 9 * c.fans.steady; case .full: return 11 } }
}
