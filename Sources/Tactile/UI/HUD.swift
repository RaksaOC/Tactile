import AppKit
import SwiftUI

final class HUDModel: ObservableObject {
    @Published var config = ConfigStore.shared.config
    @Published var aspect: CGFloat = 1.6
    @Published var touches: [CGPoint] = []
    @Published var path: [CGPoint] = []
    @Published var pathOpacity: Double = 1
    @Published var edgeValues: [PadEdge: Double] = [:]
    @Published var activeEdge: PadEdge?
    @Published var pulses: [PadEdge: Int] = [:]
    @Published var flashedCell: Int?
    @Published var toast: (symbol: String?, text: String)?

    weak var controller: HUDController?
    private var toastWork: DispatchWorkItem?
    private var cellWork: DispatchWorkItem?

    func prepare(config: Config, aspect: CGFloat, values: [PadEdge: Double]) {
        self.config = config
        self.aspect = aspect
        edgeValues = values
        touches = []
        path = []
        pathOpacity = 1
        activeEdge = nil
        flashedCell = nil
        toast = nil
    }

    func show() { controller?.show() }
    func hide(after delay: Double) { controller?.hide(after: delay) }

    func flash(symbol: String?, text: String) {
        toast = (symbol, text)
        toastWork?.cancel()
        let w = DispatchWorkItem { [weak self] in withAnimation(.easeOut(duration: 0.25)) { self?.toast = nil } }
        toastWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.1, execute: w)
    }

    func flashCell(_ i: Int) {
        flashedCell = i
        cellWork?.cancel()
        let w = DispatchWorkItem { [weak self] in withAnimation(.easeOut(duration: 0.3)) { self?.flashedCell = nil } }
        cellWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: w)
    }

    func pulse(edge: PadEdge, direction: Int) {
        pulses[edge, default: 0] += direction
    }

    func fadePath() {
        withAnimation(.easeOut(duration: 0.5)) { pathOpacity = 0 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) { [weak self] in
            guard let self, self.pathOpacity == 0 else { return }
            self.path = []
            self.pathOpacity = 1
        }
    }
}

// MARK: - Pad view

struct PadView: View {
    @ObservedObject var model: HUDModel
    var showTouches = true
    /// On the glass panel the pad needs no plate of its own.
    var plate = true

    var body: some View {
        let geo = PadGeometry(config: model.config, aspect: model.aspect)
        let hoveredCells = Set(model.touches.filter { geo.edges(at: $0).isEmpty }.map { geo.cellIndex(at: $0) })
        let hoveredEdges = Set(model.touches.flatMap { geo.edges(at: $0) })
        GeometryReader { proxy in
            let size = proxy.size
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: corner(size.height * 0.07), style: .continuous)
                    .fill(Color.white.opacity(plate ? 0.06 : 0))
                    .overlay(
                        RoundedRectangle(cornerRadius: corner(size.height * 0.07), style: .continuous)
                            .strokeBorder(Color.white.opacity(plate ? 0.18 : 0), lineWidth: 1)
                    )

                ForEach(0..<geo.cellCount, id: \.self) { i in
                    let r = PadGeometry.toView(geo.cellRect(i), size).insetBy(dx: 4, dy: 4)
                    CellView(action: i < model.config.buttons.count ? model.config.buttons[i] : PadAction(),
                             highlighted: model.flashedCell == i,
                             hovered: model.path.count < 3 && hoveredCells.contains(i))
                        .frame(width: max(r.width, 1), height: max(r.height, 1))
                        .position(x: r.midX, y: r.midY)
                }

                ForEach(PadEdge.allCases) { e in
                    let fn = model.config.function(for: e)
                    if fn != .none {
                        let r = PadGeometry.toView(geo.edgeRect(e), size).insetBy(dx: 5, dy: 5)
                        EdgeView(edge: e, function: fn, value: model.edgeValues[e],
                                 active: model.activeEdge == e || hoveredEdges.contains(e), pulse: model.pulses[e] ?? 0)
                            .frame(width: max(r.width, 1), height: max(r.height, 1))
                            .position(x: r.midX, y: r.midY)
                    }
                }

                if model.path.count > 1 {
                    Path { p in
                        p.addLines(model.path.map { PadGeometry.toView($0, size) })
                    }
                    .stroke(Dawn.tangerine, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
                    .shadow(color: Dawn.tangerine.opacity(0.6), radius: 6)
                    .opacity(model.pathOpacity)
                }

                if showTouches {
                    ForEach(Array(model.touches.enumerated()), id: \.offset) { _, t in
                        let v = PadGeometry.toView(t, size)
                        FingerCursor()
                            .position(v)
                    }
                }

                if let toast = model.toast {
                    HStack(spacing: 8) {
                        if let s = toast.symbol { Image(systemName: s) }
                        Text(toast.text).lineLimit(1)
                    }
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16).padding(.vertical, 9)
                    .background(Pill().fill(Color.black.opacity(0.55)))
                    .position(x: size.width / 2, y: size.height / 2)
                    .transition(.opacity)
                }
            }
        }
        .aspectRatio(model.aspect, contentMode: .fit)
    }
}

