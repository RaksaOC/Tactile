import AppKit
import SwiftUI

struct UpdateConfig: Codable, Equatable {
    var check = true
    /// The version that was answered with "Later".
    var later = ""
}

/// Asks GitHub once a day whether there is a newer Tactile, and puts it in place when told to.
final class Updates: ObservableObject {
    static let shared = Updates()
    enum State: Equatable { case idle, asking, newest, silent, loading(Double), placing, refused }
    @Published private(set) var offer: Release?
    @Published private(set) var state = State.idle
    /// Asked for by hand, so an answer of "Later" doesn't count.
    @Published private(set) var byHand = false
    private var timer: Timer?, watch: NSKeyValueObservation?
    private static let day = 86_400.0, key = "updatesAsked"
    static var current: Version { Version(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "") ?? Version("0")! }

    /// Nothing about the person or the Mac goes along: no cookies, no language, a plain name.
    static func request(_ u: URL) -> URLRequest { var r = URLRequest(url: u, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20); r.setValue("Tactile", forHTTPHeaderField: "User-Agent"); r.setValue("en", forHTTPHeaderField: "Accept-Language"); return r }
    private let session: URLSession = { let c = URLSessionConfiguration.ephemeral; c.httpCookieStorage = nil; c.httpShouldSetCookies = false; c.urlCache = nil; c.timeoutIntervalForResource = 900; return URLSession(configuration: c) }()

    static func news(_ r: Release?, current: Version, later: String, byHand: Bool = false) -> Release? {
        guard let r, r.version > current else { return nil }; if !byHand, let l = Version(later), r.version <= l { return nil }; return r
    }
    static func due(_ last: Double, _ now: Double) -> Bool { now - last >= day || last > now + 60 }

    func start() {
        guard !ConfigStore.pretend, Bundle.main.bundleURL.pathExtension == "app" else { return }
        try? FileManager.default.removeItem(at: Installer.old(Bundle.main.bundleURL)) // this one runs, so the one before can go
        let t = Timer(timeInterval: 3600, repeats: true) { [weak self] _ in self?.tick() }; t.tolerance = 600; RunLoop.main.add(t, forMode: .common); timer = t
        DispatchQueue.main.asyncAfter(deadline: .now() + 15) { [weak self] in self?.tick() }
    }
    private func tick() { if ConfigStore.shared.config.updates.check, Self.due(UserDefaults.standard.double(forKey: Self.key), Date().timeIntervalSince1970) { ask() } }

