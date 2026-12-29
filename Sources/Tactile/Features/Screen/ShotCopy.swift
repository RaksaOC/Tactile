import AppKit
import Combine

/// Puts every screenshot macOS saves on the clipboard as well. The file stays where it is.
final class ShotCopy: NSObject {
    static let shared = ShotCopy()
    var board = NSPasteboard.general
    private var query: NSMetadataQuery?, since = Date(), seen = Set<String>(), bag = Set<AnyCancellable>()

    func start() {
        ConfigStore.shared.$config.map(\.capture.toClipboard).removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in on && !ConfigStore.pretend ? self?.watch() : self?.stop() }.store(in: &bag)
    }
    func watch(in scopes: [Any] = [NSMetadataQueryLocalComputerScope]) {
        guard query == nil else { return }
        since = Date(); let q = NSMetadataQuery(); q.searchScopes = scopes; q.notificationBatchingInterval = 0.1
        // only new ones, so the old ones are not even gathered
        q.predicate = NSPredicate(format: "kMDItemIsScreenCapture == 1 && kMDItemFSCreationDate > %@", since as NSDate)
        for n in [NSNotification.Name.NSMetadataQueryDidUpdate, .NSMetadataQueryDidFinishGathering] { NotificationCenter.default.addObserver(self, selector: #selector(found), name: n, object: q) }
        query = q; q.start()
    }
    func stop() { query?.stop(); query = nil; NotificationCenter.default.removeObserver(self); seen = [] }

    @objc private func found() {
        guard let q = query else { return }; q.disableUpdates(); defer { q.enableUpdates() }
        let new = (0..<q.resultCount).compactMap { (q.result(at: $0) as? NSMetadataItem)?.value(forAttribute: NSMetadataItemPathKey) as? String }.filter { seen.insert($0).inserted }
        if let p = new.last { take(URL(fileURLWithPath: p)) }
    }
    /// Pictures only: a screen recording is not one.
    @discardableResult func take(_ u: URL) -> Bool {
        guard ["png", "jpg", "jpeg", "heic", "tiff"].contains(u.pathExtension.lowercased()), let d = try? Data(contentsOf: u), let r = NSBitmapImageRep(data: d) else { return false }
        guard let png = u.pathExtension.lowercased() == "png" ? d : r.representation(using: .png, properties: [:]) else { return false }
        board.clearContents(); return board.setData(png, forType: .png)
    }

    /// `--shot-test`: a picture marked like a screenshot, and a clipboard of its own.
    static func test() -> Int32 {
        let dir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Tactile shot test \(ProcessInfo.processInfo.processIdentifier)"), s = ShotCopy(); s.board = NSPasteboard(name: .init("TactileShotTest")); s.board.clearContents()
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); defer { try? FileManager.default.removeItem(at: dir); s.board.releaseGlobally() }
        func picture(_ name: String, shot: Bool) -> URL {
            let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 40, pixelsHigh: 30, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!, u = dir.appendingPathComponent(name)
            let t = dir.appendingPathComponent("." + name); try? r.representation(using: .png, properties: [:])?.write(to: t)
            if shot, let v = try? PropertyListSerialization.data(fromPropertyList: true, format: .binary, options: 0) { _ = v.withUnsafeBytes { setxattr(t.path, "com.apple.metadata:kMDItemIsScreenCapture", $0.baseAddress, v.count, 0, 0) } }
            try? FileManager.default.moveItem(at: t, to: u); return u
        }
        func wait(_ s: Double, _ done: () -> Bool) -> Double { let a = Date(); while !done(), Date().timeIntervalSince(a) < s { RunLoop.main.run(until: Date().addingTimeInterval(0.05)) }; return Date().timeIntervalSince(a) }
        func has() -> Bool { s.board.data(forType: .png) != nil }
        s.watch(); _ = wait(1.5) { false }; _ = picture("Holiday.png", shot: false); _ = wait(4) { has() }; let other = has()
        _ = picture("Screenshot.png", shot: true); let took = wait(20) { has() }, ok = has()
        print(other ? "FAIL another picture was copied" : "ok   other pictures are left alone"); print(ok ? "ok   a screenshot is copied" : "FAIL a screenshot is not copied", String(format: "%.1f s", took)); return ok && !other ? 0 : 1
    }
}
