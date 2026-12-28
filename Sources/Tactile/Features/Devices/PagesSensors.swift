import AppKit
import AVFoundation
import SwiftUI

// MARK: - Motion & alarm

struct SpiritLevel: View {
    let pitch: Double
    let roll: Double

    var body: some View {
        GeometryReader { g in
            let r = min(g.size.width, g.size.height) / 2
            let level = abs(pitch) < 0.5 && abs(roll) < 0.5
            ZStack {
                Circle().fill(RadialGradient(colors: [Color.green.opacity(0.25), Color.green.opacity(0.08)], center: .center, startRadius: 0, endRadius: r))
                Circle().strokeBorder(Color.white.opacity(0.25), lineWidth: 1)
                Circle().strokeBorder(Color.white.opacity(0.4), lineWidth: 1).frame(width: r * 0.36, height: r * 0.36)
                Path { p in p.move(to: CGPoint(x: r, y: 0)); p.addLine(to: CGPoint(x: r, y: 2 * r)); p.move(to: CGPoint(x: 0, y: r)); p.addLine(to: CGPoint(x: 2 * r, y: r)) }
                    .stroke(Color.white.opacity(0.12))
                    .frame(width: 2 * r, height: 2 * r)
                Circle()
                    .fill(level ? Color.green : Color.white)
                    .frame(width: r * 0.3, height: r * 0.3)
                    .shadow(color: level ? .green : .white.opacity(0.4), radius: 6)
                    .offset(x: CGFloat(max(-1, min(1, -roll / 15))) * r * 0.8, y: CGFloat(max(-1, min(1, pitch / 15))) * r * 0.8)
                    .animation(.interactiveSpring(response: 0.25, dampingFraction: 0.7), value: pitch)
                    .animation(.interactiveSpring(response: 0.25, dampingFraction: 0.7), value: roll)
            }
            .frame(width: 2 * r, height: 2 * r)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct MotionPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var motion = MotionHub.shared
    @ObservedObject private var alarm = TheftAlarm.shared
    @ObservedObject private var key = SensorKey.shared

    var body: some View {
        PageForm(heroHeight: 190) {
            HStack(spacing: 20) {
                VStack(spacing: 6) {
                    SpiritLevel(pitch: motion.pitch, roll: motion.roll).frame(width: 140, height: 140)
                    Text(String(format: "pitch %.1f°  ·  roll %.1f°", motion.pitch, motion.roll)).font(.system(size: 11, design: .rounded)).monospacedDigit()
                        .foregroundStyle(.white.faint(0.7))
                }
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Seismograph").font(.system(size: 12, weight: .semibold))
                        Spacer()
                        Text(String(format: "%.1f mg vibration  ·  %.0f°/s", motion.vibration, motion.rotation))
                            .font(.system(size: 11, design: .rounded)).monospacedDigit().foregroundStyle(.white.faint(0.6))
                    }
                    Sparkline(values: motion.seismo, range: 0...max(20, motion.seismo.max() ?? 0), color: .red)
                    HStack(spacing: 8) {
                        Label(motion.surface.label, systemImage: motion.surface.symbol)
                            .font(.system(size: 13, weight: .semibold))
                        Spacer()
                        if key.active { Label("Sensor key held", systemImage: "hand.point.up.left.fill").foregroundStyle(Dawn.tangerine).font(.caption) }
                    }
                }
            }
        } content: {
            Section {
                Toggle("Enable motion controls", isOn: $store.config.motion.enabled)
                Picker("Sensor key", selection: $store.config.motion.sensorKey) {
                    ForEach(TriggerKey.allCases) { Text($0.label).tag($0) }
                }
                Toggle("Hold the key and tilt the Mac to scroll", isOn: $store.config.motion.tiltScroll)
                if store.config.motion.tiltScroll {
                    SliderRow(title: "Tilt sensitivity", value: $store.config.motion.tiltSensitivity, range: 0.3...3) { String(format: "%.1f×", $0) }
                }
                Toggle("Hold the key and move the lid as a dial", isOn: $store.config.motion.lidDial)
                if store.config.motion.lidDial {
                    Picker("Lid dial controls", selection: $store.config.motion.lidDialFunction) {
                        ForEach(EdgeFunction.allCases.filter { $0 != .none }) { Label($0.label, systemImage: $0.symbol).tag($0) }
                    }
                }
            } header: { Text("Tilt & lid dial") } footer: {
                Footnote("Hold the sensor key for a moment (on its own), then tilt or move the lid. Typing while holding it cancels, so shortcuts still work. Must differ from the control pad key.")
            }
            Section {
                Toggle("Tell me when the Mac moves between desk and lap", isOn: $store.config.motion.lapToast)
                Toggle("Lock the screen when the Mac is carried around open", isOn: $store.config.motion.carryLock)
            } header: { Text("Where is the Mac?") } footer: {
                Footnote("Uses vibration and step-like bounces from the accelerometer. A desk is very still; a lap moves with your breathing.")
            }
            Section {
                HStack {
                    Image(systemName: alarm.state == .triggered ? "light.beacon.max.fill" : alarm.state == .disarmed ? "lock.open.fill" : "lock.shield.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(alarm.state == .triggered ? .red : alarm.state == .disarmed ? .secondary : .green)
                    VStack(alignment: .leading) {
                        Text(alarmTitle).font(.headline)
                        if !alarm.lastReason.isEmpty { Text("Last trigger: \(alarm.lastReason)").font(.caption).foregroundStyle(.secondary) }
                    }
                    Spacer()
                    if alarm.state == .disarmed {
                        Button("Arm now") { alarm.arm() }.buttonStyle(.borderedProminent)
                    } else {
                        Button("Disarm…") { alarm.disarmWithAuth() }.buttonStyle(.borderedProminent).tint(.red)
                    }
                }
                Toggle("Arm automatically when the screen locks", isOn: $store.config.motion.alarmAutoArmOnLock)
                Toggle("Also trigger when the charger is unplugged", isOn: $store.config.motion.alarmOnUnplug)
                Toggle("Take a camera photo when triggered", isOn: $store.config.motion.alarmPhoto)
                Toggle("Allow the alarm (needed for auto-arm)", isOn: $store.config.motion.alarmEnabled)
                if !alarm.photos.isEmpty {
                    HStack {
                        Text("\(alarm.photos.count) alarm photo\(alarm.photos.count == 1 ? "" : "s")")
                        Spacer()
                        Button("Show") { NSWorkspace.shared.open(TheftAlarm.photoFolder) }
                    }
                }
            } header: { Text("Theft alarm") } footer: {
                Footnote("Once armed, moving, tilting or picking up the Mac (or moving the lid) sounds a siren at full volume. Unlocking the Mac disarms it; in the app, disarming asks for Touch ID or your password. Closing the lid puts the Mac to sleep, which stops the alarm.")
            }
        }
        .live({ MotionHub.shared.retainUI() }, { MotionHub.shared.releaseUI() })
    }

    private var alarmTitle: String {
        switch alarm.state {
        case .disarmed: return "Disarmed"
        case .arming(let n): return "Arming in \(n) s — step away"
        case .armed: return "Armed"
        case .triggered: return "Triggered!"
        }
    }
}

// MARK: - Ambient light

struct LightPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var light = LightController.shared