/// Stands in for the (hidden) mouse cursor: shows exactly where the finger is on the pad.
private struct FingerCursor: View {
    var body: some View {
        ZStack {
            Circle().fill(Dawn.tangerine.opacity(0.22)).frame(width: 34, height: 34)
            Circle().strokeBorder(Color.white.opacity(0.9), lineWidth: 2).frame(width: 34, height: 34)
            Circle().fill(Color.white).frame(width: 10, height: 10)
        }
        .shadow(color: .black.opacity(0.35), radius: 3, y: 1)
        .allowsHitTesting(false)
    }
}

private struct CellView: View {
    let action: PadAction
    let highlighted: Bool
    var hovered = false

    var body: some View {
        RoundedRectangle(cornerRadius: corner(12), style: .continuous)
            .fill(highlighted ? Dawn.tangerine.opacity(0.55)
                  : hovered ? Color.white.opacity(0.2)
                  : Color.white.opacity(action.kind == .none ? 0.03 : 0.08))
            .overlay(RoundedRectangle(cornerRadius: corner(12), style: .continuous)
                .strokeBorder(Color.white.opacity(hovered ? 0.5 : 0), lineWidth: 1.5))
            .overlay {
                if action.kind != .none {
                    VStack(spacing: 5) {
                        ActionIcon(action: action)
                            .frame(height: 22)
                        Text(action.displayName)
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .padding(.horizontal, 4)
                    }
                    .foregroundStyle(.white.faint(0.92))
                }
            }
            .scaleEffect(highlighted ? 0.94 : 1)
            .animation(.spring(response: 0.2, dampingFraction: 0.6), value: highlighted)
    }
}

struct ActionIcon: View {
    let action: PadAction

    var body: some View {
        if action.kind == .openApp, let url = ActionRunner.appURL(action.param) {
            Image(nsImage: NSWorkspace.shared.icon(forFile: url.path))
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else {
            Image(systemName: action.kind.symbol)
                .font(.system(size: 18, weight: .semibold))
        }
    }
}

private struct EdgeView: View {
    let edge: PadEdge
    let function: EdgeFunction
    let value: Double?
    let active: Bool
    let pulse: Int

    var body: some View {
        GeometryReader { proxy in
            let s = proxy.size
            ZStack {
                Pill().fill(Color.white.opacity(active ? 0.16 : 0.07))
                if function.isContinuous, let v = value {
                    if edge.isVertical {
                        VStack { Spacer(minLength: 0); Pill().fill(Dawn.tangerine.opacity(0.85)).frame(height: max(s.height * v, s.width)) }
                    } else {
                        HStack { Pill().fill(Dawn.tangerine.opacity(0.85)).frame(width: max(s.width * v, s.height)); Spacer(minLength: 0) }
                    }
                }
                Group {
                    if edge.isVertical {
                        VStack(spacing: 6) { markers(up: true); icon; markers(up: false) }
                    } else {
                        HStack(spacing: 8) { markers(up: false); icon; markers(up: true) }
                    }
                }
                .foregroundStyle(.white.faint(0.9))
            }
            .clipShape(Pill())
            .overlay(Pill().strokeBorder(Color.white.opacity(active ? 0.45 : 0.12), lineWidth: 1))
            .animation(.easeOut(duration: 0.08), value: value)
            .animation(.easeOut(duration: 0.15), value: active)
        }
    }

    private var icon: some View {
        Image(systemName: function.symbol)
            .font(.system(size: 13, weight: .bold))
            .scaleEffect(active ? 1.15 : 1)
            .id(pulse)
            .transition(.scale)
    }

