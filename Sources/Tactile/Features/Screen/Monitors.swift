import AppKit
import Combine
import CoreGraphics
import IOKit
import MetalKit
import SwiftUI

// MARK: - Talking to a monitor over its cable (DDC/CI)

enum DDC {
    enum Code: UInt8 { case brightness = 0x10, contrast = 0x12, volume = 0x62, mute = 0x8D }

    private typealias Make = @convention(c) (CFAllocator?, io_service_t) -> Unmanaged<CFTypeRef>?
    private typealias Move = @convention(c) (CFTypeRef, UInt32, UInt32, UnsafeMutableRawPointer, UInt32) -> IOReturn
    private typealias Info = @convention(c) (UInt32) -> Unmanaged<CFDictionary>?
    private static let lib = dlopen("/System/Library/Frameworks/CoreDisplay.framework/CoreDisplay", RTLD_NOW)
    private static func f<T>(_ n: String, _: T.Type) -> T? { dlsym(lib, n).map { unsafeBitCast($0, to: T.self) } }
    private static let make = f("IOAVServiceCreateWithService", Make.self), reads = f("IOAVServiceReadI2C", Move.self), writes = f("IOAVServiceWriteI2C", Move.self), info = f("CoreDisplay_DisplayCreateInfoDictionary", Info.self)

    /// `IOService:/…/dispext0@88000000/IOMobileFramebufferShim` → `dispext0`
    static func port(_ path: String) -> String? { path.split(separator: "/").first { $0.hasPrefix("disp") && $0.contains("@") }.map { String($0.prefix { $0 != "@" }) } }
    /// `…/dispext0:dcpav-service-epic:0/DCPAVServiceProxy` → `dispext0`
    static func servicePort(_ path: String) -> String? { path.split(separator: "/").first { $0.hasPrefix("disp") && $0.contains(":dcpav") }.map { String($0.prefix { $0 != ":" }) } }

    static func name(_ id: CGDirectDisplayID) -> String? { (info?(id)?.takeRetainedValue() as? [String: Any])?["IODisplayLocation"] as? String }

    static func service(for id: CGDirectDisplayID) -> CFTypeRef? {
        guard CGDisplayIsBuiltin(id) == 0, let make, let want = name(id).flatMap(port) else { return nil }
        var it: io_iterator_t = 0
        guard IORegistryEntryCreateIterator(IORegistryGetRootEntry(kIOMainPortDefault), "IOService", IOOptionBits(kIORegistryIterateRecursively), &it) == KERN_SUCCESS else { return nil }
        defer { IOObjectRelease(it) }
        while case let e = IOIteratorNext(it), e != 0 {
            defer { IOObjectRelease(e) }
            var n = [CChar](repeating: 0, count: 128)
            guard IORegistryEntryGetName(e, &n) == KERN_SUCCESS, String(cString: n) == "DCPAVServiceProxy" else { continue }
            var p = [CChar](repeating: 0, count: 512)
            guard IORegistryEntryGetPath(e, "IOService", &p) == KERN_SUCCESS, servicePort(String(cString: p)) == want else { continue }
            return make(kCFAllocatorDefault, e)?.takeRetainedValue()
        }
        return nil
    }

    static func packet(_ body: [UInt8]) -> [UInt8] {
        var p = [UInt8(0x80 | body.count)] + body // the first byte of the body says ask (1) or set (3)
        p.append(p.reduce(0x6E ^ 0x51, ^)); return p
    }
    /// The monitor's answer: what it is at and how far it goes.
    static func parse(_ r: [UInt8], _ c: UInt8) -> (now: Int, most: Int)? {
        guard r.count >= 11, r[2] == 0x02, r[3] == 0, r[4] == c, r[0..<10].reduce(0x50, ^) == r[10] else { return nil }
        return (Int(r[8]) << 8 | Int(r[9]), Int(r[6]) << 8 | Int(r[7]))
    }
    /// Call these off the main thread: monitors take their time.
    static func read(_ s: CFTypeRef, _ c: Code) -> (now: Int, most: Int)? {
        guard let reads, let writes else { return nil }
        for _ in 0..<4 {
            var p = packet([0x01, c.rawValue])
            for _ in 0..<2 { _ = writes(s, 0x37, 0x51, &p, UInt32(p.count)); usleep(10_000) }
            usleep(50_000)
            var r = [UInt8](repeating: 0, count: 11)
            if reads(s, 0x37, 0x51, &r, 11) == kIOReturnSuccess, let v = parse(r, c.rawValue) { return v }
            usleep(20_000)
        }
        return nil
    }
    @discardableResult static func write(_ s: CFTypeRef, _ c: Code, _ v: Int) -> Bool {
        guard let writes else { return false }
        var p = packet([0x03, c.rawValue, UInt8(v >> 8 & 0xFF), UInt8(v & 0xFF)]), ok = false
        for _ in 0..<2 { ok = writes(s, 0x37, 0x51, &p, UInt32(p.count)) == kIOReturnSuccess || ok; usleep(10_000) }
        return ok
    }
}

