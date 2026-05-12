abstract final class AppConfig {
  // Set via --dart-define=SENTRY_DSN=... at build time
  static const sentryDsn = String.fromEnvironment('SENTRY_DSN');
  // Set via --dart-define=ONESIGNAL_APP_ID=... at build time
  static const oneSignalAppId = String.fromEnvironment('ONESIGNAL_APP_ID');
}
