import AppKit
import IOKit
import IOKit.hid
import UniformTypeIdentifiers

/// The colours Macs come in, as the metal looks in a studio.
enum MacFinish: String, CaseIterable {
    case silver, spaceGray = "space-gray", spaceBlack = "space-black", starlight, midnight, skyBlue = "sky-blue", gold, indigo, citrus, blush
    case blue, green, pink, yellow, orange, purple

    var label: String { self == .spaceGray ? "Space Gray" : self == .spaceBlack ? "Space Black" : self == .skyBlue ? "Sky Blue" : rawValue.capitalized }
    var rgb: SIMD3<Double> {
        switch self {
        case .silver: return [0.87, 0.875, 0.885]
        case .spaceGray: return [0.44, 0.445, 0.46]
        case .spaceBlack: return [0.135, 0.135, 0.145]
        case .starlight: return [0.87, 0.81, 0.71]
        case .midnight: return [0.115, 0.14, 0.195]
        case .skyBlue: return [0.69, 0.785, 0.855]
        case .gold: return [0.88, 0.73, 0.62]
        case .indigo: return [0.36, 0.45, 0.68]
        case .citrus: return [0.86, 0.85, 0.44]
        case .blush: return [0.90, 0.71, 0.69]
        case .blue: return [0.20, 0.38, 0.62]
        case .green: return [0.17, 0.45, 0.36]
        case .pink: return [0.80, 0.24, 0.32]
        case .yellow: return [0.92, 0.66, 0.16]
        case .orange: return [0.89, 0.39, 0.17]
        case .purple: return [0.41, 0.36, 0.63]
        }
    }
    /// Seven colours have a paler front on the iMac, and the Neo has paler keys.
    var pale: SIMD3<Double> { self == .silver ? [0.86, 0.865, 0.87] : rgb + (SIMD3(repeating: 1) - rgb) * 0.62 }
    static func color(_ c: SIMD3<Double>, _ k: Double = 1) -> NSColor { NSColor(srgbRed: min(c.x * k, 1), green: min(c.y * k, 1), blue: min(c.z * k, 1), alpha: 1) }
}

/// Which Mac this is, so the one on the page looks the same.
struct MacKind: Equatable {
    enum Body: String, CaseIterable { case pro14, pro16, oled14, oled16, air13, air15, old13, bar13, neo13, mini, bigMini, studio, imac, tower }
    var body = Body.pro14, finish = MacFinish.silver
    /// The first Macs with MagSafe 3 came with a white cable whatever their colour.
    var whiteCable = false

    var laptop: Bool { switch body { case .mini, .bigMini, .studio, .imac, .tower: false; default: true } }
    var hasNotch: Bool { [.pro14, .pro16, .air13, .air15, .oled14, .oled16].contains(body) }
    /// The PROLED ones, with an island in the screen and a mark that glows.
    var oled: Bool { body == .oled14 || body == .oled16 }
    var pro: Bool { oled || body == .pro14 || body == .pro16 }
    var magSafe: Bool { hasNotch }
    var fans: Int { switch body { case .pro14, .pro16, .oled14, .oled16, .imac: 2; case .bar13, .mini, .bigMini, .studio: 1; case .tower: 3; default: 0 } }
    var cable: MacFinish { whiteCable || !magSafe && body != .imac ? .silver : finish }
    /// "MacBook Pro 16″, Space Gray"
    var title: String {
        let n: String = switch body {
        case .pro14, .oled14: "MacBook Pro 14″"; case .pro16, .oled16: "MacBook Pro 16″"; case .air13: "MacBook Air 13″"; case .air15: "MacBook Air 15″"; case .old13: "MacBook Air 13″"; case .bar13: "MacBook Pro 13″"
        case .neo13: "MacBook Neo"; case .mini, .bigMini: "Mac mini"; case .studio: "Mac Studio"; case .imac: "iMac 24″"; case .tower: "Mac Pro" }
        return laptop || body == .imac ? "\(n), \(finish.label)" : n
    }

