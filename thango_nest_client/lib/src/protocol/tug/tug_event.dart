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
import '../tug/tug_snapshot.dart' as _ig11v7vt;

abstract class TugEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TugEvent._({
    required this.eventType,
    required this.sessionId,
    required this.version,
    required this.timestamp,
    this.snapshot,
  });

  factory TugEvent({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _ig11v7vt.TugSnapshot? snapshot,
  }) = _TugEventImpl;

  factory TugEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugEvent(
      eventType: jsonSerialization['eventType'] as String,
      sessionId: jsonSerialization['sessionId'] as int,
      version: jsonSerialization['version'] as int,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_ig11v7vt.TugSnapshot>(
              jsonSerialization['snapshot'],
            ),
    );
  }

  String eventType;

  int sessionId;

  int version;

  DateTime timestamp;

  _ig11v7vt.TugSnapshot? snapshot;

  /// Returns a shallow copy of this [TugEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TugEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _ig11v7vt.TugSnapshot? snapshot = const _UndefinedTugEvent$snapshot(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedTugEvent$snapshot extends _isc.UndefinedSentinel
    implements _ig11v7vt.TugSnapshot {
  const _UndefinedTugEvent$snapshot();
}

class _TugEventImpl extends TugEvent {
  _TugEventImpl({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _ig11v7vt.TugSnapshot? snapshot,
  }) : super._(
         eventType: eventType,
         sessionId: sessionId,
         version: version,
         timestamp: timestamp,
         snapshot: snapshot,
       );

  /// Returns a shallow copy of this [TugEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TugEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _ig11v7vt.TugSnapshot? snapshot = const _UndefinedTugEvent$snapshot(),
  }) {
    return TugEvent(
      eventType: eventType ?? this.eventType,
      sessionId: sessionId ?? this.sessionId,
      version: version ?? this.version,
      timestamp: timestamp ?? this.timestamp,
      snapshot: snapshot is _isc.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
    );
  }
}
