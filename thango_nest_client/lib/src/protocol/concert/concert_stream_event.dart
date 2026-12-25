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
import '../concert/concert_event.dart' as _iilhn39k;
import '../concert/concert_snapshot.dart' as _iwpw74ov;

abstract class ConcertStreamEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConcertStreamEvent._({
    required this.eventType,
    required this.sessionId,
    required this.version,
    required this.serverNow,
    this.snapshot,
    this.event,
  });

  factory ConcertStreamEvent({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime serverNow,
    _iwpw74ov.ConcertSnapshot? snapshot,
    _iilhn39k.ConcertEvent? event,
  }) = _ConcertStreamEventImpl;

  factory ConcertStreamEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertStreamEvent(
      eventType: jsonSerialization['eventType'] as String,
      sessionId: jsonSerialization['sessionId'] as int,
      version: jsonSerialization['version'] as int,
      serverNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_iwpw74ov.ConcertSnapshot>(
              jsonSerialization['snapshot'],
            ),
      event: jsonSerialization['event'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_iilhn39k.ConcertEvent>(
              jsonSerialization['event'],
            ),
    );
  }

  String eventType;

  int sessionId;

  int version;

  DateTime serverNow;

  _iwpw74ov.ConcertSnapshot? snapshot;

  _iilhn39k.ConcertEvent? event;

  /// Returns a shallow copy of this [ConcertStreamEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConcertStreamEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? serverNow,
    _iwpw74ov.ConcertSnapshot? snapshot =
        const _UndefinedConcertStreamEvent$snapshot(),
    _iilhn39k.ConcertEvent? event = const _UndefinedConcertStreamEvent$event(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertStreamEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'serverNow': serverNow.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
      if (event != null) 'event': event?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertStreamEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'serverNow': serverNow.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
      if (event != null) 'event': event?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedConcertStreamEvent$snapshot extends _isc.UndefinedSentinel
    implements _iwpw74ov.ConcertSnapshot {
  const _UndefinedConcertStreamEvent$snapshot();
}

class _UndefinedConcertStreamEvent$event extends _isc.UndefinedSentinel
    implements _iilhn39k.ConcertEvent {
  const _UndefinedConcertStreamEvent$event();
}

class _ConcertStreamEventImpl extends ConcertStreamEvent {
  _ConcertStreamEventImpl({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime serverNow,
    _iwpw74ov.ConcertSnapshot? snapshot,
    _iilhn39k.ConcertEvent? event,
  }) : super._(
         eventType: eventType,
         sessionId: sessionId,
         version: version,
         serverNow: serverNow,
         snapshot: snapshot,
         event: event,
       );

  /// Returns a shallow copy of this [ConcertStreamEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConcertStreamEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? serverNow,
    _iwpw74ov.ConcertSnapshot? snapshot =
        const _UndefinedConcertStreamEvent$snapshot(),
    _iilhn39k.ConcertEvent? event = const _UndefinedConcertStreamEvent$event(),
  }) {
    return ConcertStreamEvent(
      eventType: eventType ?? this.eventType,
      sessionId: sessionId ?? this.sessionId,
      version: version ?? this.version,
      serverNow: serverNow ?? this.serverNow,
      snapshot: snapshot is _isc.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
    );
  }
}
