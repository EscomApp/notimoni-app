import 'package:flutter/services.dart';

class AndroidNotificationListener {
  static const _channel = MethodChannel('notimoni/notification_listener');

  static Future<void> start() async {
    await _channel.invokeMethod<void>('startListener');
  }
}
