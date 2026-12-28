import CryptoKit
import Foundation
import Security

/// 1.10 is newer than 1.9, and 1.5 is the same as 1.5.0. Anything that isn't plain numbers is no version.
struct Version: Comparable, CustomStringConvertible {
    let parts: [Int]
    init?(_ s: String) {
        var t = s.trimmingCharacters(in: .whitespaces); if t.first == "v" || t.first == "V" { t.removeFirst() }
        let l = t.split(separator: ".", omittingEmptySubsequences: false)
        guard (1...4).contains(l.count), l.allSatisfy({ (1...6).contains($0.count) && $0.utf8.allSatisfy { (48...57).contains($0) } }) else { return nil }
        parts = l.compactMap { Int($0) }
    }
    private func at(_ i: Int) -> Int { i < parts.count ? parts[i] : 0 }
    static func < (a: Version, b: Version) -> Bool { for i in 0..<4 where a.at(i) != b.at(i) { return a.at(i) < b.at(i) }; return false }
    static func == (a: Version, b: Version) -> Bool { !(a < b) && !(b < a) }
    var description: String { parts.map(String.init).joined(separator: ".") }
}

/// What GitHub says about the latest release. Nothing in it is trusted beyond where the file is and what it should be.
struct Release: Equatable {
    struct File: Equatable { var url: URL, size: Int, sha256: String }
    static let home = "https://github.com/RaksaOC/Tactile/releases"
    var version: Version, page: URL, file: File?

    init?(_ data: Data) {
        struct Answer: Decodable { struct Asset: Decodable { var name: String, size: Int, digest: String?, browser_download_url: String }; var tag_name: String, html_url: String?, draft: Bool?, prerelease: Bool?, assets: [Asset]? }
        guard let a = try? JSONDecoder().decode(Answer.self, from: data), a.draft != true, a.prerelease != true, let v = Version(a.tag_name) else { return nil }
        version = v; page = a.html_url.flatMap(Self.ours) ?? URL(string: Self.home)!
        file = (a.assets ?? []).first { $0.name.lowercased().hasSuffix(".dmg") }.flatMap { f in
            guard let u = Self.ours(f.browser_download_url), (1...500_000_000).contains(f.size), let d = f.digest?.lowercased(), d.hasPrefix("sha256:"), d.count == 71, d.dropFirst(7).allSatisfy(\.isHexDigit) else { return nil }
            return File(url: u, size: f.size, sha256: String(d.dropFirst(7)))
        }
    }
    /// Only pages of Tactile's own releases.
    static func ours(_ s: String) -> URL? { guard let u = URL(string: s), u.scheme == "https", u.host == "github.com", u.path.hasPrefix("/RaksaOC/Tactile/releases/"), !u.path.contains("..") else { return nil }; return u }
}

enum UpdateProblem: Error, Equatable { case size, digest, damaged, noApp, signature, team, bundle, version, refused, place, swap }

/// Takes a downloaded disk image to a running app, and stops at the first thing that isn't right. Knows nothing of the network or the screen.
struct Installer {
    /// The app to replace, who made it, and which version it is.
    var target: URL, team: String, bundle: String, current: Version
    private static let files = FileManager.default

    /// Who signed the app at this place, when the signature is whole.
    static func signer(_ app: URL) -> (team: String?, bundle: String?, version: String?)? {
        var code: SecStaticCode?, info: CFDictionary?
        guard SecStaticCodeCreateWithPath(app as CFURL, [], &code) == errSecSuccess, let code,
              SecStaticCodeCheckValidity(code, SecCSFlags(rawValue: kSecCSCheckAllArchitectures | kSecCSCheckNestedCode | kSecCSStrictValidate), nil) == errSecSuccess,
              SecCodeCopySigningInformation(code, SecCSFlags(rawValue: kSecCSSigningInformation), &info) == errSecSuccess, let d = info as? [String: Any] else { return nil }
        let plist = d[kSecCodeInfoPList as String] as? [String: Any]
        return (d[kSecCodeInfoTeamIdentifier as String] as? String, plist?["CFBundleIdentifier"] as? String == d[kSecCodeInfoIdentifier as String] as? String ? d[kSecCodeInfoIdentifier as String] as? String : nil, plist?["CFBundleShortVersionString"] as? String)
    }
    /// The running app as something that can be replaced; nil when it has no maker to compare with.
    static func running() -> Installer? {
        let b = Bundle.main; guard b.bundleURL.pathExtension == "app", let s = signer(b.bundleURL), let t = s.team, let id = s.bundle, let v = s.version.flatMap(Version.init) else { return nil }
        return Installer(target: b.bundleURL, team: t, bundle: id, current: v)
    }

    func check(file: URL, _ want: Release.File) throws {
        guard let size = (try? Self.files.attributesOfItem(atPath: file.path))?[.size] as? Int, size == want.size else { throw UpdateProblem.size }
        guard let h = try? FileHandle(forReadingFrom: file) else { throw UpdateProblem.damaged }; defer { try? h.close() }
        var sum = SHA256(); while let d = try? h.read(upToCount: 1 << 20), !d.isEmpty { sum.update(data: d) }
        guard sum.finalize().map({ String(format: "%02x", $0) }).joined() == want.sha256.lowercased() else { throw UpdateProblem.digest }
    }

