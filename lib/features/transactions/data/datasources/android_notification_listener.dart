import 'package:flutter/services.dart';

class AndroidNotificationListener {
  static const _channel = MethodChannel('ivoire_finance/notification_listener');

  static Future<void> start() async {
    await _channel.invokeMethod<void>('startListener');
  }
}
