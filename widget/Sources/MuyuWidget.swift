import WidgetKit
import SwiftUI

struct MuyuEntry: TimelineEntry {
    let date: Date
}

struct MuyuProvider: TimelineProvider {
    func placeholder(in context: Context) -> MuyuEntry {
        MuyuEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (MuyuEntry) -> Void) {
        completion(MuyuEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MuyuEntry>) -> Void) {
        completion(Timeline(entries: [MuyuEntry(date: Date())], policy: .never))
    }
}

struct MuyuWidgetEntryView: View {
    let entry: MuyuEntry

    var body: some View {
        VStack(spacing: 6) {
            Text("功德 +1")
                .font(.headline)
            Text("今日 1000")
                .font(.subheadline)
        }
    }
}

@main
struct MuyuWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "MuyuWidget", provider: MuyuProvider()) { entry in
            MuyuWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("功德")
        .description("今日功德")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
