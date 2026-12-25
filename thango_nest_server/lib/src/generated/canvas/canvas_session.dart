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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../common/activity_status.dart' as _iscgt8z6;

abstract class CanvasSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['revealEnabled']),
      version: jsonSerialization['version'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = CanvasSessionTable();

  static const db = CanvasSessionRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CanvasSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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

  static CanvasSessionInclude include() {
    return CanvasSessionInclude._();
  }

  static CanvasSessionIncludeList includeList({
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    CanvasSessionInclude? include,
  }) {
    return CanvasSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class CanvasSessionUpdateTable extends _is.UpdateTable<CanvasSessionTable> {
  CanvasSessionUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<_iscgt8z6.ActivityStatus, _iscgt8z6.ActivityStatus> status(
    _iscgt8z6.ActivityStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> promptTitle(String value) => _is.ColumnValue(
    table.promptTitle,
    value,
  );

  _is.ColumnValue<double, double> canvasWidth(double value) => _is.ColumnValue(
    table.canvasWidth,
    value,
  );

  _is.ColumnValue<double, double> canvasHeight(double value) => _is.ColumnValue(
    table.canvasHeight,
    value,
  );

  _is.ColumnValue<int, int> gridCols(int value) => _is.ColumnValue(
    table.gridCols,
    value,
  );

  _is.ColumnValue<int, int> gridRows(int value) => _is.ColumnValue(
    table.gridRows,
    value,
  );

  _is.ColumnValue<bool, bool> revealEnabled(bool value) => _is.ColumnValue(
    table.revealEnabled,
    value,
  );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class CanvasSessionTable extends _is.Table<int?> {
  CanvasSessionTable({super.tableRelation})
    : super(tableName: 'canvas_session') {
    updateTable = CanvasSessionUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    promptTitle = _is.ColumnString(
      'promptTitle',
      this,
      hasDefault: true,
    );
    canvasWidth = _is.ColumnDouble(
      'canvasWidth',
      this,
      hasDefault: true,
    );
    canvasHeight = _is.ColumnDouble(
      'canvasHeight',
      this,
      hasDefault: true,
    );
    gridCols = _is.ColumnInt(
      'gridCols',
      this,
      hasDefault: true,
    );
    gridRows = _is.ColumnInt(
      'gridRows',
      this,
      hasDefault: true,
    );
    revealEnabled = _is.ColumnBool(
      'revealEnabled',
      this,
      hasDefault: true,
    );
    version = _is.ColumnInt(
      'version',
      this,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final CanvasSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_iscgt8z6.ActivityStatus> status;

  late final _is.ColumnString promptTitle;

  late final _is.ColumnDouble canvasWidth;

  late final _is.ColumnDouble canvasHeight;

  late final _is.ColumnInt gridCols;

  late final _is.ColumnInt gridRows;

  late final _is.ColumnBool revealEnabled;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    status,
    promptTitle,
    canvasWidth,
    canvasHeight,
    gridCols,
    gridRows,
    revealEnabled,
    version,
    startedAt,
    endedAt,
  ];
}

class CanvasSessionInclude extends _is.IncludeObject {
  CanvasSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CanvasSession.t;
}

class CanvasSessionIncludeList extends _is.IncludeList {
  CanvasSessionIncludeList._({
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CanvasSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CanvasSession.t;
}

class CanvasSessionRepository {
  const CanvasSessionRepository._();

  /// Returns a list of [CanvasSession]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CanvasSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CanvasSession>(
      where: where?.call(CanvasSession.t),
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CanvasSession]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CanvasSession.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CanvasSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CanvasSession>(
      where: where?.call(CanvasSession.t),
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CanvasSession] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CanvasSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CanvasSession>(
      where: where?.call(CanvasSession.t),
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CanvasSession] by its [id] or null if no such row exists.
  Future<CanvasSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CanvasSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CanvasSession]s in the list and returns the inserted rows.
  ///
  /// The returned [CanvasSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> insert(
    _is.DatabaseSession session,
    List<CanvasSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CanvasSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CanvasSession] and returns the inserted row.
  ///
  /// The returned [CanvasSession] will have its `id` field set.
  Future<CanvasSession> insertRow(
    _is.DatabaseSession session,
    CanvasSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CanvasSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CanvasSession]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CanvasSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> upsert(
    _is.DatabaseSession session,
    List<CanvasSession> rows, {
    required _is.ColumnSelections<CanvasSessionTable> conflictColumns,
    _is.ColumnSelections<CanvasSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CanvasSession>(
      rows,
      conflictColumns: conflictColumns(CanvasSession.t),
      updateColumns: updateColumns?.call(CanvasSession.t),
      updateWhere: updateWhere?.call(CanvasSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CanvasSession] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CanvasSession] will have its `id` field set.
  Future<CanvasSession?> upsertRow(
    _is.DatabaseSession session,
    CanvasSession row, {
    required _is.ColumnSelections<CanvasSessionTable> conflictColumns,
    _is.ColumnSelections<CanvasSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CanvasSession>(
      row,
      conflictColumns: conflictColumns(CanvasSession.t),
      updateColumns: updateColumns?.call(CanvasSession.t),
      updateWhere: updateWhere?.call(CanvasSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> update(
    _is.DatabaseSession session,
    List<CanvasSession> rows, {
    _is.ColumnSelections<CanvasSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CanvasSession>(
      rows,
      columns: columns?.call(CanvasSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CanvasSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CanvasSession> updateRow(
    _is.DatabaseSession session,
    CanvasSession row, {
    _is.ColumnSelections<CanvasSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CanvasSession>(
      row,
      columns: columns?.call(CanvasSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CanvasSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CanvasSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CanvasSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CanvasSession>(
      id,
      columnValues: columnValues(CanvasSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CanvasSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CanvasSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CanvasSession>(
      columnValues: columnValues(CanvasSession.t.updateTable),
      where: where(CanvasSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CanvasSession]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> delete(
    _is.DatabaseSession session,
    List<CanvasSession> rows, {
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CanvasSession>(
      rows,
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CanvasSession].
  Future<CanvasSession> deleteRow(
    _is.DatabaseSession session,
    CanvasSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CanvasSession>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasSessionTable> where,
    _is.OrderByBuilder<CanvasSessionTable>? orderBy,
    _is.OrderByListBuilder<CanvasSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CanvasSession>(
      where: where(CanvasSession.t),
      orderBy: orderBy?.call(CanvasSession.t),
      orderByList: orderByList?.call(CanvasSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CanvasSession>(
      where: where?.call(CanvasSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CanvasSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CanvasSession>(
      where: where(CanvasSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
