import 'package:sentry_flutter/sentry_flutter.dart';

abstract final class CrashReportingService {
  static Future<void> captureException(
    Object exception, {
    StackTrace? stackTrace,
  }) async {
    await Sentry.captureException(exception, stackTrace: stackTrace);
  }

  static void addBreadcrumb(String message) {
    Sentry.addBreadcrumb(Breadcrumb(message: message));
  }
}
