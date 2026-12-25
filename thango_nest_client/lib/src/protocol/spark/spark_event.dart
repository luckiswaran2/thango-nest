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
import '../spark/spark_snapshot.dart' as _id01xpcx;
import '../spark/spark_transfer.dart' as _ibyuduw3;

abstract class SparkEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SparkEvent._({
    required this.eventType,
    required this.sessionId,
    required this.version,
    required this.timestamp,
    this.snapshot,
    this.transfer,
  });

  factory SparkEvent({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _id01xpcx.SparkSnapshot? snapshot,
    _ibyuduw3.SparkTransfer? transfer,
  }) = _SparkEventImpl;

  factory SparkEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return SparkEvent(
      eventType: jsonSerialization['eventType'] as String,
      sessionId: jsonSerialization['sessionId'] as int,
      version: jsonSerialization['version'] as int,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_id01xpcx.SparkSnapshot>(
              jsonSerialization['snapshot'],
            ),
      transfer: jsonSerialization['transfer'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_ibyuduw3.SparkTransfer>(
              jsonSerialization['transfer'],
            ),
    );
  }

  String eventType;

  int sessionId;

  int version;

  DateTime timestamp;

  _id01xpcx.SparkSnapshot? snapshot;

  _ibyuduw3.SparkTransfer? transfer;

  /// Returns a shallow copy of this [SparkEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SparkEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _id01xpcx.SparkSnapshot? snapshot = const _UndefinedSparkEvent$snapshot(),
    _ibyuduw3.SparkTransfer? transfer = const _UndefinedSparkEvent$transfer(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SparkEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
      if (transfer != null) 'transfer': transfer?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SparkEvent',
      'eventType': eventType,
      'sessionId': sessionId,
      'version': version,
      'timestamp': timestamp.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJsonForProtocol(),
      if (transfer != null) 'transfer': transfer?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedSparkEvent$snapshot extends _isc.UndefinedSentinel
    implements _id01xpcx.SparkSnapshot {
  const _UndefinedSparkEvent$snapshot();
}

class _UndefinedSparkEvent$transfer extends _isc.UndefinedSentinel
    implements _ibyuduw3.SparkTransfer {
  const _UndefinedSparkEvent$transfer();
}

class _SparkEventImpl extends SparkEvent {
  _SparkEventImpl({
    required String eventType,
    required int sessionId,
    required int version,
    required DateTime timestamp,
    _id01xpcx.SparkSnapshot? snapshot,
    _ibyuduw3.SparkTransfer? transfer,
  }) : super._(
         eventType: eventType,
         sessionId: sessionId,
         version: version,
         timestamp: timestamp,
         snapshot: snapshot,
         transfer: transfer,
       );

  /// Returns a shallow copy of this [SparkEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SparkEvent copyWith({
    String? eventType,
    int? sessionId,
    int? version,
    DateTime? timestamp,
    _id01xpcx.SparkSnapshot? snapshot = const _UndefinedSparkEvent$snapshot(),
    _ibyuduw3.SparkTransfer? transfer = const _UndefinedSparkEvent$transfer(),
  }) {
    return SparkEvent(
      eventType: eventType ?? this.eventType,
      sessionId: sessionId ?? this.sessionId,
      version: version ?? this.version,
      timestamp: timestamp ?? this.timestamp,
      snapshot: snapshot is _isc.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      transfer: transfer is _isc.UndefinedSentinel
          ? this.transfer?.copyWith()
          : transfer,
    );
  }
}
