import AppKit
import AVFoundation
import CoreAudio
import IOBluetooth
import IOKit.ps
import UniformTypeIdentifiers

/// An iPad that serves as a screen: its body, lying on its long side, in cm.
struct MacPad: Equatable, Codable {
    var title = "iPad", w = 24.76, h = 17.85, t = 0.6, r = 1.8, home = false, tint = SIMD3(0.80, 0.81, 0.83)
    /// Silver and gold ones with a home button are white in front.
    var white: Bool { home && (tint.max() - tint.min() > 0.05 || tint.min() > 0.8) }

    /// By the width of the picture, which macOS knows to the hair.
    private static let sizes: [(cm: Double, home: Bool, w: Double, h: Double, t: Double, r: Double)] = [
        (26.48, false, 28.16, 21.55, 0.51, 1.8), (26.29, false, 28.06, 21.49, 0.61, 1.8), (26.29, true, 30.57, 22.06, 0.69, 1.3),
        (23.28, false, 24.97, 17.75, 0.53, 1.8), (22.97, false, 24.76, 17.85, 0.59, 1.8), (22.71, false, 24.76, 17.85, 0.65, 1.8),
        (21.40, true, 25.06, 17.41, 0.61, 1.2), (20.78, true, 25.06, 17.41, 0.75, 1.2), (19.70, true, 24.0, 16.95, 0.61, 1.1),
        (17.65, false, 19.54, 13.48, 0.63, 1.5), (15.96, true, 20.32, 13.48, 0.61, 1.0)]
    static func find(cm: Double, home: Bool?, title: String = "", tint: SIMD3<Double>? = nil) -> MacPad {
        let s = sizes.filter { home == nil || $0.home == home }.min { abs($0.cm - cm) < abs($1.cm - cm) } ?? sizes[4]; var p = MacPad(w: s.w, h: s.h, t: s.t, r: s.r, home: s.home)
        if !title.isEmpty { p.title = title }; if let tint { p.tint = tint }; return p
    }
}

/// Something that belongs to the desk and is no screen, keyboard or pointer.
struct MacGadget: Equatable, Identifiable, Codable {
    enum Shape: String, CaseIterable, Codable { case airpods, airpods3, airpodsPro, airpodsMax, headphones, earbuds, earpods, speaker, homePod, homePodMini, iphone, watch, vision, appleTV, controller, superDrive, adapter, charger }
    var shape: Shape, title: String, detail = "Connected", cm = SIMD3<Double>(repeating: 0), tint: SIMD3<Double>? = nil, home = false, watts = 0
    var id: String { shape.rawValue + title }

    var symbol: String {
        switch shape {
        case .airpods: "airpods"; case .airpods3: "airpods.gen3"; case .airpodsPro: "airpods.pro"; case .airpodsMax: "airpods.max"; case .headphones: "headphones"; case .earbuds: "earbuds"; case .earpods: "earpods"
        case .speaker: "hifispeaker.fill"; case .homePod: "homepod.fill"; case .homePodMini: "homepod.mini.fill"; case .iphone: "iphone"; case .watch: "applewatch"; case .vision: "visionpro"; case .appleTV: "appletv.fill"
        case .controller: "gamecontroller.fill"; case .superDrive: "opticaldiscdrive.fill"; case .adapter: "cable.connector"; case .charger: "powerplug.fill" }
    }
    var sounds: Bool { [.airpods, .airpods3, .airpodsPro, .airpodsMax, .headphones, .earbuds, .earpods, .speaker, .homePod, .homePodMini].contains(shape) }
    /// Where it has something to do with the page. Displays and Connections show the whole desk.
    func belongs(_ p: Place?) -> Bool {
        switch p {
        case .displays, .connections: true
        case .mixer, .voice, .focus: sounds
        case .camera, .booth, .calls: shape == .iphone
        case .games: shape == .controller
        case .security: shape == .watch
        case .storage: shape == .superDrive
        default: false }
    }

