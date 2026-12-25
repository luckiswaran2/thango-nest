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

abstract class SparkSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = SparkSessionTable();

  static const db = SparkSessionRepository._();

  @override
  int? id;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  int? currentOwnerId;

  int? pendingTransferId;

  int transferCount;

  int version;

  DateTime startedAt;

  DateTime? endedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SparkSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SparkSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    int? currentOwnerId,
    int? pendingTransferId,
    int? transferCount,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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

  static SparkSessionInclude include() {
    return SparkSessionInclude._();
  }

  static SparkSessionIncludeList includeList({
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    SparkSessionInclude? include,
  }) {
    return SparkSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class SparkSessionUpdateTable extends _is.UpdateTable<SparkSessionTable> {
  SparkSessionUpdateTable(super.table);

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

  _is.ColumnValue<int, int> currentOwnerId(int? value) => _is.ColumnValue(
    table.currentOwnerId,
    value,
  );

  _is.ColumnValue<int, int> pendingTransferId(int? value) => _is.ColumnValue(
    table.pendingTransferId,
    value,
  );

  _is.ColumnValue<int, int> transferCount(int value) => _is.ColumnValue(
    table.transferCount,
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

class SparkSessionTable extends _is.Table<int?> {
  SparkSessionTable({super.tableRelation}) : super(tableName: 'spark_session') {
    updateTable = SparkSessionUpdateTable(this);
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
    currentOwnerId = _is.ColumnInt(
      'currentOwnerId',
      this,
    );
    pendingTransferId = _is.ColumnInt(
      'pendingTransferId',
      this,
    );
    transferCount = _is.ColumnInt(
      'transferCount',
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

  late final SparkSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_iscgt8z6.ActivityStatus> status;

  late final _is.ColumnInt currentOwnerId;

  late final _is.ColumnInt pendingTransferId;

  late final _is.ColumnInt transferCount;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    status,
    currentOwnerId,
    pendingTransferId,
    transferCount,
    version,
    startedAt,
    endedAt,
  ];
}

class SparkSessionInclude extends _is.IncludeObject {
  SparkSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SparkSession.t;
}

class SparkSessionIncludeList extends _is.IncludeList {
  SparkSessionIncludeList._({
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SparkSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SparkSession.t;
}

class SparkSessionRepository {
  const SparkSessionRepository._();

  /// Returns a list of [SparkSession]s matching the given query parameters.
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
  Future<List<SparkSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SparkSession>(
      where: where?.call(SparkSession.t),
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SparkSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SparkSession.t`.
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
  _ida.Stream<List<SparkSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SparkSession>(
      where: where?.call(SparkSession.t),
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SparkSession] matching the given query parameters.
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
  Future<SparkSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SparkSession>(
      where: where?.call(SparkSession.t),
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SparkSession] by its [id] or null if no such row exists.
  Future<SparkSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SparkSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SparkSession]s in the list and returns the inserted rows.
  ///
  /// The returned [SparkSession]s will have their `id` fields set.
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
  Future<List<SparkSession>> insert(
    _is.DatabaseSession session,
    List<SparkSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SparkSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SparkSession] and returns the inserted row.
  ///
  /// The returned [SparkSession] will have its `id` field set.
  Future<SparkSession> insertRow(
    _is.DatabaseSession session,
    SparkSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SparkSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SparkSession]s in the list and returns the resulting rows.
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
  /// The returned [SparkSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkSession>> upsert(
    _is.DatabaseSession session,
    List<SparkSession> rows, {
    required _is.ColumnSelections<SparkSessionTable> conflictColumns,
    _is.ColumnSelections<SparkSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<SparkSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SparkSession>(
      rows,
      conflictColumns: conflictColumns(SparkSession.t),
      updateColumns: updateColumns?.call(SparkSession.t),
      updateWhere: updateWhere?.call(SparkSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SparkSession] and returns the resulting row.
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
  /// The returned [SparkSession] will have its `id` field set.
  Future<SparkSession?> upsertRow(
    _is.DatabaseSession session,
    SparkSession row, {
    required _is.ColumnSelections<SparkSessionTable> conflictColumns,
    _is.ColumnSelections<SparkSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<SparkSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SparkSession>(
      row,
      conflictColumns: conflictColumns(SparkSession.t),
      updateColumns: updateColumns?.call(SparkSession.t),
      updateWhere: updateWhere?.call(SparkSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [SparkSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkSession>> update(
    _is.DatabaseSession session,
    List<SparkSession> rows, {
    _is.ColumnSelections<SparkSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SparkSession>(
      rows,
      columns: columns?.call(SparkSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SparkSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SparkSession> updateRow(
    _is.DatabaseSession session,
    SparkSession row, {
    _is.ColumnSelections<SparkSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SparkSession>(
      row,
      columns: columns?.call(SparkSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SparkSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SparkSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SparkSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SparkSession>(
      id,
      columnValues: columnValues(SparkSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SparkSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SparkSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SparkSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SparkSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SparkSession>(
      columnValues: columnValues(SparkSession.t.updateTable),
      where: where(SparkSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SparkSession]s in the list and returns the deleted rows.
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
  Future<List<SparkSession>> delete(
    _is.DatabaseSession session,
    List<SparkSession> rows, {
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SparkSession>(
      rows,
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SparkSession].
  Future<SparkSession> deleteRow(
    _is.DatabaseSession session,
    SparkSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SparkSession>(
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
  Future<List<SparkSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SparkSessionTable> where,
    _is.OrderByBuilder<SparkSessionTable>? orderBy,
    _is.OrderByListBuilder<SparkSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SparkSession>(
      where: where(SparkSession.t),
      orderBy: orderBy?.call(SparkSession.t),
      orderByList: orderByList?.call(SparkSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SparkSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SparkSession>(
      where: where?.call(SparkSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SparkSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SparkSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SparkSession>(
      where: where(SparkSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
