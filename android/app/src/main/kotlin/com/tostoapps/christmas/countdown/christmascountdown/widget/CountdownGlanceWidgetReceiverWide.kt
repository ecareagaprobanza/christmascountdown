package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/**
 * Registered in AndroidManifest.xml paired with countdown_widget_info_wide.xml
 * — a separate `<receiver>` so the OS "add widget" picker offers a wide
 * (4x2) entry alongside the small/large ones (see that XML file for why).
 * Shares the exact same [CountdownGlanceWidget] Glance composable as
 * [CountdownGlanceWidgetReceiver]; only the manifest-level size metadata
 * differs.
 */
class CountdownGlanceWidgetReceiverWide : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidget>() {
    override val glanceAppWidget = CountdownGlanceWidget()
}
