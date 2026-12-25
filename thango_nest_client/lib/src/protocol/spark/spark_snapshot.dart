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
import '../spark/spark_session.dart' as _imi8dbrt;
import '../spark/spark_transfer.dart' as _ibyuduw3;

abstract class SparkSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SparkSnapshot._({
    required this.session,
    required this.history,
    this.pendingTransfer,
    required this.version,
  });

  factory SparkSnapshot({
    required _imi8dbrt.SparkSession session,
    required List<_ibyuduw3.SparkTransfer> history,
    _ibyuduw3.SparkTransfer? pendingTransfer,
    required int version,
  }) = _SparkSnapshotImpl;

  factory SparkSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return SparkSnapshot(
      session: _ieft9w7m.Protocol().deserialize<_imi8dbrt.SparkSession>(
        jsonSerialization['session'],
      ),
      history: _ieft9w7m.Protocol().deserialize<List<_ibyuduw3.SparkTransfer>>(
        jsonSerialization['history'],
      ),
      pendingTransfer: jsonSerialization['pendingTransfer'] == null
          ? null
          : _ieft9w7m.Protocol().deserialize<_ibyuduw3.SparkTransfer>(
              jsonSerialization['pendingTransfer'],
            ),
      version: jsonSerialization['version'] as int,
    );
  }

  _imi8dbrt.SparkSession session;

  List<_ibyuduw3.SparkTransfer> history;

  _ibyuduw3.SparkTransfer? pendingTransfer;

  int version;

  /// Returns a shallow copy of this [SparkSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SparkSnapshot copyWith({
    _imi8dbrt.SparkSession? session,
    List<_ibyuduw3.SparkTransfer>? history,
    _ibyuduw3.SparkTransfer? pendingTransfer =
        const _UndefinedSparkSnapshot$pendingTransfer(),
    int? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SparkSnapshot',
      'session': session.toJson(),
      'history': history.toJson(valueToJson: (v) => v.toJson()),
      if (pendingTransfer != null) 'pendingTransfer': pendingTransfer?.toJson(),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SparkSnapshot',
      'session': session.toJsonForProtocol(),
      'history': history.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (pendingTransfer != null)
        'pendingTransfer': pendingTransfer?.toJsonForProtocol(),
      'version': version,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedSparkSnapshot$pendingTransfer extends _isc.UndefinedSentinel
    implements _ibyuduw3.SparkTransfer {
  const _UndefinedSparkSnapshot$pendingTransfer();
}

class _SparkSnapshotImpl extends SparkSnapshot {
  _SparkSnapshotImpl({
    required _imi8dbrt.SparkSession session,
    required List<_ibyuduw3.SparkTransfer> history,
    _ibyuduw3.SparkTransfer? pendingTransfer,
    required int version,
  }) : super._(
         session: session,
         history: history,
         pendingTransfer: pendingTransfer,
         version: version,
       );

  /// Returns a shallow copy of this [SparkSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SparkSnapshot copyWith({
    _imi8dbrt.SparkSession? session,
    List<_ibyuduw3.SparkTransfer>? history,
    _ibyuduw3.SparkTransfer? pendingTransfer =
        const _UndefinedSparkSnapshot$pendingTransfer(),
    int? version,
  }) {
    return SparkSnapshot(
      session: session ?? this.session.copyWith(),
      history: history ?? this.history.map((e0) => e0.copyWith()).toList(),
      pendingTransfer: pendingTransfer is _isc.UndefinedSentinel
          ? this.pendingTransfer?.copyWith()
          : pendingTransfer,
      version: version ?? this.version,
    );
  }
}
