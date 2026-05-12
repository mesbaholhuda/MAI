import 'package:firebase_messaging/firebase_messaging.dart';

abstract final class PushNotificationService {
  static Future<void> initialize() async {
    await FirebaseMessaging.instance.requestPermission();
    FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
  }
}

@pragma('vm:entry-point')
Future<void> _backgroundHandler(RemoteMessage message) async {}
