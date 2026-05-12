import 'package:firebase_crashlytics/firebase_crashlytics.dart';

abstract final class CrashReportingService {
  static Future<void> captureException(
    Object exception, {
    StackTrace? stackTrace,
  }) =>
      FirebaseCrashlytics.instance.recordError(exception, stackTrace);

  static void addBreadcrumb(String message) =>
      FirebaseCrashlytics.instance.log(message);
}
