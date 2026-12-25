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

abstract class TugInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TugInput._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.team,
    required this.inputStrength,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TugInput({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    required double inputStrength,
    DateTime? createdAt,
  }) = _TugInputImpl;

  factory TugInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugInput(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      team: jsonSerialization['team'] as String,
      inputStrength: (jsonSerialization['inputStrength'] as num).toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int participantId;

  String team;

  double inputStrength;

  DateTime createdAt;

  /// Returns a shallow copy of this [TugInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TugInput copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? team,
    double? inputStrength,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugInput',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'inputStrength': inputStrength,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugInput',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'inputStrength': inputStrength,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugInputImpl extends TugInput {
  _TugInputImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    required double inputStrength,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         team: team,
         inputStrength: inputStrength,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TugInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TugInput copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? team,
    double? inputStrength,
    DateTime? createdAt,
  }) {
    return TugInput(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      team: team ?? this.team,
      inputStrength: inputStrength ?? this.inputStrength,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
