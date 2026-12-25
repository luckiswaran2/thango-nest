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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../common/activity_type.dart' as _iz02rxcp;
import '../common/room_status.dart' as _i6ktkck8;

abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Room._({
    this.id,
    required this.roomCode,
    required this.roomName,
    this.hostParticipantId,
    _i6ktkck8.RoomStatus? status,
    _iz02rxcp.ActivityType? currentActivity,
    int? version,
    DateTime? createdAt,
    this.startedAt,
    this.endedAt,
  }) : status = status ?? _i6ktkck8.RoomStatus.waiting,
       currentActivity = currentActivity ?? _iz02rxcp.ActivityType.none,
       version = version ?? 1,
       createdAt = createdAt ?? DateTime.now();

  factory Room({
    int? id,
    required String roomCode,
    required String roomName,
    int? hostParticipantId,
    _i6ktkck8.RoomStatus? status,
    _iz02rxcp.ActivityType? currentActivity,
    int? version,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      roomCode: jsonSerialization['roomCode'] as String,
      roomName: jsonSerialization['roomName'] as String,
      hostParticipantId: jsonSerialization['hostParticipantId'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _i6ktkck8.RoomStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      currentActivity: jsonSerialization['currentActivity'] == null
          ? null
          : _iz02rxcp.ActivityType.fromJson(
              (jsonSerialization['currentActivity'] as String),
            ),
      version: jsonSerialization['version'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String roomCode;

  String roomName;

  int? hostParticipantId;

  _i6ktkck8.RoomStatus status;

  _iz02rxcp.ActivityType currentActivity;

  int version;

  DateTime createdAt;

  DateTime? startedAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    int? id,
    String? roomCode,
    String? roomName,
    int? hostParticipantId,
    _i6ktkck8.RoomStatus? status,
    _iz02rxcp.ActivityType? currentActivity,
    int? version,
    DateTime? createdAt,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'roomName': roomName,
      if (hostParticipantId != null) 'hostParticipantId': hostParticipantId,
      'status': status.toJson(),
      'currentActivity': currentActivity.toJson(),
      'version': version,
      'createdAt': createdAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'roomName': roomName,
      if (hostParticipantId != null) 'hostParticipantId': hostParticipantId,
      'status': status.toJson(),
      'currentActivity': currentActivity.toJson(),
      'version': version,
      'createdAt': createdAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required String roomCode,
    required String roomName,
    int? hostParticipantId,
    _i6ktkck8.RoomStatus? status,
    _iz02rxcp.ActivityType? currentActivity,
    int? version,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomCode: roomCode,
         roomName: roomName,
         hostParticipantId: hostParticipantId,
         status: status,
         currentActivity: currentActivity,
         version: version,
         createdAt: createdAt,
         startedAt: startedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? roomCode,
    String? roomName,
    Object? hostParticipantId = _Undefined,
    _i6ktkck8.RoomStatus? status,
    _iz02rxcp.ActivityType? currentActivity,
    int? version,
    DateTime? createdAt,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Room(
      id: id is int? ? id : this.id,
      roomCode: roomCode ?? this.roomCode,
      roomName: roomName ?? this.roomName,
      hostParticipantId: hostParticipantId is int?
          ? hostParticipantId
          : this.hostParticipantId,
      status: status ?? this.status,
      currentActivity: currentActivity ?? this.currentActivity,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