    /// What a Bluetooth device is, by Apple's number for it and by what it calls itself.
    static func bluetooth(product: Int, apple: Bool, major: Int, minor: Int, name: String) -> MacGadget? {
        let n = name.lowercased(); func has(_ s: String...) -> Bool { s.contains { n.contains($0) } }
        if apple, let t = HeadphoneNames.of(product) {
            let s: Shape = t.hasPrefix("AirPods Max") ? .airpodsMax : t.hasPrefix("AirPods Pro") ? .airpodsPro : ["AirPods 3", "AirPods 4"].contains(t) ? .airpods3 : t.hasPrefix("AirPods") ? .airpods : has("solo", "studio pro") || t.contains("Solo") || t.contains("Studio Pro") ? .headphones : .earbuds
            return MacGadget(shape: s, title: t)
        }
        if has("airpods max") { return MacGadget(shape: .airpodsMax, title: "AirPods Max") }; if has("airpods pro") { return MacGadget(shape: .airpodsPro, title: "AirPods Pro") }; if has("airpods") { return MacGadget(shape: .airpods, title: "AirPods") }
        if has("watch"), major != 4 { return MacGadget(shape: .watch, title: "Apple Watch") }
        if has("controller", "dualsense", "dualshock", "joy-con", "gamepad") { return MacGadget(shape: .controller, title: name) }
        guard major == 4 else { return nil }
        // many speakers with a microphone say they are a headset; BS and SB in a name are for speaker and sound bar
        if minor == 5 || has("speaker", "soundbar", "sound bar", "boom", "homepod") || n.range(of: #"(^|[^a-z])(bs|sb)[ -]?[0-9]"#, options: .regularExpression) != nil { return MacGadget(shape: has("homepod mini") ? .homePodMini : has("homepod") ? .homePod : .speaker, title: name) }
        return MacGadget(shape: (has("buds", "earphone", "earpod", "pods", "freeclip", "in-ear", "in ear") || has("ear") && !has("over", "on-ear", "on ear", "hear", "wear", "bear")) ? .earbuds : .headphones, title: name)
    }

    /// The size of an iPhone, by its name.
    /// Finding the name and the colour takes a while, and a model never changes.
    private static let known = NSLock()
    nonisolated(unsafe) private static var phones: [String: MacGadget] = [:]
    static func iphone(_ model: String) -> MacGadget {
        known.lock(); defer { known.unlock() }
        if let p = phones[model] { return p }; let p = phone(model); phones[model] = p; return p
    }
    private static func phone(_ model: String) -> MacGadget {
        let t = MacNearby.name(model), n = t.isEmpty ? "iPhone" : t; func has(_ s: String) -> Bool { n.contains(s) }
        let old = has("SE") || has("iPhone 8"), size: SIMD3<Double> = has("Max") || has("Plus") ? [7.76, 16.3, 0.83] : has("Air") ? [7.47, 15.62, 0.56] : has("mini") ? [6.42, 13.15, 0.77] : old ? [6.73, 13.84, 0.73] : [7.15, 14.8, 0.8]
        return MacGadget(shape: .iphone, title: n, detail: "Camera", cm: size, tint: MacNearby.tint(model), home: old)
    }

    /// Apple's chargers, by their watts. The others get a dark brick.
    static func charger(watts: Int, name: String, maker: String) -> MacGadget {
        let apple = maker.lowercased().contains("apple") || name.lowercased().contains("apple")
        let s: SIMD3<Double> = watts >= 130 ? [9.6, 2.9, 7.5] : watts >= 85 ? [8.0, 2.9, 8.0] : watts >= 60 ? [7.4, 2.9, 7.4] : watts >= 34 ? [5.9, 2.9, 5.9] : watts >= 28 ? [5.6, 2.8, 5.6] : [4.3, 2.7, 4.3]
        return MacGadget(shape: .charger, title: "\(watts) W charger", detail: "Charging", cm: s, tint: apple ? [0.95, 0.95, 0.95] : [0.1, 0.1, 0.105], watts: watts)
    }
}

enum HeadphoneNames { static func of(_ product: Int) -> String? { PodSignal.models[UInt16(truncatingIfNeeded: (product & 0xFF) << 8 | product >> 8)] } }

/// Asks macOS what is near. Names and models only: no device is opened and no permission is needed.
final class MacNearby {
    static let shared = MacNearby()
    struct Pad: Equatable { var title: String, home: Bool?, tint: SIMD3<Double>? }
    private let lock = NSLock(); private var pad_: Pad?, slow_: [MacGadget] = [], busy = false
    var pad: Pad? { lock.withLock { pad_ } }
    var slow: [MacGadget] { lock.withLock { slow_ } }

