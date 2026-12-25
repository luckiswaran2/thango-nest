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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:thango_nest_server/src/generated/protocol.dart' as _ib1vjq76;
import '../concert/concert_event.dart' as _iilhn39k;
import '../concert/concert_snapshot.dart' as _iwpw74ov;

abstract class ConcertStreamEvent
    implements _is.SerializableModel, _is.ProtocolSerialization {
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
      serverNow: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ib1vjq76.Protocol().deserialize<_iwpw74ov.ConcertSnapshot>(
              jsonSerialization['snapshot'],
            ),
      event: jsonSerialization['event'] == null
          ? null
          : _ib1vjq76.Protocol().deserialize<_iilhn39k.ConcertEvent>(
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
  @_is.useResult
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
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedConcertStreamEvent$snapshot extends _is.UndefinedSentinel
    implements _iwpw74ov.ConcertSnapshot {
  const _UndefinedConcertStreamEvent$snapshot();
}

class _UndefinedConcertStreamEvent$event extends _is.UndefinedSentinel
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
  @_is.useResult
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
      snapshot: snapshot is _is.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      event: event is _is.UndefinedSentinel ? this.event?.copyWith() : event,
    );
  }
}
