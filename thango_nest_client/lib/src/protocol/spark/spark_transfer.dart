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

abstract class SparkTransfer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SparkTransfer._({
    this.id,
    required this.sessionId,
    required this.fromParticipantId,
    required this.toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    this.resolvedAt,
  }) : transferStatus = transferStatus ?? 'pending',
       edgeDirection = edgeDirection ?? 'right',
       createdAt = createdAt ?? DateTime.now();

  factory SparkTransfer({
    int? id,
    required int sessionId,
    required int fromParticipantId,
    required int toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _SparkTransferImpl;

  factory SparkTransfer.fromJson(Map<String, dynamic> jsonSerialization) {
    return SparkTransfer(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      fromParticipantId: jsonSerialization['fromParticipantId'] as int,
      toParticipantId: jsonSerialization['toParticipantId'] as int,
      transferStatus: jsonSerialization['transferStatus'] as String?,
      edgeDirection: jsonSerialization['edgeDirection'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  int fromParticipantId;

  int toParticipantId;

  String transferStatus;

  String edgeDirection;

  DateTime createdAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [SparkTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SparkTransfer copyWith({
    int? id,
    int? sessionId,
    int? fromParticipantId,
    int? toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SparkTransfer',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'fromParticipantId': fromParticipantId,
      'toParticipantId': toParticipantId,
      'transferStatus': transferStatus,
      'edgeDirection': edgeDirection,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SparkTransfer',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'fromParticipantId': fromParticipantId,
      'toParticipantId': toParticipantId,
      'transferStatus': transferStatus,
      'edgeDirection': edgeDirection,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SparkTransferImpl extends SparkTransfer {
  _SparkTransferImpl({
    int? id,
    required int sessionId,
    required int fromParticipantId,
    required int toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         fromParticipantId: fromParticipantId,
         toParticipantId: toParticipantId,
         transferStatus: transferStatus,
         edgeDirection: edgeDirection,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [SparkTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SparkTransfer copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? fromParticipantId,
    int? toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return SparkTransfer(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      fromParticipantId: fromParticipantId ?? this.fromParticipantId,
      toParticipantId: toParticipantId ?? this.toParticipantId,
      transferStatus: transferStatus ?? this.transferStatus,
      edgeDirection: edgeDirection ?? this.edgeDirection,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
