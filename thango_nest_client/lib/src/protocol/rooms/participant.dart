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
import '../common/participant_role.dart' as _i5mqoyzy;

abstract class Participant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Participant._({
    this.id,
    required this.roomId,
    required this.nickname,
    required this.role,
    bool? isConnected,
    bool? isRemoved,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : isConnected = isConnected ?? true,
       isRemoved = isRemoved ?? false,
       joinedAt = joinedAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory Participant({
    int? id,
    required int roomId,
    required String nickname,
    required _i5mqoyzy.ParticipantRole role,
    bool? isConnected,
    bool? isRemoved,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) = _ParticipantImpl;

  factory Participant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Participant(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      role: _i5mqoyzy.ParticipantRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      isConnected: jsonSerialization['isConnected'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isConnected']),
      isRemoved: jsonSerialization['isRemoved'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRemoved']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String nickname;

  _i5mqoyzy.ParticipantRole role;

  bool isConnected;

  bool isRemoved;

  DateTime joinedAt;

  DateTime lastSeenAt;

  /// Returns a shallow copy of this [Participant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Participant copyWith({
    int? id,
    int? roomId,
    String? nickname,
    _i5mqoyzy.ParticipantRole? role,
    bool? isConnected,
    bool? isRemoved,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Participant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'role': role.toJson(),
      'isConnected': isConnected,
      'isRemoved': isRemoved,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Participant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'role': role.toJson(),
      'isConnected': isConnected,
      'isRemoved': isRemoved,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParticipantImpl extends Participant {
  _ParticipantImpl({
    int? id,
    required int roomId,
    required String nickname,
    required _i5mqoyzy.ParticipantRole role,
    bool? isConnected,
    bool? isRemoved,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         roomId: roomId,
         nickname: nickname,
         role: role,
         isConnected: isConnected,
         isRemoved: isRemoved,
         joinedAt: joinedAt,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [Participant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Participant copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? nickname,
    _i5mqoyzy.ParticipantRole? role,
    bool? isConnected,
    bool? isRemoved,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) {
    return Participant(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      nickname: nickname ?? this.nickname,
      role: role ?? this.role,
      isConnected: isConnected ?? this.isConnected,
      isRemoved: isRemoved ?? this.isRemoved,
      joinedAt: joinedAt ?? this.joinedAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
