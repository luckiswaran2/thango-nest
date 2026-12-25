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

abstract class CanvasSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CanvasSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    String? promptTitle,
    double? canvasWidth,
    double? canvasHeight,
    int? gridCols,
    int? gridRows,
    bool? revealEnabled,
    int? version,
    DateTime? startedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       promptTitle = promptTitle ?? 'Shared Masterpiece',
       canvasWidth = canvasWidth ?? 1000.0,
       canvasHeight = canvasHeight ?? 1000.0,
       gridCols = gridCols ?? 2,
       gridRows = gridRows ?? 2,
       revealEnabled = revealEnabled ?? false,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now();

  factory CanvasSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? promptTitle,
    double? canvasWidth,
    double? canvasHeight,
    int? gridCols,
    int? gridRows,
    bool? revealEnabled,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _CanvasSessionImpl;

  factory CanvasSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      promptTitle: jsonSerialization['promptTitle'] as String?,
      canvasWidth: (jsonSerialization['canvasWidth'] as num?)?.toDouble(),
      canvasHeight: (jsonSerialization['canvasHeight'] as num?)?.toDouble(),
      gridCols: jsonSerialization['gridCols'] as int?,
      gridRows: jsonSerialization['gridRows'] as int?,
      revealEnabled: jsonSerialization['revealEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['revealEnabled']),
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

  String promptTitle;

  double canvasWidth;

  double canvasHeight;

  int gridCols;

  int gridRows;

  bool revealEnabled;

  int version;

  DateTime startedAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [CanvasSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CanvasSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? promptTitle,
    double? canvasWidth,
    double? canvasHeight,
    int? gridCols,
    int? gridRows,
    bool? revealEnabled,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'promptTitle': promptTitle,
      'canvasWidth': canvasWidth,
      'canvasHeight': canvasHeight,
      'gridCols': gridCols,
      'gridRows': gridRows,
      'revealEnabled': revealEnabled,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'promptTitle': promptTitle,
      'canvasWidth': canvasWidth,
      'canvasHeight': canvasHeight,
      'gridCols': gridCols,
      'gridRows': gridRows,
      'revealEnabled': revealEnabled,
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

class _CanvasSessionImpl extends CanvasSession {
  _CanvasSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? promptTitle,
    double? canvasWidth,
    double? canvasHeight,
    int? gridCols,
    int? gridRows,
    bool? revealEnabled,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         promptTitle: promptTitle,
         canvasWidth: canvasWidth,
         canvasHeight: canvasHeight,
         gridCols: gridCols,
         gridRows: gridRows,
         revealEnabled: revealEnabled,
         version: version,
         startedAt: startedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [CanvasSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CanvasSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? promptTitle,
    double? canvasWidth,
    double? canvasHeight,
    int? gridCols,
    int? gridRows,
    bool? revealEnabled,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return CanvasSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      promptTitle: promptTitle ?? this.promptTitle,
      canvasWidth: canvasWidth ?? this.canvasWidth,
      canvasHeight: canvasHeight ?? this.canvasHeight,
      gridCols: gridCols ?? this.gridCols,
      gridRows: gridRows ?? this.gridRows,
      revealEnabled: revealEnabled ?? this.revealEnabled,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
