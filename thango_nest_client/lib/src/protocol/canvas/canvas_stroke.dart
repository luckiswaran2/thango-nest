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

abstract class CanvasStroke
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CanvasStroke._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.sectionIndex,
    required this.pointsJson,
    required this.strokeColor,
    required this.strokeWidth,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CanvasStroke({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
    DateTime? createdAt,
  }) = _CanvasStrokeImpl;

  factory CanvasStroke.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasStroke(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      sectionIndex: jsonSerialization['sectionIndex'] as int,
      pointsJson: jsonSerialization['pointsJson'] as String,
      strokeColor: jsonSerialization['strokeColor'] as int,
      strokeWidth: (jsonSerialization['strokeWidth'] as num).toDouble(),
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

  int sectionIndex;

  String pointsJson;

  int strokeColor;

  double strokeWidth;

  DateTime createdAt;

  /// Returns a shallow copy of this [CanvasStroke]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CanvasStroke copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    String? pointsJson,
    int? strokeColor,
    double? strokeWidth,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasStroke',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'pointsJson': pointsJson,
      'strokeColor': strokeColor,
      'strokeWidth': strokeWidth,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasStroke',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'pointsJson': pointsJson,
      'strokeColor': strokeColor,
      'strokeWidth': strokeWidth,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CanvasStrokeImpl extends CanvasStroke {
  _CanvasStrokeImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         sectionIndex: sectionIndex,
         pointsJson: pointsJson,
         strokeColor: strokeColor,
         strokeWidth: strokeWidth,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CanvasStroke]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CanvasStroke copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    String? pointsJson,
    int? strokeColor,
    double? strokeWidth,
    DateTime? createdAt,
  }) {
    return CanvasStroke(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      sectionIndex: sectionIndex ?? this.sectionIndex,
      pointsJson: pointsJson ?? this.pointsJson,
      strokeColor: strokeColor ?? this.strokeColor,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
