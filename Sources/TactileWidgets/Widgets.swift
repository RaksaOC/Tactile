import SwiftUI
import TactileKit
import WidgetKit

struct Entry: TimelineEntry { let date: Date; let snapshot: WidgetSnapshot }

/// Reads the file the app keeps up to date. It never gathers anything itself.
struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> Entry { Entry(date: .now, snapshot: .sample) }
    func getSnapshot(in context: Context, completion: @escaping (Entry) -> Void) {
        completion(Entry(date: .now, snapshot: context.isPreview ? .sample : WidgetSnapshot.load() ?? .sample))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> Void) {
        let s = WidgetSnapshot.load() ?? WidgetSnapshot()
        var entries = [Entry(date: .now, snapshot: s)]
        // when a countdown ends, the widget has to say so on its own
        for d in [s.timerEnd, s.awakeUntil].compactMap({ $0 }) where d > .now { entries.append(Entry(date: d.addingTimeInterval(1), snapshot: s)) }
        completion(Timeline(entries: entries.sorted { $0.date < $1.date }, policy: .after(.now.addingTimeInterval(900))))
    }
}

struct EntryView: View {
    let kind: WidgetFaceKind, entry: Entry
    @Environment(\.widgetFamily) private var family
    @Environment(\.widgetRenderingMode) private var mode
    var body: some View {
        // when macOS drains the colour, only light marks on nothing stay readable
        let look = mode == .fullColor ? entry.snapshot.look : .ink
        let size: WidgetSize = family == .systemSmall ? .small : family == .systemMedium ? .medium : family == .systemLarge ? .large : .extraLarge
        WidgetFace(kind: kind, size: size, snapshot: entry.snapshot, look: look)
            .environment(\.widgetLive, true)
            .widgetURL(kind.link(entry.snapshot, size: size))
            .containerBackground(for: .widget) { WidgetBack(kind: kind, look: look) }
    }
}

struct TactileWidget: Widget {
    var kind = WidgetFaceKind.storage
    init() {}
    init(_ k: WidgetFaceKind) { kind = k }
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind.rawValue, provider: Provider()) { EntryView(kind: kind, entry: $0) }
            .configurationDisplayName(kind.title)
            .description(kind.blurb)
            .supportedFamilies(kind.sizes.map { $0 == .small ? .systemSmall : $0 == .medium ? .systemMedium : $0 == .large ? .systemLarge : .systemExtraLarge })
    }
}

struct StorageWidgets: WidgetBundle {
    var body: some Widget { TactileWidget(.storage); TactileWidget(.storageRing); TactileWidget(.storageBig); TactileWidget(.cleanup) }
}
struct MachineWidgets: WidgetBundle {
    var body: some Widget { TactileWidget(.system); TactileWidget(.processor); TactileWidget(.memory); TactileWidget(.heat); TactileWidget(.battery); TactileWidget(.wifi); TactileWidget(.devices); TactileWidget(.ports) }
}
struct UseWidgets: WidgetBundle {
    var body: some Widget { TactileWidget(.clipboard); TactileWidget(.playing); TactileWidget(.timer); TactileWidget(.awake); TactileWidget(.lid); TactileWidget(.slaps); TactileWidget(.light) }
}
struct FunWidgets: WidgetBundle {
    var body: some Widget { TactileWidget(.pet); TactileWidget(.achievements); TactileWidget(.weather); TactileWidget(.heartbeat) }
}

@main
struct AllWidgets: WidgetBundle {
    var body: some Widget {
        TactileWidget(.everything); TactileWidget(.switches); TactileWidget(.pad); TactileWidget(.layouts)
        StorageWidgets().body
        MachineWidgets().body
        UseWidgets().body
        FunWidgets().body
    }
}
