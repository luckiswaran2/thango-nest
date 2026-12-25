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

abstract class TugTeamMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TugTeamMember._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.team,
    int? totalPulls,
    this.lastInputAt,
  }) : totalPulls = totalPulls ?? 0;

  factory TugTeamMember({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    int? totalPulls,
    DateTime? lastInputAt,
  }) = _TugTeamMemberImpl;

  factory TugTeamMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugTeamMember(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      team: jsonSerialization['team'] as String,
      totalPulls: jsonSerialization['totalPulls'] as int?,
      lastInputAt: jsonSerialization['lastInputAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastInputAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int participantId;

  String team;

  int totalPulls;

  DateTime? lastInputAt;

  /// Returns a shallow copy of this [TugTeamMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TugTeamMember copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? team,
    int? totalPulls,
    DateTime? lastInputAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugTeamMember',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'totalPulls': totalPulls,
      if (lastInputAt != null) 'lastInputAt': lastInputAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugTeamMember',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'totalPulls': totalPulls,
      if (lastInputAt != null) 'lastInputAt': lastInputAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugTeamMemberImpl extends TugTeamMember {
  _TugTeamMemberImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    int? totalPulls,
    DateTime? lastInputAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         team: team,
         totalPulls: totalPulls,
         lastInputAt: lastInputAt,
       );

  /// Returns a shallow copy of this [TugTeamMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TugTeamMember copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? team,
    int? totalPulls,
    DateTime? lastInputAt = const _isc.$UndefinedDateTime(),
  }) {
    return TugTeamMember(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      team: team ?? this.team,
      totalPulls: totalPulls ?? this.totalPulls,
      lastInputAt: lastInputAt is _isc.UndefinedSentinel
          ? this.lastInputAt
          : lastInputAt,
    );
  }
}
