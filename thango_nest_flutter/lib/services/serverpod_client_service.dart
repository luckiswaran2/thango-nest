import 'dart:async';

import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../core/config/app_config.dart';
import '../core/constants/app_constants.dart';

/// Manages creation and lifecycle of the generated Serverpod [Client].
class ServerpodClientService {
  Client? _client;
  String? _resolvedUrl;

  Client? get currentClient => _client;
  String? get resolvedUrl => _resolvedUrl;

  /// Lazily initializes and returns the shared [Client] instance.
  Future<Client> getClient() async {
    if (_client != null) return _client!;
    final url = await AppConfig.resolveServerUrl();
    _resolvedUrl = url;
    final client =
        Client(
            url,
            connectionTimeout: AppConstants.connectionTimeout,
          )
          ..connectivityMonitor = FlutterConnectivityMonitor()
          ..authSessionManager = FlutterAuthSessionManager();
    unawaited(client.auth.initialize());
    _client = client;
    return client;
  }

  /// Disposes the underlying client if initialized.
  void dispose() {
    _client?.close();
    _client = null;
  }
}
