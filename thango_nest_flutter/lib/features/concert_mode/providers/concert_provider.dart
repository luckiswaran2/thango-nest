import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';
import '../../rooms/providers/room_provider.dart';

@immutable
class ConcertState {
  const ConcertState({
    this.snapshot,
    this.clockOffsetMs = 0,
    this.reducedMotion = false,
    this.muted = false,
    this.lastWaveAt,
    this.isLoading = false,
    this.error,
  });

  final ConcertSnapshot? snapshot;
  final int clockOffsetMs;
  final bool reducedMotion;
  final bool muted;
  final DateTime? lastWaveAt;
  final bool isLoading;
  final String? error;

  ConcertState copyWith({
    ConcertSnapshot? snapshot,
    int? clockOffsetMs,
    bool? reducedMotion,
    bool? muted,
    DateTime? lastWaveAt,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return ConcertState(
      snapshot: snapshot ?? this.snapshot,
      clockOffsetMs: clockOffsetMs ?? this.clockOffsetMs,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      muted: muted ?? this.muted,
      lastWaveAt: lastWaveAt ?? this.lastWaveAt,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class ConcertController extends Notifier<ConcertState> {
  StreamSubscription<ConcertStreamEvent>? _sub;

  @override
  ConcertState build() {
    ref.onDispose(() => unawaited(_sub?.cancel()));
    return const ConcertState();
  }

  void toggleReducedMotion() =>
      state = state.copyWith(reducedMotion: !state.reducedMotion);

  void toggleMute() => state = state.copyWith(muted: !state.muted);

  Future<void> connect() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;

    await _sub?.cancel();
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final stream = client.concert.watchConcert(
        roomId: roomId,
        sessionToken: token,
      );
      _sub = stream.listen(
        (event) {
          final offset =
              event.serverNow.toUtc().millisecondsSinceEpoch -
              DateTime.now().toUtc().millisecondsSinceEpoch;
          state = state.copyWith(
            snapshot: event.snapshot ?? state.snapshot,
            clockOffsetMs: offset,
            lastWaveAt: event.event?.scheduledAt ?? state.lastWaveAt,
            isLoading: false,
            clearError: true,
          );
        },
        onError: (Object err) {
          state = state.copyWith(
            isLoading: false,
            error: formatErrorMessage(err),
          );
        },
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: formatErrorMessage(e));
    }
  }

  Future<void> startConcert() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.startConcert(
        roomId: roomId,
        sessionToken: token,
        pattern: 'wave',
        primaryColor: 0xFFFF6B4A,
        secondaryColor: 0xFFFFB84D,
        intensity: 0.85,
        beatIntervalMs: 600,
      );
      state = state.copyWith(snapshot: snap, clearError: true);
      unawaited(connect());
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> changePattern(String pattern) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.changeConcertPattern(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        pattern: pattern,
      );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> changeColor(int primary, int secondary) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.changeConcertColor(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        primaryColor: primary,
        secondaryColor: secondary,
      );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> setIntensity(double intensity, {int? beatIntervalMs}) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.setConcertIntensity(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        intensity: intensity,
        beatIntervalMs: beatIntervalMs,
      );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> triggerWave() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.scheduleConcertWave(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        delayMs: 1200,
        waveLabel: 'Room Wave',
      );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> togglePause() async {
    final roomState = ref.read(roomControllerProvider);
    final current = state.snapshot?.session.status;
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = current == ActivityStatus.paused
          ? await client.concert.resumeConcert(
              roomId: roomState.roomId!,
              sessionToken: roomState.sessionToken!,
            )
          : await client.concert.pauseConcert(
              roomId: roomState.roomId!,
              sessionToken: roomState.sessionToken!,
            );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> endConcert() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.concert.endConcert(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = state.copyWith(snapshot: snap);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }
}

final concertControllerProvider =
    NotifierProvider<ConcertController, ConcertState>(ConcertController.new);
