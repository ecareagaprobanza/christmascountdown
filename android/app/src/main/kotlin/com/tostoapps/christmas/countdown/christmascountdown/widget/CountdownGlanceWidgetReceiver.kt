package com.tostoapps.christmas.countdown.christmascountdown.widget

import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/**
 * Registered in AndroidManifest.xml as the `<receiver>` for
 * `android.appwidget.action.APPWIDGET_UPDATE`. All the actual update
 * logic (re-arming the home_widget scheduled-update alarms, refreshing
 * Glance state) is inherited from [HomeWidgetGlanceWidgetReceiver] — see
 * that class in the home_widget package for details.
 */
class CountdownGlanceWidgetReceiver : HomeWidgetGlanceWidgetReceiver<CountdownGlanceWidget>() {
    override val glanceAppWidget = CountdownGlanceWidget()
}