    var body: some View {
        PageForm(heroHeight: 150) {
            HStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    BigValue(value: light.lux.map { String(format: $0 < 10 ? "%.1f" : "%.0f", $0) } ?? "—", unit: "lux", caption: caption)
                    if light.covered { Label("Covered", systemImage: "hand.raised.fill").foregroundStyle(Dawn.tangerine).font(.caption) }
                }
                .frame(width: 220, alignment: .leading)
                Sparkline(values: light.history, color: Dawn.amber)
            }
        } content: {
            Section {
                Toggle("Use the ambient light sensor", isOn: $store.config.light.enabled)
                if !AmbientLightSensor.shared.available {
                    Label("No ambient light sensor found", systemImage: "exclamationmark.triangle").foregroundStyle(Dawn.tangerine)
                }
            } footer: {
                Footnote("The sensor sits next to the camera. Readings are what macOS uses for auto-brightness.")
            }
            Section {
                Toggle("Switch Dark Mode with the room's light", isOn: $store.config.light.autoDark)
                SliderRow(title: "Dark below", value: $store.config.light.darkLux, range: 1...100) { "\(Int($0)) lux" }
                SliderRow(title: "Light above", value: $store.config.light.lightLux, range: 10...800) { "\(Int($0)) lux" }
                Button(Appearance.isDark ? "Switch to Light Mode now" : "Switch to Dark Mode now") { Appearance.setDark(!Appearance.isDark) }
            } header: { Text("Automatic Dark Mode") } footer: {
                Footnote("Waits 30 seconds of steady light before switching. macOS asks once to let Tactile control System Events.")
            }
            Section {
                Toggle("Cover the sensor with your hand to trigger an action", isOn: $store.config.light.coverGesture)
                ActionEditor(title: "Wave action", action: $store.config.light.coverAction)
            } header: { Text("Wave gesture") } footer: {
                Footnote("Hold a hand over the camera area for half a second to two seconds, then move it away.")
            }
        }
        .live({ LightController.shared.retainUI() }, { LightController.shared.releaseUI() })
    }

    private var caption: String {
        guard let l = light.lux else { return "Sensor unavailable" }
        return l < 10 ? "Dark room" : l < 100 ? "Dim" : l < 500 ? "Indoor light" : l < 5000 ? "Bright" : "Daylight"
    }
}

