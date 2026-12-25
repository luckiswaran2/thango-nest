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

abstract class CanvasAssignment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CanvasAssignment._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.sectionIndex,
    required this.sectionX,
    required this.sectionY,
    required this.sectionWidth,
    required this.sectionHeight,
    bool? isCompleted,
  }) : isCompleted = isCompleted ?? false;

  factory CanvasAssignment({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required double sectionX,
    required double sectionY,
    required double sectionWidth,
    required double sectionHeight,
    bool? isCompleted,
  }) = _CanvasAssignmentImpl;

  factory CanvasAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasAssignment(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      sectionIndex: jsonSerialization['sectionIndex'] as int,
      sectionX: (jsonSerialization['sectionX'] as num).toDouble(),
      sectionY: (jsonSerialization['sectionY'] as num).toDouble(),
      sectionWidth: (jsonSerialization['sectionWidth'] as num).toDouble(),
      sectionHeight: (jsonSerialization['sectionHeight'] as num).toDouble(),
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int participantId;

  int sectionIndex;

  double sectionX;

  double sectionY;

  double sectionWidth;

  double sectionHeight;

  bool isCompleted;

  /// Returns a shallow copy of this [CanvasAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CanvasAssignment copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    double? sectionX,
    double? sectionY,
    double? sectionWidth,
    double? sectionHeight,
    bool? isCompleted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasAssignment',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'sectionX': sectionX,
      'sectionY': sectionY,
      'sectionWidth': sectionWidth,
      'sectionHeight': sectionHeight,
      'isCompleted': isCompleted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasAssignment',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'sectionX': sectionX,
      'sectionY': sectionY,
      'sectionWidth': sectionWidth,
      'sectionHeight': sectionHeight,
      'isCompleted': isCompleted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CanvasAssignmentImpl extends CanvasAssignment {
  _CanvasAssignmentImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required double sectionX,
    required double sectionY,
    required double sectionWidth,
    required double sectionHeight,
    bool? isCompleted,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         sectionIndex: sectionIndex,
         sectionX: sectionX,
         sectionY: sectionY,
         sectionWidth: sectionWidth,
         sectionHeight: sectionHeight,
         isCompleted: isCompleted,
       );

  /// Returns a shallow copy of this [CanvasAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CanvasAssignment copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    double? sectionX,
    double? sectionY,
    double? sectionWidth,
    double? sectionHeight,
    bool? isCompleted,
  }) {
    return CanvasAssignment(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      sectionIndex: sectionIndex ?? this.sectionIndex,
      sectionX: sectionX ?? this.sectionX,
      sectionY: sectionY ?? this.sectionY,
      sectionWidth: sectionWidth ?? this.sectionWidth,
      sectionHeight: sectionHeight ?? this.sectionHeight,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
