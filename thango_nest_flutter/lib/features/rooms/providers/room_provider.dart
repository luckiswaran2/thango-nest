import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/utils/error_utils.dart';
import '../../../providers/core_providers.dart';

@immutable
class RoomSessionState {
  const RoomSessionState({
    this.sessionToken,
    this.me,
    this.snapshot,
    this.isLoading = false,
    this.streamConnected = false,
    this.error,
    this.lastEventMessage,
  });

  final String? sessionToken;
  final Participant? me;
  final RoomSnapshot? snapshot;
  final bool isLoading;
  final bool streamConnected;
  final String? error;
  final String? lastEventMessage;

  bool get inRoom => sessionToken != null && me != null && snapshot != null;
  int? get roomId => snapshot?.room.id;
  Room? get room => snapshot?.room;
  List<Participant> get participants => snapshot?.participants ?? const [];
  bool get isHost => me?.role == ParticipantRole.host;
  bool get isSpectator => me?.role == ParticipantRole.spectator;
  bool get isEnded => snapshot?.room.status == RoomStatus.ended;

  RoomSessionState copyWith({
    String? sessionToken,
    Participant? me,
    RoomSnapshot? snapshot,
    bool? isLoading,
    bool? streamConnected,
    String? error,
    bool clearError = false,
    String? lastEventMessage,
  }) {
    return RoomSessionState(
      sessionToken: sessionToken ?? this.sessionToken,
      me: me ?? this.me,
      snapshot: snapshot ?? this.snapshot,
      isLoading: isLoading ?? this.isLoading,
      streamConnected: streamConnected ?? this.streamConnected,
      error: clearError ? null : (error ?? this.error),
      lastEventMessage: lastEventMessage ?? this.lastEventMessage,
    );
  }
}

/// Manages active room session, Serverpod streaming, and host/player actions.
class RoomController extends Notifier<RoomSessionState> {
  static const _prefsRoomIdKey = 'thango_nest_last_room_id';
  static const _prefsTokenKey = 'thango_nest_last_session_token';

  StreamSubscription<RoomEvent>? _subscription;
  int _latestVersion = 0;

  @override
  RoomSessionState build() {
    ref.onDispose(() => unawaited(_subscription?.cancel()));
    return const RoomSessionState();
  }

