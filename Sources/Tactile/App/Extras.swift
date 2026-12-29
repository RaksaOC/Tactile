import AppKit
import SwiftUI

/// Starts, stops and runs the features that don't belong to an older part of Tactile.
enum Extras {
    static func start() {
        CaptureShortcuts.shared.start()
        Monitors.shared.start()
        KeyboardExtras.shared.start()
        Dictation.shared.start()
        VoiceChanger.shared.start()
        Ambience.shared.start()
        BodyLab.shared.start()
        FingerTricks.shared.start()
        FaceWatch.shared.start()
        HeadControl.shared.start()
        DailyPhoto.shared.start()
        DockPreviews.shared.start()
        GreenButton.shared.start()
        Drives.shared.start()
        HomeNetwork.shared.start()
        AppLock.shared.start()
        PetModel.shared.start()
        Sky.shared.start()
        Tally.shared.start()
    }
    /// Whatever changed something outside Tactile puts it back.
    static func shutdown() {
        Monitors.shared.shutdown()
        KeyboardExtras.shared.shutdown()
        VoiceChanger.shared.stop()
        BodyLab.shared.shutdown()
        FingerTricks.shared.shutdown()
        HeadPointer.shared.stop()
        FanMusic.shared.stop()
        Tally.shared.save()
    }

    static func run(_ k: ActionKind) {
        switch k {
        case .capture: Capture.shared.begin(.area)
        case .captureText: Capture.shared.begin(.text)
        case .captureScroll: Capture.shared.begin(.scroll)
        case .scanCode: Capture.shared.begin(.code)
        case .pickColour: ColourPicker.shared.pick()
        case .measure: Measure.shared.begin()
        case .prompter: Prompter.shared.toggle()
        case .onScreenKeyboard: ConfigStore.shared.config.keyboard.board.toggle()
        case .dictate: Dictation.shared.toggle()
        case .handwriting: Handwriting.shared.toggle()
        case .appWheel: AppWheel.shared.show()
        case .airDraw: AirDraw.shared.toggle()
        case .headPointer: HeadPointer.shared.toggle()
        case .photoBooth: Stage.show(.booth)
        case .ejectAll: Drives.shared.ejectAll()
        case .focusSounds: ConfigStore.shared.config.ambience.on.toggle()
        case .weather: ConfigStore.shared.config.fun.weather.toggle()
        case .games: Stage.show(.games)
        case .secretNote: SecretNote.shared.show()
        default: break
        }
    }
}

extension ActionKind {
    var extra: (label: String, symbol: String) {
        switch self {
        case .capture: return ("Screenshot Studio", "camera.viewfinder")
        case .captureText: return ("Copy Text from the Screen", "text.viewfinder")
        case .captureScroll: return ("Long Screenshot", "arrow.down.doc.fill")
        case .pickColour: return ("Grab a Colour", "eyedropper.halffull")
        case .measure: return ("Measure Pixels", "ruler.fill")
        case .scanCode: return ("Read a QR Code on the Screen", "qrcode.viewfinder")
        case .prompter: return ("Teleprompter On / Off", "text.aligncenter")
        case .onScreenKeyboard: return ("On-screen Keyboard", "keyboard.fill")
        case .dictate: return ("Start / Stop Dictation", "mic.fill")
        case .handwriting: return ("Write with a Finger", "pencil.and.scribble")
        case .appWheel: return ("App Wheel", "circle.grid.cross.fill")
        case .airDraw: return ("Air Drawing", "hand.draw.fill")
        case .headPointer: return ("Head Pointer On / Off", "face.smiling.inverse")
        case .photoBooth: return ("Photo Booth", "photo.stack.fill")
        case .ejectAll: return ("Eject Every Drive", "eject.fill")
        case .focusSounds: return ("Focus Sounds On / Off", "cloud.rain.fill")
        case .weather: return ("Desktop Weather On / Off", "cloud.sun.rain.fill")
        case .games: return ("Notch Games", "gamecontroller.fill")
        case .secretNote: return ("Secret Note", "lock.doc.fill")
        default: return (rawValue, "circle")
        }
    }
    static let extras: [ActionKind] = [.capture, .captureText, .captureScroll, .pickColour, .measure, .scanCode, .prompter, .onScreenKeyboard, .dictate, .handwriting, .appWheel, .airDraw, .headPointer, .photoBooth, .ejectAll, .focusSounds, .weather, .games, .secretNote]
}

/// A panel of Tactile's that can take the keyboard without bringing the whole app forward.
final class KeyPanel: NSPanel {
    var onEscape: (() -> Void)?
    override var canBecomeKey: Bool { true }
    override func cancelOperation(_ sender: Any?) { onEscape?() }

