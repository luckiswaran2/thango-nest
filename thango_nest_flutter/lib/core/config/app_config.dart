import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Resolves the Serverpod API base URL for this build.
///
/// Uses `--dart-define=SERVER_URL=...` if provided, otherwise reads
/// `assets/config.json` (served dynamically in production by `AppConfigRoute`),
/// and finally falls back to `http://$localhost:8080/`.
abstract final class AppConfig {
  static Future<String> resolveServerUrl() => getServerUrl();
}