  Future<bool> createRoom({
    required String roomName,
    required String hostNickname,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final result = await client.room.createRoom(
        roomName: roomName.trim(),
        hostNickname: hostNickname.trim(),
      );
      await ref.read(displayNameProvider.notifier).save(hostNickname);
      _applyJoinResult(result);
      await _persistSession(result.snapshot.room.id!, result.sessionToken);
      unawaited(_subscribeRoom(result.snapshot.room.id!, result.sessionToken));
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: formatErrorMessage(e),
      );
      return false;
    }
  }

  Future<bool> joinRoom({
    required String roomCode,
    required String nickname,
    bool asSpectator = false,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final result = await client.room.joinRoom(
        roomCode: roomCode.trim(),
        nickname: nickname.trim(),
        asSpectator: asSpectator,
      );
      await ref.read(displayNameProvider.notifier).save(nickname);
      _applyJoinResult(result);
      await _persistSession(result.snapshot.room.id!, result.sessionToken);
      unawaited(_subscribeRoom(result.snapshot.room.id!, result.sessionToken));
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: formatErrorMessage(e),
      );
      return false;
    }
  }

  /// Restores a previously saved room session if the server still has it.
  Future<bool> tryRestoreSession() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      final roomId = prefs.getInt(_prefsRoomIdKey);
      final token = prefs.getString(_prefsTokenKey);
      if (roomId == null || token == null || token.isEmpty) return false;

      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.room.getRoomSnapshot(
        roomId: roomId,
        sessionToken: token,
      );
      final meList = await client.participant.getParticipants(
        roomId: roomId,
        sessionToken: token,
      );
      if (meList.isEmpty) return false;

      state = RoomSessionState(
        sessionToken: token,
        me: meList.first,
        snapshot: snap,
        streamConnected: false,
      );
      _latestVersion = snap.version;
      unawaited(_subscribeRoom(roomId, token));
      return true;
    } catch (_) {
      await _clearPersistedSession();
      return false;
    }
  }

  void _applyJoinResult(RoomJoinResult result) {
    _latestVersion = result.snapshot.version;
    state = RoomSessionState(
      sessionToken: result.sessionToken,
      me: result.participant,
      snapshot: result.snapshot,
      isLoading: false,
      streamConnected: false,
    );
  }

  Future<void> _subscribeRoom(int roomId, String sessionToken) async {
    await _subscription?.cancel();
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final stream = client.room.watchRoom(
        roomId: roomId,
        sessionToken: sessionToken,
      );
      state = state.copyWith(streamConnected: true, clearError: true);

      _subscription = stream.listen(
        (event) {
          if (event.eventType == 'participantRemoved' &&
              event.removedParticipantId == state.me?.id) {
            unawaited(exitLocal());
            state = const RoomSessionState(
              error: 'You were removed from the room by the host.',
            );
            return;
          }

          if (event.version < _latestVersion && event.eventType != 'snapshot') {
            return;
          }
          _latestVersion = event.version;

          final updatedSnap = event.snapshot;
          if (updatedSnap != null) {
            Participant? updatedMe = state.me;
            if (state.me != null) {
              for (final p in updatedSnap.participants) {
                if (p.id == state.me!.id) {
                  updatedMe = p;
                  break;
                }
              }
            }
            state = state.copyWith(
              snapshot: updatedSnap,
              me: updatedMe,
              streamConnected: true,
              lastEventMessage: event.message,
              clearError: true,
            );
          }
        },
        onError: (Object err) {
          state = state.copyWith(
            streamConnected: false,
            error: formatErrorMessage(err),
          );
        },
        onDone: () {
          state = state.copyWith(streamConnected: false);
        },
      );
    } catch (e) {
      state = state.copyWith(
        streamConnected: false,
        error: formatErrorMessage(e),
      );
    }
  }

  Future<void> reconnectStream() async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId == null || token == null) return;
    await _subscribeRoom(roomId, token);
  }

  Future<void> startRoom() async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId == null || token == null) return;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.room.startRoom(
        roomId: roomId,
        sessionToken: token,
      );
      _latestVersion = snap.version;
      state = state.copyWith(snapshot: snap, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: formatErrorMessage(e));
    }
  }

  Future<void> setActivity(ActivityType activity) async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId == null || token == null) return;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.room.setCurrentActivity(
        roomId: roomId,
        sessionToken: token,
        activity: activity,
      );
      _latestVersion = snap.version;
      state = state.copyWith(snapshot: snap, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: formatErrorMessage(e));
    }
  }

  Future<void> endRoom() async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId == null || token == null) return;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.room.endRoom(
        roomId: roomId,
        sessionToken: token,
      );
      _latestVersion = snap.version;
      state = state.copyWith(snapshot: snap, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: formatErrorMessage(e));
    }
  }

  Future<void> removeParticipant(int participantId) async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId == null || token == null) return;
    try {
      final client = await ref.read(serverpodClientProvider.future);
      final snap = await client.participant.removeParticipant(
        roomId: roomId,
        sessionToken: token,
        participantId: participantId,
      );
      _latestVersion = snap.version;
      state = state.copyWith(snapshot: snap, clearError: true);
    } catch (e) {
      state = state.copyWith(error: formatErrorMessage(e));
    }
  }

  Future<void> leaveRoom() async {
    final roomId = state.roomId;
    final token = state.sessionToken;
    if (roomId != null && token != null) {
      try {
        final client = await ref.read(serverpodClientProvider.future);
        await client.participant.leaveRoom(
          roomId: roomId,
          sessionToken: token,
        );
      } catch (_) {
        // Always clean up local session even if disconnected.
      }
    }
    await exitLocal();
  }

  Future<void> exitLocal() async {
    await _subscription?.cancel();
    _subscription = null;
    _latestVersion = 0;
    await _clearPersistedSession();
    state = const RoomSessionState();
  }

  Future<void> _persistSession(int roomId, String token) async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setInt(_prefsRoomIdKey, roomId);
      await prefs.setString(_prefsTokenKey, token);
    } catch (_) {}
  }

  Future<void> _clearPersistedSession() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.remove(_prefsRoomIdKey);
      await prefs.remove(_prefsTokenKey);
    } catch (_) {}
  }
}

final roomControllerProvider =
    NotifierProvider<RoomController, RoomSessionState>(
      RoomController.new,
    );