    func ask(byHand hand: Bool = false) {
        switch state { case .asking, .loading, .placing: return; default: break }
        if hand { state = .asking }
        session.dataTask(with: Self.request(URL(string: "https://api.github.com/repos/RaksaOC/Tactile/releases/latest")!)) { [weak self] d, r, _ in
            let found = (r as? HTTPURLResponse)?.statusCode == 200 ? d.flatMap(Release.init) : nil
            DispatchQueue.main.async { self?.answered(found, byHand: hand) }
        }.resume()
    }
    private func answered(_ r: Release?, byHand hand: Bool) {
        guard let r else { if hand { state = .silent }; return } // offline or told to wait: the next hour tries again
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: Self.key)
        let was = offer?.version; offer = Self.news(r, current: Self.current, later: ConfigStore.shared.config.updates.later, byHand: hand); byHand = hand
        state = offer == nil && hand ? .newest : .idle
        if let v = offer?.version, v != was, !hand, NotchController.shared.model.state == .closed, ConfigStore.shared.config.notch.enabled { NotchController.shared.model.show(.toast("arrow.down.circle.fill", "Tactile \(v) is here"), for: 5) }
    }
    func later() { if let v = offer?.version { ConfigStore.shared.config.updates.later = v.description }; offer = nil; state = .idle }

    // MARK: Putting it in place

    /// Only ever called by the Update button.
    func update() {
        guard let r = offer else { return }; switch state { case .loading, .placing: return; default: break }
        guard let f = r.file, let me = Installer.running() else { giveUp(r, "no file with a digest, or this copy has no signature to compare"); return }
        state = .loading(0)
        let task = session.downloadTask(with: Self.request(f.url)) { [weak self] tmp, resp, _ in
            var mine: URL?
            if let tmp, (resp as? HTTPURLResponse)?.statusCode == 200 { let u = FileManager.default.temporaryDirectory.appendingPathComponent("Tactile-\(UUID().uuidString).dmg"); if (try? FileManager.default.moveItem(at: tmp, to: u)) != nil { mine = u } }
            guard let mine else { DispatchQueue.main.async { self?.giveUp(r, "download") }; return }
            defer { try? FileManager.default.removeItem(at: mine) }
            DispatchQueue.main.async { self?.state = .placing }
            do { try me.install(mine, r) } catch { DispatchQueue.main.async { self?.giveUp(r, "\(error)") }; return }
            DispatchQueue.main.async { self?.restart(me.target) }
        }
        watch = task.progress.observe(\.fractionCompleted) { [weak self] p, _ in let v = p.fractionCompleted; DispatchQueue.main.async { if case .loading = self?.state { self?.state = .loading(v) } } }
        task.resume()
    }
    /// Nothing was changed; the person can still fetch it by hand.
    private func giveUp(_ r: Release, _ why: String) { NSLog("Tactile: update not installed: \(why)"); watch = nil; state = .refused; NSWorkspace.shared.open(r.page) }
    private func restart(_ app: URL) { do { try Installer.relauncher(app).run(); NSApp.terminate(nil) } catch { state = .idle; offer = nil } }

    /// Made up, for pictures.
    func loadDemo() { offer = Release(Data(#"{"tag_name":"v1.5.0","assets":[]}"#.utf8)); state = .idle }
}

/// At the foot of the sidebar, only while there is something new.
struct UpdateCard: View {
    @ObservedObject private var updates = Updates.shared
    var body: some View {
        if let r = updates.offer {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 9) {
                    Image(systemName: "arrow.down.circle.fill").font(.system(size: 18, weight: .bold)).foregroundStyle(Dawn.tangerine)
                    Text("Tactile \(r.version.description)").font(.system(size: 14, weight: .bold)).lineLimit(1)
                }
                UpdateButtons()
            }
            .foregroundStyle(.white).padding(12).frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(.white.opacity(0.1)))
            .padding(10).transition(.opacity)
        }
    }
}

private struct UpdateButtons: View {
    @ObservedObject private var updates = Updates.shared
    var body: some View {
        switch updates.state {
        case .loading(let v): ProgressView(value: v).tint(Dawn.tangerine)
        case .placing: ProgressView().controlSize(.small)
        case .refused: Text("Not installed. Get it from the page.").font(.system(size: 11, weight: .medium)).fixedSize(horizontal: false, vertical: true)
        default:
            HStack(spacing: 8) {
                Button("Update") { updates.update() }.buttonStyle(.borderedProminent).tint(Dawn.control)
                Button("Later") { withAnimation { updates.later() } }.buttonStyle(.bordered)
            }
        }
    }
}

/// The rows in General.
struct UpdateRows: View {
    @ObservedObject var store: ConfigStore
    @ObservedObject private var updates = Updates.shared
    var body: some View {
        Section("Updates") {
            Toggle("Look for new versions", isOn: $store.config.updates.check)
            LabeledContent("Tactile \(ConfigStore.pretend ? "1.4.0" : Updates.current.description)") {
                if let r = updates.offer { HStack(spacing: 10) { Text("\(r.version.description) is here"); UpdateButtons() } }
                else {
                    HStack(spacing: 10) {
                        switch updates.state { case .asking: ProgressView().controlSize(.small); case .newest: Text("Newest"); case .silent: Text("No answer"); default: EmptyView() }
                        Button("Check now") { updates.ask(byHand: true) }.disabled(updates.state == .asking)
                    }
                }
            }
        }
    }
}
