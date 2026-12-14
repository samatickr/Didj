
import SwiftUI
import WidgetKit

struct DVDEntry: TimelineEntry {
    let date: Date
}

struct DVDProvider: TimelineProvider {
    func placeholder(in context: Context) -> DVDEntry {
        DVDEntry(date: Date())
    }

    func getSnapshot(
        in context: Context,
        completion: @escaping (DVDEntry) -> Void
    ) {
        completion(DVDEntry(date: Date()))
    }

    func getTimeline(
        in context: Context,
        completion: @escaping (Timeline<DVDEntry>) -> Void
    ) {
        let entry = DVDEntry(date: Date())

        let timeline = Timeline(
            entries: [entry],
            policy: .after(
                Date().addingTimeInterval(30 * 60)
            )
        )

        completion(timeline)
    }
}

struct DVDWidgetView: View {
    var entry: DVDEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.07, blue: 0.18),
                    Color(red: 0.16, green: 0.08, blue: 0.32)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.blue.opacity(0.22))
                .frame(width: 150, height: 150)
                .blur(radius: 35)
                .offset(x: 65, y: -35)

            HStack(spacing: 15) {
                ZStack {
                    RoundedRectangle(cornerRadius: 23)
                        .fill(.white.opacity(0.08))
                        .frame(width: 90, height: 90)

                    Image(systemName: "opticaldisc.fill")
                        .font(.system(size: 65))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.cyan, .blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: .blue.opacity(0.7), radius: 15)
                }

                VStack(alignment: .leading, spacing: 7) {
                    Text("TERMINUS")
                        .font(.system(size: 17, weight: .black))
                        .tracking(2)
                        .foregroundStyle(.white)

                    Text("DVD MODE")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(3)
                        .foregroundStyle(.cyan)

                    Text("SYSTEM WIDGET")
                        .font(.system(size: 9))
                        .foregroundStyle(.white.opacity(0.45))
                }

                Spacer(minLength: 0)
            }
            .padding(15)
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .containerBackground(.clear, for: .widget)
    }
}

@main
struct SamDVDWidget: Widget {
    let kind = "SamDVDWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(
            kind: kind,
            provider: DVDProvider()
        ) { entry in
            DVDWidgetView(entry: entry)
        }
        .configurationDisplayName("Terminus DVD")
        .description("DVD-логотип на домашнем экране.")
        .supportedFamilies([
            .systemSmall,
            .systemMedium
        ])
    }
}
