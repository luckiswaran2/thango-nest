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

abstract class QuestClue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestClue._({
    this.id,
    required this.sessionId,
    this.assignedParticipantId,
    required this.clueContent,
    required this.clueOrder,
    bool? isRevealed,
  }) : isRevealed = isRevealed ?? false;

  factory QuestClue({
    int? id,
    required int sessionId,
    int? assignedParticipantId,
    required String clueContent,
    required int clueOrder,
    bool? isRevealed,
  }) = _QuestClueImpl;

  factory QuestClue.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestClue(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      assignedParticipantId: jsonSerialization['assignedParticipantId'] as int?,
      clueContent: jsonSerialization['clueContent'] as String,
      clueOrder: jsonSerialization['clueOrder'] as int,
      isRevealed: jsonSerialization['isRevealed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRevealed']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int? assignedParticipantId;

  String clueContent;

  int clueOrder;

  bool isRevealed;

  /// Returns a shallow copy of this [QuestClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestClue copyWith({
    int? id,
    int? sessionId,
    int? assignedParticipantId,
    String? clueContent,
    int? clueOrder,
    bool? isRevealed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestClue',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      if (assignedParticipantId != null)
        'assignedParticipantId': assignedParticipantId,
      'clueContent': clueContent,
      'clueOrder': clueOrder,
      'isRevealed': isRevealed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestClue',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      if (assignedParticipantId != null)
        'assignedParticipantId': assignedParticipantId,
      'clueContent': clueContent,
      'clueOrder': clueOrder,
      'isRevealed': isRevealed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestClueImpl extends QuestClue {
  _QuestClueImpl({
    int? id,
    required int sessionId,
    int? assignedParticipantId,
    required String clueContent,
    required int clueOrder,
    bool? isRevealed,
  }) : super._(
         id: id,
         sessionId: sessionId,
         assignedParticipantId: assignedParticipantId,
         clueContent: clueContent,
         clueOrder: clueOrder,
         isRevealed: isRevealed,
       );

  /// Returns a shallow copy of this [QuestClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestClue copyWith({
    Object? id = _Undefined,
    int? sessionId,
    Object? assignedParticipantId = _Undefined,
    String? clueContent,
    int? clueOrder,
    bool? isRevealed,
  }) {
    return QuestClue(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      assignedParticipantId: assignedParticipantId is int?
          ? assignedParticipantId
          : this.assignedParticipantId,
      clueContent: clueContent ?? this.clueContent,
      clueOrder: clueOrder ?? this.clueOrder,
      isRevealed: isRevealed ?? this.isRevealed,
    );
  }
}