    /// Whole, by the same maker, the same app, and the version that was promised.
    func check(app: URL, _ want: Version) throws {
        guard (try? app.resourceValues(forKeys: [.isSymbolicLinkKey, .isDirectoryKey])).map({ $0.isSymbolicLink != true && $0.isDirectory == true }) == true else { throw UpdateProblem.noApp }
        guard let s = Self.signer(app) else { throw UpdateProblem.signature }
        guard s.bundle == bundle else { throw UpdateProblem.bundle }; guard s.team == team else { throw UpdateProblem.team }
        // the names above could be written by anyone; this ties them to a certificate from Apple
        var code: SecStaticCode?, rule: SecRequirement?
        guard team.allSatisfy({ $0.isASCII && ($0.isLetter || $0.isNumber) }), bundle.allSatisfy({ $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "." || $0 == "-") }),
              SecRequirementCreateWithString("anchor apple generic and identifier \"\(bundle)\" and certificate leaf[subject.OU] = \"\(team)\"" as CFString, [], &rule) == errSecSuccess, SecStaticCodeCreateWithPath(app as CFURL, [], &code) == errSecSuccess, let code,
              SecStaticCodeCheckValidity(code, SecCSFlags(rawValue: kSecCSCheckAllArchitectures | kSecCSStrictValidate), rule) == errSecSuccess else { throw UpdateProblem.team }
        guard let v = s.version.flatMap(Version.init), v == want, v > current else { throw UpdateProblem.version }
        if Self.quarantined(app), Self.run("/usr/sbin/spctl", ["--assess", "--type", "execute", app.path]) != 0 { throw UpdateProblem.refused } // macOS has the last word, and its mark stays on
    }
    static func quarantined(_ u: URL) -> Bool { getxattr(u.path, "com.apple.quarantine", nil, 0, 0, XATTR_NOFOLLOW) >= 0 }

    /// Everything up to the restart. The old app waits next to the new one, hidden, until that has started.
    func install(_ image: URL, _ want: Release) throws {
        guard let f = want.file else { throw UpdateProblem.digest }
        try check(file: image, f)
        let folder = target.deletingLastPathComponent(), id = UUID().uuidString
        guard Self.files.isWritableFile(atPath: folder.path), !target.path.contains("/AppTranslocation/") else { throw UpdateProblem.place }
        let mount = Self.files.temporaryDirectory.appendingPathComponent("tactile-update-\(id)"); try? Self.files.createDirectory(at: mount, withIntermediateDirectories: true)
        defer { try? Self.files.removeItem(at: mount) }
        guard Self.run("/usr/bin/hdiutil", ["attach", image.path, "-readonly", "-nobrowse", "-noautoopen", "-mountpoint", mount.path]) == 0 else { throw UpdateProblem.damaged }
        defer { if Self.run("/usr/bin/hdiutil", ["detach", mount.path]) != 0 { Self.run("/usr/bin/hdiutil", ["detach", mount.path, "-force"]) } }
        let inside = mount.appendingPathComponent("Tactile.app"); guard Self.files.fileExists(atPath: inside.path) else { throw UpdateProblem.noApp }
        try check(app: inside, want.version)
        let stage = folder.appendingPathComponent(".Tactile-new-\(id)"), fresh = stage.appendingPathComponent("Tactile.app"); defer { try? Self.files.removeItem(at: stage) }
        do { try Self.files.createDirectory(at: stage, withIntermediateDirectories: true); try Self.files.copyItem(at: inside, to: fresh) } catch { throw UpdateProblem.place }
        try check(app: fresh, want.version) // the copy, too
        try swap(fresh) { try check(app: $0, want.version) }
    }

    static func old(_ target: URL) -> URL { target.deletingLastPathComponent().appendingPathComponent(".Tactile-old.app") }
    /// Two renames; when the second one or the last look fails, the first is undone.
    func swap(_ fresh: URL, _ look: (URL) throws -> Void) throws {
        let f = Self.files, old = Self.old(target)
        if f.fileExists(atPath: old.path) { do { try f.removeItem(at: old) } catch { throw UpdateProblem.swap } }
        do { try f.moveItem(at: target, to: old) } catch { throw UpdateProblem.swap }
        do { try f.moveItem(at: fresh, to: target); try look(target) } catch {
            if f.fileExists(atPath: target.path) { try? f.removeItem(at: target) }
            try? f.moveItem(at: old, to: target); throw UpdateProblem.swap
        }
    }

    /// Waits for the old one to quit, then starts the new one; puts the old one back if macOS won't start it.
    static let relaunch = #"""
    i=0; while kill -0 "$1" 2>/dev/null; do i=$((i+1)); [ $i -gt 150 ] && exit 3; sleep 0.2; done
    "$4" "$2" && exit 0
    [ -d "$3" ] || exit 2
    rm -rf "$2" && mv "$3" "$2" && "$4" "$2"; exit 1
    """#
    static func relauncher(_ target: URL, pid: Int32 = getpid(), opener: String = "/usr/bin/open") -> Process {
        let p = Process(); p.executableURL = URL(fileURLWithPath: "/bin/sh"); p.arguments = ["-c", relaunch, "tactile", "\(pid)", target.path, old(target).path, opener]
        p.standardInput = FileHandle.nullDevice; p.standardOutput = FileHandle.nullDevice; p.standardError = FileHandle.nullDevice; return p
    }
    @discardableResult static func run(_ tool: String, _ a: [String]) -> Int32 {
        let p = Process(); p.executableURL = URL(fileURLWithPath: tool); p.arguments = a; p.standardInput = FileHandle.nullDevice; p.standardOutput = FileHandle.nullDevice; p.standardError = FileHandle.nullDevice
        do { try p.run() } catch { return -1 }; p.waitUntilExit(); return p.terminationStatus
    }
}