    static func make(_ frame: NSRect, level: NSWindow.Level = .statusBar, clicks: Bool = true) -> KeyPanel {
        let p = KeyPanel(contentRect: frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        p.isOpaque = false; p.backgroundColor = .clear; p.hasShadow = false; p.level = level
        p.ignoresMouseEvents = !clicks; p.hidesOnDeactivate = false; p.isReleasedWhenClosed = false
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        return p
    }
}

/// The notch's stage, or a small window where there is no notch.
enum Stage {
    private static var window: NSWindow?
    static func show(_ b: NotchBlock, pinned: Bool = true) {
        if NotchController.shared.present(b, pinned: pinned) { return }
        let w = window ?? NSWindow(contentRect: NSRect(x: 0, y: 0, width: 660, height: 320), styleMask: [.titled, .closable, .fullSizeContentView], backing: .buffered, defer: false)
        window = w
        w.title = b.label; w.titlebarAppearsTransparent = true; w.isReleasedWhenClosed = false; w.backgroundColor = .black; w.appearance = NSAppearance(named: .darkAqua)
        w.contentView = NSHostingView(rootView: NotchStageView(block: b).padding(18).padding(.top, 14).background(.black).foregroundStyle(.white))
        w.center(); NSApp.activate(ignoringOtherApps: true); w.makeKeyAndOrderFront(nil)
    }
    static func close() { NotchController.shared.close(); window?.close(); window?.contentView = nil }
}

func toast(_ symbol: String, _ text: String) { ActivityBus.shared.post(.toast(symbol: symbol, text: text)) }

/// A card with a big sign, for choosing one of several things.
struct PickCard: View {
    let title: String, symbol: String, on: Bool
    var detail: String? = nil
    let run: () -> Void
    var body: some View {
        Button(action: run) {
            VStack(spacing: 7) {
                Image(systemName: symbol).font(.system(size: 20, weight: .bold)).frame(height: 24)
                Text(title).font(.system(size: 12.5, weight: .bold)).lineLimit(1).minimumScaleFactor(0.8)
                if let detail { Text(detail).font(.system(size: 10.5, weight: .medium)).opacity(0.7).lineLimit(1) }
            }
            .foregroundStyle(on ? Dawn.mark : Dawn.text).frame(maxWidth: .infinity).padding(.vertical, 12).padding(.horizontal, 6)
            .background(RoundedRectangle(cornerRadius: corner(14), style: .continuous).fill(on ? Dawn.tangerine : Dawn.text.opacity(0.08)))
            .contentShape(Rectangle())
        }
        .buttonStyle(PressableButtonStyle()).accessibilityAddTraits(on ? .isSelected : [])
    }
}
struct PickGrid<Item: Identifiable & Hashable>: View {
    let items: [Item]
    @Binding var pick: Item
    let title: (Item) -> String, symbol: (Item) -> String
    var least: CGFloat = 104
    var tried: (Item) -> Void = { _ in }
    /// Where it is kept, so the Mac can try a choice on.
    var key: WritableKeyPath<Config, Item>?
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: least), spacing: 10)], spacing: 10) {
            ForEach(items) { i in PickCard(title: title(i), symbol: symbol(i), on: pick == i) { withAnimation(.spring(duration: 0.25)) { pick = i }; tried(i) }.tryOn { if let key { $0[keyPath: key] = i } } }
        }
        .padding(.vertical, 6)
    }
}
/// The big buttons in a page's hero.
struct HeroButton: View {
    let title: String, symbol: String
    var main = false
    let run: () -> Void
    var body: some View {
        Button(action: run) { Label(title, systemImage: symbol) }.buttonStyle(InkPill(fill: main ? Dawn.tangerine : .white.opacity(0.16), text: main ? Dawn.mark : .white))
    }
}
/// Fills the hero with a sentence and a few buttons.
struct HeroLine<Extra: View>: View {
    let title: String, line: String
    @ViewBuilder var extra: Extra
    var body: some View {
        HStack(spacing: 24) {
            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.giant(34)).lineLimit(1).minimumScaleFactor(0.5)
                if !line.isEmpty { Text(line).font(.system(size: 13, weight: .medium)).foregroundStyle(.white.faint(0.7)).lineLimit(2) }
            }
            Spacer(minLength: 0)
            extra
        }
        .padding(.horizontal, 10)
    }
}
struct NotchStageView: View {
    let block: NotchBlock
    @Namespace private var ns
    var body: some View { NotchPageView(page: NotchPageSpec(id: "stage", blocks: [block]), ns: ns, targeted: false) }
}
