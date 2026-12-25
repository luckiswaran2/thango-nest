import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';
import '../../rooms/providers/room_provider.dart';

@immutable
class SparkState {
  const SparkState({
    this.snapshot,
    this.isLoading = false,
    this.error,
  });

  final SparkSnapshot? snapshot;
  final bool isLoading;
  final String? error;
}

class SparkController extends Notifier<SparkState> {
  StreamSubscription<SparkEvent>? _sub;

  @override
  SparkState build() {
    ref.onDispose(() => unawaited(_sub?.cancel()));
    return const SparkState();
  }

  Future<void> connect() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;

    await _sub?.cancel();
    state = SparkState(snapshot: state.snapshot, isLoading: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final stream = client.spark.watchSpark(
        roomId: roomId,
        sessionToken: token,
      );
      _sub = stream.listen(
        (event) {
          if (event.snapshot != null) {
            state = SparkState(snapshot: event.snapshot, isLoading: false);
          }
        },
        onError: (Object err) {
          state = SparkState(
            snapshot: state.snapshot,
            error: formatErrorMessage(err),
          );
        },
      );
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> startSession({int? initialOwnerId}) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    state = SparkState(snapshot: state.snapshot, isLoading: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.spark.startSparkSession(
        roomId: roomId,
        sessionToken: token,
        initialOwnerId: initialOwnerId,
      );
      state = SparkState(snapshot: snap);
      unawaited(connect());
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> requestTransfer({
    required int toParticipantId,
    required String edgeDirection,
  }) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.spark.requestSparkTransfer(
        roomId: roomId,
        sessionToken: token,
        toParticipantId: toParticipantId,
        edgeDirection: edgeDirection,
      );
      state = SparkState(snapshot: snap);
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> acceptTransfer(int transferId) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.spark.acceptSparkTransfer(
        roomId: roomId,
        sessionToken: token,
        transferId: transferId,
      );
      state = SparkState(snapshot: snap);
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> rejectTransfer(int transferId) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.spark.rejectSparkTransfer(
        roomId: roomId,
        sessionToken: token,
        transferId: transferId,
      );
      state = SparkState(snapshot: snap);
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> endSession() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.spark.endSparkSession(
        roomId: roomId,
        sessionToken: token,
      );
      state = SparkState(snapshot: snap);
    } catch (e) {
      state = SparkState(
        snapshot: state.snapshot,
        error: formatErrorMessage(e),
      );
    }
  }
}

final sparkControllerProvider = NotifierProvider<SparkController, SparkState>(
  SparkController.new,
);
