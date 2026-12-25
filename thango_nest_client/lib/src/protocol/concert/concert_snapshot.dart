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
import '../concert/concert_session.dart' as _i7kmmdjn;

abstract class ConcertSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConcertSnapshot._({
    required this.session,
    required this.serverNow,
    required this.recentEvents,
    required this.version,
  });

  factory ConcertSnapshot({
    required _i7kmmdjn.ConcertSession session,
    required DateTime serverNow,
    required List<_iilhn39k.ConcertEvent> recentEvents,
    required int version,
  }) = _ConcertSnapshotImpl;

  factory ConcertSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertSnapshot(
      session: _ieft9w7m.Protocol().deserialize<_i7kmmdjn.ConcertSession>(
        jsonSerialization['session'],
      ),
      serverNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
      recentEvents: _ieft9w7m.Protocol()
          .deserialize<List<_iilhn39k.ConcertEvent>>(
            jsonSerialization['recentEvents'],
          ),
      version: jsonSerialization['version'] as int,
    );
  }

  _i7kmmdjn.ConcertSession session;

  DateTime serverNow;

  List<_iilhn39k.ConcertEvent> recentEvents;

  int version;

  /// Returns a shallow copy of this [ConcertSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConcertSnapshot copyWith({
    _i7kmmdjn.ConcertSession? session,
    DateTime? serverNow,
    List<_iilhn39k.ConcertEvent>? recentEvents,
    int? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertSnapshot',
      'session': session.toJson(),
      'serverNow': serverNow.toJson(),
      'recentEvents': recentEvents.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertSnapshot',
      'session': session.toJsonForProtocol(),
      'serverNow': serverNow.toJson(),
      'recentEvents': recentEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'version': version,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConcertSnapshotImpl extends ConcertSnapshot {
  _ConcertSnapshotImpl({
    required _i7kmmdjn.ConcertSession session,
    required DateTime serverNow,
    required List<_iilhn39k.ConcertEvent> recentEvents,
    required int version,
  }) : super._(
         session: session,
         serverNow: serverNow,
         recentEvents: recentEvents,
         version: version,
       );

  /// Returns a shallow copy of this [ConcertSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConcertSnapshot copyWith({
    _i7kmmdjn.ConcertSession? session,
    DateTime? serverNow,
    List<_iilhn39k.ConcertEvent>? recentEvents,
    int? version,
  }) {
    return ConcertSnapshot(
      session: session ?? this.session.copyWith(),
      serverNow: serverNow ?? this.serverNow,
      recentEvents:
          recentEvents ?? this.recentEvents.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
    );
  }
}
