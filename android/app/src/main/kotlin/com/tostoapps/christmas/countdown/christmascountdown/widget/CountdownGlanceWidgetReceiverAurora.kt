package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/**
 * Registered in AndroidManifest.xml paired with countdown_widget_info_aurora.xml
 * — the fourth widget design ("Aurora Nocturna", see [CountdownGlanceWidgetAurora]),
 * a separate style choice alongside Verde Pro (small/wide) and Oscuro Ilustrado.
 */
class CountdownGlanceWidgetReceiverAurora : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidgetAurora>() {
    override val glanceAppWidget = CountdownGlanceWidgetAurora()
}
