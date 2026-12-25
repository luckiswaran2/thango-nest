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
import '../common/activity_status.dart' as _iscgt8z6;

abstract class TugSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TugSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    this.winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       teamAScore = teamAScore ?? 0.0,
       teamBScore = teamBScore ?? 0.0,
       ropePosition = ropePosition ?? 0.0,
       ropeVelocity = ropeVelocity ?? 0.0,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory TugSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt,
  }) = _TugSessionImpl;

  factory TugSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      teamAScore: (jsonSerialization['teamAScore'] as num?)?.toDouble(),
      teamBScore: (jsonSerialization['teamBScore'] as num?)?.toDouble(),
      ropePosition: (jsonSerialization['ropePosition'] as num?)?.toDouble(),
      ropeVelocity: (jsonSerialization['ropeVelocity'] as num?)?.toDouble(),
      winningTeam: jsonSerialization['winningTeam'] as String?,
      version: jsonSerialization['version'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  double teamAScore;

  double teamBScore;

  double ropePosition;

  double ropeVelocity;

  String? winningTeam;

  int version;

  DateTime startedAt;

  DateTime updatedAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [TugSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TugSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'teamAScore': teamAScore,
      'teamBScore': teamBScore,
      'ropePosition': ropePosition,
      'ropeVelocity': ropeVelocity,
      if (winningTeam != null) 'winningTeam': winningTeam,
      'version': version,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'teamAScore': teamAScore,
      'teamBScore': teamBScore,
      'ropePosition': ropePosition,
      'ropeVelocity': ropeVelocity,
      if (winningTeam != null) 'winningTeam': winningTeam,
      'version': version,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugSessionImpl extends TugSession {
  _TugSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         teamAScore: teamAScore,
         teamBScore: teamBScore,
         ropePosition: ropePosition,
         ropeVelocity: ropeVelocity,
         winningTeam: winningTeam,
         version: version,
         startedAt: startedAt,
         updatedAt: updatedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [TugSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TugSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    Object? winningTeam = _Undefined,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TugSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      teamAScore: teamAScore ?? this.teamAScore,
      teamBScore: teamBScore ?? this.teamBScore,
      ropePosition: ropePosition ?? this.ropePosition,
      ropeVelocity: ropeVelocity ?? this.ropeVelocity,
      winningTeam: winningTeam is String? ? winningTeam : this.winningTeam,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