    /// macOS names every Mac it knows with its colour, like com.apple.macbookair-15-2025-sky-blue.
    init(id: String) {
        let s = id.lowercased(); func has(_ t: String) -> Bool { s.contains(t) }
        if has("macbookair") || has("macbook air") { body = has("2020") || has("m1") ? .old13 : has("15") && !has("2015") ? .air15 : .air13 }
        else if has("macbookneo") || has("macbook neo") { body = .neo13 }
        else if has("macbook") { let oled = has("oled"); body = has("16-") ? oled ? .oled16 : .pro16 : has("13-") ? .bar13 : oled ? .oled14 : .pro14 }
        else if has("macmini") || has("mac mini") { body = has("2020") || has("2023") ? .bigMini : .mini }
        else if has("macstudio") || has("mac studio") { body = .studio }
        else if has("imac") { body = .imac }
        else if has("macpro") || has("mac pro") { body = .tower }
        // the red one of 2021 is the pink one of later years
        finish = has("-red") ? .pink : MacFinish.allCases.filter { s.hasSuffix("-" + $0.rawValue) || has("-\($0.rawValue)-late") }.max { $0.rawValue.count < $1.rawValue.count } ?? .silver
        whiteCable = has("2021") && laptop
    }
    init(body: Body, finish: MacFinish) { self.body = body; self.finish = finish }

    /// This Mac. `--as air15,midnight` stands in another one, for pictures.
    static let here: MacKind = {
        if let i = CommandLine.arguments.firstIndex(of: "--as"), CommandLine.arguments.count > i + 1 {
            let p = CommandLine.arguments[i + 1].split(separator: ",").map(String.init)
            return MacKind(body: Body(rawValue: p[0]) ?? .pro14, finish: p.count > 1 ? MacFinish(rawValue: p[1]) ?? .silver : .silver)
        }
        return find(model: sysctl("hw.model"), colours: words("housing-color"), product: text("product-name"))
    }()

    private static let fresh: [String: Body] = ["Mac17,13": .oled14, "Mac17,11": .oled14, "Mac17,12": .oled16, "Mac17,10": .oled16, "Mac18,1": .pro14]
    static func find(model: String, colours: [Int], product: String) -> MacKind {
        let tag = UTTagClass(rawValue: "com.apple.device-model-code")
        func known(_ code: String) -> String? { UTType(tag: code, tagClass: tag, conformingTo: nil).flatMap { $0.isDynamic ? nil : $0.identifier } }
        // the colour stands last; what comes before it has other meanings
        for c in colours.reversed() where c > 0 { if let id = known("\(model)@ECOLOR=\(c)") { return MacKind(id: id) } }
        if let id = known(model) { return MacKind(id: id) }
        // Macs that are newer than this macOS knows
        if let b = fresh[model] { return MacKind(body: b, finish: colours.reversed().compactMap { [1: .silver, 9: .spaceBlack][$0] }.first ?? .silver) }
        return MacKind(id: product)
    }

    private static func sysctl(_ k: String) -> String { var n = 0; sysctlbyname(k, nil, &n, nil, 0); var b = [CChar](repeating: 0, count: max(n, 1)); sysctlbyname(k, &b, &n, nil, 0); return String(cString: b) }
    private static func data(_ k: String) -> Data? {
        let r = IORegistryEntryFromPath(kIOMainPortDefault, "IODeviceTree:/"); defer { IOObjectRelease(r) }
        return IORegistryEntrySearchCFProperty(r, "IODeviceTree", k as CFString, kCFAllocatorDefault, IOOptionBits(kIORegistryIterateRecursively)) as? Data
    }
    private static func words(_ k: String) -> [Int] { let d = data(k) ?? Data(); return stride(from: 0, to: d.count / 4 * 4, by: 4).map { i in d.withUnsafeBytes { Int($0.loadUnaligned(fromByteOffset: i, as: UInt32.self)) } } }
    private static func text(_ k: String) -> String { data(k).flatMap { String(data: $0, encoding: .utf8) }?.trimmingCharacters(in: .controlCharacters) ?? "" }
}

