import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';
import '../../rooms/providers/room_provider.dart';

@immutable
class CanvasState {
  const CanvasState({
    this.snapshot,
    this.myAssignment,
    this.isLoading = false,
    this.error,
  });

  final CanvasSnapshot? snapshot;
  final CanvasAssignment? myAssignment;
  final bool isLoading;
  final String? error;
}

class CanvasController extends Notifier<CanvasState> {
  StreamSubscription<CanvasEvent>? _sub;

  @override
  CanvasState build() {
    ref.onDispose(() => unawaited(_sub?.cancel()));
    return const CanvasState();
  }

  Future<void> connect() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;

    await _sub?.cancel();
    state = CanvasState(
      snapshot: state.snapshot,
      myAssignment: state.myAssignment,
      isLoading: true,
    );
    try {
      final client = await ref.read(serverpodClientProvider.future);
      CanvasAssignment? assignment;
      if (!roomState.isSpectator) {
        try {
          assignment = await client.canvas.getCanvasAssignment(
            roomId: roomId,
            sessionToken: token,
          );
        } catch (_) {}
      }

      final stream = client.canvas.watchCanvas(
        roomId: roomId,
        sessionToken: token,
      );
      _sub = stream.listen(
        (event) {
          if (event.snapshot != null) {
            state = CanvasState(
              snapshot: event.snapshot,
              myAssignment: assignment ?? state.myAssignment,
              isLoading: false,
            );
            return;
          }
          final current = state.snapshot;
          if (current == null) return;

          if (event.eventType == 'strokeAdded' && event.stroke != null) {
            final exists = current.strokes.any((s) => s.id == event.stroke!.id);
            if (!exists) {
              state = CanvasState(
                snapshot: current.copyWith(
                  strokes: [...current.strokes, event.stroke!],
                  version: event.version,
                ),
                myAssignment: assignment ?? state.myAssignment,
              );
            }
          } else if (event.eventType == 'sectionCompleted' &&
              event.assignment != null) {
            final updatedAssignments = [
              for (final a in current.assignments)
                if (a.id == event.assignment!.id) event.assignment! else a,
            ];
            final mine = event.assignment!.id == state.myAssignment?.id
                ? event.assignment
                : state.myAssignment;
            state = CanvasState(
              snapshot: current.copyWith(
                assignments: updatedAssignments,
                version: event.version,
              ),
              myAssignment: mine,
            );
          }
        },
        onError: (Object err) {
          state = CanvasState(
            snapshot: state.snapshot,
            myAssignment: state.myAssignment,
            error: formatErrorMessage(err),
          );
        },
      );
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> startSession({
    String promptTitle = 'Together Masterpiece',
  }) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.canvas.startCanvasSession(
        roomId: roomId,
        sessionToken: token,
        promptTitle: promptTitle,
      );
      final assignment = await client.canvas.getCanvasAssignment(
        roomId: roomId,
        sessionToken: token,
      );
      state = CanvasState(snapshot: snap, myAssignment: assignment);
      unawaited(connect());
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> submitStroke({
    required List<List<double>> normalizedPoints,
    required int colorValue,
    required double strokeWidth,
  }) async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null || normalizedPoints.isEmpty) return;

    try {
      final client = await ref.read(serverpodClientProvider.future);
      final stroke = await client.canvas.submitCanvasStroke(
        roomId: roomId,
        sessionToken: token,
        pointsJson: jsonEncode(normalizedPoints),
        strokeColor: colorValue,
        strokeWidth: strokeWidth,
      );
      final current = state.snapshot;
      if (current != null && !current.strokes.any((s) => s.id == stroke.id)) {
        state = CanvasState(
          snapshot: current.copyWith(strokes: [...current.strokes, stroke]),
          myAssignment: state.myAssignment,
        );
      }
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> markComplete() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final updated = await client.canvas.markSectionCompleted(
        roomId: roomId,
        sessionToken: token,
      );
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: updated,
      );
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> revealCanvas() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.canvas.revealCanvas(
        roomId: roomId,
        sessionToken: token,
      );
      state = CanvasState(snapshot: snap, myAssignment: state.myAssignment);
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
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
      final snap = await client.canvas.endCanvasSession(
        roomId: roomId,
        sessionToken: token,
      );
      state = CanvasState(snapshot: snap, myAssignment: state.myAssignment);
    } catch (e) {
      state = CanvasState(
        snapshot: state.snapshot,
        myAssignment: state.myAssignment,
        error: formatErrorMessage(e),
      );
    }
  }
}

final canvasControllerProvider =
    NotifierProvider<CanvasController, CanvasState>(CanvasController.new);
