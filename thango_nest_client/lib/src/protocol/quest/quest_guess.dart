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

abstract class QuestGuess
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestGuess._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.submittedAnswer,
    required this.isCorrect,
    DateTime? submittedAt,
  }) : submittedAt = submittedAt ?? DateTime.now();

  factory QuestGuess({
    int? id,
    required int sessionId,
    required int participantId,
    required String submittedAnswer,
    required bool isCorrect,
    DateTime? submittedAt,
  }) = _QuestGuessImpl;

  factory QuestGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestGuess(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      submittedAnswer: jsonSerialization['submittedAnswer'] as String,
      isCorrect: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrect'],
      ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int participantId;

  String submittedAnswer;

  bool isCorrect;

  DateTime submittedAt;

  /// Returns a shallow copy of this [QuestGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestGuess copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? submittedAnswer,
    bool? isCorrect,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestGuess',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'submittedAnswer': submittedAnswer,
      'isCorrect': isCorrect,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestGuess',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'submittedAnswer': submittedAnswer,
      'isCorrect': isCorrect,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestGuessImpl extends QuestGuess {
  _QuestGuessImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String submittedAnswer,
    required bool isCorrect,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         submittedAnswer: submittedAnswer,
         isCorrect: isCorrect,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [QuestGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestGuess copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? submittedAnswer,
    bool? isCorrect,
    DateTime? submittedAt,
  }) {
    return QuestGuess(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      submittedAnswer: submittedAnswer ?? this.submittedAnswer,
      isCorrect: isCorrect ?? this.isCorrect,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
