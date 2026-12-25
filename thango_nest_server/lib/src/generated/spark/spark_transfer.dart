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

abstract class SparkTransfer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = SparkTransferTable();

  static const db = SparkTransferRepository._();

  @override
  int? id;

  int sessionId;

  int fromParticipantId;

  int toParticipantId;

  String transferStatus;

  String edgeDirection;

  DateTime createdAt;

  DateTime? resolvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SparkTransfer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SparkTransfer copyWith({
    int? id,
    int? sessionId,
    int? fromParticipantId,
    int? toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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

  static SparkTransferInclude include() {
    return SparkTransferInclude._();
  }

  static SparkTransferIncludeList includeList({
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    SparkTransferInclude? include,
  }) {
    return SparkTransferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  SparkTransfer copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? fromParticipantId,
    int? toParticipantId,
    String? transferStatus,
    String? edgeDirection,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return SparkTransfer(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      fromParticipantId: fromParticipantId ?? this.fromParticipantId,
      toParticipantId: toParticipantId ?? this.toParticipantId,
      transferStatus: transferStatus ?? this.transferStatus,
      edgeDirection: edgeDirection ?? this.edgeDirection,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class SparkTransferUpdateTable extends _is.UpdateTable<SparkTransferTable> {
  SparkTransferUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<int, int> fromParticipantId(int value) => _is.ColumnValue(
    table.fromParticipantId,
    value,
  );

  _is.ColumnValue<int, int> toParticipantId(int value) => _is.ColumnValue(
    table.toParticipantId,
    value,
  );

  _is.ColumnValue<String, String> transferStatus(String value) =>
      _is.ColumnValue(
        table.transferStatus,
        value,
      );

  _is.ColumnValue<String, String> edgeDirection(String value) =>
      _is.ColumnValue(
        table.edgeDirection,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class SparkTransferTable extends _is.Table<int?> {
  SparkTransferTable({super.tableRelation})
    : super(tableName: 'spark_transfer') {
    updateTable = SparkTransferUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    fromParticipantId = _is.ColumnInt(
      'fromParticipantId',
      this,
    );
    toParticipantId = _is.ColumnInt(
      'toParticipantId',
      this,
    );
    transferStatus = _is.ColumnString(
      'transferStatus',
      this,
      hasDefault: true,
    );
    edgeDirection = _is.ColumnString(
      'edgeDirection',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final SparkTransferUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt fromParticipantId;

  late final _is.ColumnInt toParticipantId;

  late final _is.ColumnString transferStatus;

  late final _is.ColumnString edgeDirection;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    fromParticipantId,
    toParticipantId,
    transferStatus,
    edgeDirection,
    createdAt,
    resolvedAt,
  ];
}

class SparkTransferInclude extends _is.IncludeObject {
  SparkTransferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SparkTransfer.t;
}

class SparkTransferIncludeList extends _is.IncludeList {
  SparkTransferIncludeList._({
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SparkTransfer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SparkTransfer.t;
}

class SparkTransferRepository {
  const SparkTransferRepository._();

  /// Returns a list of [SparkTransfer]s matching the given query parameters.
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
  Future<List<SparkTransfer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SparkTransfer>(
      where: where?.call(SparkTransfer.t),
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SparkTransfer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SparkTransfer.t`.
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
  _ida.Stream<List<SparkTransfer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SparkTransfer>(
      where: where?.call(SparkTransfer.t),
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SparkTransfer] matching the given query parameters.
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
  Future<SparkTransfer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    int? offset,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SparkTransfer>(
      where: where?.call(SparkTransfer.t),
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SparkTransfer] by its [id] or null if no such row exists.
  Future<SparkTransfer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SparkTransfer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SparkTransfer]s in the list and returns the inserted rows.
  ///
  /// The returned [SparkTransfer]s will have their `id` fields set.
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
  Future<List<SparkTransfer>> insert(
    _is.DatabaseSession session,
    List<SparkTransfer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SparkTransfer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SparkTransfer] and returns the inserted row.
  ///
  /// The returned [SparkTransfer] will have its `id` field set.
  Future<SparkTransfer> insertRow(
    _is.DatabaseSession session,
    SparkTransfer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SparkTransfer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SparkTransfer]s in the list and returns the resulting rows.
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
  /// The returned [SparkTransfer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkTransfer>> upsert(
    _is.DatabaseSession session,
    List<SparkTransfer> rows, {
    required _is.ColumnSelections<SparkTransferTable> conflictColumns,
    _is.ColumnSelections<SparkTransferTable>? updateColumns,
    _is.WhereExpressionBuilder<SparkTransferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SparkTransfer>(
      rows,
      conflictColumns: conflictColumns(SparkTransfer.t),
      updateColumns: updateColumns?.call(SparkTransfer.t),
      updateWhere: updateWhere?.call(SparkTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SparkTransfer] and returns the resulting row.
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
  /// The returned [SparkTransfer] will have its `id` field set.
  Future<SparkTransfer?> upsertRow(
    _is.DatabaseSession session,
    SparkTransfer row, {
    required _is.ColumnSelections<SparkTransferTable> conflictColumns,
    _is.ColumnSelections<SparkTransferTable>? updateColumns,
    _is.WhereExpressionBuilder<SparkTransferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SparkTransfer>(
      row,
      conflictColumns: conflictColumns(SparkTransfer.t),
      updateColumns: updateColumns?.call(SparkTransfer.t),
      updateWhere: updateWhere?.call(SparkTransfer.t),
      transaction: transaction,
    );
  }

  /// Updates all [SparkTransfer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkTransfer>> update(
    _is.DatabaseSession session,
    List<SparkTransfer> rows, {
    _is.ColumnSelections<SparkTransferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SparkTransfer>(
      rows,
      columns: columns?.call(SparkTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SparkTransfer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SparkTransfer> updateRow(
    _is.DatabaseSession session,
    SparkTransfer row, {
    _is.ColumnSelections<SparkTransferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SparkTransfer>(
      row,
      columns: columns?.call(SparkTransfer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SparkTransfer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SparkTransfer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SparkTransferUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SparkTransfer>(
      id,
      columnValues: columnValues(SparkTransfer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SparkTransfer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkTransfer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SparkTransferUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SparkTransferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SparkTransfer>(
      columnValues: columnValues(SparkTransfer.t.updateTable),
      where: where(SparkTransfer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SparkTransfer]s in the list and returns the deleted rows.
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
  Future<List<SparkTransfer>> delete(
    _is.DatabaseSession session,
    List<SparkTransfer> rows, {
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SparkTransfer>(
      rows,
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SparkTransfer].
  Future<SparkTransfer> deleteRow(
    _is.DatabaseSession session,
    SparkTransfer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SparkTransfer>(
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
  Future<List<SparkTransfer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SparkTransferTable> where,
    _is.OrderByBuilder<SparkTransferTable>? orderBy,
    _is.OrderByListBuilder<SparkTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SparkTransfer>(
      where: where(SparkTransfer.t),
      orderBy: orderBy?.call(SparkTransfer.t),
      orderByList: orderByList?.call(SparkTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkTransferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SparkTransfer>(
      where: where?.call(SparkTransfer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SparkTransfer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SparkTransferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SparkTransfer>(
      where: where(SparkTransfer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
