import ActivityKit
import WidgetKit
import SwiftUI

/// Matches the `data` map `LiveActivityService.startOrUpdate` (Dart side)
/// passes to `live_activities`' `createActivity`/`updateActivity` — the
/// plugin decodes those key/value pairs into this `ContentState`. Field
/// names must match exactly.
struct CountdownActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var targetEpochMs: Double
        var days: Int
        var hours: Int
    }
}

/// Lock Screen + Dynamic Island presentation for the countdown Live
/// Activity. Only started for the last week before Christmas (see
/// `LiveActivityService.isEligibleToStart`) — this is a short-lived,
/// event-imminent presentation, not a permanent fixture, per Apple's
/// Live Activity guidance.
struct CountdownLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: CountdownActivityAttributes.self) { context in
            // Lock Screen / banner presentation.
            HStack {
                Text("🎄")
                    .font(.title)
                VStack(alignment: .leading) {
                    Text("Christmas Countdown")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(remainingText(context.state))
                        .font(.title2)
                        .fontWeight(.bold)
                }
                Spacer()
            }
            .padding()
            .activityBackgroundTint(Color(red: 0x0A / 255, green: 0x11 / 255, blue: 0x28 / 255))
            .activitySystemActionForegroundColor(Color(red: 0xD4 / 255, green: 0xAF / 255, blue: 0x37 / 255))
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("🎄")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(remainingText(context.state))
                        .fontWeight(.bold)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("until Christmas")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            } compactLeading: {
                Text("🎄")
            } compactTrailing: {
                Text(compactRemainingText(context.state))
            } minimal: {
                Text("🎄")
            }
        }
    }

    private func remainingText(_ state: CountdownActivityAttributes.ContentState) -> String {
        state.days > 0 ? "\(state.days)d \(state.hours)h" : "\(state.hours)h"
    }

    private func compactRemainingText(_ state: CountdownActivityAttributes.ContentState) -> String {
        state.days > 0 ? "\(state.days)d" : "\(state.hours)h"
    }
}
