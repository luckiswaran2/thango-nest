import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Participant membership, presence, leave, and host removal endpoint.
class ParticipantEndpoint extends Endpoint {
  /// Returns all active (non-removed) participants for the room.
  Future<List<Participant>> getParticipants(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    return Participant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId) & t.isRemoved.equals(false),
      orderBy: (t) => t.joinedAt,
    );
  }

  /// Updates the caller's presence flag and heartbeat timestamp.
  Future<Participant> updateParticipantPresence(
    Session session, {
    required int roomId,
    required String sessionToken,
    required bool isConnected,
  }) async {
    final updated = await session.db.transaction((tx) async {
      final member = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        transaction: tx,
      );
      final saved = await Participant.db.updateRow(
        session,
        member.copyWith(
          isConnected: isConnected,
          lastSeenAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(session, room, transaction: tx);
      return saved;
    });

    final snapshot = await RoomAuth.buildRoomSnapshot(session, roomId);
    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'presenceUpdated',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        participant: updated,
        snapshot: snapshot,
      ),
    );
    return updated;
  }

  /// Leaves the room willingly.
  Future<void> leaveRoom(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final (leaving, snapshot) = await session.db.transaction((tx) async {
      final member = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        transaction: tx,
      );
      final saved = await Participant.db.updateRow(
        session,
        member.copyWith(
          isConnected: false,
          isRemoved: true,
          lastSeenAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(session, room, transaction: tx);
      final snap = await RoomAuth.buildRoomSnapshot(
        session,
        roomId,
        transaction: tx,
      );
      return (saved, snap);
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'participantLeft',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        participant: leaving,
        removedParticipantId: leaving.id,
        snapshot: snapshot,
        message: '${leaving.nickname} left the room',
      ),
    );
  }

  /// Removes a participant from the room (host only).
  Future<RoomSnapshot> removeParticipant(
    Session session, {
    required int roomId,
    required String sessionToken,
    required int participantId,
  }) async {
    final (removed, snapshot) = await session.db.transaction((tx) async {
      final host = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      if (host.id == participantId) {
        throw ThangoException(
          code: 'cannot_remove_host',
          message: 'The host cannot remove themselves.',
        );
      }

      final target = await Participant.db.findById(
        session,
        participantId,
        transaction: tx,
      );
      if (target == null || target.roomId != roomId) {
        throw ThangoException(
          code: 'participant_not_found',
          message: 'Participant not found in this room.',
        );
      }

      final saved = await Participant.db.updateRow(
        session,
        target.copyWith(
          isConnected: false,
          isRemoved: true,
          lastSeenAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        transaction: tx,
      );
      await RoomAuth.bumpRoomVersion(session, room, transaction: tx);
      final snap = await RoomAuth.buildRoomSnapshot(
        session,
        roomId,
        transaction: tx,
      );
      return (saved, snap);
    });

    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'participantRemoved',
        roomId: roomId,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        removedParticipantId: removed.id,
        snapshot: snapshot,
        message: '${removed.nickname} was removed by the host',
      ),
    );
    return snapshot;
  }
}
