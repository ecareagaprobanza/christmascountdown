import WidgetKit
import SwiftUI

/// Home screen countdown widget (small/medium/large).
///
/// Data flow mirrors the Android Glance widget (see
/// `android/.../widget/CountdownGlanceWidget.kt`): the Flutter app writes
/// `target_epoch_ms` / `target_label` plus every localized label string
/// into the shared App Group's `UserDefaults` via `home_widget`'s
/// `saveWidgetData` (see `home_widget_service.dart`), and this file reads
/// the same keys. The Advent door *number* is computed locally from
/// `Calendar.current` on every timeline entry instead of being read from
/// `UserDefaults` — see `computeAdventLine` — so it can never go stale even
/// if the app stays closed all December; only the surrounding sentence
/// template is Dart-pushed, and that only changes when the user changes
/// language (always with the app open).
///
/// NOTE: this file has not been built or run — there is no Xcode project
/// wiring this WidgetExtension target yet (see README.md in this folder)
/// and no Mac available in this environment. It mirrors the Android skin's
/// data model and "Verde Pro" gradient look 1:1, but needs a pass in Xcode
/// (create the target, embed `MountainsOfChristmas-Bold.ttf`, verify the
/// App Group) before it can ship.
///
/// `kind` below MUST stay "CountdownWidget" — `home_widget_service.dart`
/// passes that exact string as `iOSName`, which home_widget forwards to
/// `WidgetCenter.shared.reloadTimelines(ofKind:)` to force a refresh after
/// the target date or locale changes.
private let appGroupId = "group.com.appseneko.christmascountdown"
private let keyTargetEpochMs = "target_epoch_ms"
private let keyTargetLabel = "target_label"
private let keyLabelDaysCaption = "label_days_caption"
private let keyLabelAdventDoorTemplate = "label_advent_door_template"
private let keyLabelAdventNotStarted = "label_advent_not_started"
private let keyLabelCelebration = "label_celebration"
private let keyLabelNotConfigured = "label_not_configured"

private enum WidgetText {
    /// Fills in the door number client-side — see the file doc comment on
    /// why the number itself is never read from `UserDefaults`.
    static func adventLine(template: String, notStarted: String) -> String? {
        let calendar = Calendar.current
        let now = Date()
        guard calendar.component(.month, from: now) == 12 else { return nil }
        let day = calendar.component(.day, from: now)
        guard (1...25).contains(day) else { return notStarted }
        return template.replacingOccurrences(of: "%d", with: "\(day)")
    }
}

struct CountdownEntry: TimelineEntry {
    let date: Date
    let targetDate: Date?
    let targetLabel: String
    let labelDaysCaption: String
    let labelAdventDoorTemplate: String
    let labelAdventNotStarted: String
    let labelCelebration: String
    let labelNotConfigured: String

    var adventLine: String? {
        WidgetText.adventLine(template: labelAdventDoorTemplate, notStarted: labelAdventNotStarted)
    }
}

struct CountdownTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> CountdownEntry {
        CountdownEntry(
            date: Date(),
            targetDate: Calendar.current.date(byAdding: .day, value: 42, to: Date()),
            targetLabel: "Christmas Day",
            labelDaysCaption: "days to go",
            labelAdventDoorTemplate: "Door %d is open",
            labelAdventNotStarted: "Opens December 1st",
            labelCelebration: "Merry Christmas!",
            labelNotConfigured: "Open the app to set up your countdown"
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (CountdownEntry) -> Void) {
        completion(currentEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CountdownEntry>) -> Void) {
        let now = Date()

        // One entry per hour for the next 24 hours: the countdown only
        // needs to visibly change once a day (the "days" digit — and the
        // Advent door line, once a day too), but hourly entries give
        // WidgetKit natural points to re-render without us having to guess
        // exactly when the system will next redraw. After the last entry,
        // `.after` tells WidgetKit to call back in for a fresh batch.
        var entries: [CountdownEntry] = []
        for hourOffset in 0..<24 {
            guard let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: now) else { continue }
            entries.append(makeEntry(date: entryDate))
        }

