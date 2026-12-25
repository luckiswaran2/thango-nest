/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:thango_nest_server/src/generated/protocol.dart' as _ib1vjq76;
import '../rooms/participant.dart' as _ik6ssupp;
import '../rooms/room_snapshot.dart' as _ighyqxff;

abstract class RoomEvent
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RoomEvent._({
    required this.eventType,
    required this.roomId,
    required this.version,
    required this.timestamp,
    this.participant,
    this.removedParticipantId,
    this.snapshot,
    this.message,
  });

  factory RoomEvent({
    required String eventType,
    required int roomId,
    required int version,
    required DateTime timestamp,
    _ik6ssupp.Participant? participant,
    int? removedParticipantId,
    _ighyqxff.RoomSnapshot? snapshot,
    String? message,
  }) = _RoomEventImpl;

  factory RoomEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomEvent(
      eventType: jsonSerialization['eventType'] as String,
      roomId: jsonSerialization['roomId'] as int,
      version: jsonSerialization['version'] as int,
      timestamp: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      participant: jsonSerialization['participant'] == null
          ? null
          : _ib1vjq76.Protocol().deserialize<_ik6ssupp.Participant>(
              jsonSerialization['participant'],
            ),
      removedParticipantId: jsonSerialization['removedParticipantId'] as int?,
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ib1vjq76.Protocol().deserialize<_ighyqxff.RoomSnapshot>(
              jsonSerialization['snapshot'],
            ),
      message: jsonSerialization['message'] as String?,
    );
  }

  String eventType;

  int roomId;

  int version;

  DateTime timestamp;

  _ik6ssupp.Participant? participant;

  int? removedParticipantId;

  _ighyqxff.RoomSnapshot? snapshot;

  String? message;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomEvent copyWith({
    String? eventType,
    int? roomId,
    int? version,
    DateTime? timestamp,
    _ik6ssupp.Participant? participant =
        const _UndefinedRoomEvent$participant(),
    int? removedParticipantId,
    _ighyqxff.RoomSnapshot? snapshot = const _UndefinedRoomEvent$snapshot(),
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomEvent',
      'eventType': eventType,
      'roomId': roomId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (participant != null) 'participant': participant?.toJson(),
      if (removedParticipantId != null)
        'removedParticipantId': removedParticipantId,
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
      if (message != null) 'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomEvent',
      'eventType': eventType,
      'roomId': roomId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (participant != null) 'participant': participant?.toJsonForProtocol(),
      if (removedParticipantId != null)
        'removedParticipantId': removedParticipantId,
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
      if (message != null) 'message': message,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRoomEvent$participant extends _is.UndefinedSentinel
    implements _ik6ssupp.Participant {
  const _UndefinedRoomEvent$participant();
}

class _UndefinedRoomEvent$snapshot extends _is.UndefinedSentinel
    implements _ighyqxff.RoomSnapshot {
  const _UndefinedRoomEvent$snapshot();
}

class _RoomEventImpl extends RoomEvent {
  _RoomEventImpl({
    required String eventType,
    required int roomId,
    required int version,
    required DateTime timestamp,
    _ik6ssupp.Participant? participant,
    int? removedParticipantId,
    _ighyqxff.RoomSnapshot? snapshot,
    String? message,
  }) : super._(
         eventType: eventType,
         roomId: roomId,
         version: version,
         timestamp: timestamp,
         participant: participant,
         removedParticipantId: removedParticipantId,
         snapshot: snapshot,
         message: message,
       );

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomEvent copyWith({
    String? eventType,
    int? roomId,
    int? version,
    DateTime? timestamp,
    _ik6ssupp.Participant? participant =
        const _UndefinedRoomEvent$participant(),
    Object? removedParticipantId = _Undefined,
    _ighyqxff.RoomSnapshot? snapshot = const _UndefinedRoomEvent$snapshot(),
    Object? message = _Undefined,
  }) {
    return RoomEvent(
      eventType: eventType ?? this.eventType,
      roomId: roomId ?? this.roomId,
      version: version ?? this.version,
      timestamp: timestamp ?? this.timestamp,
      participant: participant is _is.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      removedParticipantId: removedParticipantId is int?
          ? removedParticipantId
          : this.removedParticipantId,
      snapshot: snapshot is _is.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      message: message is String? ? message : this.message,
    );
  }
}
