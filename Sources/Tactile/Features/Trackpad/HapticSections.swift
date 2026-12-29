import SwiftUI

/// Everything about how the trackpad feels, for the Haptics page.
struct HapticSections: View {
    @ObservedObject var store: ConfigStore
    @State private var drawing = 0

    var body: some View {
        let c = store.config.gestures
        Section {
            Toggle("Feel gestures, clicks and textures", isOn: $store.config.gestures.enabled)
        }
        if c.enabled {
            Section {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 128), spacing: 10)], spacing: 10) { ForEach(HapticTexture.allCases) { t in texture(t).tryOn { $0.gestures.texture = t } } }.padding(.vertical, 6)
                if c.texture != .off {
                    SliderRow(title: "Strength", value: $store.config.gestures.textureStrength, range: 0...1) { "\(Int($0 * 100))%" }
                    SliderRow(title: c.texture.beat == nil ? "Spacing" : "Pace", value: $store.config.gestures.textureSpacing, range: 0.4...2) { String(format: "%.1f×", $0) }
                    Toggle("Also while scrolling with two fingers", isOn: $store.config.gestures.textureTwoFingers)
                }
            } header: { Text("Texture while you move") }
            events("Trackpad", HapticEvent.pad)
            Section("Gestures") {
                ForEach(HapticEvent.gestures) { row($0) }
                if c[.scroll] != .off { SliderRow(title: "Scroll tick spacing", value: $store.config.gestures.scrollTickSpacing, range: 0.03...0.2) { "\(Int($0 * 100))% of the pad" } }
                SliderRow(title: "Swipe before it taps", value: $store.config.gestures.swipeDistance, range: 0.06...0.35) { "\(Int($0 * 100))% of the pad" }
            }
            events("Your Mac", HapticEvent.mac)
        }
        events("Tactile's tools", HapticEvent.tactile)
        maker
    }

    private func events(_ title: String, _ list: [HapticEvent]) -> some View { Section(title) { ForEach(list) { row($0) } } }

    private func row(_ e: HapticEvent) -> some View {
        let p = store.config.gestures[e]
        return LabeledContent {
            HStack(spacing: 10) {
                PulseStrip(pulses: p.pulses(store.config.gestures.mine)).frame(width: 120, height: 20)
                Picker(e.label, selection: Binding(get: { p }, set: { store.config.gestures[e] = $0; Haptics.play($0) })) {
                    Text("None").tag(HapticPattern.off)
                    ForEach(HapticPattern.groups, id: \.0) { g in Section(g.0) { ForEach(g.1) { Text($0.label).tag($0) } } }
                }
                .labelsHidden().frame(width: 140)
                play(p)
            }
        } label: { Label(e.label, systemImage: e.symbol) }
    }

    private func play(_ p: HapticPattern) -> some View {
        Button { Haptics.play(p) } label: { Image(systemName: "play.fill") }.buttonStyle(.borderless).disabled(p == .off).help("Rest a finger on the trackpad to feel it").accessibilityLabel("Play \(p.label)")
    }

    private func texture(_ t: HapticTexture) -> some View {
        let on = store.config.gestures.texture == t
        return Button { store.config.gestures.texture = t } label: {
            VStack(alignment: .leading, spacing: 6) {
                TextureSwatch(texture: t).frame(height: 44).foregroundStyle(on ? Dawn.on(Dawn.tangerine) : Dawn.text)
                Text(t.label).font(.system(size: 12, weight: .bold)).lineLimit(1)
                Text(t.blurb).font(.system(size: 10.5)).opacity(0.7).lineLimit(2, reservesSpace: true).multilineTextAlignment(.leading)
            }
            .padding(10).frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(on ? Dawn.on(Dawn.tangerine) : Dawn.text)
            .background(RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(on ? Dawn.tangerine : Dawn.text.opacity(0.06)))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).accessibilityAddTraits(on ? .isSelected : [])
    }

    // MARK: Draw your own

    private var maker: some View {
        Section {
            Picker("Pattern", selection: $drawing) { ForEach(0..<3) { Text("Mine \($0 + 1)").tag($0) } }.pickerStyle(.segmented)
            HStack(spacing: 5) {
                ForEach(0..<16, id: \.self) { i in
                    let v = step(i)
                    Button { set(i, (v + 1) % 4) } label: {
                        ZStack(alignment: .bottom) {
                            RoundedRectangle(cornerRadius: corner(6), style: .continuous).fill(Dawn.text.opacity(i % 4 == 0 ? 0.13 : 0.07))
                            RoundedRectangle(cornerRadius: corner(6), style: .continuous).fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)).frame(height: 54 * Double(v) / 3)
                        }
                        .frame(maxWidth: .infinity).frame(height: 54).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain).accessibilityLabel("Step \(i + 1)").accessibilityValue(["silent", "light", "medium", "firm"][v])
                }
            }
            HStack {
                Button { Haptics.play([.custom1, .custom2, .custom3][drawing]) } label: { Label("Play", systemImage: "play.fill") }
                Button("Clear") { for i in 0..<16 { set(i, 0) } }
                Spacer()
                
            }
        } header: { Text("Draw your own") }
    }
    private func step(_ i: Int) -> Int {
        let m = store.config.gestures.mine
        return drawing < m.count && i < m[drawing].count ? min(max(m[drawing][i], 0), 3) : 0
    }
    private func set(_ i: Int, _ v: Int) {
        var m = store.config.gestures.mine
        while m.count < 3 { m.append([]) }
        while m[drawing].count < 16 { m[drawing].append(0) }
        m[drawing][i] = v
        store.config.gestures.mine = m
    }
}

