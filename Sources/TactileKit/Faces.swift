import SwiftUI

/// Colours of one widget in one look.
struct Skin {
    let fg, dim, track, accent, second: Color
    init(_ kind: WidgetFaceKind, _ look: WidgetLook) {
        let warm = Skin.tint(kind)
        fg = look == .ink ? .white : Dawn.ink
        dim = look == .ink ? .white.opacity(0.62) : Dawn.ink.opacity(0.66)
        track = look == .ink ? .white.opacity(0.14) : Dawn.ink.opacity(look == .dawn ? 0.16 : 0.1)
        accent = look == .dawn ? Dawn.ink : warm
        second = look == .dawn ? Dawn.ink.opacity(0.55) : (warm == Dawn.sky ? Dawn.amber : Dawn.sky)
    }
    static func tint(_ k: WidgetFaceKind) -> Color {
        switch k {
        case .storage, .storageRing, .storageBig, .cleanup, .clipboard, .playing, .pad, .processor: return Dawn.tangerine
        case .battery, .awake, .light, .timer, .everything, .system, .achievements: return Dawn.amber
        case .slaps, .heat, .heartbeat: return Dawn.red
        default: return Dawn.sky
        }
    }
    /// Groups of a disk: neighbours never share a colour.
    func shade(_ i: Int) -> Color {
        accent == Dawn.ink ? Dawn.ink.opacity([1, 0.55, 0.78, 0.4, 0.66, 0.32, 0.5, 0.26][i % 8]) : Dawn.slice(i, onInk: fg == .white)
    }
}

public struct WidgetBack: View {
    let kind: WidgetFaceKind, look: WidgetLook
    public init(kind: WidgetFaceKind, look: WidgetLook) { self.kind = kind; self.look = look }
    public var body: some View {
        switch look {
        case .ink: Dawn.ink
        case .paper: Color(red: 1, green: 0.985, blue: 0.96)
        case .dawn:
            let c = Skin.tint(kind)
            GeometryReader { g in
                let w = max(g.size.width, g.size.height)
                ZStack {
                    c == Dawn.sky ? Color(red: 0.5, green: 0.8, blue: 1) : (LookBook.shared.palette.tone.hex == "#FF5A1F" ? Color(red: 1, green: 0.62, blue: 0.3) : LookBook.shared.palette.tone.mix(Tone(1, 1, 1), 0.3).color)
                    spot(c == Dawn.sky ? Dawn.sky : Dawn.tangerine, 1, 0, w * 0.75, g)
                    spot(c == Dawn.sky ? .white : Dawn.amber, 0.1, 1, w * 0.7, g)
                    spot(Dawn.cream, 0.35, 0.3, w * 0.5, g)
                }
            }
        }
    }
    private func spot(_ c: Color, _ x: Double, _ y: Double, _ r: CGFloat, _ g: GeometryProxy) -> some View {
        Circle().fill(RadialGradient(colors: [c, c.opacity(0.5), c.opacity(0)], center: .center, startRadius: 0, endRadius: r))
            .frame(width: r * 2, height: r * 2).position(x: g.size.width * x, y: g.size.height * y)
    }
}

/// A place to click, on the desktop. In a picture of a widget it is only its label.
struct Go<Label: View>: View {
    let to: URL
    @ViewBuilder let label: Label
    @Environment(\.widgetLive) private var live
    var body: some View { if live { Link(destination: to) { label } } else { label } }
}
private struct WidgetLiveKey: EnvironmentKey { static let defaultValue = false }
public extension EnvironmentValues { var widgetLive: Bool { get { self[WidgetLiveKey.self] } set { self[WidgetLiveKey.self] = newValue } } }

/// The face of a widget. The extension and the app's gallery both draw this.
public struct WidgetFace: View {
    let kind: WidgetFaceKind, size: WidgetSize, s: WidgetSnapshot, k: Skin
    public init(kind: WidgetFaceKind, size: WidgetSize, snapshot: WidgetSnapshot, look: WidgetLook) {
        self.kind = kind; self.size = size; s = snapshot; k = Skin(kind, look)
    }
    @Environment(\.widgetLive) private var live
    private var small: Bool { size == .small }

