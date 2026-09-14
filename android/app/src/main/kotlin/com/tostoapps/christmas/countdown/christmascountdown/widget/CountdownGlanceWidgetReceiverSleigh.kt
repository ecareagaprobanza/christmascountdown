package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/** Paired with countdown_widget_info_sleigh.xml — see [CountdownGlanceWidgetSleigh]. */
class CountdownGlanceWidgetReceiverSleigh : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidgetSleigh>() {
    override val glanceAppWidget = CountdownGlanceWidgetSleigh()
}
