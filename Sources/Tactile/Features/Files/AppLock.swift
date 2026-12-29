import AppKit
import Combine
import LocalAuthentication
import SwiftUI

/// Decides when a locked app opens. Knows no windows.
struct LockBrain {
    private var open: [String: Double] = [:] // app → when it was last in front, unlocked
    mutating func unlock(_ a: String, _ t: Double) { open[a] = t }
    mutating func left(_ a: String, _ t: Double) { if open[a] != nil { open[a] = t } }
    mutating func lockAll() { open = [:] }
    /// `front`: it is the app in front, so the clock stands still.
    mutating func needs(_ a: String, locked: [String], after seconds: Double, _ t: Double) -> Bool { guard locked.contains(a) else { return false }; guard let o = open[a], t - o <= seconds else { open[a] = nil; return true }; open[a] = t; return false }
}
final class AppLock: ObservableObject {
    static let shared = AppLock()
    @Published private(set) var asking: NSRunningApplication?
    @Published private(set) var failed = false
    private var brain = LockBrain(), bag = Set<AnyCancellable>(), tokens: [NSObjectProtocol] = [], front: String?, panels: [NSPanel] = [], context: LAContext?
    private var c: ToolsConfig { ConfigStore.shared.config.tools }
    static var hasTouchID: Bool { let x = LAContext(); return x.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) }

    func start() { ConfigStore.shared.$config.map { $0.tools.lock && !$0.tools.lockedApps.isEmpty }.removeDuplicates().receive(on: RunLoop.main).sink { [weak self] on in self?.run(on) }.store(in: &bag) }
    private func run(_ on: Bool) {
        let ws = NSWorkspace.shared.notificationCenter; tokens.forEach { ws.removeObserver($0); DistributedNotificationCenter.default().removeObserver($0) }; tokens = []; FingerTricks.shared.onSecret = nil; hide()
        guard on, !ConfigStore.pretend else { return }
        tokens.append(ws.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { [weak self] n in if let a = n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication { self?.came(a) } })
        tokens.append(ws.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in self?.brain.lockAll() })
        tokens.append(DistributedNotificationCenter.default().addObserver(forName: Notification.Name("com.apple.screenIsLocked"), object: nil, queue: .main) { [weak self] _ in self?.brain.lockAll() })
        FingerTricks.shared.onSecret = { [weak self] in guard let self, self.c.squeezeUnlocks, self.asking != nil else { return false }; self.opened(); return true }
        if let a = NSWorkspace.shared.frontmostApplication { came(a) }
    }
    private func came(_ a: NSRunningApplication) {
        guard let id = a.bundleIdentifier, a.processIdentifier != getpid() else { return }
        let now = CACurrentMediaTime(); if let f = front, f != id { brain.left(f, now) }; front = id
        if brain.needs(id, locked: c.lockedApps, after: c.lockAgain * 60, now) { ask(a) } else if asking != nil, asking?.bundleIdentifier != id { hide() }
    }
    private func ask(_ a: NSRunningApplication) {
        guard asking?.processIdentifier != a.processIdentifier else { return }
        hide(); asking = a; failed = false; a.hide()
        for s in NSScreen.screens { let p = KeyPanel.make(s.frame, level: .screenSaver); p.onEscape = { [weak self] in self?.hide() }; p.contentView = NSHostingView(rootView: LockView(lock: self, main: s == NSScreen.main)); p.orderFrontRegardless(); if s == NSScreen.main { p.makeKey() }; panels.append(p) }
        prove()
    }
    func prove() {
        let x = LAContext(); x.localizedCancelTitle = "Leave it locked"; context = x; failed = false; let n = asking?.localizedName ?? "this app"
        // the system's own window has to be above the curtain
        panels.forEach { $0.level = .normal + 1 }
        x.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "open \(n)") { ok, _ in DispatchQueue.main.async { guard self.context === x else { return }; self.context = nil; if ok { self.opened() } else { self.failed = true } } }
    }
    private func opened() { guard let a = asking, let id = a.bundleIdentifier else { return }; brain.unlock(id, CACurrentMediaTime()); hide(); a.unhide(); a.activate(); Haptics.medium() }
    func hide() { context?.invalidate(); context = nil; panels.forEach { $0.orderOut(nil) }; panels = []; asking = nil }
    func demo(_ a: NSRunningApplication?) { asking = a; failed = true }
}
struct LockView: View {
    @ObservedObject var lock: AppLock
    let main: Bool
    var body: some View {
        ZStack {
            Rectangle().fill(.ultraThinMaterial); Color.black.opacity(0.55)
            if main {
                VStack(spacing: 18) {
                    ZStack(alignment: .bottomTrailing) { Image(nsImage: lock.asking?.icon ?? NSWorkspace.shared.icon(for: .applicationBundle)).resizable().frame(width: 104, height: 104); Image(systemName: "lock.fill").font(.system(size: 18, weight: .bold)).foregroundStyle(Dawn.mark).frame(width: 38, height: 38).background(Circle().fill(Dawn.tangerine)).offset(x: 6, y: 4) }
                    Text("\(lock.asking?.localizedName ?? "This app") is locked").font(.giant(28)).foregroundStyle(.white)
                    HStack { Button { lock.prove() } label: { Label(AppLock.hasTouchID ? "Use Touch ID" : "Unlock", systemImage: AppLock.hasTouchID ? "touchid" : "key.fill") }.buttonStyle(InkPill(fill: Dawn.tangerine, text: Dawn.mark)); Button("Leave it locked") { lock.hide() }.buttonStyle(InkPill(fill: .white.opacity(0.16), text: .white)) }
                }
            }
        }
        .environment(\.colorScheme, .dark)
    }
}
struct AppLockPage: View {
    @ObservedObject var store: ConfigStore
    var body: some View {
        PageForm(heroHeight: 120) {
            HStack(spacing: 18) { Image(systemName: AppLock.hasTouchID ? "touchid" : "lock.fill").font(.system(size: 50)).foregroundStyle(Dawn.tangerine); Text(store.config.tools.lockedApps.isEmpty ? "No locked apps" : "\(store.config.tools.lockedApps.count) \(store.config.tools.lock ? "locked" : "chosen, lock off")").font(.giant(28)); Spacer(); HeroButton(title: "Add an app", symbol: "plus", main: true) { add() } }.padding(.horizontal, 8)
        } content: {
            Section {
                Toggle("Lock these apps", isOn: $store.config.tools.lock)
                ForEach(store.config.tools.lockedApps, id: \.self) { id in
                    let u = NSWorkspace.shared.urlForApplication(withBundleIdentifier: id)
                    HStack(spacing: 12) { Image(nsImage: u.map { NSWorkspace.shared.icon(forFile: $0.path) } ?? NSWorkspace.shared.icon(for: .applicationBundle)).resizable().frame(width: 30, height: 30); Text(u.map { FileManager.default.displayName(atPath: $0.path).replacingOccurrences(of: ".app", with: "") } ?? id).fontWeight(.semibold); Spacer(); Button { store.config.tools.lockedApps.removeAll { $0 == id } } label: { Image(systemName: "minus.circle.fill") }.buttonStyle(.borderless).accessibilityLabel("Remove") }
                }
                SliderRow(title: "Lock again after", value: $store.config.tools.lockAgain, range: 0...60) { $0 < 0.5 ? "At once" : "\(Int($0)) min" }
                Toggle("The secret squeeze unlocks too", isOn: $store.config.tools.squeezeUnlocks)
            } footer: { Footnote("Keeps curious people out. It does not encrypt anything.") }
        }
    }
    private func add() { let p = NSOpenPanel(); p.directoryURL = URL(fileURLWithPath: "/Applications"); p.allowedContentTypes = [.application]; p.allowsMultipleSelection = true; if p.runModal() == .OK { for u in p.urls { if let b = Bundle(url: u)?.bundleIdentifier, b != Bundle.main.bundleIdentifier, !store.config.tools.lockedApps.contains(b) { store.config.tools.lockedApps.append(b) } }; store.config.tools.lock = true } }
}
