# Baseline R8/ProGuard keep rules for a future release build with
# minification enabled (isMinifyEnabled is currently left off in
# build.gradle.kts — these rules are inert until it's turned on, but need
# to exist before that happens: R8 stripping/renaming any of these classes
# would only surface as a runtime crash in a release build, never in debug).

# Jetpack Glance (the home screen widget) drives its RemoteViews through
# reflection; the widget classes themselves are also referenced by fully
# qualified name from AndroidManifest.xml <receiver> entries.
-keep class androidx.glance.** { *; }
-keep class com.tostoapps.christmas.countdown.christmascountdown.widget.** { *; }

# home_widget plugin: reflects into its own receiver/service classes.
-keep class es.antonborri.home_widget.** { *; }

# flutter_local_notifications: reflects into notification action receivers.
-keep class com.dexterous.** { *; }

# just_audio / audio_service background playback + media session callbacks.
-keep class com.ryanheise.** { *; }

# Google Mobile Ads (AdMob) SDK — Google's own recommended keep rule.
-keep class com.google.android.gms.ads.** { *; }
