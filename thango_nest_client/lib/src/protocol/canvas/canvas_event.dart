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
import '../canvas/canvas_assignment.dart' as _ixputdot;
import '../canvas/canvas_snapshot.dart' as _icg7a114;
import '../canvas/canvas_stroke.dart' as _i9mcsp4j;

abstract class CanvasEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CanvasEvent._({
    required this.eventType,
    required this.sessionId,
    required this.version,
    required this.timestamp,
    this.stroke,
    this.assignment,
    this.snapshot,
  });

  factory CanvasEvent({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _i9mcsp4j.CanvasStroke? stroke,
    _ixputdot.CanvasAssignment? assignment,
    _icg7a114.CanvasSnapshot? snapshot,
  }) = _CanvasEventImpl;

  factory CanvasEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasEvent(
      eventType: jsonSerialization['eventType'] as String,
      sessionId: jsonSerialization['sessionId'] as int,
      version: jsonSerialization['version'] as int,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      stroke: jsonSerialization['stroke'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_i9mcsp4j.CanvasStroke>(
              jsonSerialization['stroke'],
            ),
      assignment: jsonSerialization['assignment'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_ixputdot.CanvasAssignment>(
              jsonSerialization['assignment'],
            ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_icg7a114.CanvasSnapshot>(
              jsonSerialization['snapshot'],
            ),
    );
  }

  String eventType;

  int sessionId;

  int version;

  DateTime timestamp;

  _i9mcsp4j.CanvasStroke? stroke;

  _ixputdot.CanvasAssignment? assignment;

  _icg7a114.CanvasSnapshot? snapshot;

  /// Returns a shallow copy of this [CanvasEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CanvasEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _i9mcsp4j.CanvasStroke? stroke = const _UndefinedCanvasEvent$stroke(),
    _ixputdot.CanvasAssignment? assignment =
        const _UndefinedCanvasEvent$assignment(),
    _icg7a114.CanvasSnapshot? snapshot = const _UndefinedCanvasEvent$snapshot(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (stroke != null) 'stroke': stroke?.toJson(),
      if (assignment != null) 'assignment': assignment?.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (stroke != null) 'stroke': stroke?.toJsonForProtocol(),
      if (assignment != null) 'assignment': assignment?.toJsonForProtocol(),
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCanvasEvent$stroke extends _isc.UndefinedSentinel
    implements _i9mcsp4j.CanvasStroke {
  const _UndefinedCanvasEvent$stroke();
}

class _UndefinedCanvasEvent$assignment extends _isc.UndefinedSentinel
    implements _ixputdot.CanvasAssignment {
  const _UndefinedCanvasEvent$assignment();
}

class _UndefinedCanvasEvent$snapshot extends _isc.UndefinedSentinel
    implements _icg7a114.CanvasSnapshot {
  const _UndefinedCanvasEvent$snapshot();
}

class _CanvasEventImpl extends CanvasEvent {
  _CanvasEventImpl({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _i9mcsp4j.CanvasStroke? stroke,
    _ixputdot.CanvasAssignment? assignment,
    _icg7a114.CanvasSnapshot? snapshot,
  }) : super._(
         eventType: eventType,
         sessionId: sessionId,
         version: version,
         timestamp: timestamp,
         stroke: stroke,
         assignment: assignment,
         snapshot: snapshot,
       );

  /// Returns a shallow copy of this [CanvasEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CanvasEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _i9mcsp4j.CanvasStroke? stroke = const _UndefinedCanvasEvent$stroke(),
    _ixputdot.CanvasAssignment? assignment =
        const _UndefinedCanvasEvent$assignment(),
    _icg7a114.CanvasSnapshot? snapshot = const _UndefinedCanvasEvent$snapshot(),
  }) {
    return CanvasEvent(
      eventType: eventType ?? this.eventType,
      sessionId: sessionId ?? this.sessionId,
      version: version ?? this.version,
      timestamp: timestamp ?? this.timestamp,
      stroke: stroke is _isc.UndefinedSentinel
          ? this.stroke?.copyWith()
          : stroke,
      assignment: assignment is _isc.UndefinedSentinel
          ? this.assignment?.copyWith()
          : assignment,
      snapshot: snapshot is _isc.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
    );
  }
}