/// A pattern as you would feel it: time to the right, strength upwards.
struct PulseStrip: View {
    let pulses: [Pulse]
    var body: some View {
        Canvas { ctx, size in
            let total = max(HapticPattern.length(pulses), 420)
            var t = 0.0
            for p in pulses {
                let h = size.height * (p.id == HapticPattern.firm ? 1 : p.id == HapticPattern.mid ? 0.66 : p.id == HapticPattern.tick ? 0.4 : 0.25)
                ctx.fill(Path(roundedRect: CGRect(x: t / total * (size.width - 3), y: (size.height - h) / 2, width: 2.5, height: h), cornerRadius: corner(1.2)), with: .color(Dawn.tangerine))
                t += p.gap
            }
        }
        .accessibilityHidden(true)
    }
}

struct TextureSwatch: View {
    let texture: HapticTexture
    var body: some View {
        Canvas { ctx, s in
            var seed: UInt64 = 7
            func rnd() -> Double { seed = seed &* 6364136223846793005 &+ 1442695040888963407; return Double(seed >> 40) / Double(1 << 24) }
            func dot(_ x: Double, _ y: Double, _ r: Double, _ o: Double = 0.8) { ctx.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2)), with: .foreground) }
            func line(_ a: CGPoint, _ b: CGPoint, _ w: Double) { var p = Path(); p.move(to: a); p.addLine(to: b); ctx.stroke(p, with: .foreground, lineWidth: w) }
            let W = s.width, H = s.height
            switch texture {
            case .off: line(CGPoint(x: 0, y: H / 2), CGPoint(x: W, y: H / 2), 1.5)
            case .silk: for i in 0..<Int(W / 3) { line(CGPoint(x: Double(i) * 3, y: H * 0.35), CGPoint(x: Double(i) * 3, y: H * 0.65), 0.6) }
            case .grain: for i in 0..<5 { var p = Path(); let y = H * (0.15 + 0.175 * Double(i)); p.move(to: CGPoint(x: 0, y: y)); p.addCurve(to: CGPoint(x: W, y: y), control1: CGPoint(x: W * 0.3, y: y - 9), control2: CGPoint(x: W * 0.7, y: y + 9)); ctx.stroke(p, with: .foreground, lineWidth: 1.2) }
            case .ribs: for i in 0..<Int(W / 10) { line(CGPoint(x: Double(i) * 10 + 5, y: 5), CGPoint(x: Double(i) * 10 + 5, y: H - 5), 3) }
            case .gravel: for _ in 0..<38 { dot(rnd() * W, rnd() * H, 1 + rnd() * 2.4) }
            case .zip: for i in 0..<Int(W / 6) { let up = i % 2 == 0; ctx.fill(Path(CGRect(x: Double(i) * 6, y: up ? H * 0.22 : H * 0.5, width: 4, height: H * 0.28)), with: .foreground) }
            case .sand: for _ in 0..<150 { dot(rnd() * W, rnd() * H, 0.5 + rnd() * 0.6) }
            case .corduroy: for i in 0..<Int(W / 16) { for k in [3.0, 7.0] { line(CGPoint(x: Double(i) * 16 + k, y: 3), CGPoint(x: Double(i) * 16 + k, y: H - 3), 2) } }
            case .bubbleWrap: for y in 0..<3 { for x in 0..<Int(W / 16) + 1 { ctx.stroke(Path(ellipseIn: CGRect(x: Double(x) * 16 + (y % 2 == 0 ? 0 : 8) - 6, y: Double(y) * 15 + 1, width: 12, height: 12)), with: .foreground, lineWidth: rnd() > 0.6 ? 3 : 1.3) } }
            case .rope: for i in 0..<Int(W / 11) + 1 { var p = Path(); let x = Double(i) * 11 - 6; p.move(to: CGPoint(x: x, y: H * 0.72)); p.addCurve(to: CGPoint(x: x + 16, y: H * 0.28), control1: CGPoint(x: x + 9, y: H * 0.72), control2: CGPoint(x: x + 7, y: H * 0.28)); ctx.stroke(p, with: .foreground, lineWidth: 3) }
            case .stairs: var p = Path(); let n = 5.0; p.move(to: CGPoint(x: 0, y: H)); for k in 0..<Int(n) { let y = H - H * 0.9 * Double(k + 1) / n; p.addLine(to: CGPoint(x: W * Double(k) / n, y: y)); p.addLine(to: CGPoint(x: W * Double(k + 1) / n, y: y)) }; ctx.stroke(p, with: .foreground, lineWidth: 2.5)
            case .grid: for i in 0...Int(W / 14) { line(CGPoint(x: Double(i) * 14, y: 0), CGPoint(x: Double(i) * 14, y: H), 1) }; for i in 0...3 { line(CGPoint(x: 0, y: Double(i) * 14), CGPoint(x: W, y: Double(i) * 14), 1) }
            case .cobble: for y in 0..<2 { for x in 0..<Int(W / 20) + 1 { dot(Double(x) * 20 + (y == 0 ? 4 : 14), Double(y) * 21 + 11, 8) } }
            case .engine: for i in 0..<18 { let x = W * (1 - pow(1 - Double(i) / 18, 1.8)); line(CGPoint(x: W - x, y: H * 0.2), CGPoint(x: W - x, y: H * 0.8), 2) }
            case .hum: var p = Path(); for x in stride(from: 0.0, through: W, by: 1) { let q = CGPoint(x: x, y: H / 2 + sin(x * 0.9) * H * 0.28); if x == 0 { p.move(to: q) } else { p.addLine(to: q) } }; ctx.stroke(p, with: .foreground, lineWidth: 1.4)
            case .pulse: var p = Path(); p.move(to: CGPoint(x: 0, y: H / 2)); for k in 0..<2 { let x = W * (0.25 + 0.5 * Double(k)); p.addLine(to: CGPoint(x: x - 8, y: H / 2)); p.addLine(to: CGPoint(x: x, y: 6)); p.addLine(to: CGPoint(x: x + 6, y: H - 8)); p.addLine(to: CGPoint(x: x + 11, y: H / 2)) }; p.addLine(to: CGPoint(x: W, y: H / 2)); ctx.stroke(p, with: .foreground, lineWidth: 1.6)
            }
        }
        .accessibilityHidden(true)
    }
}