/// What stands around the Mac: other screens, a keyboard, a mouse, a drive.
struct MacDesk: Equatable {
    struct Display: Equatable, Identifiable, Codable {
        var id: CGDirectDisplayID, name: String, frame: CGRect, cm: CGSize, main: Bool, apple = false
        /// Not a monitor but an iPad.
        var pad: MacPad?
        var level = 1.0
        var tall: Bool { cm.height > cm.width }
        /// Its size as people say it: 32, or 9.7 for an iPad.
        var said: String { let i = hypot(cm.width, cm.height) / 2.54, r = (i * 10).rounded() / 10; return pad == nil || r == r.rounded() ? "\(Int(i.rounded()))" : String(format: "%.1f", r) }
        var inches: Int { Int((hypot(cm.width, cm.height) / 2.54).rounded()) }
    }
    enum Pointer: Equatable { case none, magic, plain }
    var displays: [Display] = [], mouse = Pointer.none, keyboard = Pointer.none, trackpad = false, drive = false
    /// The MacBook is closed and works with the screens around it.
    var shut = false, numpad = false, gadgets: [MacGadget] = []
    /// What the keyboard, the mouse and the trackpad call themselves; which device stands at each place; and how the owner wants it all to look.
    var names: [String: String] = [:], ids: [String: String] = [:], style = DeskConfig()
    func look(_ place: String) -> ThingLook { style.look(ids[place]) }

    /// Where each screen stands, in cm: the middle of its lower edge, and how it is turned. The main one is in the middle; its neighbours touch it the way they do in System Settings.
    static func places(_ all: [Display]) -> [CGDirectDisplayID: (x: Double, y: Double, turn: Double)] {
        guard let m = all.first(where: \.main) ?? all.first else { return [:] }
        var out: [CGDirectDisplayID: (x: Double, y: Double, turn: Double)] = [m.id: (0, 0, 0)], left = -m.cm.width / 2, right = m.cm.width / 2
        let beside = all.filter { $0.id != m.id && $0.frame.maxY > m.frame.minY + 1 && $0.frame.minY < m.frame.maxY - 1 }
        func rise(_ d: Display) -> Double { min(max((m.frame.minY - d.frame.minY) / max(m.frame.height, 1) * m.cm.height * -1, -8), 14) }
        for d in beside.filter({ $0.frame.midX >= m.frame.midX }).sorted(by: { $0.frame.minX < $1.frame.minX }) { out[d.id] = (right + 2 + d.cm.width / 2, rise(d), -1); right += 2 + d.cm.width }
        for d in beside.filter({ $0.frame.midX < m.frame.midX }).sorted(by: { $0.frame.maxX > $1.frame.maxX }) { out[d.id] = (left - 2 - d.cm.width / 2, rise(d), 1); left -= 2 + d.cm.width }
        var top = m.cm.height
        for d in all where out[d.id] == nil && d.frame.midY > m.frame.midY { out[d.id] = ((d.frame.midX - m.frame.midX) / max(m.frame.width, 1) * m.cm.width, top + 2, 0); top += 2 + d.cm.height }
        for d in all where out[d.id] == nil { out[d.id] = ((d.frame.midX - m.frame.midX) / max(m.frame.width, 1) * m.cm.width, -2 - d.cm.height, 0) }
        return out
    }