// MARK: - Trackpad force

struct ForcePage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var lab = ForceLab.shared

    var body: some View {
        VStack(spacing: 12) {
            Picker("", selection: $lab.mode) {
                ForEach(ForceLab.Mode.allCases) { Label($0.label, systemImage: $0.symbol).tag($0) }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .frame(maxWidth: 560)

            ZStack {
                RoundedRectangle(cornerRadius: corner(18), style: .continuous).fill(lab.mode == .signature ? Color.white : Color.black.opacity(0.9))
                Group {
                    switch lab.mode {
                    case .scale: scale
                    case .sketch, .signature: StrokeCanvas(strokes: lab.strokes, signature: lab.mode == .signature).padding(8)
                    case .drums: drums
                    case .piano: piano
                    }
                }
                .padding(12)
                .blur(radius: lab.capturing ? 0 : 12)
                .opacity(lab.capturing ? 1 : 0.35)
                touchDots
                if !lab.capturing {
                    VStack(spacing: 10) {
                        Image(systemName: "hand.point.up.left.fill").font(.system(size: 30))
                        Text("Start capture to use the trackpad here").font(.headline)
                        Text("The pointer freezes and clicks are blocked until you press Esc.").font(.caption).foregroundStyle(.secondary)
                        Button("Start capture") { lab.startCapture() }.buttonStyle(.borderedProminent).controlSize(.large)
                    }
                    .padding(24)
                    .background(Color(white: 0.13), in: RoundedRectangle(cornerRadius: corner(16)))
                    .shadow(color: .black.opacity(0.5), radius: 20)
                }
            }
            .aspectRatio(max(MultitouchMonitor.shared.aspect, 1.2), contentMode: .fit)
            .environment(\.colorScheme, lab.mode == .signature ? .light : .dark)
            .overlay(alignment: .top) {
                if lab.capturing {
                    Label("Capturing the trackpad — press Esc to stop", systemImage: "record.circle")
                        .font(.system(size: 12, weight: .semibold))
                        .padding(.horizontal, 12).padding(.vertical, 6)
                        .background(Pill().fill(Color.red.opacity(0.85)))
                        .foregroundStyle(.white)
                        .padding(10)
                }
            }

            HStack {
                switch lab.mode {
                case .scale:
                    Button("Zero (tare)") { lab.zero() }.keyboardShortcut("t", modifiers: [])
                    Button(lab.held == nil ? "Hold reading" : "Release") { lab.hold() }
                    Spacer()
                    Text("Keep a finger lightly touching while weighing — the trackpad only reports force when it senses skin.").font(.caption).foregroundStyle(.secondary)
                case .sketch, .signature:
                    if lab.mode == .sketch {
                        ForEach([Dawn.sky, Dawn.tangerine, .yellow, .green, .white], id: \.self) { c in
                            Circle().fill(c).frame(width: 18, height: 18)
                                .overlay(Circle().strokeBorder(Color.primary, lineWidth: lab.inkColor == c ? 2 : 0))
                                .onTapGesture { lab.inkColor = c }
                        }
                    }
                    Button("Clear") { lab.clearDrawing() }
                    Button("Export PNG…") { lab.exportDrawing() }
                    Spacer()
                    Text(lab.mode == .signature ? "Exports with a transparent background." : "Press harder for thicker lines.").font(.caption).foregroundStyle(.secondary)
                case .drums:
                    Text("Eight pads: top row (far half of the trackpad) and bottom row. Hit harder for louder.").font(.caption).foregroundStyle(.secondary)
                    Spacer()
                case .piano:
                    Text("Two octaves from middle C. Black keys live on the far half of the trackpad. Chords work.").font(.caption).foregroundStyle(.secondary)
                    Spacer()
                }
                if lab.capturing { Button("Stop (Esc)") { lab.stopCapture() } }
            }
        }
        .padding(20)
        .onDisappear { lab.stopCapture() }
    }

    private var scale: some View {
        VStack(spacing: 8) {
            Text(String(format: "%.0f", lab.held ?? lab.grams))
                .font(.system(size: 110, weight: .bold, design: .rounded)).monospacedDigit()
                .contentTransition(.numericText())
                .animation(.snappy, value: Int(lab.grams))
            Text("grams").font(.title2.weight(.semibold)).foregroundStyle(.white.faint(0.6))
            HStack(spacing: 14) {
                Label(lab.stable ? "Stable" : "Settling…", systemImage: lab.stable ? "checkmark.seal.fill" : "waveform.path")
                    .foregroundStyle(lab.stable ? .green : .orange)
                if lab.held != nil { Label("Held", systemImage: "pin.fill").foregroundStyle(.yellow) }
                Text(String(format: "raw %.0f  ·  tare %.0f", lab.rawPressure, lab.tare)).foregroundStyle(.white.faint(0.5)).monospacedDigit()
            }
            .font(.system(size: 12, weight: .medium))
        }
        .foregroundStyle(.white)
    }

    private var drums: some View {
        VStack(spacing: 10) {
            ForEach(0..<2, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(0..<4, id: \.self) { col in
                        let i = row * 4 + col
                        let pad = ForceLab.drumPads[i]
                        let lit = lab.litPads[i]
                        RoundedRectangle(cornerRadius: corner(14), style: .continuous)
                            .fill(pad.color.opacity(lit.map { 0.35 + 0.65 * $0 } ?? 0.18))
                            .overlay(Text(pad.name).font(.system(size: 14, weight: .bold, design: .rounded)).foregroundStyle(.white))
                            .scaleEffect(lit == nil ? 1 : 0.96)
                            .animation(.spring(response: 0.15, dampingFraction: 0.5), value: lit)
                    }
                }
            }
        }
    }

    private var piano: some View {
        GeometryReader { g in
            let whiteW = g.size.width / 14
            ZStack(alignment: .topLeading) {
                HStack(spacing: 2) {
                    ForEach(0..<14, id: \.self) { w in
                        let note = 60 + (w / 7) * 12 + [0, 2, 4, 5, 7, 9, 11][w % 7]
                        RoundedRectangle(cornerRadius: corner(6)).fill(lab.litKeys.contains(note) ? Dawn.tangerine : Color.white)
                    }
                }
                ForEach(0..<14, id: \.self) { w in
                    if [0, 1, 3, 4, 5].contains(w % 7), w < 13 {
                        let note = 60 + (w / 7) * 12 + [0, 2, 4, 5, 7, 9, 11][w % 7] + 1
                        RoundedRectangle(cornerRadius: corner(5)).fill(lab.litKeys.contains(note) ? Dawn.tangerine : Color.black)
                            .frame(width: whiteW * 0.62, height: g.size.height * 0.55)
                            .offset(x: whiteW * (CGFloat(w) + 0.69))
                    }
                }
            }
        }
    }

    private var touchDots: some View {
        GeometryReader { g in
            ForEach(lab.touches) { t in
                let d = 18 + min(40, t.pressure / 6)
                Circle()
                    .fill(Dawn.tangerine.opacity(0.35))
                    .overlay(Circle().strokeBorder(Dawn.tangerine, lineWidth: 2))
                    .frame(width: d, height: d)
                    .position(x: t.x * g.size.width, y: (1 - t.y) * g.size.height)
            }
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Sound

struct SoundPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var mic = MicMonitor.shared
    @ObservedObject private var spectrum = AudioSpectrum.shared

    var body: some View {
        PageForm(heroHeight: 170) {
            HStack(spacing: 22) {
                VStack(alignment: .leading, spacing: 8) {
                    BigValue(value: mic.running ? String(format: "%.0f", mic.level + 100) : "—", unit: "dB", caption: noiseLabel)
                    MeterBar(value: (mic.level + 70) / 70, color: mic.level > -20 ? .red : mic.level > -40 ? .yellow : .green)
                    HStack {
                        if let p = mic.pitch { Label(String(format: "Whistle %.0f Hz", p), systemImage: "music.note").foregroundStyle(Dawn.sky) }
                        if !mic.lastEvent.isEmpty { Label(mic.lastEvent, systemImage: "hands.clap.fill").foregroundStyle(Dawn.tangerine) }
                    }
                    .font(.caption)
                }
                .frame(width: 240, alignment: .leading)
                VStack(alignment: .leading, spacing: 6) {
                    Text("Microphone (last 7 s)").font(.caption).foregroundStyle(.white.faint(0.6))
                    Sparkline(values: mic.history, range: -80...0, color: Dawn.tangerine)
                    Text("Playing on this Mac").font(.caption).foregroundStyle(.white.faint(0.6))
                    HStack(alignment: .bottom, spacing: 4) {
                        ForEach(0..<spectrum.bands.count, id: \.self) { i in
                            Pill().fill(LinearGradient(colors: [Dawn.tangerine, .orange], startPoint: .bottom, endPoint: .top))
                                .frame(height: max(3, CGFloat(spectrum.bands[i]) * 40))
                        }
                    }
                    .frame(height: 40, alignment: .bottom)
                    .animation(.linear(duration: 0.05), value: spectrum.bands)
                }
            }
        } content: {
            Section {
                if mic.denied {
                    Label("Microphone access is off for Tactile", systemImage: "mic.slash.fill").foregroundStyle(Dawn.tangerine)
                }
                Toggle("Listen in the background for claps and whistles", isOn: $store.config.audio.micEnabled)
                Toggle("Double clap", isOn: $store.config.audio.clapEnabled)
                ActionEditor(title: "Double clap does", action: $store.config.audio.clapAction)
                Toggle("Whistle (hold a note for half a second)", isOn: $store.config.audio.whistleEnabled)
                ActionEditor(title: "Whistle does", action: $store.config.audio.whistleAction)
            } header: { Text("Sound commands") } footer: {
                Footnote("Audio is analysed live and never recorded. The orange microphone dot shows in the menu bar while Tactile listens.")
            }
            Section {
                Toggle("Notch visualizer follows the real audio", isOn: $store.config.audio.realVisualizer)
                LabeledContent("System audio", value: spectrum.status)
            } header: { Text("Visualizer") } footer: {
                Footnote("macOS asks once to let Tactile capture system audio. It's only turned into equalizer bars.")
            }
        }
        .live({ MicMonitor.shared.retainUI(); AudioSpectrum.shared.retain(key: "soundPage") },
              { MicMonitor.shared.releaseUI(); AudioSpectrum.shared.release(key: "soundPage") })
    }

    private var noiseLabel: String {
        guard mic.running else { return mic.denied ? "Microphone blocked" : "Starting…" }
        let l = mic.level
        return l < -60 ? "Quiet room" : l < -40 ? "Conversation" : l < -20 ? "Loud" : "Very loud"
    }
}

// MARK: - Camera

struct CameraPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var camera = CameraHub.shared
    @ObservedObject private var vision = VisionLab.shared

    var body: some View {
        PageForm(heroHeight: 300) {
            HStack(spacing: 18) {
                ZStack {
                    if camera.denied {
                        VStack {
                            Image(systemName: "video.slash.fill").font(.largeTitle)
                            Text("Camera access is off for Tactile")
                        }
                    } else {
                        CameraPreview(session: camera.session)
                        overlay
                    }
                }
                .aspectRatio(4 / 3, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: corner(12), style: .continuous))
                VStack(alignment: .leading, spacing: 12) {
                    status("person.fill.viewfinder", "Presence", vision.away ? "Away" : vision.present ? "You're here" : "Looking…", vision.present ? .green : .orange)
                    status("hand.raised.fill", "Gesture", vision.gesture.map { $0 == "palm" ? "Open palm" : "Peace sign" } ?? "None", vision.gesture == nil ? .white.opacity(0.5) : Dawn.sky)
                    status("figure.stand", "Posture", vision.postureNote, vision.postureBad ? .orange : .green)
                    Button("Calibrate posture (sit up straight)") { vision.calibratePosture() }
                        .disabled(vision.face == nil)
                    Spacer()
                }
                .frame(width: 260, alignment: .leading)
            }
        } content: {
            Section {
                Toggle("Notice when I walk away", isOn: $store.config.camera.presence)
                Picker("When I'm away", selection: $store.config.camera.awayAction) {
                    ForEach(AwayAction.allCases) { Text($0.label).tag($0) }
                }
                SliderRow(title: "After", value: $store.config.camera.awayDelay, range: 5...120) { "\(Int($0)) s" }
            } header: { Text("Presence") } footer: {
                Footnote("Dimming and pausing are undone when you come back. The camera light stays on while these features run.")
            }
            Section("Hand gestures") {
                Toggle("Recognize hand gestures", isOn: $store.config.camera.gestures)
                ActionEditor(title: "Open palm ✋", action: $store.config.camera.palmAction)
                ActionEditor(title: "Peace sign ✌️", action: $store.config.camera.peaceAction)
            }
            Section {
                Toggle("Posture reminders", isOn: $store.config.camera.posture)
            } header: { Text("Posture") } footer: {
                Footnote("Compares your face position with the calibrated pose; reminds you after 20 seconds of slouching or leaning in (at most every 10 minutes).")
            }
        }
        .live({ VisionLab.shared.retainUI(); CameraHub.shared.acquire("page") }, { VisionLab.shared.releaseUI(); CameraHub.shared.relinquish("page") })
    }

    private var overlay: some View {
        GeometryReader { g in
            // Vision coordinates: origin bottom-left; the preview is mirrored.
            if let f = vision.face {
                Rectangle().strokeBorder(vision.postureBad ? Dawn.tangerine : Color.green, lineWidth: 2)
                    .frame(width: f.width * g.size.width, height: f.height * g.size.height)
                    .position(x: (1 - f.midX) * g.size.width, y: (1 - f.midY) * g.size.height)
            }
            ForEach(Array(vision.hand.enumerated()), id: \.offset) { _, p in
                Circle().fill(Dawn.sky).frame(width: 6, height: 6)
                    .position(x: (1 - p.x) * g.size.width, y: (1 - p.y) * g.size.height)
            }
        }
    }

    private func status(_ icon: String, _ title: String, _ value: String, _ color: Color) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon).foregroundStyle(color).frame(width: 22)
            VStack(alignment: .leading, spacing: 1) {
                Text(title).font(.caption).foregroundStyle(.white.faint(0.6))
                Text(value).font(.system(size: 14, weight: .semibold))
            }
        }
    }
}

