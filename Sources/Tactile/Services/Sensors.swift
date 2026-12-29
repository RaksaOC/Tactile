import Foundation
import IOKit
import IOKit.hid
import QuartzCore

/// Access to the sensors behind Apple Silicon's Sensor Processing Unit (SPU):
/// the Bosch IMU accelerometer (usage page 0xFF00 / 3), gyroscope (0xFF00 / 9),
/// ambient light sensor (0xFF00 / 4) and the lid angle sensor (0x20 / 138).
enum SPU {
    static func intProp(_ s: io_service_t, _ key: String) -> Int? {
        (IORegistryEntryCreateCFProperty(s, key as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue() as? NSNumber)?.intValue
    }

    static func services(_ className: String) -> [io_service_t] {
        var it: io_iterator_t = 0
        guard IOServiceGetMatchingServices(kIOMainPortDefault, IOServiceMatching(className), &it) == KERN_SUCCESS else { return [] }
        defer { IOObjectRelease(it) }
        var out: [io_service_t] = []
        while case let s = IOIteratorNext(it), s != 0 { out.append(s) }
        return out
    }

    static func device(page: Int, usage: Int) -> io_service_t? {
        var found: io_service_t?
        for s in services("AppleSPUHIDDevice") {
            if found == nil, intProp(s, "PrimaryUsagePage") == page, intProp(s, "PrimaryUsage") == usage { found = s } else { IOObjectRelease(s) }
        }
        return found
    }

    /// Turn on streaming for the SPU driver(s). Setting these on the HID device itself is ignored.
    static func wakeDrivers(page: Int? = nil, usage: Int? = nil, interval: Int = 4000) {
        for s in services("AppleSPUHIDDriver") {
            defer { IOObjectRelease(s) }
            if let page, let usage, intProp(s, "PrimaryUsagePage") != page || intProp(s, "PrimaryUsage") != usage { continue }
            for (k, v) in [("SensorPropertyReportingState", 1), ("SensorPropertyPowerState", 1), ("ReportInterval", interval)] {
                IORegistryEntrySetCFProperty(s, k as CFString, NSNumber(value: Int32(v)))
            }
        }
    }
}

// MARK: - IMU streams (accelerometer, gyroscope)

struct Vec3: Equatable {
    var x = 0.0, y = 0.0, z = 0.0
    static let zero = Vec3()
    var length: Double { (x * x + y * y + z * z).squareRoot() }
    static func - (a: Vec3, b: Vec3) -> Vec3 { Vec3(x: a.x - b.x, y: a.y - b.y, z: a.z - b.z) }
    static func + (a: Vec3, b: Vec3) -> Vec3 { Vec3(x: a.x + b.x, y: a.y + b.y, z: a.z + b.z) }
    static func * (a: Vec3, k: Double) -> Vec3 { Vec3(x: a.x * k, y: a.y * k, z: a.z * k) }
    func dot(_ b: Vec3) -> Double { x * b.x + y * b.y + z * b.z }
}

/// One SPU motion sensor streamed on its own thread. Any number of subscribers can listen;
/// the sensor runs only while at least one is subscribed.
final class SPUStream {
    typealias Handler = (_ x: Double, _ y: Double, _ z: Double, _ t: CFTimeInterval) -> Void

    static let accelerometer = SPUStream(usage: 3, name: "accelerometer", plausible: 0.2...25)
    static let gyroscope = SPUStream(usage: 9, name: "gyroscope", plausible: nil)

    /// Report interval in µs (4000 µs ≈ 250 Hz).
    static let interval = 4000
    static var rate: Double { 1_000_000 / Double(interval) }

    let usage: Int
    let name: String
    private let plausible: ClosedRange<Double>?
    private var handlers: [String: Handler] = [:]
    private var snapshot: [Handler] = []
    private let lock = NSLock()

    private(set) var isRunning = false
    private(set) var sampleCount = 0
    private(set) var lastSample = (x: 0.0, y: 0.0, z: 0.0)

