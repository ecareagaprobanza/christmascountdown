# iOS Widget Extension — manual setup required

The Swift files in this folder (`CountdownWidget.swift`, `CountdownLiveActivity.swift`,
`WidgetExtensionBundle.swift`) are the home screen widget + Live Activity
implementation, but **they are not wired into the Xcode project yet**.
Adding a new target means editing `Runner.xcodeproj/project.pbxproj`, which
is not something to hand-edit outside Xcode — a malformed pbxproj can
silently break the whole iOS build. It also requires Xcode itself, which
only runs on macOS. This has to be done once, on a Mac, by a human:

## Steps (in Xcode, on a Mac)

1. Open `ios/Runner.xcworkspace` in Xcode.
2. **File > New > Target… > Widget Extension.** Name it `WidgetExtension`,
   uncheck "Include Live Activity" (we already have that code), uncheck
   "Include Configuration App Intent" unless you want a configurable
   widget later. Xcode creates a new folder + target with its own
   `Info.plist` and a starter Swift file.
3. Delete the starter Swift file(s) Xcode generated in the new target and
   add the three files from this folder to that target instead (drag them
   into the `WidgetExtension` group in Xcode, checking "WidgetExtension"
   under Target Membership).
4. **App Groups**, on *both* targets (`Runner` and `WidgetExtension`):
   Signing & Capabilities → **+ Capability → App Groups** → add
   `group.com.appseneko.christmascountdown` (must match exactly — this
   string is hardcoded in `home_widget_service.dart`,
   `live_activity_service.dart`, and both Swift files here). Xcode
   generates/updates the `.entitlements` files for you.
5. **Live Activities**: select the `Runner` target → Info tab → add key
   `NSSupportsLiveActivities` = `YES` (Boolean). This is required even
   though the widget extension is what actually renders the Live
   Activity — the *app* has to declare support.
6. Build once for a simulator/device running iOS 16.1+ to confirm it
   compiles, then run the Flutter app (`flutter run`) — the widget won't
   show real data until the app has run at least once and called
   `HomeWidgetService.sync` (happens automatically on launch, see
   `home_widget_sync.dart`).
7. Long-press the iOS home screen → **+** → search "Christmas Countdown"
   to add the widget for manual testing. For the Live Activity, trigger
   `LiveActivityService.startOrUpdate` from wherever it ends up wired in
   the UI (not yet connected to a button — see the note in
   `live_activity_service.dart`).

## Why this wasn't done for you

This session runs on Windows with no Xcode/macOS available, so nothing
under `ios/` beyond what `flutter create` generates could be built,
opened, or verified here — only written by hand from documentation. Steps
2-5 above specifically require Xcode's GUI (they update the pbxproj,
provisioning profiles, and entitlements together in ways that are error-prone
to reproduce by hand). Everything Dart-side (`home_widget_service.dart`,
`home_widget_sync.dart`, `live_activity_service.dart`) is already wired up
and working — only the native target creation is outstanding.
