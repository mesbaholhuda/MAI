import 'package:flutter/widgets.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'app.dart';
import 'config/app_config.dart';
import 'config/injection.dart';

Future<void> main() async {
  configureDependencies();
  await SentryFlutter.init(
    (options) {
      options.dsn = AppConfig.sentryDsn;
      options.tracesSampleRate = 1.0;
    },
    appRunner: () => runApp(const MaiApp()),
  );
}
