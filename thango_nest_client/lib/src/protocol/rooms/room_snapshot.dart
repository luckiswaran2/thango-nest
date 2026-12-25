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
import 'package:thango_nest_client/src/protocol/protocol.dart' as _ieft9w7m;
import '../rooms/participant.dart' as _ik6ssupp;
import '../rooms/room.dart' as _ij8xg2ak;

abstract class RoomSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.participants,
    required this.participantCount,
    required this.version,
    this.activitySnapshotJson,
    required this.updatedAt,
  });

  factory RoomSnapshot({
    required _ij8xg2ak.Room room,
    required List<_ik6ssupp.Participant> participants,
    required int participantCount,
    required int version,
    String? activitySnapshotJson,
    required DateTime updatedAt,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _ieft9w7m.Protocol().deserialize<_ij8xg2ak.Room>(
        jsonSerialization['room'],
      ),
      participants: _ieft9w7m.Protocol()
          .deserialize<List<_ik6ssupp.Participant>>(
            jsonSerialization['participants'],
          ),
      participantCount: jsonSerialization['participantCount'] as int,
      version: jsonSerialization['version'] as int,
      activitySnapshotJson:
          jsonSerialization['activitySnapshotJson'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  _ij8xg2ak.Room room;

  List<_ik6ssupp.Participant> participants;

  int participantCount;

  int version;

  String? activitySnapshotJson;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSnapshot copyWith({
    _ij8xg2ak.Room? room,
    List<_ik6ssupp.Participant>? participants,
    int? participantCount,
    int? version,
    String? activitySnapshotJson,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'participants': participants.toJson(valueToJson: (v) => v.toJson()),
      'participantCount': participantCount,
      'version': version,
      if (activitySnapshotJson != null)
        'activitySnapshotJson': activitySnapshotJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'participants': participants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'participantCount': participantCount,
      'version': version,
      if (activitySnapshotJson != null)
        'activitySnapshotJson': activitySnapshotJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _ij8xg2ak.Room room,
    required List<_ik6ssupp.Participant> participants,
    required int participantCount,
    required int version,
    String? activitySnapshotJson,
    required DateTime updatedAt,
  }) : super._(
         room: room,
         participants: participants,
         participantCount: participantCount,
         version: version,
         activitySnapshotJson: activitySnapshotJson,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSnapshot copyWith({
    _ij8xg2ak.Room? room,
    List<_ik6ssupp.Participant>? participants,
    int? participantCount,
    int? version,
    Object? activitySnapshotJson = _Undefined,
    DateTime? updatedAt,
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      participants:
          participants ?? this.participants.map((e0) => e0.copyWith()).toList(),
      participantCount: participantCount ?? this.participantCount,
      version: version ?? this.version,
      activitySnapshotJson: activitySnapshotJson is String?
          ? activitySnapshotJson
          : this.activitySnapshotJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