        let nextRefresh = Calendar.current.date(byAdding: .hour, value: 24, to: now) ?? now.addingTimeInterval(3600)
        completion(Timeline(entries: entries, policy: .after(nextRefresh)))
    }

    private func currentEntry() -> CountdownEntry {
        makeEntry(date: Date())
    }

    private func makeEntry(date: Date) -> CountdownEntry {
        let preferences = UserDefaults(suiteName: appGroupId)
        let label = preferences?.string(forKey: keyTargetLabel) ?? "Christmas"
        let targetDate: Date?
        if let epochMs = (preferences?.object(forKey: keyTargetEpochMs) as? NSNumber)?.doubleValue, epochMs > 0 {
            targetDate = Date(timeIntervalSince1970: epochMs / 1000)
        } else {
            targetDate = nil
        }

        return CountdownEntry(
            date: date,
            targetDate: targetDate,
            targetLabel: label,
            labelDaysCaption: preferences?.string(forKey: keyLabelDaysCaption) ?? "days to go",
            labelAdventDoorTemplate: preferences?.string(forKey: keyLabelAdventDoorTemplate) ?? "Door %d is open",
            labelAdventNotStarted: preferences?.string(forKey: keyLabelAdventNotStarted) ?? "Opens December 1st",
            labelCelebration: preferences?.string(forKey: keyLabelCelebration) ?? "Merry Christmas!",
            labelNotConfigured: preferences?.string(forKey: keyLabelNotConfigured) ?? "Open the app to set up your countdown"
        )
    }
}

/// "Verde Pro" gradient — matches `WidgetSkins.verdePro` in the Android
/// Glance widget (pineGreen -> nightBlue, the app's own `AppColors`).
private let widgetGradient = LinearGradient(
    colors: [
        Color(red: 0x0B / 255, green: 0x4F / 255, blue: 0x3E / 255),
        Color(red: 0x0A / 255, green: 0x11 / 255, blue: 0x28 / 255),
    ],
    startPoint: .top,
    endPoint: .bottom
)

private let accentGold = Color(red: 0xD4 / 255, green: 0xAF / 255, blue: 0x37 / 255)

/// The big day-count number. Uses the app's bundled cursive display font —
/// `MountainsOfChristmas-Bold.ttf` — with a system rounded-bold fallback
/// via `Font.custom(_:size:)`'s built-in behavior if the font isn't found
/// (e.g. before the Xcode pass that embeds it and adds the `UIAppFonts`
/// entry to this target's Info.plist actually happens).
private func dayNumberFont(size: CGFloat) -> Font {
    .custom("MountainsOfChristmas-Bold", size: size)
}

struct CountdownWidgetEntryView: View {
    var entry: CountdownEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        ZStack {
            widgetGradient

            if let targetDate = entry.targetDate {
                let remaining = targetDate.timeIntervalSince(entry.date)
                if remaining <= 0 {
                    celebrationView
                } else {
                    countdownView(remaining: remaining)
                }
            } else {
                Text(entry.labelNotConfigured)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
        .widgetURL(URL(string: "christmascountdown://open"))
    }

    private var celebrationView: some View {
        VStack(spacing: 4) {
            Text("🎅🎁")
                .font(.title2)
            Text(entry.labelCelebration)
                .font(.headline)
                .foregroundColor(accentGold)
        }
    }

    private func countdownView(remaining: TimeInterval) -> some View {
        let days = Int(remaining) / 86400

        return VStack(spacing: 4) {
            if family != .systemSmall {
                Text("🎄 \(entry.targetLabel)")
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.75))
            }
            Text("\(days)")
                .font(dayNumberFont(size: family == .systemSmall ? 34 : 44))
                .foregroundColor(accentGold)
            Text(entry.labelDaysCaption)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.75))
            if let adventLine = entry.adventLine {
                Text(adventLine)
                    .font(.caption2)
                    .foregroundColor(accentGold)
            }
        }
        .padding()
    }
}

struct CountdownWidget: Widget {
    let kind: String = "CountdownWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CountdownTimelineProvider()) { entry in
            CountdownWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Christmas Countdown")
        .description("See how many days are left until Christmas.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}
