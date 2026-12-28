import AppKit
import MetalKit
import SwiftUI

/// The small screen the effects are tried on.
enum AliveStage {
    static let size = CGSize(width: 480, height: 300), notch = CGSize(width: 104, height: 15), card = CGRect(x: 108, y: 88, width: 264, height: 158)
    private static var kept: [String: CGImage] = [:]

    /// A made-up panel.
    @MainActor static func panel(_ size: CGSize, _ k: CGFloat = 1, scale: CGFloat = 2) -> CGImage? {
        let id = "panel \(size) \(k) \(LookBook.shared.palette.tone.hex)"; if let i = kept[id] { return i }
        let r = ImageRenderer(content: AliveSample(k: k).frame(width: size.width, height: size.height).background(Color(red: 0.115, green: 0.115, blue: 0.13)).clipShape(RoundedRectangle(cornerRadius: 22 * k, style: .continuous)).overlay(RoundedRectangle(cornerRadius: 22 * k, style: .continuous).strokeBorder(.white.opacity(0.14)))); r.scale = scale
        kept[id] = r.cgImage; return kept[id]
    }
    static func actor(_ s: AliveStyle, _ c: AliveConfig, seed: Double = 4) -> (AliveActor, (MTLTexture?) -> AliveBrush) {
        let colours = Alive.colours()
        if s == .symbiote { let y = SymbioteBody(size: size, notch: notch, card: card, radius: 22, route: .drop, amount: c.strength.amount * 0.62, seed: seed); y.pace = Float(c.speed.factor); return (y, { _ in SymbioteBrush(y, colours) }) }
        let y = AliveBody(s, size: size, notch: notch, card: card, frame: card, radius: 22, amount: c.strength.amount * 0.75, seed: seed); y.pace = Float(c.speed.factor); return (y, { PictureBrush(y, colours, $0) })
    }
    /// Caught in the middle, for a card nobody points at.
    @MainActor static func still(_ s: AliveStyle) -> CGImage? {
        let id = s.rawValue + LookBook.shared.palette.tone.hex; if let i = kept[id] { return i }
        let (y, brush) = actor(s, AliveConfig()); while (y as? AliveBody).map({ $0.p < s.moment }) ?? ((y as! SymbioteBody).clock < s.moment) { y.advance(1 / 120) }
        let b = brush(panel(card.size).flatMap(AlivePainter.shared.texture)); guard s == .symbiote ? SymbiotePainter.shared.pipeline != nil : AlivePainter.shared.ready else { return nil }
        kept[id] = AlivePainter.still(size, 1.5, AlivePainter.shared.device, AlivePainter.shared.queue) { b.draw(scale: 1.5, $0, $1) }?.image; return kept[id]
    }
}

struct AliveSample: View {
    var k: CGFloat = 1
    var body: some View {
        VStack(alignment: .leading, spacing: 13 * k) {
            HStack(spacing: 9 * k) { Circle().strokeBorder(Color.white.opacity(0.6), lineWidth: 2.5 * k).frame(width: 15 * k, height: 15 * k); bar(96, 0.5) }
            ForEach(0..<3) { i in
                HStack(spacing: 10 * k) {
                    RoundedRectangle(cornerRadius: 8 * k, style: .continuous).fill([Dawn.tangerine, Dawn.amber, Dawn.sky][i]).frame(width: 25 * k, height: 25 * k)
                    bar([128, 92, 146][i], 0.9)
                }
            }
        }
        .padding(18 * k).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
    private func bar(_ w: CGFloat, _ a: Double) -> some View { Capsule().fill(Color.white.opacity(a)).frame(width: w * k, height: 8 * k) }
}

/// Comes and goes for as long as somebody points at it.
private struct AliveLoop: NSViewRepresentable {
    let style: AliveStyle, config: AliveConfig
    final class Stage: NSView {
        private let panel = CALayer(); private var view: AliveView?, style: AliveStyle?, config = AliveConfig(), later: DispatchWorkItem?
        func play(_ s: AliveStyle, _ c: AliveConfig) { guard s != style || c.strength != config.strength || c.speed != config.speed else { return }; style = s; config = c; wantsLayer = true; again() }
        private func show(_ on: Bool) { CATransaction.begin(); CATransaction.setDisableActions(true); panel.opacity = on ? 1 : 0; CATransaction.commit() }
        private func again() {
            guard let style else { return }; stop(); let i = AliveStage.panel(AliveStage.card.size)
            if panel.superlayer == nil { layer?.addSublayer(panel) }; panel.contents = i; show(false)
            let (y, brush) = AliveStage.actor(style, config, seed: .random(in: 0..<40)), v = AliveView(y, brush(i.flatMap(AlivePainter.shared.texture)), frame: bounds); v.autoresizingMask = [.width, .height]
            y.onShow = { [weak self, weak v] in self?.show(true); let w = DispatchWorkItem { v?.actor.opening = false; v?.wake() }; self?.later = w; DispatchQueue.main.asyncAfter(deadline: .now() + 1.5, execute: w) }
            y.onHide = { [weak self] in self?.show(false) }
            v.onGone = { [weak self] in let w = DispatchWorkItem { self?.again() }; self?.later = w; DispatchQueue.main.asyncAfter(deadline: .now() + 0.35, execute: w) }
            addSubview(v); view = v; needsLayout = true
        }
        func stop() { later?.cancel(); view?.rest(); view?.removeFromSuperview(); view = nil }
        override func layout() { super.layout(); let k = bounds.width / AliveStage.size.width, c = AliveStage.card; CATransaction.begin(); CATransaction.setDisableActions(true); panel.frame = CGRect(x: c.minX * k, y: bounds.height - c.maxY * k, width: c.width * k, height: c.height * k); CATransaction.commit(); view?.frame = bounds }
        override func hitTest(_ point: NSPoint) -> NSView? { nil }
    }
    func makeNSView(context: Context) -> Stage { Stage() }
    func updateNSView(_ v: Stage, context: Context) { v.play(style, config) }
    static func dismantleNSView(_ v: Stage, coordinator: ()) { v.stop() }
}

struct AlivePage: View {
    @ObservedObject var store: ConfigStore
    @State private var hover: AliveStyle?