    /// What takes a moment to answer. `done` is called on the main thread when something is different.
    func scan(_ done: @escaping () -> Void) {
        guard lock.withLock({ if busy { return false }; busy = true; return true }) else { return }
        DispatchQueue.global(qos: .utility).async { [self] in
            let car = Self.sidecar(), phones = Self.phones(), all = (car.vision ? [MacGadget(shape: .vision, title: "Apple Vision Pro", detail: "Display")] : []) + phones
            let new = lock.withLock { let n = pad_ != car.pad || slow_ != all; pad_ = car.pad; slow_ = all; busy = false; return n }
            if new { DispatchQueue.main.async(execute: done) }
        }
    }

    private static let sidecarManager: NSObject? = {
        guard dlopen("/System/Library/PrivateFrameworks/SidecarCore.framework/SidecarCore", RTLD_NOW) != nil, let c = NSClassFromString("SidecarDisplayManager") as? NSObject.Type, c.responds(to: Selector(("sharedManager"))) else { return nil }
        return c.value(forKey: "sharedManager") as? NSObject
    }()
    private static func sidecar() -> (pad: Pad?, vision: Bool) {
        func ask(_ o: NSObject, _ k: String) -> Any? { o.responds(to: Selector((k))) ? o.value(forKey: k) : nil }
        guard let m = sidecarManager, let on = ask(m, "connectedDevices") as? [NSObject] else { return (nil, false) }
        var out: (pad: Pad?, vision: Bool) = (nil, false)
        for d in on {
            if ask(d, "isRealityDevice") as? Bool == true { out.vision = true; continue }
            let model = ask(d, "model") as? String ?? "", type = ask(d, "deviceTypeIdentifier") as? String ?? ""
            out.pad = Pad(title: name(model, type: type), home: ask(d, "hasHomeButton") as? Bool, tint: tint(model, type: type))
        }
        return out
    }
    private static func phones() -> [MacGadget] {
        guard AVCaptureDevice.authorizationStatus(for: .video) != .restricted else { return [] }
        var seen = Set<String>(); return AVCaptureDevice.DiscoverySession(deviceTypes: [.external, .continuityCamera], mediaType: .video, position: .unspecified).devices.filter { $0.isContinuityCamera && $0.modelID.hasPrefix("iPhone") && seen.insert($0.modelID).inserted }.map { MacGadget.iphone($0.modelID) }.sorted { $0.title < $1.title }
    }

