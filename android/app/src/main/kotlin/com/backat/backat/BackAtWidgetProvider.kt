package com.backat.backat

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import androidx.core.content.ContextCompat
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONArray

class BackAtWidgetProvider : AppWidgetProvider() {

    companion object {
        const val ACTION_CYCLE_WIDGET = "com.backat.backat.ACTION_CYCLE_WIDGET"
        private const val KEY_INDEX = "widget_index"
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_CYCLE_WIDGET) {
            val prefs = HomeWidgetPlugin.getData(context)
            val currentIndex = prefs.getInt(KEY_INDEX, 0)
            prefs.edit().putInt(KEY_INDEX, currentIndex + 1).apply()

            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, BackAtWidgetProvider::class.java)
            )
            onUpdate(context, manager, ids)
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        val prefs = HomeWidgetPlugin.getData(context)
        val rawJson = prefs.getString("services_json", null)
        val items = try {
            if (!rawJson.isNullOrEmpty()) JSONArray(rawJson) else JSONArray()
        } catch (_: Exception) {
            JSONArray()
        }

        val count = items.length()
        val storedIndex = prefs.getInt(KEY_INDEX, 0)
        val index = if (count > 0) ((storedIndex % count) + count) % count else 0

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.backat_widget)

            if (count == 0) {
                views.setTextViewText(R.id.widget_service_name, "BackAt.")
                views.setTextViewText(R.id.widget_reset_label, "Tap to add AI services")
                views.setViewVisibility(R.id.widget_counter, View.GONE)
                views.setViewVisibility(R.id.widget_cycle_btn, View.GONE)
                views.setViewVisibility(R.id.widget_chronometer, View.GONE)
                views.setViewVisibility(R.id.widget_progress, View.GONE)
                views.setViewVisibility(R.id.widget_status_text, View.VISIBLE)
                views.setTextViewText(R.id.widget_status_text, "Ready")
                views.setTextColor(
                    R.id.widget_status_text,
                    ContextCompat.getColor(context, R.color.widget_pill_available_fg)
                )
                views.setInt(
                    R.id.widget_pill,
                    "setBackgroundResource",
                    R.drawable.widget_pill_bg
                )
                views.setInt(
                    R.id.widget_brand_dot,
                    "setColorFilter",
                    Color.parseColor("#0087A8")
                )

                val launchIntent = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    Uri.parse("backat://home")
                )
                views.setOnClickPendingIntent(R.id.widget_root, launchIntent)
            } else {
                val obj = items.getJSONObject(index)
                val serviceId = obj.optString("id", "")
                val name = obj.optString("name", "AI Service")
                val resetLabel = obj.optString("resetLabel", "Tap to open")
                val resetEpochMs = obj.optLong("resetEpochMs", 0L)
                val exhaustedEpochMs = obj.optLong("exhaustedEpochMs", 0L)
                val isCooling = obj.optBoolean("isCooling", false)
                val hasPrompt = obj.optBoolean("hasPrompt", false)
                val colorHex = obj.optString("colorHex", "#0087A8")

                val dotColor = try {
                    Color.parseColor(colorHex)
                } catch (_: Exception) {
                    Color.parseColor("#0087A8")
                }

                views.setTextViewText(R.id.widget_service_name, name)
                views.setTextViewText(R.id.widget_reset_label, resetLabel)
                views.setInt(R.id.widget_brand_dot, "setColorFilter", dotColor)

                if (count > 1) {
                    views.setViewVisibility(R.id.widget_counter, View.VISIBLE)
                    views.setTextViewText(R.id.widget_counter, "${index + 1}/$count")
                    views.setViewVisibility(R.id.widget_cycle_btn, View.VISIBLE)

                    val cycleIntent = Intent(context, BackAtWidgetProvider::class.java).apply {
                        action = ACTION_CYCLE_WIDGET
                    }
                    val cyclePending = PendingIntent.getBroadcast(
                        context,
                        appWidgetId + 1000,
                        cycleIntent,
                        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                    )
                    views.setOnClickPendingIntent(R.id.widget_cycle_btn, cyclePending)
                } else {
                    views.setViewVisibility(R.id.widget_counter, View.GONE)
                    views.setViewVisibility(R.id.widget_cycle_btn, View.GONE)
                }

                val nowMs = System.currentTimeMillis()
                val remainingMs = resetEpochMs - nowMs
                if (isCooling && remainingMs > 0L) {
                    val isSoon = remainingMs <= 5 * 60 * 1000L
                    views.setViewVisibility(R.id.widget_status_text, View.GONE)
                    views.setViewVisibility(R.id.widget_chronometer, View.VISIBLE)
                    val base = SystemClock.elapsedRealtime() + remainingMs
                    views.setChronometer(R.id.widget_chronometer, base, null, true)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                        views.setChronometerCountDown(R.id.widget_chronometer, true)
                    }
                    views.setTextColor(
                        R.id.widget_chronometer,
                        ContextCompat.getColor(
                            context,
                            if (isSoon) R.color.widget_pill_soon_fg
                            else R.color.widget_pill_cooling_fg
                        )
                    )

                    val totalMs = (resetEpochMs - exhaustedEpochMs).coerceAtLeast(1L)
                    val elapsedMs = (nowMs - exhaustedEpochMs).coerceIn(0L, totalMs)
                    val pct = ((elapsedMs * 100L) / totalMs).toInt().coerceIn(2, 100)
                    views.setViewVisibility(R.id.widget_progress, View.VISIBLE)
                    views.setProgressBar(R.id.widget_progress, 100, pct, false)
                } else {
                    views.setViewVisibility(R.id.widget_chronometer, View.GONE)
                    views.setViewVisibility(R.id.widget_progress, View.GONE)
                    views.setViewVisibility(R.id.widget_status_text, View.VISIBLE)
                    views.setTextViewText(
                        R.id.widget_status_text,
                        if (hasPrompt) "Queued" else "Ready"
                    )
                    views.setTextColor(
                        R.id.widget_status_text,
                        ContextCompat.getColor(
                            context,
                            if (hasPrompt) R.color.widget_pill_soon_fg
                            else R.color.widget_pill_available_fg
                        )
                    )
                }

                // Use HomeWidgetLaunchIntent so Flutter never crashes trying to resolve a raw URI route
                val launchUri = if (serviceId.isNotEmpty()) {
                    Uri.parse("backat://service/$serviceId")
                } else {
                    Uri.parse("backat://home")
                }
                val launchIntent = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    launchUri
                )
                views.setOnClickPendingIntent(R.id.widget_root, launchIntent)
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