    public var body: some View {
        face
            .foregroundStyle(k.fg)
            .font(.system(size: 12, weight: .medium))
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    @ViewBuilder private var face: some View {
        switch kind {
        case .storage: storage
        case .storageRing: ringFace(s.total > 0 ? s.used / s.total : 0, Bytes.split(s.free), "free")
        case .storageBig: VStack(alignment: .leading, spacing: 0) { head(); Spacer(minLength: 0); giant(Bytes.split(s.free).0, 74); HStack { Text("\(Bytes.split(s.free).1) free").font(.system(size: 15, weight: .bold)); Spacer() } }
        case .cleanup: cleanup
        case .system: system
        case .processor: graph(String(Int(s.cpu * 100)), "%", s.cpuHistory, k.accent)
        case .memory: ringFace(s.memUsed / max(s.memTotal, 1), Bytes.split(s.memUsed), "of \(Bytes.text(s.memTotal))")
        case .heat: VStack(alignment: .leading, spacing: 6) { head(); Spacer(minLength: 0); big("\(Int(s.heat))", "°C"); bar((s.heat - 25) / 80, k.accent); note(s.fans.isEmpty ? "Hottest \(Int(s.heatMax))°" : s.fans.allSatisfy { $0 < 1 } ? "Fans resting" : "Fans \(Int(s.fans.max() ?? 0)) rpm") }
        case .battery: battery
        case .wifi: wifi
        case .devices: devices
        case .ports: ports
        case .clipboard: clipboard
        case .playing: playing
        case .timer: timer
        case .awake: awake
        case .lid: lid
        case .slaps: slaps
        case .light: VStack(alignment: .leading, spacing: 4) { head(); Spacer(minLength: 0); big(s.lux.map { "\(Int($0))" } ?? "–", "lux"); bar(log10(max(s.lux ?? 1, 1)) / 4, k.accent); note(room) }
        case .pad: pad
        case .layouts: layouts
        case .switches: switches
        case .everything: everything
        case .pet: pet
        case .achievements: achievements
        case .weather: weather
        case .heartbeat: heartbeat
        }
    }

    // MARK: storage

    @ViewBuilder private var storage: some View {
        let f = Bytes.split(s.free)
        VStack(alignment: .leading, spacing: small ? 6 : 8) {
            HStack(alignment: .firstTextBaseline) { head(); Spacer(); if !small { note("of \(Bytes.text(s.total))") } }
            if small { Spacer(minLength: 0) }
            HStack(alignment: .firstTextBaseline, spacing: 4) { giant(f.0, small ? 40 : 38); Text("\(f.1) free").font(.system(size: 13, weight: .bold)).fixedSize() }
            stack.frame(height: small ? 12 : 16)
            if small { note(s.groups.first.map { "Most: \($0.name)" } ?? "Open to scan") }
            else if s.groups.isEmpty { note("Open Tactile and scan to see what fills it.") }
            else if size == .medium { legend(4) }
            else { legend(8); Spacer(minLength: 0); if !s.piles.isEmpty { HStack(spacing: 8) { ForEach(s.piles.prefix(4), id: \.id) { p in Go(to: url("page/storage/\(p.id)")) { pileTile(p) } } } } }
        }
    }
    private var stack: some View {
        GeometryReader { g in
            let sum = max(s.total, 1), known = s.groups.reduce(0) { $0 + $1.bytes }
            HStack(spacing: 2) {
                if s.groups.isEmpty { Rectangle().fill(k.accent).frame(width: g.size.width * s.used / sum) }
                ForEach(Array(s.groups.enumerated()), id: \.offset) { i, x in Rectangle().fill(k.shade(i)).frame(width: max(2, g.size.width * x.bytes / sum * min(1, s.used / max(known, 1)) - 2)) }
                Rectangle().fill(k.track)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 5, style: .continuous))
    }
    private func legend(_ n: Int) -> some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible())], alignment: .leading, spacing: 5) {
            ForEach(Array(s.groups.prefix(n).enumerated()), id: \.offset) { i, x in
                HStack(spacing: 6) { RoundedRectangle(cornerRadius: 3).fill(k.shade(i)).frame(width: 9, height: 9); Text(x.name).lineLimit(1); Spacer(minLength: 2); Text(Bytes.text(x.bytes)).foregroundStyle(k.dim).monospacedDigit().fixedSize() }.font(.system(size: 11.5, weight: .semibold))
            }
        }
    }
    private func pileTile(_ p: WidgetSnapshot.Pile) -> some View {
        VStack(alignment: .leading, spacing: 3) { Image(systemName: p.symbol).font(.system(size: 13, weight: .bold)); Spacer(minLength: 0); Text(Bytes.text(p.bytes)).font(.system(size: 13, weight: .heavy)); Text(p.id == "downloads" ? "Downloads" : p.name).font(.system(size: 11, weight: .semibold)).foregroundStyle(k.dim) }
            .lineLimit(1).minimumScaleFactor(0.7).padding(9).frame(maxWidth: .infinity, alignment: .leading).frame(maxHeight: size == .large ? 92 : .infinity).background(tile(12))
    }
    @ViewBuilder private var cleanup: some View {
        let sum = s.piles.reduce(0) { $0 + $1.bytes }, n = s.piles.reduce(0) { $0 + $1.count }, b = Bytes.split(sum)
        if small {
            VStack(alignment: .leading, spacing: 0) {
                ZStack { ForEach(0..<3) { i in RoundedRectangle(cornerRadius: 9, style: .continuous).fill(i == 2 ? k.accent : k.fg.opacity(0.18 + Double(i) * 0.16)).frame(width: 44, height: 54).rotationEffect(.degrees(Double(i) * 11 - 14)) }; Image(systemName: "hand.draw.fill").font(.system(size: 17, weight: .bold)).foregroundStyle(k.accent == Dawn.ink ? .white : Dawn.ink).rotationEffect(.degrees(8)) }.padding(.leading, 12).padding(.top, 4)
                Spacer(minLength: 0)
                HStack(alignment: .firstTextBaseline, spacing: 4) { giant(b.0, 34); Text(b.1).font(.system(size: 14, weight: .bold)) }
                note(n == 0 ? "Nothing to swipe" : "\(n) to swipe")
            }
        } else {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) { head(); Spacer(); Text(n == 0 ? "Scan to begin" : "\(Bytes.text(sum)) in \(n)").font(.system(size: 12, weight: .bold)) }
                if s.piles.isEmpty { Spacer(); note("Open Tactile and scan. Then swipe: keep or bin.") ; Spacer() }
                else { HStack(spacing: 8) { ForEach(s.piles.prefix(4), id: \.id) { p in Go(to: url("page/storage/\(p.id)")) { pileTile(p) } } } }
            }
        }
    }

    // MARK: the machine

    @ViewBuilder private var system: some View {
        let rows: [(String, Double, String)] = [("CPU", s.cpu, "\(Int(s.cpu * 100))%"), ("GPU", s.gpu, "\(Int(s.gpu * 100))%"), ("Memory", s.memUsed / max(s.memTotal, 1), "\(Int(s.memUsed / max(s.memTotal, 1) * 100))%"), ("Heat", (s.heat - 25) / 80, "\(Int(s.heat))°")]
        if small {
            VStack(alignment: .leading, spacing: 7) { head(); Spacer(minLength: 0); ForEach(Array(rows.enumerated()), id: \.offset) { i, r in HStack(spacing: 6) { Text(r.0).font(.system(size: 11, weight: .bold)).frame(width: 46, alignment: .leading); bar(r.1, k.shade(i)); Text(r.2).font(.system(size: 11, weight: .bold)).monospacedDigit().frame(width: 32, alignment: .trailing) } } }
        } else {
            VStack(alignment: .leading, spacing: 10) {
                HStack { head(); Spacer(); asOf }
                HStack(spacing: 14) { ForEach(Array(rows.enumerated()), id: \.offset) { i, r in VStack(spacing: 5) { ZStack { ring(r.1, 8, k.shade(i)); Text(r.2).font(.system(size: 14, weight: .heavy)).monospacedDigit() }.frame(maxHeight: size == .large ? 66 : 70); Text(r.0).font(.system(size: 11, weight: .bold)).foregroundStyle(k.dim) } } }
                if size == .large {
                    chart("CPU", s.cpuHistory, k.shade(0)); chart("GPU", s.gpuHistory, k.shade(1))
                    HStack { fact("Power", String(format: "%.0f W", s.watts)); Spacer(); fact("SSD", "\(Int(s.ssdHeat))°"); Spacer(); fact("Fans", s.fans.isEmpty ? "None" : "\(Int(s.fans.max() ?? 0))") ; Spacer(); fact("Free", Bytes.text(s.free)) }
                }
            }
        }
    }
    private func chart(_ name: String, _ v: [Double], _ c: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) { Text(name).font(.system(size: 11, weight: .bold)).foregroundStyle(k.dim); Line(values: v, top: 1).stroke(c, style: .init(lineWidth: 2.4, lineCap: .round, lineJoin: .round)).background(Line(values: v, top: 1, closed: true).fill(c.opacity(0.18))) }
    }
    private func graph(_ v: String, _ u: String, _ h: [Double], _ c: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) { head(); big(v, u); Line(values: h, top: max(0.3, h.max() ?? 1)).stroke(c, style: .init(lineWidth: 2.6, lineCap: .round, lineJoin: .round)).background(Line(values: h, top: max(0.3, h.max() ?? 1), closed: true).fill(c.opacity(0.2))) }
    }
    @ViewBuilder private var battery: some View {
        let state = s.charging ? "Charging" : s.plugged ? "Plugged in" : "On battery", c = s.percent <= 20 && !s.plugged ? Dawn.red : k.accent
        if small { ringFace(Double(s.percent) / 100, ("\(s.percent)", "%"), state, c) }
        else {
            VStack(alignment: .leading, spacing: 8) {
                HStack { head(); Spacer(); Text(state).font(.system(size: 12, weight: .bold)) }
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) { big("\(s.percent)", "%"); note(String(format: "%.0f W now", s.watts)) }.fixedSize()
                    Line(values: s.batteryHistory, top: 100).stroke(c, style: .init(lineWidth: 3, lineCap: .round, lineJoin: .round)).background(Line(values: s.batteryHistory, top: 100, closed: true).fill(c.opacity(0.2)))
                }
                if size == .large {
                    bar(Double(s.percent) / 100, c, 14)
                    HStack { fact("Health", "\(Int(s.health))%"); Spacer(); fact("Cycles", "\(s.cycles)"); Spacer(); fact("Chip", "\(Int(s.heat))°") }.padding(.top, 4)
                    if !s.devices.isEmpty { Divider().overlay(k.track); ForEach(Array(s.devices.prefix(3).enumerated()), id: \.offset) { _, d in deviceRow(d) } }
                }
            }
        }
    }
    @ViewBuilder private var wifi: some View {
        let q = min(max(Double(s.signal + 90) / 50, 0), 1), word = s.signal == 0 ? "Off" : q > 0.7 ? "Strong" : q > 0.4 ? "Good" : "Weak"
        VStack(alignment: .leading, spacing: 5) {
            HStack { head(s.network.isEmpty ? nil : s.network); Spacer(); if !small { asOf } }
            Spacer(minLength: 0)
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 2) { giant(word, small ? 27 : 34); note(s.signal == 0 ? "Not connected" : "\(s.signal) dBm") }
                if !small { Spacer(); HStack(alignment: .bottom, spacing: 5) { ForEach(0..<5) { i in RoundedRectangle(cornerRadius: 4).fill(q * 5 > Double(i) && s.signal != 0 ? k.accent : k.track).frame(width: 15, height: 16 + CGFloat(i) * 11) } } }
            }
            if small { bar(s.signal == 0 ? 0 : q, k.accent) }
            HStack(spacing: 10) { Text("↓ \(Bytes.text(s.down))/s"); if !small { Text("↑ \(Bytes.text(s.up))/s") } }.font(.system(size: 12, weight: .bold)).monospacedDigit()
        }
    }
    @ViewBuilder private var devices: some View {
        if s.devices.isEmpty { empty("No device batteries") }
        else if small { let d = s.devices[0], c = d.charges.map(\.percent).min() ?? 0; VStack(alignment: .leading, spacing: 4) { Image(systemName: d.symbol).font(.system(size: 26, weight: .semibold)); Spacer(minLength: 0); big("\(c)", "%"); bar(Double(c) / 100, c <= 20 ? Dawn.red : k.accent); note(d.name) } }
        else { VStack(alignment: .leading, spacing: 9) { head(); ForEach(Array(s.devices.prefix(3).enumerated()), id: \.offset) { _, d in deviceRow(d) }; Spacer(minLength: 0) } }
    }
    private func deviceRow(_ d: WidgetSnapshot.Device) -> some View {
        HStack(spacing: 9) {
            Image(systemName: d.symbol).font(.system(size: 15, weight: .semibold)).frame(width: 24)
            Text(d.name).font(.system(size: 12.5, weight: .bold)).lineLimit(1)
            Spacer(minLength: 4)
            ForEach(Array(d.charges.enumerated()), id: \.offset) { _, c in HStack(spacing: 3) { if !c.label.isEmpty { Text(c.label).foregroundStyle(k.dim) }; Text("\(c.percent)%").foregroundStyle(c.percent <= 20 ? Dawn.red : k.fg).monospacedDigit() }.font(.system(size: 11.5, weight: .bold)).fixedSize() }
        }
        .frame(height: 24)
    }
    @ViewBuilder private var ports: some View {
        if size == .medium {
            VStack(alignment: .leading, spacing: 8) { HStack { head(); Spacer(); note("\(s.ports.filter(\.on).count) in use") }
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 4), spacing: 6) { ForEach(Array(s.ports.prefix(8).enumerated()), id: \.offset) { _, p in VStack(spacing: 3) { Image(systemName: p.symbol).font(.system(size: 13, weight: .bold)); Text(p.name).font(.system(size: 11, weight: .bold)).lineLimit(1).minimumScaleFactor(0.7) }.padding(.horizontal, 4).frame(maxWidth: .infinity).frame(height: 44).foregroundStyle(p.on ? onAccent : k.dim).background(tile(10, p.on)) } }
                Spacer(minLength: 0) }
        } else {
            VStack(alignment: .leading, spacing: 7) { HStack { head(); Spacer(); note("\(s.ports.filter(\.on).count) in use") }
                ForEach(Array(s.ports.prefix(7).enumerated()), id: \.offset) { _, p in HStack(spacing: 10) { Image(systemName: p.symbol).font(.system(size: 13, weight: .bold)).foregroundStyle(p.on ? onAccent : k.dim).frame(width: 30, height: 30).background(tile(9, p.on)); Text(p.name).font(.system(size: 13, weight: .bold)); Spacer(); Text(p.detail).foregroundStyle(p.on ? k.fg : k.dim).lineLimit(1) } }
                Spacer(minLength: 0) }
        }
    }

    // MARK: things you use

    @ViewBuilder private var clipboard: some View {
        if s.clips.isEmpty { empty("Copy something") }
        else if small { let c = s.clips[0]; VStack(alignment: .leading, spacing: 8) { head(); Text(c.text).font(.system(size: 17, weight: .heavy)).lineLimit(4).minimumScaleFactor(0.75); Spacer(minLength: 0) } }
        else {
            VStack(alignment: .leading, spacing: 6) {
                head()
                ForEach(s.clips.prefix(size == .medium ? 3 : 7), id: \.id) { c in
                    Go(to: url("do/clip/\(c.id)")) {
                        HStack(spacing: 8) { Image(systemName: c.pinned ? "pin.fill" : c.symbol).font(.system(size: 12, weight: .bold)).foregroundStyle(k.accent).frame(width: 18); Text(c.text).font(.system(size: 12.5, weight: .semibold)).lineLimit(1); Spacer(minLength: 0) }
                            .padding(.horizontal, 9).frame(maxWidth: .infinity).frame(height: size == .medium ? 29 : 34).background(tile(9))
                    }
                }
                Spacer(minLength: 0)
            }
        }
    }
    @ViewBuilder private var playing: some View {
        if s.title.isEmpty { empty("Nothing playing") }
        else {
            HStack(spacing: 14) {
                if !small { ZStack { RoundedRectangle(cornerRadius: 18, style: .continuous).fill(LinearGradient(colors: [Dawn.sky, Dawn.cream, Dawn.tangerine], startPoint: .topTrailing, endPoint: .bottomLeading)); Image(systemName: "music.note").font(.system(size: 40, weight: .black)).foregroundStyle(Dawn.ink) }.aspectRatio(1, contentMode: .fit) }
                VStack(alignment: .leading, spacing: 3) {
                    HStack(alignment: .bottom, spacing: 4) { ForEach(0..<7) { i in Capsule().fill(k.accent).frame(width: 6, height: s.playing ? [16, 30, 22, 38, 26, 34, 14][i] : 6) } }.frame(height: 38, alignment: .bottom)
                    Spacer(minLength: 0)
                    Text(s.title).font(.system(size: small ? 18 : 22, weight: .heavy)).lineLimit(2).minimumScaleFactor(0.7)
                    note(s.playing ? s.artist : "Paused")
                    if !small { HStack(spacing: 8) { control("backward.fill", "previousTrack"); control(s.playing ? "pause.fill" : "play.fill", "playPause"); control("forward.fill", "nextTrack") } }
                }
                if !small { Spacer(minLength: 0) }
            }
        }
    }
    private func control(_ sym: String, _ id: String) -> some View { Go(to: url("do/run/\(id)")) { Image(systemName: sym).font(.system(size: 13, weight: .bold)).frame(width: 40, height: 28).background(tile(10)) } }

    @ViewBuilder private var timer: some View {
        let end = s.timerEnd.flatMap { $0 > Date() ? $0 : nil }
        VStack(alignment: .leading, spacing: 6) {
            head()
            Spacer(minLength: 0)
            if let end {
                Text(timerInterval: Date()...end, countsDown: true).font(.giant(small ? 34 : 46)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.5)
                if live { ProgressView(timerInterval: end.addingTimeInterval(-max(s.timerTotal, 1))...end, countsDown: true, label: { EmptyView() }, currentValueLabel: { EmptyView() }).tint(k.accent) } else { bar(0.75, k.accent) }
                if !small { chip("Stop", "do/timer/0") }
            } else if small { giant("25", 52); note("Click to focus") }
            else { giant("Focus", 34); HStack(spacing: 8) { ForEach([5, 15, 25, 50], id: \.self) { m in chip("\(m) min", "do/timer/\(m)") } } }
        }
    }
    @ViewBuilder private var awake: some View {
        let on = s.awake || s.closedLid, until = s.awakeUntil.flatMap { $0 > Date() ? $0 : nil }
        VStack(alignment: .leading, spacing: 5) {
            HStack { head(); Spacer(); if s.closedLid { Image(systemName: "laptopcomputer.and.arrow.down").font(.system(size: 15, weight: .bold)).foregroundStyle(k.accent) } }
            Spacer(minLength: 0)
            if let until { Text(timerInterval: Date()...until, countsDown: true).font(.giant(small ? 28 : 40)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.5); note("left awake") }
            else { giant(on ? "Awake" : "Asleep soon", small ? 26 : 36); note(s.closedLid ? "Runs with the lid shut" : on ? "Until you stop it" : "Sleeps as usual") }
            if !small { HStack(spacing: 8) { chip("1 h", "do/awake/60"); chip("2 h", "do/awake/120"); chip("Always", "do/awake/0"); chip("Off", "do/awake/-1") } }
        }
    }
    private var lid: some View {
        VStack(alignment: .leading, spacing: 2) {
            head()
            GeometryReader { g in
                let a = min(max(s.lid, 0), 180) * .pi / 180, o = CGPoint(x: g.size.width * 0.46, y: g.size.height - 7), l = min(g.size.width * 0.44, g.size.height - 10)
                Path { p in p.move(to: CGPoint(x: o.x + l, y: o.y)); p.addLine(to: o) }.stroke(k.fg, style: .init(lineWidth: 8, lineCap: .round))
                Path { p in p.move(to: o); p.addLine(to: CGPoint(x: o.x + l * cos(a), y: o.y - l * sin(a))) }.stroke(k.accent, style: .init(lineWidth: 8, lineCap: .round))
            }
            HStack(alignment: .firstTextBaseline) { giant("\(Int(s.lid))°", 32); Spacer(); note(s.lid < 3 ? "Shut" : "Open") }
        }
    }
    private var slaps: some View {
        HStack(alignment: .bottom, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) { head(); Spacer(minLength: 0); giant("\(s.slaps)", 64); note("today") }
            if !small { Spacer(); VStack(alignment: .trailing, spacing: 6) { Image(systemName: "hand.raised.fill").font(.system(size: 52, weight: .black)).foregroundStyle(k.accent).rotationEffect(.degrees(-14)); fact("Hardest", String(format: "%.1f g", s.hardest)) } }
        }
    }
    private var room: String { guard let l = s.lux else { return "No reading yet" }; return l < 5 ? "Dark room" : l < 80 ? "Dim" : l < 500 ? "Well lit" : l < 5000 ? "Bright" : "Sunlight" }

    @ViewBuilder private var pad: some View {
        if small { VStack(alignment: .leading, spacing: 4) { head(); Spacer(minLength: 0); giant(s.padOn ? "On" : "Off", 44); note(s.padOn ? "Hold \(s.padKey)" : "Click to open") } }
        else {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 7), count: min(max(s.padColumns, 1), 4)), spacing: 7) {
                ForEach(Array(s.pad.prefix(8).enumerated()), id: \.offset) { i, b in Go(to: url("do/pad/\(i)")) { VStack(spacing: 5) { Image(systemName: b.symbol).font(.system(size: 17, weight: .bold)); Text(b.name).font(.system(size: 11, weight: .bold)).lineLimit(1).minimumScaleFactor(0.7) }.padding(.horizontal, 5).frame(maxWidth: .infinity).frame(height: s.pad.count > s.padColumns * 2 ? 38 : 60).background(tile(14, i == 0)).foregroundStyle(i == 0 ? onAccent : k.fg) } }
            }
            .frame(maxHeight: .infinity)
        }
    }
    static let zones: [[CGRect]] = [[(0, 0, 0.5, 1), (0.5, 0, 0.5, 1)], [(0, 0, 0.667, 1), (0.667, 0, 0.333, 1)], [(0, 0, 0.333, 1), (0.333, 0, 0.334, 1), (0.667, 0, 0.333, 1)], [(0, 0, 0.25, 1), (0.25, 0, 0.5, 1), (0.75, 0, 0.25, 1)], [(0, 0, 0.5, 1), (0.5, 0, 0.5, 0.5), (0.5, 0.5, 0.5, 0.5)], [(0, 0, 0.5, 0.5), (0.5, 0, 0.5, 0.5), (0, 0.5, 0.5, 0.5), (0.5, 0.5, 0.5, 0.5)]].map { $0.map { CGRect(x: $0.0, y: $0.1, width: $0.2, height: $0.3) } }
    private var layouts: some View {
        VStack(alignment: .leading, spacing: 8) {
            head("Snap the front window")
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: size == .medium ? 3 : 2), spacing: 10) {
                ForEach(0..<6) { l in GeometryReader { g in ForEach(Array(Self.zones[l].enumerated()), id: \.offset) { z, r in Go(to: url("do/snap/\(l)/\(z)")) { RoundedRectangle(cornerRadius: 5, style: .continuous).fill(z == 0 ? k.accent : k.fg.opacity(0.24)) }.frame(width: r.width * g.size.width - 3, height: r.height * g.size.height - 3).offset(x: r.minX * g.size.width, y: r.minY * g.size.height) } }.frame(height: size == .medium ? 47 : 84) }
            }
            Spacer(minLength: 0)
        }
    }
    private var switches: some View {
        VStack(alignment: .leading, spacing: 8) {
            if size == .large { head() }
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 7), count: size == .medium ? 4 : 2), spacing: 7) {
                ForEach(s.switches.prefix(8), id: \.id) { w in
                    Go(to: url("do/switch/\(w.id)")) {
                        Group {
                            if size == .medium { VStack(spacing: 5) { Image(systemName: w.symbol).font(.system(size: 16, weight: .bold)); Text(w.name).font(.system(size: 11, weight: .bold)).lineLimit(1).minimumScaleFactor(0.7) }.padding(.horizontal, 4) }
                            else { HStack(spacing: 8) { Image(systemName: w.symbol).font(.system(size: 16, weight: .bold)).frame(width: 24); VStack(alignment: .leading, spacing: 0) { Text(w.name).font(.system(size: 12.5, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8); Text(w.on ? "On" : "Off").font(.system(size: 11, weight: .semibold)).opacity(0.75) }; Spacer(minLength: 0) }.padding(.horizontal, 10) }
                        }
                        .foregroundStyle(w.on ? onAccent : k.dim).frame(maxWidth: .infinity).frame(height: size == .medium ? 61 : 62).background(tile(14, w.on))
                    }
                }
            }
            .frame(maxHeight: size == .medium ? .infinity : nil)
            Spacer(minLength: 0)
        }
    }
    private var everything: some View {
        HStack(alignment: .top, spacing: 26) {
            VStack(alignment: .leading, spacing: 10) {
                HStack { Text("Tactile").font(.giant(17)); Spacer(); asOf }
                HStack(alignment: .firstTextBaseline, spacing: 5) { giant(Bytes.split(s.free).0, 40); Text("\(Bytes.split(s.free).1) free").font(.system(size: 14, weight: .bold)) }
                stack.frame(height: 14)
                HStack(spacing: 12) { ForEach(Array([("CPU", s.cpu), ("Memory", s.memUsed / max(s.memTotal, 1)), ("Battery", Double(s.percent) / 100)].enumerated()), id: \.offset) { i, r in VStack(spacing: 4) { ZStack { ring(r.1, 8, k.shade(i)); Text("\(Int(r.1 * 100))").font(.system(size: 17, weight: .heavy)).monospacedDigit() }.frame(height: 74); Text(r.0).font(.system(size: 11, weight: .bold)).foregroundStyle(k.dim) }.frame(maxWidth: .infinity) } }
                Spacer(minLength: 0)
                HStack { fact("Chip", "\(Int(s.heat))°"); Spacer(); fact("Lid", "\(Int(s.lid))°"); Spacer(); fact("Ports", "\(s.ports.filter(\.on).count) in use"); Spacer(); fact("Slaps", "\(s.slaps)") }
            }
            if size == .extraLarge {
                VStack(alignment: .leading, spacing: 10) {
                    chart("CPU", s.cpuHistory, k.shade(0)).frame(height: 84)
                    if let c = s.clips.first { Go(to: url("do/clip/\(c.id)")) { HStack(spacing: 8) { Image(systemName: "doc.on.clipboard.fill").foregroundStyle(k.accent); Text(c.text).font(.system(size: 12.5, weight: .semibold)).lineLimit(1); Spacer(minLength: 0) }.padding(.horizontal, 10).frame(height: 34).background(tile(10)) } }
                    ForEach(Array(s.devices.prefix(2).enumerated()), id: \.offset) { _, d in deviceRow(d) }
                    Spacer(minLength: 0)
                    HStack(spacing: 7) { ForEach(s.switches.prefix(5), id: \.id) { w in Go(to: url("do/switch/\(w.id)")) { Image(systemName: w.symbol).font(.system(size: 16, weight: .bold)).foregroundStyle(w.on ? onAccent : k.dim).frame(maxWidth: .infinity).frame(height: 46).background(tile(13, w.on)) } } }
                }
            }
        }
    }

    // MARK: for fun

    private func tac(_ m: Mood) -> some View { Canvas { c, z in PetArt.draw(&c, z, m, m == .dancing ? 0.175 : 1.1, signs: k.fg) } }
    @ViewBuilder private var pet: some View {
        let p = s.pet ?? .init(on: false, name: "Tac", mood: .sleepy, food: 0, joy: 0), m = p.on ? p.mood : .sleepy
        if small {
            VStack(spacing: 2) { tac(m).frame(maxWidth: .infinity, maxHeight: .infinity); Text(p.name).font(.system(size: 15, weight: .black, design: .rounded)); note(p.on ? m.says : "Click to wake") }
        } else {
            HStack(spacing: 14) {
                tac(m).frame(width: 128).frame(maxHeight: .infinity)
                VStack(alignment: .leading, spacing: 7) {
                    Text(p.name).font(.system(size: 21, weight: .black, design: .rounded)).lineLimit(1); note(p.on ? m.says : "Fast asleep")
                    Spacer(minLength: 0)
                    if p.on {
                        level("carrot.fill", p.food, Dawn.amber); level("heart.fill", p.joy, Dawn.red)
                        HStack(spacing: 7) { chip("Feed", "do/pet/feed"); chip("Pat", "do/pet/pat") }.padding(.top, 2)
                    } else { chip("Wake up", "do/pet/on") }
                }
            }
        }
    }
    private func level(_ i: String, _ v: Double, _ c: Color) -> some View { HStack(spacing: 7) { Image(systemName: i).font(.system(size: 10, weight: .bold)).frame(width: 14); bar(v, k.accent == Dawn.ink ? k.accent : c, 7) } }

    @ViewBuilder private var achievements: some View {
        let g = s.goals ?? .init(won: 0, all: 16, last: [], next: [])
        if small {
            VStack(alignment: .leading, spacing: 5) {
                head(); Spacer(minLength: 0)
                HStack(alignment: .firstTextBaseline, spacing: 4) { giant("\(g.won)", 52); Text("of \(g.all)").font(.system(size: 14, weight: .bold)).foregroundStyle(k.dim) }
                bar(Double(g.won) / Double(max(g.all, 1)), k.accent)
                note(g.next.first.map { "Next: \($0.title)" } ?? "All of them")
            }
        } else {
            HStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 0) {
                    head().fixedSize(); Spacer(minLength: 0); HStack(alignment: .firstTextBaseline, spacing: 4) { giant("\(g.won)", 52); Text("of \(g.all)").font(.system(size: 13, weight: .bold)).foregroundStyle(k.dim).fixedSize() }; Spacer(minLength: 0)
                    HStack(spacing: -5) { ForEach(Array(g.last.prefix(5).enumerated()), id: \.offset) { i, x in Image(systemName: x).font(.system(size: 10, weight: .black)).foregroundStyle(onAccent).frame(width: 24, height: 24).background(Circle().fill(k.accent)).overlay(Circle().strokeBorder(k.fg == .white ? Dawn.ink : .white, lineWidth: 2)).zIndex(Double(9 - i)) } }
                }
                .frame(width: 104, alignment: .leading)
                VStack(alignment: .leading, spacing: 10) {
                    if g.next.isEmpty { Spacer(); Text("You have them all").font(.system(size: 20, weight: .heavy)); Spacer() }
                    ForEach(Array(g.next.prefix(3).enumerated()), id: \.offset) { _, x in
                        HStack(spacing: 9) { Image(systemName: x.symbol).font(.system(size: 14, weight: .bold)).foregroundStyle(k.accent).frame(width: 22); VStack(alignment: .leading, spacing: 4) { HStack { Text(x.title).font(.system(size: 12.5, weight: .bold)).lineLimit(1); Spacer(minLength: 4); Text("\(Int(x.done * 100))%").font(.system(size: 11.5, weight: .bold)).monospacedDigit().foregroundStyle(k.dim) }; bar(x.done, k.accent, 6) } }
                    }
                }
                .frame(maxHeight: .infinity)
            }
        }
    }

    private static let skies: [(id: String, name: String, symbol: String)] = [("rain", "Rain", "cloud.rain.fill"), ("storm", "Storm", "cloud.bolt.rain.fill"), ("snow", "Snow", "snowflake"), ("leaves", "Leaves", "leaf.fill"), ("petals", "Petals", "camera.macro")]
    /// A window with weather on it.
    private func scene(_ kind: String, _ on: Bool) -> some View {
        Canvas { c, z in
            let win = CGRect(x: z.width * 0.2, y: z.height * 0.5, width: z.width * 0.6, height: z.height * 0.5), wet = kind == "rain" || kind == "storm"
            c.fill(UnevenRoundedRectangle(topLeadingRadius: 9, topTrailingRadius: 9, style: .continuous).path(in: win), with: .color(k.fg.opacity(0.2)))
            for i in 0..<3 { c.fill(Path(ellipseIn: CGRect(x: win.minX + 8 + Double(i) * 8, y: win.minY + 8, width: 5, height: 5)), with: .color(k.fg.opacity(0.45))) }
            guard on else { return }
            let ink = kind == "leaves" ? (k.accent == Dawn.ink ? Dawn.ink : Dawn.amber) : kind == "petals" ? (k.accent == Dawn.ink ? Dawn.ink : Color(red: 1, green: 0.55, blue: 0.65)) : kind == "snow" ? k.fg : k.accent
            for i in 0..<34 {
                let a = (Double(i) * 0.7549 + 0.3).truncatingRemainder(dividingBy: 1), b = (Double(i) * 0.5698 + 0.05).truncatingRemainder(dividingBy: 1), x = a * z.width, y = b * z.height
                if win.contains(CGPoint(x: x, y: y)) { continue }
                if wet { var p = Path(); p.move(to: CGPoint(x: x, y: y)); p.addLine(to: CGPoint(x: x + (kind == "storm" ? 5 : 1.5), y: y + 12)); c.stroke(p, with: .color(ink.opacity(0.85)), style: .init(lineWidth: 1.8, lineCap: .round)) }
                else if kind == "snow" { let r = 1.5 + a * 1.7; c.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2)), with: .color(ink)) }
                else if i % 2 == 0 { var g = c; g.translateBy(x: x, y: y); g.rotate(by: .degrees(a * 360)); g.fill(Path(ellipseIn: CGRect(x: -5, y: -2.6, width: 10, height: 5.2)), with: .color(ink)) }
            }
            if !wet { // what has piled up on it
                let tops = [0.0, 6, 9, 7, 11, 8, 5, 0], w = win.width / Double(tops.count - 1), at = { (i: Int) in CGPoint(x: win.minX + Double(i) * w, y: win.minY + 4 - tops[i]) }
                var p = Path(); p.move(to: CGPoint(x: win.minX, y: win.minY + 6)); p.addLine(to: at(0))
                for i in 1..<tops.count { let a = at(i - 1), b = at(i); p.addCurve(to: b, control1: CGPoint(x: a.x + w / 2, y: a.y), control2: CGPoint(x: b.x - w / 2, y: b.y)) }
                p.addLine(to: CGPoint(x: win.maxX, y: win.minY + 6)); p.closeSubpath(); c.fill(p, with: .color(ink))
            }
            if kind == "storm" { var p = Path(); let o = CGPoint(x: z.width * 0.86, y: 2); p.move(to: o); p.addLine(to: CGPoint(x: o.x - 11, y: o.y + 21)); p.addLine(to: CGPoint(x: o.x - 2, y: o.y + 21)); p.addLine(to: CGPoint(x: o.x - 9, y: o.y + 40)); p.addLine(to: CGPoint(x: o.x + 9, y: o.y + 15)); p.addLine(to: CGPoint(x: o.x + 1, y: o.y + 15)); p.closeSubpath(); c.fill(p, with: .color(k.accent == Dawn.ink ? Dawn.ink : Dawn.amber)) }
        }
    }
    @ViewBuilder private var weather: some View {
        let w = s.sky ?? .init(on: false, kind: "rain", amount: 0.5, outside: nil), name = Self.skies.first { $0.id == w.kind }?.name ?? "Rain"
        if small {
            VStack(alignment: .leading, spacing: 3) { scene(w.kind, w.on).frame(maxWidth: .infinity, maxHeight: .infinity); giant(w.on ? (w.outside == "Dry outside" ? "Dry" : name) : "Clear", 26); note(w.on ? (w.outside == nil ? "On your desktop" : "Same as outside") : "Nothing falling") }
        } else {
            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 3) { scene(w.kind, w.on).frame(maxWidth: .infinity, maxHeight: .infinity); giant(w.on ? (w.outside == "Dry outside" ? "Dry" : name) : "Clear", 24) }.frame(width: 118)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 7), count: 3), spacing: 7) {
                    ForEach(Self.skies + [("off", "Off", "xmark")], id: \.id) { x in
                        let on = x.id == (w.on ? w.kind : "off")
                        Go(to: url("do/sky/\(x.id)")) { VStack(spacing: 5) { Image(systemName: x.symbol).font(.system(size: 16, weight: .bold)).frame(height: 18); Text(x.name).font(.system(size: 11, weight: .bold)).lineLimit(1) }.frame(maxWidth: .infinity).frame(height: 61).foregroundStyle(on ? onAccent : k.fg).background(tile(14, on)) }
                    }
                }
            }
        }
    }

    /// One beat, drawn the way a monitor does.
    private struct Beats: Shape {
        let n: Int
        func path(in r: CGRect) -> Path {
            var p = Path(); let w = r.width / Double(n), pts: [(Double, Double)] = [(0, 0), (0.28, 0), (0.34, 0.12), (0.4, 0), (0.45, -0.12), (0.51, 0.95), (0.57, -0.42), (0.62, 0), (0.74, 0.2), (0.82, 0), (1, 0)]
            for b in 0..<n { for (i, q) in pts.enumerated() { let c = CGPoint(x: r.minX + (Double(b) + q.0) * w, y: r.maxY - r.height * 0.32 - q.1 * r.height * 0.66); if b == 0, i == 0 { p.move(to: c) } else { p.addLine(to: c) } } }
            return p
        }
    }
    @ViewBuilder private var heartbeat: some View {
        let b = s.beats ?? [], last = b.last
        if let last {
            if small {
                VStack(alignment: .leading, spacing: 4) { head(); Beats(n: 2).stroke(k.accent, style: .init(lineWidth: 3, lineCap: .round, lineJoin: .round)).frame(maxHeight: .infinity); big("\(last.bpm)", "bpm"); ago(last.at) }
            } else {
                HStack(alignment: .bottom, spacing: 20) {
                    VStack(alignment: .leading, spacing: 2) { head(); Spacer(minLength: 0); big("\(last.bpm)", "bpm"); ago(last.at) }
                    VStack(spacing: 10) {
                        Beats(n: 4).stroke(k.accent, style: .init(lineWidth: 3, lineCap: .round, lineJoin: .round)).frame(maxHeight: .infinity)
                        chip("Read my pulse", "do/pulse/read")
                    }
                }
            }
        } else if small { empty("No pulse yet") }
        else { VStack(alignment: .leading, spacing: 8) { head(); Beats(n: 5).stroke(k.track, style: .init(lineWidth: 3, lineCap: .round, lineJoin: .round)).frame(maxHeight: .infinity); chip("Read my pulse", "do/pulse/read") } }
    }
    private func ago(_ d: Date) -> some View { note(Calendar.current.isDateInToday(d) ? "Today, \(d.formatted(date: .omitted, time: .shortened))" : d.formatted(.dateTime.day().month().hour().minute())) }

    // MARK: pieces

    private func url(_ path: String) -> URL { URL(string: "tactile://\(path)?k=\(s.key)") ?? URL(string: "tactile://page/overview")! }
    private var onAccent: Color { k.accent == Dawn.ink ? .white : Dawn.ink }
    private func head(_ t: String? = nil) -> some View { HStack(spacing: 6) { Image(systemName: kind.symbol).font(.system(size: 12, weight: .bold)).foregroundStyle(k.accent); Text(t ?? kind.title).font(.system(size: 12, weight: .bold)).lineLimit(1) } }
    private var asOf: some View { Text(s.date, style: .time).font(.system(size: 11, weight: .semibold)).foregroundStyle(k.dim) }
    private func note(_ t: String) -> some View { Text(t).font(.system(size: 11.5, weight: .semibold)).foregroundStyle(k.dim).lineLimit(1).minimumScaleFactor(0.8) }
    private func giant(_ t: String, _ z: CGFloat) -> some View { Text(t).font(.giant(z)).tracking(-1).lineLimit(1).minimumScaleFactor(0.4) }
    private func big(_ v: String, _ u: String) -> some View { HStack(alignment: .firstTextBaseline, spacing: 3) { giant(v, 40); Text(u).font(.system(size: 15, weight: .bold)).foregroundStyle(k.dim).fixedSize() } }
    private func fact(_ n: String, _ v: String) -> some View { VStack(alignment: .leading, spacing: 1) { Text(v).font(.system(size: 14, weight: .heavy)).monospacedDigit(); Text(n).font(.system(size: 11, weight: .semibold)).foregroundStyle(k.dim) }.fixedSize() }
    private func tile(_ r: CGFloat, _ on: Bool = false) -> some View { RoundedRectangle(cornerRadius: r, style: .continuous).fill(on ? k.accent : k.track) }
    private func chip(_ t: String, _ path: String) -> some View { Go(to: url(path)) { Text(t).font(.system(size: 12, weight: .bold)).lineLimit(1).frame(maxWidth: .infinity).frame(height: 28).background(tile(10)) } }
    private func bar(_ v: Double, _ c: Color, _ h: CGFloat = 8) -> some View { GeometryReader { g in ZStack(alignment: .leading) { Capsule().fill(k.track); Capsule().fill(c).frame(width: max(h, g.size.width * min(max(v, 0), 1))) } }.frame(height: h) }
    private func ring(_ v: Double, _ w: CGFloat, _ c: Color) -> some View { ZStack { Circle().stroke(k.track, lineWidth: w); Circle().trim(from: 0, to: min(max(v, 0), 1)).stroke(c, style: .init(lineWidth: w, lineCap: .round)).rotationEffect(.degrees(-90)) }.padding(w / 2) }
    private func ringFace(_ v: Double, _ n: (String, String), _ foot: String, _ c: Color? = nil) -> some View { ZStack { ring(v, 14, c ?? k.accent); VStack(spacing: 0) { Image(systemName: kind.symbol).font(.system(size: 12, weight: .bold)); HStack(alignment: .firstTextBaseline, spacing: 2) { giant(n.0, 28); Text(n.1).font(.system(size: 11, weight: .bold)).fixedSize() }; Text(foot).font(.system(size: 11, weight: .semibold)).foregroundStyle(k.dim).lineLimit(1).minimumScaleFactor(0.8) }.padding(.horizontal, 20) } }
    private func empty(_ t: String) -> some View { VStack(alignment: .leading) { head(); Spacer(); Text(t).font(.system(size: small ? 17 : 22, weight: .heavy)).foregroundStyle(k.dim) } }
}

struct Line: Shape {
    let values: [Double], top: Double
    var closed = false
    func path(in r: CGRect) -> Path {
        var p = Path()
        guard values.count > 1, top > 0 else { return p }
        let pts = values.enumerated().map { CGPoint(x: r.width * CGFloat($0.offset) / CGFloat(values.count - 1), y: r.height * (1 - CGFloat(min(max($0.element / top, 0), 1)) * 0.94) - 1) }
        p.move(to: pts[0]); pts.dropFirst().forEach { p.addLine(to: $0) }
        if closed { p.addLine(to: CGPoint(x: r.width, y: r.height)); p.addLine(to: CGPoint(x: 0, y: r.height)); p.closeSubpath() }
        return p
    }
}
