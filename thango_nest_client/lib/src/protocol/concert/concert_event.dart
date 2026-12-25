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

abstract class ConcertEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConcertEvent._({
    this.id,
    required this.sessionId,
    required this.eventType,
    required this.eventPayload,
    required this.scheduledAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ConcertEvent({
    int? id,
    required int sessionId,
    required String eventType,
    required String eventPayload,
    required DateTime scheduledAt,
    DateTime? createdAt,
  }) = _ConcertEventImpl;

  factory ConcertEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertEvent(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      eventPayload: jsonSerialization['eventPayload'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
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

  String eventType;

  String eventPayload;

  DateTime scheduledAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [ConcertEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConcertEvent copyWith({
    int? id,
    int? sessionId,
    String? eventType,
    String? eventPayload,
    DateTime? scheduledAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertEvent',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'eventType': eventType,
      'eventPayload': eventPayload,
      'scheduledAt': scheduledAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertEvent',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'eventType': eventType,
      'eventPayload': eventPayload,
      'scheduledAt': scheduledAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConcertEventImpl extends ConcertEvent {
  _ConcertEventImpl({
    int? id,
    required int sessionId,
    required String eventType,
    required String eventPayload,
    required DateTime scheduledAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         eventType: eventType,
         eventPayload: eventPayload,
         scheduledAt: scheduledAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConcertEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConcertEvent copyWith({
    Object? id = _Undefined,
    int? sessionId,
    String? eventType,
    String? eventPayload,
    DateTime? scheduledAt,
    DateTime? createdAt,
  }) {
    return ConcertEvent(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      eventPayload: eventPayload ?? this.eventPayload,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
