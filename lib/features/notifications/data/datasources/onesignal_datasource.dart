import '../../../../core/services/push_notification_service.dart';

abstract interface class NotificationDataSource {
  Future<void> initialize();
}

class FcmDataSource implements NotificationDataSource {
  @override
  Future<void> initialize() => PushNotificationService.initialize();
}