    private var device: IOHIDDevice?
    private var thread: Thread?
    private let buffer = UnsafeMutablePointer<UInt8>.allocate(capacity: 256)

    private init(usage: Int, name: String, plausible: ClosedRange<Double>?) {
        self.usage = usage
        self.name = name
        self.plausible = plausible
    }

    var available: Bool {
        guard let s = SPU.device(page: 0xFF00, usage: usage) else { return false }
        IOObjectRelease(s)
        return true
    }

    var subscribers: [String] { lock.lock(); defer { lock.unlock() }; return Array(handlers.keys).sorted() }

    /// Adds (or replaces) a listener. Handlers run on the sensor thread.
    func subscribe(_ key: String, _ handler: @escaping Handler) {
        lock.lock()
        handlers[key] = handler
        snapshot = Array(handlers.values)
        lock.unlock()
        if Thread.isMainThread { if !isRunning { start() } } else { DispatchQueue.main.async { if !self.isRunning { self.start() } } }
    }

    func unsubscribe(_ key: String) {
        lock.lock()
        let had = handlers.removeValue(forKey: key) != nil
        snapshot = Array(handlers.values)
        lock.unlock()
        guard had else { return }
        DispatchQueue.main.async { if self.subscribers.isEmpty { self.stop() } }
    }

    @discardableResult
    private func start() -> Bool {
        guard !isRunning else { return true }
        SPU.wakeDrivers(page: 0xFF00, usage: usage, interval: Self.interval)
        guard let svc = SPU.device(page: 0xFF00, usage: usage) else { return false }
        defer { IOObjectRelease(svc) }
        guard let dev = IOHIDDeviceCreate(kCFAllocatorDefault, svc),
              IOHIDDeviceOpen(dev, IOOptionBits(kIOHIDOptionsTypeNone)) == kIOReturnSuccess else { return false }
        device = dev
        isRunning = true
        SPU.wakeDrivers(page: 0xFF00, usage: usage, interval: Self.interval)

        let context = Unmanaged.passUnretained(self).toOpaque()
        let buf = buffer
        // The main run loop stalls during menu tracking, so each sensor gets its own thread.
        let t = Thread {
            IOHIDDeviceRegisterInputReportCallback(dev, buf, 256, { ctx, _, _, _, _, report, length in
                guard let ctx, length >= 18 else { return }
                let me = Unmanaged<SPUStream>.fromOpaque(ctx).takeUnretainedValue()
                func rd(_ o: Int) -> Double {
                    var v: Int32 = 0
                    memcpy(&v, report.advanced(by: o), 4)
                    return Double(Int32(littleEndian: v)) / 65536
                }
                let x = rd(6), y = rd(10), z = rd(14)
                if let r = me.plausible {
                    let mag = (x * x + y * y + z * z).squareRoot()
                    guard r.contains(mag) else { return }
                }
                me.sampleCount &+= 1
                me.lastSample = (x, y, z)
                me.lock.lock()
                let hs = me.snapshot
                me.lock.unlock()
                let now = CACurrentMediaTime()
                for h in hs { h(x, y, z, now) }
            }, context)
            IOHIDDeviceScheduleWithRunLoop(dev, CFRunLoopGetCurrent(), CFRunLoopMode.defaultMode.rawValue)
            while !Thread.current.isCancelled {
                CFRunLoopRunInMode(.defaultMode, 0.25, true)
            }
            IOHIDDeviceUnscheduleFromRunLoop(dev, CFRunLoopGetCurrent(), CFRunLoopMode.defaultMode.rawValue)
        }
        t.name = "Tactile.\(name)"
        t.qualityOfService = .userInteractive
        t.start()
        thread = t
        return true
    }

    private func stop() {
        guard isRunning else { return }
        thread?.cancel()
        thread = nil
        if let d = device { IOHIDDeviceClose(d, IOOptionBits(kIOHIDOptionsTypeNone)) }
        device = nil
        isRunning = false
    }

    /// Re-open the sensor (after sleep, the SPU forgets its streaming state).
    func restart() {
        guard isRunning else { return }
        stop()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { if !self.subscribers.isEmpty { self.start() } }
    }

