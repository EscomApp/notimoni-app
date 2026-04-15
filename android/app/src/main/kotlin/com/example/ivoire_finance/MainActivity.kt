package com.example.ivoire_finance

import android.content.Intent
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "ivoire_finance/notification_listener"
        ).setMethodCallHandler { call, result ->
            if (call.method == "startListener") {
                val intent = Intent(this, FinanceNotificationListenerService::class.java)
                startService(intent)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }
}
