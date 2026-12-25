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
import '../common/activity_status.dart' as _iscgt8z6;
import '../quest/quest_clue.dart' as _i4bxki5s;
import '../quest/quest_guess.dart' as _iwlkxok0;

abstract class QuestSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestSnapshot._({
    required this.sessionId,
    required this.roomId,
    required this.status,
    required this.mysteryTitle,
    required this.mysteryDescription,
    required this.participantCount,
    required this.clueCount,
    required this.guessesRemaining,
    required this.isSolved,
    this.winningParticipantId,
    this.revealedAnswer,
    required this.guesses,
    required this.revealedClues,
    required this.version,
  });

  factory QuestSnapshot({
    required int sessionId,
    required int roomId,
    required _iscgt8z6.ActivityStatus status,
    required String mysteryTitle,
    required String mysteryDescription,
    required int participantCount,
    required int clueCount,
    required int guessesRemaining,
    required bool isSolved,
    int? winningParticipantId,
    String? revealedAnswer,
    required List<_iwlkxok0.QuestGuess> guesses,
    required List<_i4bxki5s.QuestClue> revealedClues,
    required int version,
  }) = _QuestSnapshotImpl;

  factory QuestSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestSnapshot(
      sessionId: jsonSerialization['sessionId'] as int,
      roomId: jsonSerialization['roomId'] as int,
      status: _iscgt8z6.ActivityStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      mysteryTitle: jsonSerialization['mysteryTitle'] as String,
      mysteryDescription: jsonSerialization['mysteryDescription'] as String,
      participantCount: jsonSerialization['participantCount'] as int,
      clueCount: jsonSerialization['clueCount'] as int,
      guessesRemaining: jsonSerialization['guessesRemaining'] as int,
      isSolved: _isc.BoolJsonExtension.fromJson(jsonSerialization['isSolved']),
      winningParticipantId: jsonSerialization['winningParticipantId'] as int?,
      revealedAnswer: jsonSerialization['revealedAnswer'] as String?,
      guesses: _ieft9w7m.Protocol().deserialize<List<_iwlkxok0.QuestGuess>>(
        jsonSerialization['guesses'],
      ),
      revealedClues: _ieft9w7m.Protocol()
          .deserialize<List<_i4bxki5s.QuestClue>>(
            jsonSerialization['revealedClues'],
          ),
      version: jsonSerialization['version'] as int,
    );
  }

  int sessionId;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  String mysteryTitle;

  String mysteryDescription;

  int participantCount;

  int clueCount;

  int guessesRemaining;

  bool isSolved;

  int? winningParticipantId;

  String? revealedAnswer;

  List<_iwlkxok0.QuestGuess> guesses;

  List<_i4bxki5s.QuestClue> revealedClues;

  int version;

  /// Returns a shallow copy of this [QuestSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestSnapshot copyWith({
    int? sessionId,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    int? participantCount,
    int? clueCount,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    String? revealedAnswer,
    List<_iwlkxok0.QuestGuess>? guesses,
    List<_i4bxki5s.QuestClue>? revealedClues,
    int? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestSnapshot',
      'sessionId': sessionId,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      'participantCount': participantCount,
      'clueCount': clueCount,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      if (revealedAnswer != null) 'revealedAnswer': revealedAnswer,
      'guesses': guesses.toJson(valueToJson: (v) => v.toJson()),
      'revealedClues': revealedClues.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestSnapshot',
      'sessionId': sessionId,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      'participantCount': participantCount,
      'clueCount': clueCount,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      if (revealedAnswer != null) 'revealedAnswer': revealedAnswer,
      'guesses': guesses.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'revealedClues': revealedClues.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'version': version,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestSnapshotImpl extends QuestSnapshot {
  _QuestSnapshotImpl({
    required int sessionId,
    required int roomId,
    required _iscgt8z6.ActivityStatus status,
    required String mysteryTitle,
    required String mysteryDescription,
    required int participantCount,
    required int clueCount,
    required int guessesRemaining,
    required bool isSolved,
    int? winningParticipantId,
    String? revealedAnswer,
    required List<_iwlkxok0.QuestGuess> guesses,
    required List<_i4bxki5s.QuestClue> revealedClues,
    required int version,
  }) : super._(
         sessionId: sessionId,
         roomId: roomId,
         status: status,
         mysteryTitle: mysteryTitle,
         mysteryDescription: mysteryDescription,
         participantCount: participantCount,
         clueCount: clueCount,
         guessesRemaining: guessesRemaining,
         isSolved: isSolved,
         winningParticipantId: winningParticipantId,
         revealedAnswer: revealedAnswer,
         guesses: guesses,
         revealedClues: revealedClues,
         version: version,
       );

  /// Returns a shallow copy of this [QuestSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestSnapshot copyWith({
    int? sessionId,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    int? participantCount,
    int? clueCount,
    int? guessesRemaining,
    bool? isSolved,
    Object? winningParticipantId = _Undefined,
    Object? revealedAnswer = _Undefined,
    List<_iwlkxok0.QuestGuess>? guesses,
    List<_i4bxki5s.QuestClue>? revealedClues,
    int? version,
  }) {
    return QuestSnapshot(
      sessionId: sessionId ?? this.sessionId,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      mysteryTitle: mysteryTitle ?? this.mysteryTitle,
      mysteryDescription: mysteryDescription ?? this.mysteryDescription,
      participantCount: participantCount ?? this.participantCount,
      clueCount: clueCount ?? this.clueCount,
      guessesRemaining: guessesRemaining ?? this.guessesRemaining,
      isSolved: isSolved ?? this.isSolved,
      winningParticipantId: winningParticipantId is int?
          ? winningParticipantId
          : this.winningParticipantId,
      revealedAnswer: revealedAnswer is String?
          ? revealedAnswer
          : this.revealedAnswer,
      guesses: guesses ?? this.guesses.map((e0) => e0.copyWith()).toList(),
      revealedClues:
          revealedClues ??
          this.revealedClues.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
    );
  }
}