    /// Stop regardless of subscribers (app quit).
    func shutdown() { stop() }
}

enum Accelerometer {
    static var shared: SPUStream { SPUStream.accelerometer }
}

// MARK: - Lid angle

final class LidAngleSensor {
    static let shared = LidAngleSensor()

    private var observers: [String: (Double) -> Void] = [:]
    private(set) var angle: Double?
    private var device: IOHIDDevice?
    private var timer: Timer?

    var available: Bool { open() }

    /// Called on the main thread when the angle changes (degrees, 0 = closed).
    func observe(_ key: String, _ f: @escaping (Double) -> Void) { observers[key] = f }
    func unobserve(_ key: String) { observers[key] = nil }

    @discardableResult
    private func open() -> Bool {
        if device != nil { return true }
        guard let svc = SPU.device(page: 0x20, usage: 138) else { return false }
        defer { IOObjectRelease(svc) }
        guard let dev = IOHIDDeviceCreate(kCFAllocatorDefault, svc),
              IOHIDDeviceOpen(dev, IOOptionBits(kIOHIDOptionsTypeNone)) == kIOReturnSuccess else { return false }
        device = dev
        if read() == nil { SPU.wakeDrivers(page: 0x20, usage: 138) }
        return true
    }

    func read() -> Double? {
        guard let dev = device else { return nil }
        var report = [UInt8](repeating: 0, count: 8)
        var len = CFIndex(report.count)
        guard IOHIDDeviceGetReport(dev, kIOHIDReportTypeFeature, 1, &report, &len) == kIOReturnSuccess, len >= 3 else { return nil }
        return Double(UInt16(report[1]) | UInt16(report[2]) << 8)
    }

    private var lastMove = 0.0
    private var fast = false
    /// Keep polling quickly (e.g. while the lid is used as a dial).
    var forceFast = false { didSet { if forceFast, !fast, timer != nil { schedule(fast: true) } } }

    func start() {
        guard timer == nil, open() else { return }
        angle = read()
        schedule(fast: false)
    }

    /// Poll slowly while the lid is still and quickly while it's moving.
    private func schedule(fast: Bool) {
        self.fast = fast
        timer?.invalidate()
        let t = Timer(timeInterval: fast ? 1.0 / 30 : 1.0 / 4, repeats: true) { [weak self] _ in self?.tick() }
        RunLoop.main.add(t, forMode: .common)
        timer = t
    }