// MARK: - The monitors

final class Monitors: ObservableObject {
    static let shared = Monitors()
    struct Monitor: Identifiable, Equatable {
        let id: CGDirectDisplayID, name: String, builtIn: Bool
        var brightness: Double, volume: Double?
        /// The monitor doesn't listen, so Tactile darkens its picture.
        var software = false
    }
    @Published private(set) var all: [Monitor] = []
    @Published private(set) var looking = false
    private var links: [CGDirectDisplayID: (service: CFTypeRef, bright: Int, volume: Int)] = [:]
    private let queue = DispatchQueue(label: "tactile.ddc", qos: .userInitiated)
    private var waiting: [String: Int] = [:]
    private var tap: CFMachPort?, source: CFRunLoopSource?
    private var bag = Set<AnyCancellable>()

    func start() {
        NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { [weak self] _ in DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { self?.find(); ExtraBright.shared.apply() } }
        ConfigStore.shared.$config.map(\.monitors).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] c in
            self?.listen(c.keys); if c.keys, self?.all.isEmpty == true { self?.find() }
            DispatchQueue.main.async { ExtraBright.shared.apply() }
        }.store(in: &bag)
    }
    func shutdown() { listen(false); ExtraBright.shared.stop(); if all.contains(where: { $0.software && $0.brightness < 1 }) { CGDisplayRestoreColorSyncSettings() } }
    func demo(_ l: [Monitor]) { all = l }

    func find() {
        guard !ConfigStore.pretend else { return }
        looking = true
        let l = NSScreen.screens.compactMap { s in (s.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID).map { ($0, s.localizedName) } }
        queue.async {
            var out: [Monitor] = [], links: [CGDirectDisplayID: (CFTypeRef, Int, Int)] = [:]
            for (id, name) in l {
                if CGDisplayIsBuiltin(id) != 0 { out.append(Monitor(id: id, name: name, builtIn: true, brightness: DisplayBrightness.get() ?? 1, volume: nil)); continue }
                if let s = DDC.service(for: id), let b = DDC.read(s, .brightness), b.most > 0 {
                    let v = DDC.read(s, .volume)
                    links[id] = (s, b.most, v?.most ?? 0)
                    out.append(Monitor(id: id, name: name, builtIn: false, brightness: Double(b.now) / Double(b.most), volume: v.flatMap { $0.most > 0 ? Double($0.now) / Double($0.most) : nil }))
                } else { out.append(Monitor(id: id, name: name, builtIn: false, brightness: 1, volume: nil, software: true)) }
            }
            DispatchQueue.main.async { self.links = links; self.all = out; self.looking = false }
        }
    }

    func set(_ id: CGDirectDisplayID, brightness v: Double, tell: Bool = false) {
        let v = min(max(v, 0), 1), ids = ConfigStore.shared.config.monitors.together ? all.map(\.id) : [id]
        for i in all.indices where ids.contains(all[i].id) {
            all[i].brightness = v
            let m = all[i]
            if ConfigStore.pretend { continue }
            if m.builtIn { DisplayBrightness.set(v) } else if m.software { Self.dim(m.id, v) } else { send(m.id, .brightness, v) }
        }
        if tell { HUDFeed.shared.report(.brightness, v) }
    }
    func set(_ id: CGDirectDisplayID, volume v: Double, tell: Bool = false) {
        let v = min(max(v, 0), 1)
        guard let i = all.firstIndex(where: { $0.id == id }), all[i].volume != nil else { return }
        all[i].volume = v
        if !ConfigStore.pretend { send(id, .volume, v) }
        if tell { HUDFeed.shared.report(.volume, v) }
    }
    /// Only the newest value goes out when the monitor is slower than the slider.
    private func send(_ id: CGDirectDisplayID, _ c: DDC.Code, _ v: Double) {
        guard let l = links[id] else { return }
        let most = c == .brightness ? l.bright : l.volume, key = "\(id) \(c.rawValue)", value = Int((v * Double(most)).rounded()), idle = waiting[key] == nil
        waiting[key] = value
        guard idle else { return }
        queue.async {
            while true {
                let n = DispatchQueue.main.sync { self.waiting[key] }
                guard let n else { return }
                DDC.write(l.service, c, n)
                let done = DispatchQueue.main.sync { () -> Bool in if self.waiting[key] == n { self.waiting[key] = nil; return true }; return false }
                if done { return }
            }
        }
    }
    private static func dim(_ id: CGDirectDisplayID, _ v: Double) { let k = Float(0.12 + v * 0.88); CGSetDisplayTransferByFormula(id, 0, k, 1, 0, k, 1, 0, k, 1) }

    // MARK: Keys

    private func listen(_ on: Bool) {
        if !on { if let tap { CGEvent.tapEnable(tap: tap, enable: false); CFMachPortInvalidate(tap) }; if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }; tap = nil; source = nil; return }
        guard tap == nil, !ConfigStore.pretend, AXIsProcessTrusted() else { return }
        guard let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap, eventsOfInterest: 1 << 14, callback: { _, type, e, me in
            guard let me else { return Unmanaged.passUnretained(e) }
            let m = Unmanaged<Monitors>.fromOpaque(me).takeUnretainedValue()
            if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput { if let t = m.tap { CGEvent.tapEnable(tap: t, enable: true) }; return Unmanaged.passUnretained(e) }
            return m.key(e) ? nil : Unmanaged.passUnretained(e)
        }, userInfo: Unmanaged.passUnretained(self).toOpaque()) else { return }
        tap = t; source = CFMachPortCreateRunLoopSource(nil, t, 0); CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes); CGEvent.tapEnable(tap: t, enable: true)
    }
    /// The media key in an event: 0 louder, 1 quieter, 2 brighter, 3 darker, 7 mute.
    static func mediaKey(_ data: Int) -> (key: Int, down: Bool) { ((data & 0xFFFF_0000) >> 16, (data & 0xFF00) >> 8 == 0xA) }
    private func key(_ e: CGEvent) -> Bool {
        guard let n = NSEvent(cgEvent: e), n.subtype.rawValue == 8 else { return false }
        let k = Self.mediaKey(n.data1), step = n.modifierFlags.contains([.option, .shift]) ? 1.0 / 64 : 1.0 / 16
        guard let id = NSScreen.screens.first(where: { $0.frame.contains(NSEvent.mouseLocation) })?.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID, let m = all.first(where: { $0.id == id }), !m.builtIn else { return false }
        switch k.key {
        case 2, 3: if k.down { set(id, brightness: m.brightness + (k.key == 2 ? step : -step), tell: true) }; return true
        case 0, 1:
            guard ConfigStore.shared.config.monitors.volumeKeys, let v = m.volume, SystemVolume.get() == nil else { return false } // macOS handles it when it can
            if k.down { set(id, volume: v + (k.key == 0 ? step : -step), tell: true) }; return true
        default: return false
        }
    }
}

