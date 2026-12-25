import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Core room lifecycle and real-time room synchronization endpoint.
class RoomEndpoint extends Endpoint {
  /// Creates a new room and registers the caller as its authoritative host.
  Future<RoomJoinResult> createRoom(
    Session session, {
    required String roomName,
    required String hostNickname,
  }) async {
    final cleanedName = roomName.trim();
    if (cleanedName.isEmpty) {
      throw ThangoException(
        code: 'invalid_room_name',
        message: 'Please enter a room name.',
      );
    }
    final safeName = cleanedName.length > 40
        ? cleanedName.substring(0, 40)
        : cleanedName;
    final safeNick = RoomAuth.sanitizeNickname(hostNickname);
    final rawToken = RoomAuth.generateSessionToken();
    final tokenHash = RoomAuth.sha256Hex(rawToken);
    final now = DateTime.now().toUtc();

    final result = await session.db.transaction((tx) async {
      String code = RoomAuth.generateRoomCode();
      for (var attempt = 0; attempt < 10; attempt++) {
        final existing = await Room.db.findFirstRow(
          session,
          where: (t) => t.roomCode.equals(code),
          transaction: tx,
        );
        if (existing == null) break;
        code = RoomAuth.generateRoomCode();
      }

      var room = await Room.db.insertRow(
        session,
        Room(
          roomCode: code,
          roomName: safeName,
          status: RoomStatus.waiting,
          currentActivity: ActivityType.none,
          version: 1,
          createdAt: now,
        ),
        transaction: tx,
      );

      final host = await Participant.db.insertRow(
        session,
        Participant(
          roomId: room.id!,
          nickname: safeNick,
          role: ParticipantRole.host,
          sessionTokenHash: tokenHash,
          isConnected: true,
          isRemoved: false,
          joinedAt: now,
          lastSeenAt: now,
        ),
        transaction: tx,
      );

      room = await Room.db.updateRow(
        session,
        room.copyWith(hostParticipantId: host.id),
        transaction: tx,
      );

      final snapshot = await RoomAuth.buildRoomSnapshot(
        session,
        room.id!,
        transaction: tx,
      );

      return RoomJoinResult(
        sessionToken: rawToken,
        participant: host,
        snapshot: snapshot,
      );
    });

    return result;
  }

  /// Joins an existing room as a player or read-only spectator.
  Future<RoomJoinResult> joinRoom(
    Session session, {
    required String roomCode,
    required String nickname,
    bool asSpectator = false,
  }) async {
    final normalizedCode = RoomAuth.normalizeRoomCode(roomCode);
    final safeNick = RoomAuth.sanitizeNickname(nickname);
    final rawToken = RoomAuth.generateSessionToken();
    final tokenHash = RoomAuth.sha256Hex(rawToken);
    final now = DateTime.now().toUtc();

    final joinResult = await session.db.transaction((tx) async {
      final room = await Room.db.findFirstRow(
        session,
        where: (t) => t.roomCode.equals(normalizedCode),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (room == null) {
        throw ThangoException(
          code: 'room_not_found',
          message: 'No room found with code $normalizedCode.',
        );
      }
      if (room.status == RoomStatus.ended) {
        throw ThangoException(
          code: 'room_ended',
          message: 'This room session has ended.',
        );
      }

      final participant = await Participant.db.insertRow(
        session,
        Participant(
          roomId: room.id!,
          nickname: safeNick,
          role: asSpectator
              ? ParticipantRole.spectator
              : ParticipantRole.player,
          sessionTokenHash: tokenHash,
          isConnected: true,
          isRemoved: false,
          joinedAt: now,
          lastSeenAt: now,
        ),
        transaction: tx,
      );

      final updatedRoom = await RoomAuth.bumpRoomVersion(
        session,
        room,
        transaction: tx,
      );
      final snapshot = await RoomAuth.buildRoomSnapshot(
        session,
        updatedRoom.id!,
        transaction: tx,
      );

      return RoomJoinResult(
        sessionToken: rawToken,
        participant: participant,
        snapshot: snapshot,
      );
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(joinResult.snapshot.room.id!),
      RoomEvent(
        eventType: 'participantJoined',
        roomId: joinResult.snapshot.room.id!,
        version: joinResult.snapshot.version,
        timestamp: DateTime.now().toUtc(),
        participant: joinResult.participant,
        snapshot: joinResult.snapshot,
        message: '${joinResult.participant.nickname} joined the room',
      ),
    );

    return joinResult;
  }

  /// Fetches basic room details for a verified member.
  Future<Room> getRoom(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    return RoomAuth.requireRoom(session, roomId);
  }

  /// Fetches the latest room snapshot (used on initial load and late joining).
  Future<RoomSnapshot> getRoomSnapshot(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    return RoomAuth.buildRoomSnapshot(session, roomId);
  }

  /// Transitions the room from waiting to live (host only).
  Future<RoomSnapshot> startRoom(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        rejectEnded: true,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        startedAt: room.startedAt ?? DateTime.now().toUtc(),
        transaction: tx,
      );
      return RoomAuth.buildRoomSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'roomStatusChanged',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        message: 'Room is now live',
      ),
    );
    return snapshot;
  }

  /// Switches the room's active experience (host only).
  Future<RoomSnapshot> setCurrentActivity(
    Session session, {
    required int roomId,
    required String sessionToken,
    required ActivityType activity,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        rejectEnded: true,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: activity,
        startedAt: room.startedAt ?? DateTime.now().toUtc(),
        transaction: tx,
      );
      return RoomAuth.buildRoomSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'activityChanged',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        message: 'Activity switched to ${activity.name}',
      ),
    );
    return snapshot;
  }

  /// Ends the room session for all participants (host only).
  Future<RoomSnapshot> endRoom(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.ended,
        currentActivity: ActivityType.none,
        endedAt: DateTime.now().toUtc(),
        transaction: tx,
      );
      return RoomAuth.buildRoomSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'roomEnded',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        message: 'Host ended the session',
      ),
    );
    return snapshot;
  }

  /// Real-time Serverpod stream emitting an immediate snapshot then live events.
  Stream<RoomEvent> watchRoom(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );

    final stream = session.messages.createStream<RoomEvent>(
      RoomAuth.roomChannel(roomId),
    );

    final initialSnapshot = await RoomAuth.buildRoomSnapshot(session, roomId);
    yield RoomEvent(
      eventType: 'snapshot',
      roomId: roomId,
      version: initialSnapshot.version,
      timestamp: DateTime.now().toUtc(),
      snapshot: initialSnapshot,
    );

    await for (final event in stream) {
      yield event;
    }
  }
}
