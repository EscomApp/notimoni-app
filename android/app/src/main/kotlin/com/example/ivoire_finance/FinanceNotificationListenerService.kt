package com.example.ivoire_finance

import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log

class FinanceNotificationListenerService : NotificationListenerService() {
    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        val title = sbn?.notification?.extras?.getString("android.title") ?: return
        val text = sbn.notification.extras?.getString("android.text") ?: ""
        val payload = "$title $text".lowercase()
        val sources = listOf("wave", "orange money", "mtn money")
        if (sources.any { payload.contains(it) }) {
            Log.d("IvoireFinance", "Financial notification detected: $payload")
            // Flutter-side popup suggestion should be handled by a stream/event channel.
        }
    }
}
