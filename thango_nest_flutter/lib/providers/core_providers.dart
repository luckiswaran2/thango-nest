import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../core/config/app_config.dart';
import '../core/navigation/app_nav.dart';
import '../services/serverpod_client_service.dart';

/// Shared preferences provider initialized at startup or lazily.
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((
  ref,
) async {
  return SharedPreferences.getInstance();
});

/// Singleton lifecycle provider for the Serverpod client service.
final serverpodClientServiceProvider = Provider<ServerpodClientService>((ref) {
  final service = ServerpodClientService();
  ref.onDispose(service.dispose);
  return service;
});

/// Resolved API base URL for the connected Serverpod backend.
final serverUrlProvider = FutureProvider<String>((ref) async {
  return AppConfig.resolveServerUrl();
});

/// Initialized Serverpod generated [Client] ready for endpoint/stream calls.
final serverpodClientProvider = FutureProvider<Client>((ref) async {
  final service = ref.watch(serverpodClientServiceProvider);
  return service.getClient();
});

/// Live state for the backend connectivity probe.
enum ConnectionPhase { checking, connected, error }

@immutable
class ConnectionStateInfo {
  const ConnectionStateInfo({
    required this.phase,
    required this.message,
    this.serverUrl,
    this.serverReply,
    this.latencyMs,
    this.checkedAt,
  });

  const ConnectionStateInfo.checking({String? serverUrl})
    : this(
        phase: ConnectionPhase.checking,
        message: 'Checking Serverpod connection...',
        serverUrl: serverUrl,
      );

  final ConnectionPhase phase;
  final String message;
  final String? serverUrl;
  final String? serverReply;
  final int? latencyMs;
  final DateTime? checkedAt;

  bool get isConnected => phase == ConnectionPhase.connected;
  bool get isChecking => phase == ConnectionPhase.checking;
  bool get hasError => phase == ConnectionPhase.error;
}

/// Checks connectivity against the existing Serverpod `greeting` endpoint.
///
/// This verifies end-to-end client -> endpoint communication during Phase 1
/// before Room models, migrations, and streaming endpoints are introduced.
class ConnectionStatusNotifier extends Notifier<ConnectionStateInfo> {
  bool _hasStarted = false;

  @override
  ConnectionStateInfo build() {
    if (!_hasStarted) {
      _hasStarted = true;
      Future.microtask(checkConnection);
    }
    return const ConnectionStateInfo.checking();
  }

  Future<void> checkConnection({String probeName = 'thango nest'}) async {
    String? url = state.serverUrl;
    state = ConnectionStateInfo.checking(serverUrl: url);

    final stopwatch = Stopwatch()..start();
    try {
      url = await ref.read(serverUrlProvider.future);
      final client = await ref.read(serverpodClientProvider.future);
      final greeting = await client.greeting.hello(
        probeName.trim().isEmpty ? 'thango nest' : probeName.trim(),
      );
      stopwatch.stop();

      state = ConnectionStateInfo(
        phase: ConnectionPhase.connected,
        message: 'Connected to Serverpod',
        serverUrl: url,
        serverReply: greeting.message,
        latencyMs: stopwatch.elapsedMilliseconds,
        checkedAt: DateTime.now(),
      );
    } catch (e) {
      stopwatch.stop();
      state = ConnectionStateInfo(
        phase: ConnectionPhase.error,
        message:
            'Server unreachable right now. Start the project in Serverpod App Studio and tap Retry.',
        serverUrl: url,
        latencyMs: stopwatch.elapsedMilliseconds,
        checkedAt: DateTime.now(),
      );
    }
  }
}

final connectionStatusProvider =
    NotifierProvider<ConnectionStatusNotifier, ConnectionStateInfo>(
      ConnectionStatusNotifier.new,
    );

/// Persisted theme mode (defaults to warm Dark Stage for group room viewing).
class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _prefsKey = 'thango_nest_theme_mode';

  @override
  ThemeMode build() {
    unawaited(_loadSaved());
    return ThemeMode.dark;
  }

  Future<void> _loadSaved() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      final raw = prefs.getString(_prefsKey);
      if (raw == 'light') {
        state = ThemeMode.light;
      } else if (raw == 'system') {
        state = ThemeMode.system;
      } else if (raw == 'dark') {
        state = ThemeMode.dark;
      }
    } catch (_) {
      // Ignore storage read errors in restricted environments.
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setString(_prefsKey, mode.name);
    } catch (_) {
      // Ignore storage write errors in restricted environments.
    }
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Active navigation destination across bottom bar / navigation rail.
class SelectedDestinationNotifier extends Notifier<AppDestination> {
  @override
  AppDestination build() => AppDestination.home;

  void select(AppDestination destination) => state = destination;
}

final selectedDestinationProvider =
    NotifierProvider<SelectedDestinationNotifier, AppDestination>(
      SelectedDestinationNotifier.new,
    );

/// Persisted local nickname draft used later when creating or joining rooms.
class DisplayNameNotifier extends Notifier<String> {
  static const _prefsKey = 'thango_nest_display_name';

  @override
  String build() {
    unawaited(_loadSaved());
    return '';
  }

  Future<void> _loadSaved() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      final saved = prefs.getString(_prefsKey);
      if (saved != null && saved.trim().isNotEmpty) {
        state = saved.trim();
      }
    } catch (_) {
      // Ignore storage read errors.
    }
  }

  Future<void> save(String name) async {
    final cleaned = name.trim();
    state = cleaned;
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setString(_prefsKey, cleaned);
    } catch (_) {
      // Ignore storage write errors.
    }
  }
}

final displayNameProvider = NotifierProvider<DisplayNameNotifier, String>(
  DisplayNameNotifier.new,
);