    @ViewBuilder
    private func markers(up: Bool) -> some View {
        if !function.isContinuous {
            let name = edge.isVertical ? (up ? "chevron.up" : "chevron.down") : (up ? "chevron.right" : "chevron.left")
            Image(systemName: name).font(.system(size: 8, weight: .heavy)).opacity(0.55)
        }
    }
}

// MARK: - Panel

struct VisualEffect: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let v = NSVisualEffectView()
        v.material = .hudWindow
        v.blendingMode = .behindWindow
        v.state = .active
        return v
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {}
}

struct HUDRoot: View {
    @ObservedObject var model: HUDModel

    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Image(systemName: "rectangle.and.hand.point.up.left.fill")
                Text("Control Pad").fontWeight(.semibold)
                Spacer()
                Text("release \(model.config.trigger.glyph) to exit").opacity(0.6)
            }
            .font(.system(size: 12, design: .rounded))
            .foregroundStyle(.white)
            PadView(model: model, plate: false)
        }
        .padding(16)
        .panelGlass(30)
        .environment(\.colorScheme, .dark)
    }
}

final class HUDController {
    let model: HUDModel
    private let panel: NSPanel
    private var hideWork: DispatchWorkItem?

    init(model: HUDModel) {
        self.model = model
        panel = NSPanel(contentRect: NSRect(x: 0, y: 0, width: 560, height: 400),
                        styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.overlayWindow)))
        panel.ignoresMouseEvents = true
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        panel.hidesOnDeactivate = false
        panel.isReleasedWhenClosed = false
        panel.appearance = NSAppearance(named: .darkAqua) // white symbols, so dark glass
        let host = NSHostingView(rootView: HUDRoot(model: model))
        host.wantsLayer = true
        host.layer?.backgroundColor = .clear
        panel.contentView = host
        model.controller = self
    }

    private func targetFrame() -> NSRect {
        let scale = CGFloat(model.config.hudScale)
        let width = 560 * scale
        let padHeight = (width - 32) / model.aspect
        let height = padHeight + 32 + 26
        let mouse = savedMouse ?? NSEvent.mouseLocation
        let screen = NSScreen.screens.first { NSMouseInRect(mouse, $0.frame, false) } ?? NSScreen.main
        let vf = screen?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)
        let y: CGFloat
        switch model.config.hudPosition {
        case .bottom: y = vf.minY + 14            // sits just above the Dock
        case .center: y = vf.midY - height / 2
        }
        return NSRect(x: vf.midX - width / 2, y: y, width: width, height: height)
    }

    /// Remember which screen the cursor was on before it got hidden/frozen.
    private var savedMouse: NSPoint?

    func show() {
        hideWork?.cancel()
        savedMouse = NSEvent.mouseLocation
        let frame = targetFrame()
        if Alive.shared.on {
            guard !panel.isUp || frame != panel.frame else { return }
            let fresh = !panel.isUp
            panel.setFrame(frame, display: true); panel.orderFrontRegardless()
            if !fresh || Alive.shared.open(panel) { return }
        }
        if !panel.isVisible || panel.alphaValue < 0.05 {
            let slide: CGFloat = model.config.hudPosition == .bottom ? 24 : 0
            panel.setFrame(frame.offsetBy(dx: 0, dy: -slide), display: true)
            panel.alphaValue = 0
            panel.orderFrontRegardless()
        }
        NSAnimationContext.runAnimationGroup { ctx in
            ctx.duration = 0.16
            ctx.timingFunction = CAMediaTimingFunction(name: .easeOut)
            panel.animator().alphaValue = 1
            panel.animator().setFrame(frame, display: true)
        }
    }

    func hide(after delay: Double = 0) {
        hideWork?.cancel()
        let w = DispatchWorkItem { [weak self] in
            guard let self else { return }
            if Alive.shared.on { if self.panel.isUp { self.panel.leave() }; return }
            NSAnimationContext.runAnimationGroup({ ctx in
                ctx.duration = 0.15
                self.panel.animator().alphaValue = 0
                if self.model.config.hudPosition == .bottom {
                    self.panel.animator().setFrame(self.panel.frame.offsetBy(dx: 0, dy: -18), display: true)
                }
            }, completionHandler: { [weak self] in
                guard let self, self.panel.alphaValue == 0 else { return }
                self.panel.orderOut(nil)
            })
        }
        hideWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: w)
    }
}