    /// What Apple calls a model, in short: iPad Pro 9.7″.
    static func name(_ model: String, type: String = "") -> String {
        let t = (type.isEmpty ? nil : UTType(type)) ?? types(model).first; guard let s = t?.localizedDescription else { return model.hasPrefix("iPad") ? "iPad" : "" }
        return s.replacingOccurrences(of: #" ?\((Model|A[0-9])[^)]*\)"#, with: "", options: .regularExpression).replacingOccurrences(of: #" ?\(?([0-9.]+)-inch\)?"#, with: " $1″", options: .regularExpression)
    }
    private static func types(_ model: String) -> [UTType] { model.isEmpty ? [] : UTType.types(tag: model, tagClass: UTTagClass(rawValue: "com.apple.device-model-code"), conformingTo: nil).filter { !$0.isDynamic } }

    /// Its colour: written in the name of its type, or else read off the rim of the picture macOS has of it.
    static func tint(_ model: String, type: String = "") -> SIMD3<Double>? {
        if let r = type.range(of: "-[0-9a-f]{6}$", options: .regularExpression), let v = Int(type[r].dropFirst(), radix: 16) { return [Double(v >> 16) / 255, Double(v >> 8 & 255) / 255, Double(v & 255) / 255] }
        guard let t = (type.isEmpty ? nil : UTType(type)) ?? types(model).first else { return nil }
        let n = 512; guard let c = CGContext(data: nil, width: n, height: n, bitsPerComponent: 8, bytesPerRow: n * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        var box = NSRect(x: 0, y: 0, width: n, height: n); guard let i = NSWorkspace.shared.icon(for: t).cgImage(forProposedRect: &box, context: nil, hints: nil) else { return nil }
        c.draw(i, in: box); guard let d = c.data?.assumingMemoryBound(to: UInt8.self) else { return nil }
        var best: SIMD3<Double> = .zero
        for y in stride(from: 180, to: 330, by: 15) { var hit = 0
            for x in 0..<n { let p = d + (y * n + x) * 4; guard p[3] > 235 else { continue }; let q = SIMD3(Double(p[0]), Double(p[1]), Double(p[2])) / 255; if q.sum() > best.sum() { best = q }; hit += 1; if hit > 5 { break } } }
        return best.sum() > 0.35 ? best : nil
    }

    // MARK: What answers at once

    /// Headphones, watches and controllers over Bluetooth, what is on the jack or USB, and the charger.
    static func quick(_ usb: [String]) -> [MacGadget] {
        var out: [MacGadget] = []
        func number(_ d: IOBluetoothDevice, _ k: String) -> Int { d.responds(to: Selector((k))) ? (d.value(forKey: k) as? NSNumber)?.intValue ?? 0 : 0 }
        for d in (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? [] where d.isConnected() {
            if let g = MacGadget.bluetooth(product: number(d, "productID"), apple: number(d, "vendorID") == 0x4C, major: Int(d.deviceClassMajor), minor: Int(d.deviceClassMinor), name: d.nameOrAddress ?? "") { out.append(g) }
        }
        let o = output(); if o.source == "hdpn" { out.append(MacGadget(shape: .headphones, title: "Headphones", detail: "On the jack")) }
        if o.way == "airp" { let n = o.name.lowercased(); out.append(n.contains("tv") ? MacGadget(shape: .appleTV, title: o.name, detail: "AirPlay") : MacGadget(shape: n.contains("mini") ? .homePodMini : .homePod, title: o.name, detail: "AirPlay")) }
        for n in usb { let l = n.lowercased()
            if l.contains("superdrive") { out.append(MacGadget(shape: .superDrive, title: "SuperDrive", detail: "USB")) } else if l.contains("earpods") { out.append(MacGadget(shape: .earpods, title: "EarPods", detail: "USB")) }
            else if l.contains("multiport") || l.contains("digital av") { out.append(MacGadget(shape: .adapter, title: "Multiport adapter", detail: "USB")) } else if l == "iphone" { out.append(MacGadget(shape: .iphone, title: "iPhone", detail: "USB", cm: [7.15, 14.8, 0.8])) }
            else if l.contains("headset") || l.contains("headphone") { out.append(MacGadget(shape: .headphones, title: n, detail: "USB")) } else if l.contains("controller") && (l.contains("wireless") || l.contains("xbox") || l.contains("dual")) { out.append(MacGadget(shape: .controller, title: n, detail: "USB")) } }
        if let a = IOPSCopyExternalPowerAdapterDetails()?.takeRetainedValue() as? [String: Any], let w = (a["Watts"] as? NSNumber)?.intValue, w > 0 { out.append(.charger(watts: w, name: a["Name"] as? String ?? "", maker: a["Manufacturer"] as? String ?? "")) }
        return out
    }
    /// One of each kind, always in the same order.
    static func tidy(_ all: [MacGadget]) -> [MacGadget] { MacGadget.Shape.allCases.compactMap { s in all.first { $0.shape == s } } }

    private static func output() -> (way: String, source: String, name: String) {
        func get<T>(_ o: AudioObjectID, _ s: AudioObjectPropertySelector, _ none: T, _ sc: AudioObjectPropertyScope = kAudioObjectPropertyScopeGlobal) -> T { var a = AudioObjectPropertyAddress(mSelector: s, mScope: sc, mElement: kAudioObjectPropertyElementMain), v = none, n = UInt32(MemoryLayout<T>.size); return withUnsafeMutablePointer(to: &v) { AudioObjectGetPropertyData(o, &a, 0, nil, &n, $0) } == noErr ? v : none }
        func code(_ x: UInt32) -> String { String(decoding: [24, 16, 8, 0].map { UInt8(x >> $0 & 255) }, as: UTF8.self) }
        let d: AudioDeviceID = get(AudioObjectID(kAudioObjectSystemObject), kAudioHardwarePropertyDefaultOutputDevice, 0); guard d != 0 else { return ("", "", "") }
        var a = AudioObjectPropertyAddress(mSelector: kAudioObjectPropertyName, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain), s: Unmanaged<CFString>?, n = UInt32(MemoryLayout<CFString?>.size)
        AudioObjectGetPropertyData(d, &a, 0, nil, &n, &s)
        return (code(get(d, kAudioDevicePropertyTransportType, 0)), code(get(d, kAudioDevicePropertyDataSource, 0, kAudioObjectPropertyScopeOutput)), s?.takeRetainedValue() as String? ?? "")
    }
}