    /// What is connected. `plain` without what the owner made of it.
    static func now(plain: Bool) -> MacDesk {
        var d = MacDesk()
        d.displays = NSScreen.screens.compactMap { s in
            guard let id = s.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID, CGDisplayIsBuiltin(id) == 0 else { return nil }
            // the size without its turn, so take the diagonal and the shape it has now
            let mm = CGDisplayScreenSize(id), dia = mm.width > 60 ? hypot(mm.width, mm.height) / 10 : 68.5, f = s.frame.size, k = dia / max(hypot(f.width, f.height), 1)
            var out = Display(id: id, name: s.localizedName, frame: s.frame, cm: CGSize(width: f.width * k, height: f.height * k), main: s == NSScreen.screens.first, apple: CGDisplayVendorNumber(id) == 0x610)
            // "aapl" and "iPad" is how a screen on an iPad signs itself
            if CGDisplayVendorNumber(id) == 0x6161_706C, CGDisplayModelNumber(id) == 0x6950_6164 {
                let near = MacNearby.shared.pad; out.pad = .find(cm: max(out.cm.width, out.cm.height), home: near?.home, title: near?.title ?? "", tint: near?.tint); out.name = out.pad!.title; out.main = false
            }
            return out
        }
        // where the Mac's own screen is the main one, the first other one leads
        if let i = d.displays.firstIndex(where: { $0.pad == nil }), !d.displays.contains(where: \.main) { d.displays[i].main = true }
        d.shut = ClamshellSwitch.lidClosed && !NSScreen.screens.contains { ($0.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID).map { CGDisplayIsBuiltin($0) != 0 } ?? false }
        d.gadgets = MacNearby.tidy(MacNearby.quick(usb()) + MacNearby.shared.slow)
        for dev in devices() {
            let page = dev["PrimaryUsagePage"] as? Int ?? 0, use = dev["PrimaryUsage"] as? Int ?? 0, name = (dev["Product"] as? String ?? "").lowercased(), apple = [0x5AC, 0x4C].contains(dev["VendorID"] as? Int ?? 0)
            guard page == 1, (dev["Built-In"] as? Bool ?? false) == false, !name.contains("internal"), !name.isEmpty else { continue }
            let magic: Pointer = apple || name.contains("magic") ? .magic : .plain
            // people name their things, so Apple's own number for it counts too
            let id = apple ? dev["ProductID"] as? Int ?? 0 : 0
            if name.contains("numeric keypad") || [0x26C, 0x29F, 0x322].contains(id) { d.numpad = true }
            if name.contains("trackpad") || [0x30E, 0x265, 0x324].contains(id) { d.trackpad = true; d.names["trackpad"] = dev["Product"] as? String } else if use == 2 { if d.mouse != .plain { d.mouse = magic; d.names["mouse"] = dev["Product"] as? String } } else if use == 6, !name.contains("mouse"), !name.contains("headset") { if d.keyboard != .plain { d.keyboard = magic; d.names["keyboard"] = dev["Product"] as? String } }
        }
        d.drive = (FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: [.volumeIsInternalKey, .volumeIsLocalKey, .volumeIsRootFileSystemKey], options: .skipHiddenVolumes) ?? []).contains {
            let v = try? $0.resourceValues(forKeys: [.volumeIsInternalKey, .volumeIsLocalKey, .volumeIsRootFileSystemKey]); return v?.volumeIsLocal == true && v?.volumeIsInternal == false && v?.volumeIsRootFileSystem != true }
        return d
    }
    private static func usb() -> [String] {
        var it: io_iterator_t = 0; guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching("IOUSBHostDevice"), &it) == KERN_SUCCESS else { return [] }
        defer { IOObjectRelease(it) }
        var out: [String] = []; while case let s = IOIteratorNext(it), s != 0 { if let n = IORegistryEntryCreateCFProperty(s, "USB Product Name" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? String { out.append(n) }; IOObjectRelease(s) }
        return out.sorted()
    }
    /// Their names only. Nothing is opened, so macOS has nothing to ask.
    private static func devices() -> [[String: Any]] {
        var it: io_iterator_t = 0; guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching("IOHIDDevice"), &it) == KERN_SUCCESS else { return [] }
        defer { IOObjectRelease(it) }
        var out: [[String: Any]] = []
        while case let s = IOIteratorNext(it), s != 0 {
            var one: [String: Any] = [:]
            for k in ["PrimaryUsagePage", "PrimaryUsage", "Product", "VendorID", "ProductID", "Built-In"] { if let v = IORegistryEntryCreateCFProperty(s, k as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() { one[k] = v } }
            IOObjectRelease(s); out.append(one)
        }
        return out
    }
    /// For pictures and tests.
    static let sample = MacDesk(displays: [
        Display(id: 1, name: "Main", frame: CGRect(x: 0, y: 0, width: 2560, height: 1440), cm: CGSize(width: 59.7, height: 33.6), main: true, apple: true, level: 0.9),
        Display(id: 2, name: "Side", frame: CGRect(x: 2560, y: -500, width: 1080, height: 1920), cm: CGSize(width: 29.6, height: 52.7), main: false, level: 0.6),
        Display(id: 3, name: "iPad Pro 11″", frame: CGRect(x: -1210, y: 300, width: 1210, height: 834), cm: CGSize(width: 23.28, height: 16.05), main: false, pad: .find(cm: 23.28, home: false, title: "iPad Pro 11″", tint: [0.3, 0.3, 0.32]))],
        mouse: .magic, keyboard: .magic, trackpad: true, drive: true, gadgets: [MacGadget(shape: .airpodsPro, title: "AirPods Pro"), MacGadget(shape: .iphone, title: "iPhone", detail: "Camera", cm: [7.15, 14.8, 0.8], tint: [0.3, 0.3, 0.32]), .charger(watts: 70, name: "Apple", maker: "")])
}
