package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/**
 * Registered in AndroidManifest.xml paired with countdown_widget_info_dark.xml
 * — the second widget *design* (always the dark/maroon banner, see
 * [CountdownGlanceWidgetDark]), a separate style choice from the original
 * light/dark-auto [CountdownGlanceWidget], rather than another size of the
 * same design.
 */
class CountdownGlanceWidgetReceiverDark : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidgetDark>() {
    override val glanceAppWidget = CountdownGlanceWidgetDark()
}
