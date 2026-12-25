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

abstract class ConcertSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConcertSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       activePattern = activePattern ?? 'wave',
       activeColor = activeColor ?? 4294929226,
       secondaryColor = secondaryColor ?? 4294948941,
       intensity = intensity ?? 0.8,
       beatIntervalMs = beatIntervalMs ?? 600,
       startAt = startAt ?? DateTime.now(),
       currentSequence = currentSequence ?? 1,
       version = version ?? 1,
       createdAt = createdAt ?? DateTime.now();

  factory ConcertSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt,
  }) = _ConcertSessionImpl;

  factory ConcertSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      activePattern: jsonSerialization['activePattern'] as String?,
      activeColor: jsonSerialization['activeColor'] as int?,
      secondaryColor: jsonSerialization['secondaryColor'] as int?,
      intensity: (jsonSerialization['intensity'] as num?)?.toDouble(),
      beatIntervalMs: jsonSerialization['beatIntervalMs'] as int?,
      startAt: jsonSerialization['startAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startAt']),
      currentSequence: jsonSerialization['currentSequence'] as int?,
      version: jsonSerialization['version'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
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

  String activePattern;

  int activeColor;

  int secondaryColor;

  double intensity;

  int beatIntervalMs;

  DateTime startAt;

  int currentSequence;

  int version;

  DateTime createdAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [ConcertSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConcertSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'activePattern': activePattern,
      'activeColor': activeColor,
      'secondaryColor': secondaryColor,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
      'startAt': startAt.toJson(),
      'currentSequence': currentSequence,
      'version': version,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'activePattern': activePattern,
      'activeColor': activeColor,
      'secondaryColor': secondaryColor,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
      'startAt': startAt.toJson(),
      'currentSequence': currentSequence,
      'version': version,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConcertSessionImpl extends ConcertSession {
  _ConcertSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         activePattern: activePattern,
         activeColor: activeColor,
         secondaryColor: secondaryColor,
         intensity: intensity,
         beatIntervalMs: beatIntervalMs,
         startAt: startAt,
         currentSequence: currentSequence,
         version: version,
         createdAt: createdAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [ConcertSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConcertSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ConcertSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      activePattern: activePattern ?? this.activePattern,
      activeColor: activeColor ?? this.activeColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      intensity: intensity ?? this.intensity,
      beatIntervalMs: beatIntervalMs ?? this.beatIntervalMs,
      startAt: startAt ?? this.startAt,
      currentSequence: currentSequence ?? this.currentSequence,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