    private func tick() {
        guard let a = read() else { return }
        let now = CACurrentMediaTime()
        if a != angle {
            angle = a
            lastMove = now
            if !fast { schedule(fast: true) }
            for o in observers.values { o(a) }
        } else if fast, !forceFast, now - lastMove > 2 {
            schedule(fast: false)
        }
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - HID event system (ambient light, temperatures)

/// Thin wrapper over the private IOHIDEventSystemClient API, which exposes the ambient light
/// sensor and the SoC/battery/SSD temperature sensors without root.
enum HIDEvents {
    private typealias CreateFn = @convention(c) (CFAllocator?) -> Unmanaged<AnyObject>?
    private typealias SetMatchFn = @convention(c) (AnyObject, CFDictionary) -> Int32
    private typealias CopySvcFn = @convention(c) (AnyObject) -> Unmanaged<CFArray>?
    private typealias CopyPropFn = @convention(c) (AnyObject, CFString) -> Unmanaged<AnyObject>?
    private typealias CopyEventFn = @convention(c) (AnyObject, Int64, Int32, Int64) -> Unmanaged<AnyObject>?
    private typealias GetFloatFn = @convention(c) (AnyObject, Int32) -> Double

    private static let lib = dlopen("/System/Library/Frameworks/IOKit.framework/IOKit", RTLD_NOW)
    private static func sym<T>(_ name: String, _: T.Type) -> T? {
        guard let lib, let p = dlsym(lib, name) else { return nil }
        return unsafeBitCast(p, to: T.self)
    }
    private static let create = sym("IOHIDEventSystemClientCreate", CreateFn.self)
    private static let setMatch = sym("IOHIDEventSystemClientSetMatching", SetMatchFn.self)
    private static let copyServices = sym("IOHIDEventSystemClientCopyServices", CopySvcFn.self)
    private static let copyProp = sym("IOHIDServiceClientCopyProperty", CopyPropFn.self)
    private static let copyEvent = sym("IOHIDServiceClientCopyEvent", CopyEventFn.self)
    private static let getFloat = sym("IOHIDEventGetFloatValue", GetFloatFn.self)

    final class Service {
        let name: String
        fileprivate let ref: AnyObject
        fileprivate init(name: String, ref: AnyObject) { self.name = name; self.ref = ref }
    }

    /// Clients must stay alive for their services to remain valid.
    private static var clients: [AnyObject] = []

    static func services(page: Int, usage: Int) -> [Service] {
        guard let create, let setMatch, let copyServices, let copyProp,
              let client = create(kCFAllocatorDefault)?.takeRetainedValue() else { return [] }
        clients.append(client)
        _ = setMatch(client, ["PrimaryUsagePage": page, "PrimaryUsage": usage] as CFDictionary)
        let refs = (copyServices(client)?.takeRetainedValue() as? [AnyObject]) ?? []
        return refs.map { Service(name: copyProp($0, "Product" as CFString)?.takeRetainedValue() as? String ?? "Sensor", ref: $0) }
    }

    static func value(_ s: Service, type: Int64, field: Int32 = 0) -> Double? {
        guard let copyEvent, let getFloat, let ev = copyEvent(s.ref, type, 0, 0)?.takeRetainedValue() else { return nil }
        return getFloat(ev, Int32(type << 16) | field)
    }
}

/// Ambient light sensor (lux), read through the HID event system.
final class AmbientLightSensor {
    static let shared = AmbientLightSensor()
    private lazy var service: HIDEvents.Service? = {
        SPU.wakeDrivers(page: 0xFF00, usage: 4, interval: 100_000)
        return HIDEvents.services(page: 0xFF00, usage: 4).first
    }()

    var available: Bool { service != nil }

    /// Current illuminance in lux, or nil when unavailable.
    func read() -> Double? {
        guard let s = service else { return nil }
        return HIDEvents.value(s, type: 12, field: 0)
    }
}

// MARK: - Thermals and fans

struct TempReading: Identifiable, Equatable {
    let id: String
    let name: String
    let celsius: Double
}

struct FanReading: Equatable {
    var actual: Double
    var max: Double
    var min = 0.0
}

struct ThermalSummary: Equatable {
    var soc = 0.0, socMax = 0.0, battery = 0.0, ssd = 0.0, board = 0.0
    var fans: [FanReading] = []
    var systemWatts = 0.0
}

/// Apple Silicon temperature sensors (HID) plus fan speeds and system power from the SMC.
final class ThermalSensors {
    static let shared = ThermalSensors()
    private lazy var services: [HIDEvents.Service] = HIDEvents.services(page: 0xFF00, usage: 5)

    func temperatures() -> [TempReading] {
        var out: [TempReading] = []
        var seen: [String: Int] = [:]
        for s in services {
            guard let v = HIDEvents.value(s, type: 15), v > -20, v < 150 else { continue }
            let n = seen[s.name, default: 0]
            seen[s.name] = n + 1
            out.append(TempReading(id: "\(s.name)#\(n)", name: s.name, celsius: v))
        }
        return out
    }

    func summary(_ t: [TempReading]? = nil) -> ThermalSummary {
        let t = t ?? temperatures()
        func vals(_ f: (String) -> Bool) -> [Double] { t.filter { f($0.name) }.map(\.celsius) }
        func mean(_ v: [Double]) -> Double { v.isEmpty ? 0 : v.reduce(0, +) / Double(v.count) }
        let die = vals { $0.contains("tdie") }
        var s = ThermalSummary()
        s.soc = mean(die)
        s.socMax = die.max() ?? 0
        s.battery = mean(vals { $0.contains("battery") })
        s.ssd = vals { $0.contains("NAND") }.max() ?? 0
        s.board = mean(vals { $0.contains("tdev") })
        let smc = SMC.shared
        let n = Int(smc.uint("FNum") ?? 0)
        for i in 0..<min(n, 4) {
            s.fans.append(FanReading(actual: smc.float("F\(i)Ac") ?? 0, max: smc.float("F\(i)Mx") ?? 0, min: smc.float("F\(i)Mn") ?? 0))
        }
        s.systemWatts = smc.float("PSTR") ?? 0
        return s
    }
}

/// Minimal read-only client for the System Management Controller.
final class SMC {
    static let shared = SMC()

    private struct Version { var major: UInt8 = 0, minor: UInt8 = 0, build: UInt8 = 0, reserved: UInt8 = 0; var release: UInt16 = 0 }
    private struct PLimit { var version: UInt16 = 0, length: UInt16 = 0; var cpu: UInt32 = 0, gpu: UInt32 = 0, mem: UInt32 = 0 }
    private struct KeyInfo { var dataSize: UInt32 = 0; var dataType: UInt32 = 0; var dataAttributes: UInt8 = 0; var pad: (UInt8, UInt8, UInt8) = (0, 0, 0) }
    private struct Param {
        var key: UInt32 = 0
        var vers = Version()
        var pLimit = PLimit()
        var keyInfo = KeyInfo()
        var result: UInt8 = 0, status: UInt8 = 0, data8: UInt8 = 0
        var data32: UInt32 = 0
        var bytes: (UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8,
                    UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8, UInt8) =
            (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    }

    private var conn: io_connect_t = 0
    private var infoCache: [UInt32: KeyInfo] = [:]
    private let lock = NSLock()

    private init() {
        let svc = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("AppleSMC"))
        if svc != 0 {
            IOServiceOpen(svc, mach_task_self_, 0, &conn)
            IOObjectRelease(svc)
        }
    }

    private static func fourCC(_ s: String) -> UInt32 { s.utf8.reduce(0) { $0 << 8 | UInt32($1) } }

    private func call(_ input: inout Param) -> Param? {
        guard conn != 0 else { return nil }
        var out = Param()
        var size = MemoryLayout<Param>.size
        let r = IOConnectCallStructMethod(conn, 2, &input, MemoryLayout<Param>.size, &out, &size)
        return r == kIOReturnSuccess && out.result == 0 ? out : nil
    }

    private func read(_ key: String) -> (type: UInt32, bytes: [UInt8])? {
        lock.lock(); defer { lock.unlock() }
        let k = Self.fourCC(key)
        var info = infoCache[k]
        if info == nil {
            var p = Param(); p.key = k; p.data8 = 9
            guard let r = call(&p) else { return nil }
            info = r.keyInfo
            infoCache[k] = r.keyInfo
        }
        guard let info else { return nil }
        var q = Param(); q.key = k; q.keyInfo.dataSize = info.dataSize; q.data8 = 5
        guard let out = call(&q) else { return nil }
        let bytes = withUnsafeBytes(of: out.bytes) { Array($0.prefix(Int(min(info.dataSize, 32)))) }
        return (info.dataType, bytes)
    }

    func float(_ key: String) -> Double? {
        guard let (t, b) = read(key) else { return nil }
        if t == Self.fourCC("flt "), b.count >= 4 { return Double(b.withUnsafeBytes { $0.loadUnaligned(as: Float.self) }) }
        if t == Self.fourCC("fpe2"), b.count >= 2 { return Double(UInt16(b[0]) << 8 | UInt16(b[1])) / 4 }
        guard !b.isEmpty, b.count <= 8 else { return nil }
        return Double(b.reduce(UInt64(0)) { $0 << 8 | UInt64($1) })
    }

    func uint(_ key: String) -> UInt64? {
        guard let (_, b) = read(key), !b.isEmpty, b.count <= 8 else { return nil }
        // SMC integers are big-endian.
        return b.reduce(0) { $0 << 8 | UInt64($1) }
    }
}
