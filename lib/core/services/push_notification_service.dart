import 'package:onesignal_flutter/onesignal_flutter.dart';
import '../../config/app_config.dart';

// ignore: avoid_classes_with_only_static_members
abstract final class PushNotificationService {
  static Future<void> initialize() async {
    OneSignal.initialize(AppConfig.oneSignalAppId);
    await OneSignal.Notifications.requestPermission(true);
  }
}
