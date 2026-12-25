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

abstract class QuestSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    required this.mysteryTitle,
    required this.mysteryDescription,
    int? guessesRemaining,
    bool? isSolved,
    this.winningParticipantId,
    int? version,
    DateTime? startedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.waiting,
       guessesRemaining = guessesRemaining ?? 5,
       isSolved = isSolved ?? false,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now();

  factory QuestSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    required String mysteryTitle,
    required String mysteryDescription,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _QuestSessionImpl;

  factory QuestSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      mysteryTitle: jsonSerialization['mysteryTitle'] as String,
      mysteryDescription: jsonSerialization['mysteryDescription'] as String,
      guessesRemaining: jsonSerialization['guessesRemaining'] as int?,
      isSolved: jsonSerialization['isSolved'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSolved']),
      winningParticipantId: jsonSerialization['winningParticipantId'] as int?,
      version: jsonSerialization['version'] as int?,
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

  int roomId;

  _iscgt8z6.ActivityStatus status;

  String mysteryTitle;

  String mysteryDescription;

  int guessesRemaining;

  bool isSolved;

  int? winningParticipantId;

  int version;

  DateTime startedAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [QuestSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestSessionImpl extends QuestSession {
  _QuestSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    required String mysteryTitle,
    required String mysteryDescription,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         mysteryTitle: mysteryTitle,
         mysteryDescription: mysteryDescription,
         guessesRemaining: guessesRemaining,
         isSolved: isSolved,
         winningParticipantId: winningParticipantId,
         version: version,
         startedAt: startedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [QuestSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    int? guessesRemaining,
    bool? isSolved,
    Object? winningParticipantId = _Undefined,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return QuestSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      mysteryTitle: mysteryTitle ?? this.mysteryTitle,
      mysteryDescription: mysteryDescription ?? this.mysteryDescription,
      guessesRemaining: guessesRemaining ?? this.guessesRemaining,
      isSolved: isSolved ?? this.isSolved,
      winningParticipantId: winningParticipantId is int?
          ? winningParticipantId
          : this.winningParticipantId,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
