import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';
import '../../rooms/providers/room_provider.dart';

@immutable
class QuestState {
  const QuestState({
    this.snapshot,
    this.myClues = const [],
    this.isLoading = false,
    this.error,
  });

  final QuestSnapshot? snapshot;
  final List<QuestClue> myClues;
  final bool isLoading;
  final String? error;
}

class QuestController extends Notifier<QuestState> {
  StreamSubscription<QuestEvent>? _sub;

  @override
  QuestState build() {
    ref.onDispose(() => unawaited(_sub?.cancel()));
    return const QuestState();
  }

  Future<void> connect() async {
    final roomState = ref.read(roomControllerProvider);
    final roomId = roomState.roomId;
    final token = roomState.sessionToken;
    if (roomId == null || token == null) return;
    await _sub?.cancel();
    state = QuestState(
      snapshot: state.snapshot,
      myClues: state.myClues,
      isLoading: true,
    );
    try {
      final client = await ref.read(serverpodClientProvider.future);
      List<QuestClue> clues = const [];
      if (!roomState.isSpectator) {
        try {
          clues = await client.quest.getMySecretClue(
            roomId: roomId,
            sessionToken: token,
          );
        } catch (_) {}
      }

      final stream = client.quest.watchQuest(
        roomId: roomId,
        sessionToken: token,
      );
      _sub = stream.listen(
        (event) {
          if (event.snapshot != null) {
            state = QuestState(
              snapshot: event.snapshot,
              myClues: clues.isNotEmpty ? clues : state.myClues,
              isLoading: false,
            );
          }
        },
        onError: (Object err) {
          state = QuestState(
            snapshot: state.snapshot,
            myClues: state.myClues,
            error: formatErrorMessage(err),
          );
        },
      );
    } catch (e) {
      state = QuestState(
        snapshot: state.snapshot,
        myClues: state.myClues,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> startQuest({String? templateId}) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.quest.startQuest(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        templateId: templateId,
      );
      final clues = await client.quest.getMySecretClue(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = QuestState(snapshot: snap, myClues: clues);
      unawaited(connect());
    } catch (e) {
      state = QuestState(
        snapshot: state.snapshot,
        myClues: state.myClues,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> submitGuess(String answer) async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.quest.submitQuestGuess(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
        answer: answer,
      );
      state = QuestState(snapshot: snap, myClues: state.myClues);
    } catch (e) {
      state = QuestState(
        snapshot: state.snapshot,
        myClues: state.myClues,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> revealAnswer() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.quest.revealQuestAnswer(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = QuestState(snapshot: snap, myClues: state.myClues);
    } catch (e) {
      state = QuestState(
        snapshot: state.snapshot,
        myClues: state.myClues,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> endQuest() async {
    final roomState = ref.read(roomControllerProvider);
    if (roomState.roomId == null || roomState.sessionToken == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.quest.endQuest(
        roomId: roomState.roomId!,
        sessionToken: roomState.sessionToken!,
      );
      state = QuestState(snapshot: snap, myClues: state.myClues);
    } catch (e) {
      state = QuestState(
        snapshot: state.snapshot,
        myClues: state.myClues,
        error: formatErrorMessage(e),
      );
    }
  }
}

final questControllerProvider = NotifierProvider<QuestController, QuestState>(
  QuestController.new,
);
