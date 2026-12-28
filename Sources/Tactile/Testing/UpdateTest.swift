import CryptoKit
import Foundation

/// Updating, with made-up apps and disk images in a scratch folder. Never touches an installed app or the network.
enum UpdateTest {
    static func answer(_ tag: String, size: Int = 10, digest: String? = "sha256:" + String(repeating: "a", count: 64), url: String = "https://github.com/RaksaOC/Tactile/releases/download/x/Tactile.dmg", more: String = "") -> Data {
        Data("{\"tag_name\":\"\(tag)\",\"html_url\":\"https://github.com/RaksaOC/Tactile/releases/tag/\(tag)\",\"draft\":false,\"assets\":[{\"name\":\"notes.txt\",\"size\":1,\"digest\":null,\"browser_download_url\":\"https://github.com/x\"},{\"name\":\"Tactile.dmg\",\"size\":\(size),\"digest\":\(digest.map { "\"\($0)\"" } ?? "null"),\"browser_download_url\":\"\(url)\"}]\(more)}".utf8)
    }
    static func run(_ check: (String, Bool, Any) -> Void) {
        func v(_ s: String) -> Version { Version(s) ?? Version("0")! }
        for (a, b) in [("1.9", "1.10"), ("1.9.9", "1.10.0"), ("1.3.0", "1.4.0"), ("v1.4", "1.4.1"), ("1.4.0", "2")] { check("\(b) is newer than \(a)", v(a) < v(b) && !(v(b) < v(a)), "") }
        check("the same version", v("1.4") == v("v1.4.0") && !(v("1.4") < v("1.4.0")), ""); for s in ["", "v", "1..2", "1.5-beta", "latest", "1.2.3.4.5", "-1", "1.٣", " "] { check("no version: \(s)", Version(s) == nil, "") }
        let r = Release(answer("v1.5.0", size: 4_698_727)); check("reads the answer", r?.version == v("1.5.0") && r?.file?.size == 4_698_727 && r?.file?.sha256.count == 64 && r?.page.path == "/RaksaOC/Tactile/releases/tag/v1.5.0", r as Any)
        check("no digest, no file", Release(answer("v1.5.0", digest: nil))?.file == nil && Release(answer("v1.5.0", digest: "md5:abc"))?.file == nil && Release(answer("v1.5.0"))?.file != nil, "")
        for u in ["http://github.com/RaksaOC/Tactile/releases/download/x/Tactile.dmg", "https://github.com.example.org/RaksaOC/Tactile/releases/x.dmg", "https://github.com/someone/Tactile/releases/x.dmg", "https://github.com/RaksaOC/Tactile/releases/../../../x.dmg", "file:///tmp/x.dmg"] { check("only our own files: \(u)", Release(answer("v1.5.0", url: u))?.file == nil, "") }
        check("nonsense says nothing", Release(Data("<html>".utf8)) == nil && Release(Data(#"{"message":"API rate limit exceeded"}"#.utf8)) == nil && Release(answer("nightly")) == nil && Release(answer("v1.5.0", more: ",\"prerelease\":true")) == nil, "")
        func news(_ tag: String, _ later: String = "", hand: Bool = false) -> Bool { Updates.news(Release(answer(tag)), current: v("1.4.0"), later: later, byHand: hand) != nil }
        check("nothing for the same or older", !news("v1.4.0") && !news("v1.3.0") && !news("v1.3.0", hand: true), ""); check("tells about a newer one", news("v1.5.0") && news("v1.10.0"), "")
        check("later stays quiet until the next", !news("v1.5.0", "1.5.0") && news("v1.5.1", "1.5.0") && news("v1.5.0", "1.5.0", hand: true), ""); check("once a day", !Updates.due(1000, 1000 + 3600) && Updates.due(1000, 1000 + 86_400) && Updates.due(0, 1_800_000_000) && Updates.due(2_000_000, 1000), "")
        let q = Updates.request(URL(string: "https://api.github.com/x")!); check("says nothing about you", q.allHTTPHeaderFields == ["User-Agent": "Tactile", "Accept-Language": "en"] && q.httpBody == nil, q.allHTTPHeaderFields as Any)
        var c = Config(); c.updates.later = "1.5.0"; let f = FileManager.default.temporaryDirectory.appendingPathComponent("tactile-later-\(UUID().uuidString).json"); try? JSONEncoder().encode(c).write(to: f); check("later is remembered", ConfigStore.load(f)?.updates.later == "1.5.0" && ConfigStore.load(f)?.updates.check == true, ""); try? FileManager.default.removeItem(at: f)
    }

    /// `--updatetest DIR IDENTITY TEAM`: signs small stand-ins with this Mac's own certificate and tries to go from 1.4.0 to them.
    static func files(_ dir: URL, _ identity: String, _ team: String) -> Int32 {
        let m = FileManager.default; try? m.removeItem(at: dir); try? m.createDirectory(at: dir, withIntermediateDirectories: true); var bad = 0, good = 0
        func check(_ n: String, _ ok: Bool, _ got: Any = "") { if ok { good += 1; print("ok  ", n) } else { bad += 1; print("FAIL", n, got) } }
        let real = String(cString: getpwuid(getuid()).pointee.pw_dir)
        @discardableResult func tool(_ t: String, _ a: [String]) -> Int32 { let p = Process(); p.executableURL = URL(fileURLWithPath: t); p.arguments = a; var e = ProcessInfo.processInfo.environment; e["HOME"] = real; e["CFFIXED_USER_HOME"] = nil; p.environment = e; p.standardOutput = FileHandle.nullDevice; p.standardError = FileHandle.nullDevice; try? p.run(); p.waitUntilExit(); return p.terminationStatus }
        func app(_ at: URL, _ version: String, id: String = "local.tactile.Tactile", sign: String? = nil) {
            let c = at.appendingPathComponent("Contents"); try? m.createDirectory(at: c.appendingPathComponent("MacOS"), withIntermediateDirectories: true); try? m.createDirectory(at: c.appendingPathComponent("Resources"), withIntermediateDirectories: true)
            try? m.copyItem(at: URL(fileURLWithPath: "/usr/bin/true"), to: c.appendingPathComponent("MacOS/Tactile")); try? Data("version \(version)".utf8).write(to: c.appendingPathComponent("Resources/note.txt"))
            try? PropertyListSerialization.data(fromPropertyList: ["CFBundleIdentifier": id, "CFBundleExecutable": "Tactile", "CFBundlePackageType": "APPL", "CFBundleShortVersionString": version], format: .xml, options: 0).write(to: c.appendingPathComponent("Info.plist"))
            tool("/usr/bin/codesign", ["--force", "--sign", sign ?? identity, at.path])
        }
        var n = 0
        func image(_ make: (URL) -> Void) -> URL { n += 1; let s = dir.appendingPathComponent("stage\(n)"), d = dir.appendingPathComponent("image\(n).dmg"); try? m.createDirectory(at: s, withIntermediateDirectories: true); make(s.appendingPathComponent("Tactile.app")); tool("/usr/bin/hdiutil", ["create", "-volname", "Tactile test", "-srcfolder", s.path, "-fs", "HFS+", "-format", "UDZO", "-ov", d.path]); return d }
        func release(_ d: URL, _ version: String = "1.5.0", sum: String? = nil, size: Int? = nil) -> Release { let b = (try? Data(contentsOf: d)) ?? Data(); return Release(answer("v" + version, size: size ?? b.count, digest: "sha256:" + (sum ?? SHA256.hash(data: b).map { String(format: "%02x", $0) }.joined())))! }
        let place = dir.appendingPathComponent("Applications"), target = place.appendingPathComponent("Tactile.app"); try? m.createDirectory(at: place, withIntermediateDirectories: true); app(target, "1.4.0")
        let me = Installer(target: target, team: team, bundle: "local.tactile.Tactile", current: Version("1.4.0")!)
        func version() -> String? { Installer.signer(target)?.version }
        check("the stand-in is signed like the real one", Installer.signer(target).map { $0.team == team && $0.bundle == me.bundle } == true, Installer.signer(target) as Any)
        func refuses(_ name: String, _ d: URL, _ r: Release, _ why: UpdateProblem, by i: Installer? = nil) {
            var got: Error?; do { try (i ?? me).install(d, r) } catch { got = error }
            let left = (try? m.contentsOfDirectory(atPath: place.path)) ?? []; check("\(name) is refused, nothing changed", got as? UpdateProblem == why && version() == "1.4.0" && left == ["Tactile.app"], "\(String(describing: got)) \(left) \(version() ?? "-")")
        }
        let fine = image { app($0, "1.5.0") }
        refuses("a wrong digest", fine, release(fine, sum: String(repeating: "0", count: 64)), .digest); refuses("a wrong size", fine, release(fine, size: 5), .size)
        let torn = dir.appendingPathComponent("torn.dmg"); if var b = try? Data(contentsOf: fine) { b.replaceSubrange(b.count / 4..<b.count / 4 + 4000, with: Data(repeating: 7, count: 4000)); b.removeLast(600); try? b.write(to: torn) }; refuses("a damaged file", torn, release(torn), .damaged)
        let other = image { app($0, "1.5.0", id: "local.tactile.Other") }; refuses("another app", other, release(other), .bundle)
        let nobody = image { app($0, "1.5.0", sign: "-") }; refuses("an app signed by nobody", nobody, release(nobody), .team)
        refuses("another team", fine, release(fine), .team, by: Installer(target: target, team: "ABCDE12345", bundle: me.bundle, current: me.current))
        let changed = image { app($0, "1.5.0"); try? Data("changed afterwards".utf8).write(to: $0.appendingPathComponent("Contents/Resources/note.txt")) }; refuses("an app changed after signing", changed, release(changed), .signature)
        let old = image { app($0, "1.3.0") }; refuses("an older app inside", old, release(old), .version); refuses("an older release", old, release(old, "1.3.0"), .version); let empty = image { _ in }; refuses("an image without the app", empty, release(empty), .noApp)
        let link = image { try? m.createSymbolicLink(at: $0, withDestinationURL: target) }; refuses("a link in place of the app", link, release(link), .noApp)
        // the swap itself
        let gone = dir.appendingPathComponent("not there.app"); var got: Error?; do { try me.swap(gone) { _ in } } catch { got = error }; check("a failed swap puts the old app back", got as? UpdateProblem == .swap && version() == "1.4.0" && !m.fileExists(atPath: Installer.old(target).path), got as Any)
        let copy = dir.appendingPathComponent("copy.app"); app(copy, "1.5.0"); got = nil; do { try me.swap(copy) { _ in throw UpdateProblem.signature } } catch { got = error }; check("and when the new one looks wrong in place", got as? UpdateProblem == .swap && version() == "1.4.0" && !m.fileExists(atPath: Installer.old(target).path), got as Any)
        got = nil; do { try me.install(fine, release(fine)) } catch { got = error }; let kept = Installer.signer(Installer.old(target))?.version
        check("a good one goes in", got == nil && version() == "1.5.0", got as Any); check("the old one waits beside it", kept == "1.4.0" && ((try? m.contentsOfDirectory(atPath: place.path))?.count == 2), kept as Any)
        func start(_ opener: String) -> Int32 { let p = Installer.relauncher(target, pid: 999_999, opener: opener); try? p.run(); p.waitUntilExit(); return p.terminationStatus }
        check("starts the new one", start("/usr/bin/true") == 0 && version() == "1.5.0", ""); check("if it won't start, the old one is back", start("/usr/bin/false") == 1 && version() == "1.4.0" && !m.fileExists(atPath: Installer.old(target).path), version() as Any)
        let live = Process(); live.executableURL = URL(fileURLWithPath: "/bin/sleep"); live.arguments = ["1"]; try? live.run(); let t = Date(); let p = Installer.relauncher(target, pid: live.processIdentifier, opener: "/usr/bin/true"); try? p.run(); live.waitUntilExit(); p.waitUntilExit(); check("waits for the old one to quit", Date().timeIntervalSince(t) > 0.9 && p.terminationStatus == 0, "")
        print("\(good) passed, \(bad) failed"); return bad == 0 ? 0 : 1
    }
}