    var body: some View {
        let c = store.config.alive
        PageForm {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 4), spacing: 18) {
                tile(nil)
                ForEach(AliveStyle.allCases) { tile($0) }
            }
            .padding(6)
        } content: {
            if c.enabled {
                Section {
                    Picker("Strength", selection: $store.config.alive.strength) { ForEach(AliveConfig.Strength.allCases) { Text($0.rawValue.capitalized).tag($0) } }.pickerStyle(.segmented)
                    Picker("Speed", selection: $store.config.alive.speed) { ForEach(AliveConfig.Speed.allCases) { Text($0.rawValue.capitalized).tag($0) } }.pickerStyle(.segmented)
                    Button("Show me") { Alive.shared.demo() }.disabled(!Alive.possible)
                } footer: { if !Alive.possible { Footnote("Resting while Reduce Motion is on.") } }
            }
        }
    }

    private func tile(_ s: AliveStyle?) -> some View {
        let c = store.config.alive, on = s == nil ? !c.enabled : c.enabled && c.style == s
        return Button {
            if let s { store.config.alive.style = s; store.config.alive.enabled = true; Alive.shared.prepare() } else { store.config.alive.enabled = false }
        } label: {
            VStack(spacing: 9) {
                GeometryReader { g in
                    let k = g.size.width / AliveStage.size.width, r = AliveStage.card
                    ZStack(alignment: .topLeading) {
                        LinearGradient(colors: [Color(red: 0.36, green: 0.38, blue: 0.44), Color(red: 0.2, green: 0.21, blue: 0.25)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        if let s {
                            if hover == s, Alive.possible, !ConfigStore.pretend { AliveLoop(style: s, config: c) }
                            else if let i = AliveStage.still(s) { Image(decorative: i, scale: 1).resizable() }
                        } else if let i = AliveStage.panel(r.size) { Image(decorative: i, scale: 1).resizable().frame(width: r.width * k, height: r.height * k).offset(x: r.minX * k, y: r.minY * k) }
                        UnevenRoundedRectangle(bottomLeadingRadius: 5 * k * 2, bottomTrailingRadius: 5 * k * 2).fill(.black).frame(width: AliveStage.notch.width * k, height: AliveStage.notch.height * k).frame(maxWidth: .infinity)
                    }
                }
                .aspectRatio(AliveStage.size.width / AliveStage.size.height, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: corner(14), style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: corner(17), style: .continuous).strokeBorder(.white, lineWidth: on ? 2.5 : 0).padding(-4))
                Text(s?.label ?? "Off").font(.system(size: 12, weight: on ? .bold : .medium)).foregroundStyle(.white.faint(on ? 1 : 0.65))
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain).onHover { hover = $0 ? s : (hover == s ? nil : hover) }.accessibilityAddTraits(on ? .isSelected : [])
    }
}
