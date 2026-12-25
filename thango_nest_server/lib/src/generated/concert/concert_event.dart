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

abstract class ConcertEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ConcertEvent._({
    this.id,
    required this.sessionId,
    required this.eventType,
    required this.eventPayload,
    required this.scheduledAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ConcertEvent({
    int? id,
    required int sessionId,
    required String eventType,
    required String eventPayload,
    required DateTime scheduledAt,
    DateTime? createdAt,
  }) = _ConcertEventImpl;

  factory ConcertEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertEvent(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      eventPayload: jsonSerialization['eventPayload'] as String,
      scheduledAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ConcertEventTable();

  static const db = ConcertEventRepository._();

  @override
  int? id;

  int sessionId;

  String eventType;

  String eventPayload;

  DateTime scheduledAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConcertEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConcertEvent copyWith({
    int? id,
    int? sessionId,
    String? eventType,
    String? eventPayload,
    DateTime? scheduledAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertEvent',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'eventType': eventType,
      'eventPayload': eventPayload,
      'scheduledAt': scheduledAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertEvent',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'eventType': eventType,
      'eventPayload': eventPayload,
      'scheduledAt': scheduledAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static ConcertEventInclude include() {
    return ConcertEventInclude._();
  }

  static ConcertEventIncludeList includeList({
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    ConcertEventInclude? include,
  }) {
    return ConcertEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConcertEventImpl extends ConcertEvent {
  _ConcertEventImpl({
    int? id,
    required int sessionId,
    required String eventType,
    required String eventPayload,
    required DateTime scheduledAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         eventType: eventType,
         eventPayload: eventPayload,
         scheduledAt: scheduledAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConcertEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConcertEvent copyWith({
    Object? id = _Undefined,
    int? sessionId,
    String? eventType,
    String? eventPayload,
    DateTime? scheduledAt,
    DateTime? createdAt,
  }) {
    return ConcertEvent(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      eventPayload: eventPayload ?? this.eventPayload,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ConcertEventUpdateTable extends _is.UpdateTable<ConcertEventTable> {
  ConcertEventUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> eventPayload(String value) => _is.ColumnValue(
    table.eventPayload,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scheduledAt(DateTime value) =>
      _is.ColumnValue(
        table.scheduledAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ConcertEventTable extends _is.Table<int?> {
  ConcertEventTable({super.tableRelation}) : super(tableName: 'concert_event') {
    updateTable = ConcertEventUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    eventPayload = _is.ColumnString(
      'eventPayload',
      this,
    );
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ConcertEventUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnString eventType;

  late final _is.ColumnString eventPayload;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    eventType,
    eventPayload,
    scheduledAt,
    createdAt,
  ];
}

class ConcertEventInclude extends _is.IncludeObject {
  ConcertEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConcertEvent.t;
}

class ConcertEventIncludeList extends _is.IncludeList {
  ConcertEventIncludeList._({
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConcertEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConcertEvent.t;
}

class ConcertEventRepository {
  const ConcertEventRepository._();

  /// Returns a list of [ConcertEvent]s matching the given query parameters.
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
  Future<List<ConcertEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConcertEvent>(
      where: where?.call(ConcertEvent.t),
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConcertEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConcertEvent.t`.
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
  _ida.Stream<List<ConcertEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConcertEvent>(
      where: where?.call(ConcertEvent.t),
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConcertEvent] matching the given query parameters.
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
  Future<ConcertEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    int? offset,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConcertEvent>(
      where: where?.call(ConcertEvent.t),
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConcertEvent] by its [id] or null if no such row exists.
  Future<ConcertEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConcertEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConcertEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [ConcertEvent]s will have their `id` fields set.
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
  Future<List<ConcertEvent>> insert(
    _is.DatabaseSession session,
    List<ConcertEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConcertEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConcertEvent] and returns the inserted row.
  ///
  /// The returned [ConcertEvent] will have its `id` field set.
  Future<ConcertEvent> insertRow(
    _is.DatabaseSession session,
    ConcertEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConcertEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConcertEvent]s in the list and returns the resulting rows.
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
  /// The returned [ConcertEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertEvent>> upsert(
    _is.DatabaseSession session,
    List<ConcertEvent> rows, {
    required _is.ColumnSelections<ConcertEventTable> conflictColumns,
    _is.ColumnSelections<ConcertEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ConcertEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConcertEvent>(
      rows,
      conflictColumns: conflictColumns(ConcertEvent.t),
      updateColumns: updateColumns?.call(ConcertEvent.t),
      updateWhere: updateWhere?.call(ConcertEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConcertEvent] and returns the resulting row.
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
  /// The returned [ConcertEvent] will have its `id` field set.
  Future<ConcertEvent?> upsertRow(
    _is.DatabaseSession session,
    ConcertEvent row, {
    required _is.ColumnSelections<ConcertEventTable> conflictColumns,
    _is.ColumnSelections<ConcertEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ConcertEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConcertEvent>(
      row,
      conflictColumns: conflictColumns(ConcertEvent.t),
      updateColumns: updateColumns?.call(ConcertEvent.t),
      updateWhere: updateWhere?.call(ConcertEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConcertEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertEvent>> update(
    _is.DatabaseSession session,
    List<ConcertEvent> rows, {
    _is.ColumnSelections<ConcertEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConcertEvent>(
      rows,
      columns: columns?.call(ConcertEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConcertEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConcertEvent> updateRow(
    _is.DatabaseSession session,
    ConcertEvent row, {
    _is.ColumnSelections<ConcertEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConcertEvent>(
      row,
      columns: columns?.call(ConcertEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConcertEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConcertEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConcertEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConcertEvent>(
      id,
      columnValues: columnValues(ConcertEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConcertEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConcertEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ConcertEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConcertEvent>(
      columnValues: columnValues(ConcertEvent.t.updateTable),
      where: where(ConcertEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConcertEvent]s in the list and returns the deleted rows.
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
  Future<List<ConcertEvent>> delete(
    _is.DatabaseSession session,
    List<ConcertEvent> rows, {
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConcertEvent>(
      rows,
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConcertEvent].
  Future<ConcertEvent> deleteRow(
    _is.DatabaseSession session,
    ConcertEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConcertEvent>(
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
  Future<List<ConcertEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConcertEventTable> where,
    _is.OrderByBuilder<ConcertEventTable>? orderBy,
    _is.OrderByListBuilder<ConcertEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConcertEvent>(
      where: where(ConcertEvent.t),
      orderBy: orderBy?.call(ConcertEvent.t),
      orderByList: orderByList?.call(ConcertEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConcertEvent>(
      where: where?.call(ConcertEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConcertEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConcertEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConcertEvent>(
      where: where(ConcertEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
