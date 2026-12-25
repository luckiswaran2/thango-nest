import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';
import '../../rooms/providers/room_provider.dart';

@immutable
class TugState {
  const TugState({
    this.snapshot,
    this.isLoading = false,
    this.error,
  });

  final TugSnapshot? snapshot;
  final bool isLoading;
  final String? error;
}

class TugController extends Notifier<TugState> {
  StreamSubscription<TugEvent>? _sub;

  @override
  TugState build() {
    ref.onDispose(() => unawaited(_sub?.cancel()));
    return const TugState();
  }

  Future<void> connect() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    await _sub?.cancel();
    state = TugState(snapshot: state.snapshot, isLoading: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final stream = client.tug.watchTug(roomId: roomId, sessionToken: token);
      _sub = stream.listen(
        (event) {
          if (event.snapshot != null) {
            state = TugState(snapshot: event.snapshot, isLoading: false);
          }
        },
        onError: (Object err) {
          state = TugState(
            snapshot: state.snapshot,
            error: formatErrorMessage(err),
          );
        },
      );
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }

  Future<void> startSession() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.tug.startTugSession(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = TugState(snapshot: snap);
      unawaited(connect());
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }

  Future<void> joinTeam(String team) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.tug.joinTugTeam(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        team: team,
      );
      state = TugState(snapshot: snap);
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }

  Future<void> pull() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.tug.submitTugInput(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = TugState(snapshot: snap);
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }

  Future<void> reset() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.tug.resetTugSession(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = TugState(snapshot: snap);
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }

  Future<void> endSession() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.tug.endTugSession(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = TugState(snapshot: snap);
    } catch (e) {
      state = TugState(snapshot: state.snapshot, error: formatErrorMessage(e));
    }
  }
}

final tugControllerProvider = NotifierProvider<TugController, TugState>(
  TugController.new,
);
