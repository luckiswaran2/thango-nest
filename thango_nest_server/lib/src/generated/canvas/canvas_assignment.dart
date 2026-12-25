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

abstract class CanvasAssignment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CanvasAssignment._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.sectionIndex,
    required this.sectionX,
    required this.sectionY,
    required this.sectionWidth,
    required this.sectionHeight,
    bool? isCompleted,
  }) : isCompleted = isCompleted ?? false;

  factory CanvasAssignment({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required double sectionX,
    required double sectionY,
    required double sectionWidth,
    required double sectionHeight,
    bool? isCompleted,
  }) = _CanvasAssignmentImpl;

  factory CanvasAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasAssignment(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      sectionIndex: jsonSerialization['sectionIndex'] as int,
      sectionX: (jsonSerialization['sectionX'] as num).toDouble(),
      sectionY: (jsonSerialization['sectionY'] as num).toDouble(),
      sectionWidth: (jsonSerialization['sectionWidth'] as num).toDouble(),
      sectionHeight: (jsonSerialization['sectionHeight'] as num).toDouble(),
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
    );
  }

  static final t = CanvasAssignmentTable();

  static const db = CanvasAssignmentRepository._();

  @override
  int? id;

  int sessionId;

  int participantId;

  int sectionIndex;

  double sectionX;

  double sectionY;

  double sectionWidth;

  double sectionHeight;

  bool isCompleted;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CanvasAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CanvasAssignment copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    double? sectionX,
    double? sectionY,
    double? sectionWidth,
    double? sectionHeight,
    bool? isCompleted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasAssignment',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'sectionX': sectionX,
      'sectionY': sectionY,
      'sectionWidth': sectionWidth,
      'sectionHeight': sectionHeight,
      'isCompleted': isCompleted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasAssignment',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'sectionX': sectionX,
      'sectionY': sectionY,
      'sectionWidth': sectionWidth,
      'sectionHeight': sectionHeight,
      'isCompleted': isCompleted,
    };
  }

  static CanvasAssignmentInclude include() {
    return CanvasAssignmentInclude._();
  }

  static CanvasAssignmentIncludeList includeList({
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    CanvasAssignmentInclude? include,
  }) {
    return CanvasAssignmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CanvasAssignmentImpl extends CanvasAssignment {
  _CanvasAssignmentImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required double sectionX,
    required double sectionY,
    required double sectionWidth,
    required double sectionHeight,
    bool? isCompleted,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         sectionIndex: sectionIndex,
         sectionX: sectionX,
         sectionY: sectionY,
         sectionWidth: sectionWidth,
         sectionHeight: sectionHeight,
         isCompleted: isCompleted,
       );

  /// Returns a shallow copy of this [CanvasAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CanvasAssignment copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    double? sectionX,
    double? sectionY,
    double? sectionWidth,
    double? sectionHeight,
    bool? isCompleted,
  }) {
    return CanvasAssignment(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      sectionIndex: sectionIndex ?? this.sectionIndex,
      sectionX: sectionX ?? this.sectionX,
      sectionY: sectionY ?? this.sectionY,
      sectionWidth: sectionWidth ?? this.sectionWidth,
      sectionHeight: sectionHeight ?? this.sectionHeight,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class CanvasAssignmentUpdateTable
    extends _is.UpdateTable<CanvasAssignmentTable> {
  CanvasAssignmentUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<int, int> sectionIndex(int value) => _is.ColumnValue(
    table.sectionIndex,
    value,
  );

  _is.ColumnValue<double, double> sectionX(double value) => _is.ColumnValue(
    table.sectionX,
    value,
  );

  _is.ColumnValue<double, double> sectionY(double value) => _is.ColumnValue(
    table.sectionY,
    value,
  );

  _is.ColumnValue<double, double> sectionWidth(double value) => _is.ColumnValue(
    table.sectionWidth,
    value,
  );

  _is.ColumnValue<double, double> sectionHeight(double value) =>
      _is.ColumnValue(
        table.sectionHeight,
        value,
      );

  _is.ColumnValue<bool, bool> isCompleted(bool value) => _is.ColumnValue(
    table.isCompleted,
    value,
  );
}

class CanvasAssignmentTable extends _is.Table<int?> {
  CanvasAssignmentTable({super.tableRelation})
    : super(tableName: 'canvas_assignment') {
    updateTable = CanvasAssignmentUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    sectionIndex = _is.ColumnInt(
      'sectionIndex',
      this,
    );
    sectionX = _is.ColumnDouble(
      'sectionX',
      this,
    );
    sectionY = _is.ColumnDouble(
      'sectionY',
      this,
    );
    sectionWidth = _is.ColumnDouble(
      'sectionWidth',
      this,
    );
    sectionHeight = _is.ColumnDouble(
      'sectionHeight',
      this,
    );
    isCompleted = _is.ColumnBool(
      'isCompleted',
      this,
      hasDefault: true,
    );
  }

  late final CanvasAssignmentUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnInt sectionIndex;

  late final _is.ColumnDouble sectionX;

  late final _is.ColumnDouble sectionY;

  late final _is.ColumnDouble sectionWidth;

  late final _is.ColumnDouble sectionHeight;

  late final _is.ColumnBool isCompleted;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    participantId,
    sectionIndex,
    sectionX,
    sectionY,
    sectionWidth,
    sectionHeight,
    isCompleted,
  ];
}

class CanvasAssignmentInclude extends _is.IncludeObject {
  CanvasAssignmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CanvasAssignment.t;
}

class CanvasAssignmentIncludeList extends _is.IncludeList {
  CanvasAssignmentIncludeList._({
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CanvasAssignment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CanvasAssignment.t;
}

class CanvasAssignmentRepository {
  const CanvasAssignmentRepository._();

  /// Returns a list of [CanvasAssignment]s matching the given query parameters.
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
  Future<List<CanvasAssignment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CanvasAssignment>(
      where: where?.call(CanvasAssignment.t),
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CanvasAssignment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CanvasAssignment.t`.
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
  _ida.Stream<List<CanvasAssignment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CanvasAssignment>(
      where: where?.call(CanvasAssignment.t),
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CanvasAssignment] matching the given query parameters.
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
  Future<CanvasAssignment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    int? offset,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CanvasAssignment>(
      where: where?.call(CanvasAssignment.t),
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CanvasAssignment] by its [id] or null if no such row exists.
  Future<CanvasAssignment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CanvasAssignment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CanvasAssignment]s in the list and returns the inserted rows.
  ///
  /// The returned [CanvasAssignment]s will have their `id` fields set.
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
  Future<List<CanvasAssignment>> insert(
    _is.DatabaseSession session,
    List<CanvasAssignment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CanvasAssignment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CanvasAssignment] and returns the inserted row.
  ///
  /// The returned [CanvasAssignment] will have its `id` field set.
  Future<CanvasAssignment> insertRow(
    _is.DatabaseSession session,
    CanvasAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CanvasAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CanvasAssignment]s in the list and returns the resulting rows.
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
  /// The returned [CanvasAssignment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasAssignment>> upsert(
    _is.DatabaseSession session,
    List<CanvasAssignment> rows, {
    required _is.ColumnSelections<CanvasAssignmentTable> conflictColumns,
    _is.ColumnSelections<CanvasAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CanvasAssignment>(
      rows,
      conflictColumns: conflictColumns(CanvasAssignment.t),
      updateColumns: updateColumns?.call(CanvasAssignment.t),
      updateWhere: updateWhere?.call(CanvasAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CanvasAssignment] and returns the resulting row.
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
  /// The returned [CanvasAssignment] will have its `id` field set.
  Future<CanvasAssignment?> upsertRow(
    _is.DatabaseSession session,
    CanvasAssignment row, {
    required _is.ColumnSelections<CanvasAssignmentTable> conflictColumns,
    _is.ColumnSelections<CanvasAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CanvasAssignment>(
      row,
      conflictColumns: conflictColumns(CanvasAssignment.t),
      updateColumns: updateColumns?.call(CanvasAssignment.t),
      updateWhere: updateWhere?.call(CanvasAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasAssignment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasAssignment>> update(
    _is.DatabaseSession session,
    List<CanvasAssignment> rows, {
    _is.ColumnSelections<CanvasAssignmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CanvasAssignment>(
      rows,
      columns: columns?.call(CanvasAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CanvasAssignment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CanvasAssignment> updateRow(
    _is.DatabaseSession session,
    CanvasAssignment row, {
    _is.ColumnSelections<CanvasAssignmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CanvasAssignment>(
      row,
      columns: columns?.call(CanvasAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CanvasAssignment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CanvasAssignment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CanvasAssignmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CanvasAssignment>(
      id,
      columnValues: columnValues(CanvasAssignment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasAssignment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasAssignment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CanvasAssignmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CanvasAssignmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CanvasAssignment>(
      columnValues: columnValues(CanvasAssignment.t.updateTable),
      where: where(CanvasAssignment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CanvasAssignment]s in the list and returns the deleted rows.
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
  Future<List<CanvasAssignment>> delete(
    _is.DatabaseSession session,
    List<CanvasAssignment> rows, {
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CanvasAssignment>(
      rows,
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CanvasAssignment].
  Future<CanvasAssignment> deleteRow(
    _is.DatabaseSession session,
    CanvasAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CanvasAssignment>(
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
  Future<List<CanvasAssignment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasAssignmentTable> where,
    _is.OrderByBuilder<CanvasAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CanvasAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CanvasAssignment>(
      where: where(CanvasAssignment.t),
      orderBy: orderBy?.call(CanvasAssignment.t),
      orderByList: orderByList?.call(CanvasAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasAssignmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CanvasAssignment>(
      where: where?.call(CanvasAssignment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CanvasAssignment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasAssignmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CanvasAssignment>(
      where: where(CanvasAssignment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