// MARK: - Haptics & keyboard

struct HapticsPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var morse = HapticMorse.shared
    @ObservedObject private var metronome = Metronome.shared
    @ObservedObject private var kb = KeyboardFX.shared
    @ObservedObject private var timer = FocusTimer.shared
    @State private var text = "SOS"
    @State private var audible = false

    var body: some View {
        PageForm(heroHeight: 120) {
            HStack(spacing: 28) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Rest a finger on the trackpad to feel these").font(.caption).foregroundStyle(.white.faint(0.6))
                    HStack {
                        Button { morse.tellTime(audible: audible) } label: { Label("Feel the time", systemImage: "clock.badge") }
                            .buttonStyle(.borderedProminent).tint(Dawn.amber)
                        Button { metronome.toggle() } label: { Label(metronome.running ? "Stop metronome" : "Start metronome", systemImage: "metronome") }
                            .buttonStyle(.bordered)
                    }
                    if morse.playing { Text("Playing: \(morse.current)").font(.caption).foregroundStyle(Dawn.amber) }
                }
                HStack(spacing: 6) {
                    ForEach(0..<metronome.beats, id: \.self) { i in
                        Circle().fill(metronome.running && i == metronome.beat ? (i == 0 ? Dawn.tangerine : Color.white) : Color.white.opacity(0.15))
                            .frame(width: 16, height: 16)
                    }
                }
            }
        } content: {
            HapticSections(store: store)
            Section {
                HStack {
                    TextField("Text", text: $text).textFieldStyle(.roundedBorder)
                    Button("Tap it out") { morse.play(text: text, audible: audible) }
                    if morse.playing { Button("Stop") { morse.stop() } }
                }
                Toggle("Also beep while tapping", isOn: $audible)
            } header: { Text("Haptic Morse") } footer: {
                Footnote("Light tap = dot, firm tap = dash. \"Feel the time\" works like a minute-repeater watch: firm taps for hours, double taps for quarter hours, light taps for minutes. Also available as an action for slaps, knocks and gestures.")
            }
            Section("Metronome") {
                SliderRow(title: "Tempo", value: $store.config.effects.metronomeBPM, range: 40...220) { "\(Int($0)) bpm" }
                Stepper("Beats per bar: \(store.config.effects.metronomeBeats)", value: $store.config.effects.metronomeBeats, in: 1...12)
                Toggle("Audible click", isOn: $metronome.audible)
            }
            Section {
                Toggle("Haptic countdown (a tap per minute in the last five, three taps at the end)", isOn: $store.config.effects.hapticTimer)
                HStack {
                    ForEach([5, 15, 25, 50], id: \.self) { m in Button("\(m) min") { timer.start(minutes: Double(m)) } }
                    if timer.running { Button("Cancel") { timer.cancel() } ; Text(FocusTimer.format(timer.remaining)).monospacedDigit() }
                }
            } header: { Text("Focus timer") }
            Section {
                Toggle("Breathe slowly while a focus timer runs", isOn: $store.config.effects.keyboardBreathing)
                Toggle("Flash on events (slaps, ports, devices, notifications from Tactile)", isOn: $store.config.effects.keyboardFlash)
                Toggle("Pulse to the music (uses system audio capture)", isOn: $store.config.effects.keyboardMusicPulse)
                HStack {
                    LabeledContent("Now", value: kb.mode)
                    Spacer()
                    Button("Test flash") { kb.flash(duration: 0.3) }
                }
            } header: { Text("Keyboard backlight") } footer: {
                Footnote("Your normal backlight level is restored when an effect ends.")
            }
        }
        .onChange(of: store.config.effects.metronomeBPM) { _, _ in metronome.restartIfRunning() }
    }
}