// MARK: - Extra bright

/// Lifts the whole picture into the range macOS keeps for HDR, with a layer that multiplies what is under it.
final class ExtraBright: NSObject, MTKViewDelegate, ObservableObject {
    static let shared = ExtraBright()
    @Published private(set) var on = false
    @Published private(set) var why: String?
    private var panel: NSPanel?
    private var view: MTKView?
    private var watch: Timer?
    private lazy var commands = MTLCreateSystemDefaultDevice()?.makeCommandQueue()
    static var screen: NSScreen? { NSScreen.screens.first { $0.maximumPotentialExtendedDynamicRangeColorComponentValue > 1.3 } }

    func apply() {
        let c = ConfigStore.shared.config.monitors
        guard c.bright, !ConfigStore.pretend else { stop(); return }
        guard let s = Self.screen else { why = "No screen here can go brighter"; stop(); return }
        let b = PortMonitor.shared.battery
        if !b.external, !c.brightOnBattery { why = "Waiting for the charger"; stop(); return }
        if ProcessInfo.processInfo.thermalState.rawValue >= ProcessInfo.ThermalState.serious.rawValue { why = "Resting while the Mac is hot"; stop(); return }
        why = nil
        if watch == nil { watch = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { [weak self] _ in self?.apply() } }
        if panel?.frame != s.frame { drop() }
        if panel == nil, let d = MTLCreateSystemDefaultDevice() {
            let p = makeOverlayPanel(frame: s.frame, level: .screenSaver), v = MTKView(frame: NSRect(origin: .zero, size: s.frame.size), device: d)
            v.colorPixelFormat = .rgba16Float; v.colorspace = CGColorSpace(name: CGColorSpace.extendedLinearSRGB); v.framebufferOnly = false; v.preferredFramesPerSecond = 5; v.autoResizeDrawable = false; v.drawableSize = CGSize(width: 1, height: 1)
            (v.layer as? CAMetalLayer)?.wantsExtendedDynamicRangeContent = true; (v.layer as? CAMetalLayer)?.isOpaque = false; v.layer?.compositingFilter = "multiply"; v.delegate = self
            p.contentView = v; p.sharingType = .none; p.orderFrontRegardless(); panel = p; view = v
        }
        on = true; view?.needsDisplay = true
    }
    private func drop() { panel?.orderOut(nil); panel = nil; view = nil }
    func stop() { drop(); on = false; if !ConfigStore.shared.config.monitors.bright { watch?.invalidate(); watch = nil; why = nil } else if watch == nil, !ConfigStore.pretend { watch = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { [weak self] _ in self?.apply() } } }
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {}
    func draw(in v: MTKView) {
        guard let pass = v.currentRenderPassDescriptor, let d = v.currentDrawable, let b = commands?.makeCommandBuffer() else { return }
        // a dimmed screen reports far more room than anyone wants in their eyes
        let room = min(Double(v.window?.screen?.maximumExtendedDynamicRangeColorComponentValue ?? 1), 3), k = 1 + (max(room, 1.05) - 1) * ConfigStore.shared.config.monitors.brightness
        pass.colorAttachments[0].clearColor = MTLClearColor(red: k, green: k, blue: k, alpha: 1); pass.colorAttachments[0].loadAction = .clear
        b.makeRenderCommandEncoder(descriptor: pass)?.endEncoding(); b.present(d); b.commit()
    }
}

