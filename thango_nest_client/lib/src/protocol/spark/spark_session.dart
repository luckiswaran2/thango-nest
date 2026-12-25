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

abstract class SparkSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SparkSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    this.currentOwnerId,
    this.pendingTransferId,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       transferCount = transferCount ?? 0,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now();

  factory SparkSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    int? currentOwnerId,
    int? pendingTransferId,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _SparkSessionImpl;

  factory SparkSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return SparkSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      currentOwnerId: jsonSerialization['currentOwnerId'] as int?,
      pendingTransferId: jsonSerialization['pendingTransferId'] as int?,
      transferCount: jsonSerialization['transferCount'] as int?,
      version: jsonSerialization['version'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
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

  int? currentOwnerId;

  int? pendingTransferId;

  int transferCount;

  int version;

  DateTime startedAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [SparkSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SparkSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    int? currentOwnerId,
    int? pendingTransferId,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SparkSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      if (currentOwnerId != null) 'currentOwnerId': currentOwnerId,
      if (pendingTransferId != null) 'pendingTransferId': pendingTransferId,
      'transferCount': transferCount,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SparkSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      if (currentOwnerId != null) 'currentOwnerId': currentOwnerId,
      if (pendingTransferId != null) 'pendingTransferId': pendingTransferId,
      'transferCount': transferCount,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SparkSessionImpl extends SparkSession {
  _SparkSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    int? currentOwnerId,
    int? pendingTransferId,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         currentOwnerId: currentOwnerId,
         pendingTransferId: pendingTransferId,
         transferCount: transferCount,
         version: version,
         startedAt: startedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [SparkSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SparkSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    Object? currentOwnerId = _Undefined,
    Object? pendingTransferId = _Undefined,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return SparkSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      currentOwnerId: currentOwnerId is int?
          ? currentOwnerId
          : this.currentOwnerId,
      pendingTransferId: pendingTransferId is int?
          ? pendingTransferId
          : this.pendingTransferId,
      transferCount: transferCount ?? this.transferCount,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
