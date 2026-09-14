package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/** Paired with countdown_widget_info_gingerbread.xml — see [CountdownGlanceWidgetGingerbread]. */
class CountdownGlanceWidgetReceiverGingerbread : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidgetGingerbread>() {
    override val glanceAppWidget = CountdownGlanceWidgetGingerbread()
}
