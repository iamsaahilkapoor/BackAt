package com.backat.backat

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin

class BackAtWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        val widgetData = HomeWidgetPlugin.getData(context)
        val serviceName = widgetData.getString("service_name", "All services ready")
        val resetLabel = widgetData.getString("reset_label", "Tap to open BackAt.")
        val resetEpochMs = widgetData.getLong("reset_epoch_ms", 0L)
        val isCooling = widgetData.getBoolean("is_cooling", false)
        val serviceId = widgetData.getString("service_id", "")

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.backat_widget)
            views.setTextViewText(R.id.widget_service_name, serviceName)
            views.setTextViewText(R.id.widget_reset_label, resetLabel)

            val remainingMs = resetEpochMs - System.currentTimeMillis()
            if (isCooling && remainingMs > 0L) {
                views.setViewVisibility(R.id.widget_chronometer, View.VISIBLE)
                val base = SystemClock.elapsedRealtime() + remainingMs
                views.setChronometer(R.id.widget_chronometer, base, null, true)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                    views.setChronometerCountDown(R.id.widget_chronometer, true)
                }
            } else {
                views.setViewVisibility(R.id.widget_chronometer, View.GONE)
            }

            val launchIntent = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                if (!serviceId.isNullOrEmpty()) {
                    data = Uri.parse("backat://service/$serviceId")
                }
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            }
            val pendingIntent = PendingIntent.getActivity(
                context,
                appWidgetId,
                launchIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