struct MonitorsPage: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var m = Monitors.shared
    @ObservedObject private var x = ExtraBright.shared
    var body: some View {
        PageForm(heroHeight: 190) {
            HStack(alignment: .bottom, spacing: 22) {
                if m.all.isEmpty { Text(m.looking ? "Asking your monitors…" : "No monitors").font(.giant(26)).frame(maxHeight: .infinity) }
                ForEach(m.all) { d in
                    VStack(spacing: 6) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10, style: .continuous).fill(LinearGradient(colors: [Dawn.amber, Dawn.tangerine], startPoint: .top, endPoint: .bottom)).opacity(0.15 + d.brightness * 0.85)
                            RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(.white.opacity(0.7), lineWidth: 3)
                            Text("\(Int(d.brightness * 100))%").font(.giant(24)).monospacedDigit()
                        }
                        .frame(width: 168, height: 100)
                        if d.builtIn { Pill().fill(.white.opacity(0.7)).frame(width: 190, height: 5) } else { Rectangle().fill(.white.opacity(0.7)).frame(width: 16, height: 12); Pill().fill(.white.opacity(0.7)).frame(width: 60, height: 5) }
                        Text(d.name).font(.system(size: 12, weight: .semibold)).lineLimit(1).frame(maxWidth: 180)
                    }
                }
            }
            .frame(maxWidth: .infinity)
        } content: {
            ForEach(m.all) { d in
                Section(d.name) {
                    LabeledContent("Brightness") { Slider(value: Binding(get: { d.brightness }, set: { m.set(d.id, brightness: $0) })) { } minimumValueLabel: { Image(systemName: "sun.min") } maximumValueLabel: { Image(systemName: "sun.max.fill") } }
                    if let v = d.volume { LabeledContent("Volume") { Slider(value: Binding(get: { v }, set: { m.set(d.id, volume: $0) })) { } minimumValueLabel: { Image(systemName: "speaker.fill") } maximumValueLabel: { Image(systemName: "speaker.wave.3.fill") } } }
                }
            }
            Section("Keys") {
                Toggle("Brightness keys work on the monitor the pointer is on", isOn: $store.config.monitors.keys)
                Toggle("Volume keys too, when macOS can't", isOn: $store.config.monitors.volumeKeys).disabled(!store.config.monitors.keys)
                Toggle("Move every monitor together", isOn: $store.config.monitors.together)
                Button("Look for monitors again") { m.find() }
            }
            Section {
                Toggle("Extra bright", isOn: $store.config.monitors.bright)
                SliderRow(title: "How much", value: $store.config.monitors.brightness, range: 0.1...1) { "\(Int($0 * 100))%" }.disabled(!store.config.monitors.bright)
                Toggle("On battery too", isOn: $store.config.monitors.brightOnBattery)
                if store.config.monitors.bright { LabeledContent("Now") { Text(x.why ?? (x.on ? "Brighter than normal" : "Off")) } }
            } header: { Text("Extra bright") }
        }
        .onAppear { if m.all.isEmpty { m.find() } }
    }
}
