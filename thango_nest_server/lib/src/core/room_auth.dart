import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Cryptographic token, room membership, role checks, and channel naming.
abstract final class RoomAuth {
  static final _random = Random.secure();
  static const _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Generates a human-friendly 6-character uppercase room code.
  static String generateRoomCode() {
    final buffer = StringBuffer();
    for (var i = 0; i < 6; i++) {
      buffer.write(_codeAlphabet[_random.nextInt(_codeAlphabet.length)]);
    }
    return buffer.toString();
  }

  /// Generates a cryptographically random session token (returned once).
  static String generateSessionToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  /// Computes a SHA-256 hex hash of a session token or normalized answer.
  static String sha256Hex(String input) {
    return sha256.convert(utf8.encode(input)).toString();
  }

  /// Normalizes a CrowdQuest answer for forgiving case/spacing comparison.
  static String normalizeAnswer(String raw) {
    return raw
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), '')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  static String roomChannel(int roomId) => 'thango_room_$roomId';
  static String sparkChannel(int roomId) => 'thango_spark_$roomId';
  static String canvasChannel(int roomId) => 'thango_canvas_$roomId';
  static String concertChannel(int roomId) => 'thango_concert_$roomId';
  static String tugChannel(int roomId) => 'thango_tug_$roomId';
  static String questChannel(int roomId) => 'thango_quest_$roomId';

  static String sanitizeNickname(String raw) {
    final trimmed = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (trimmed.isEmpty) {
      throw ThangoException(
        code: 'invalid_nickname',
        message: 'Please enter a nickname.',
      );
    }
    if (trimmed.length > 24) {
      return trimmed.substring(0, 24);
    }
    return trimmed;
  }

  static String normalizeRoomCode(String raw) {
    final code = raw.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (code.length != 6) {
      throw ThangoException(
        code: 'invalid_room_code',
        message: 'Room code must be 6 characters.',
      );
    }
    return code;
  }

  /// Verifies the caller's session token belongs to an active member of [roomId].
  static Future<Participant> requireMember(
    Session session, {
    required int roomId,
    required String sessionToken,
    bool requireHost = false,
    bool allowSpectator = true,
    Transaction? transaction,
  }) async {
    final trimmed = sessionToken.trim();
    if (trimmed.isEmpty) {
      throw ThangoException(
        code: 'unauthorized',
        message: 'Missing room session token.',
      );
    }

    final tokenHash = sha256Hex(trimmed);
    final participant = await Participant.db.findFirstRow(
      session,
      where: (t) => t.sessionTokenHash.equals(tokenHash),
      transaction: transaction,
    );

    if (participant == null || participant.roomId != roomId) {
      throw ThangoException(
        code: 'unauthorized',
        message: 'Invalid room session.',
      );
    }

    if (participant.isRemoved) {
      throw ThangoException(
        code: 'removed',
        message: 'You were removed from this room.',
      );
    }

    if (requireHost && participant.role != ParticipantRole.host) {
      throw ThangoException(
        code: 'forbidden',
        message: 'Only the room host can perform this action.',
      );
    }

    if (!allowSpectator && participant.role == ParticipantRole.spectator) {
      throw ThangoException(
        code: 'spectator_read_only',
        message: 'Spectators are in read-only mode.',
      );
    }

    return participant;
  }

  static Future<Room> requireRoom(
    Session session,
    int roomId, {
    bool rejectEnded = false,
    Transaction? transaction,
  }) async {
    final room = await Room.db.findById(
      session,
      roomId,
      transaction: transaction,
    );
    if (room == null) {
      throw ThangoException(
        code: 'room_not_found',
        message: 'Room not found.',
      );
    }
    if (rejectEnded && room.status == RoomStatus.ended) {
      throw ThangoException(
        code: 'room_ended',
        message: 'This room has already ended.',
      );
    }
    return room;
  }

  static Future<RoomSnapshot> buildRoomSnapshot(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final room = await requireRoom(session, roomId, transaction: transaction);
    final participants = await Participant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId) & t.isRemoved.equals(false),
      orderBy: (t) => t.joinedAt,
      transaction: transaction,
    );
    return RoomSnapshot(
      room: room,
      participants: participants,
      participantCount: participants.length,
      version: room.version,
      activitySnapshotJson: null,
      updatedAt: DateTime.now().toUtc(),
    );
  }

  static Future<Room> bumpRoomVersion(
    Session session,
    Room room, {
    RoomStatus? status,
    ActivityType? currentActivity,
    DateTime? startedAt,
    DateTime? endedAt,
    Transaction? transaction,
  }) async {
    return Room.db.updateRow(
      session,
      room.copyWith(
        status: status ?? room.status,
        currentActivity: currentActivity ?? room.currentActivity,
        version: room.version + 1,
        startedAt: startedAt ?? room.startedAt,
        endedAt: endedAt ?? room.endedAt,
      ),
      transaction: transaction,
    );
  }
}
