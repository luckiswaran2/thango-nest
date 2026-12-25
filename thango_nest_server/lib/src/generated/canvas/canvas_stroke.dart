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

abstract class CanvasStroke
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CanvasStroke._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.sectionIndex,
    required this.pointsJson,
    required this.strokeColor,
    required this.strokeWidth,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CanvasStroke({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
    DateTime? createdAt,
  }) = _CanvasStrokeImpl;

  factory CanvasStroke.fromJson(Map<String, dynamic> jsonSerialization) {
    return CanvasStroke(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      sectionIndex: jsonSerialization['sectionIndex'] as int,
      pointsJson: jsonSerialization['pointsJson'] as String,
      strokeColor: jsonSerialization['strokeColor'] as int,
      strokeWidth: (jsonSerialization['strokeWidth'] as num).toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CanvasStrokeTable();

  static const db = CanvasStrokeRepository._();

  @override
  int? id;

  int sessionId;

  int participantId;

  int sectionIndex;

  String pointsJson;

  int strokeColor;

  double strokeWidth;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CanvasStroke]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CanvasStroke copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    String? pointsJson,
    int? strokeColor,
    double? strokeWidth,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CanvasStroke',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'pointsJson': pointsJson,
      'strokeColor': strokeColor,
      'strokeWidth': strokeWidth,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CanvasStroke',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'sectionIndex': sectionIndex,
      'pointsJson': pointsJson,
      'strokeColor': strokeColor,
      'strokeWidth': strokeWidth,
      'createdAt': createdAt.toJson(),
    };
  }

  static CanvasStrokeInclude include() {
    return CanvasStrokeInclude._();
  }

  static CanvasStrokeIncludeList includeList({
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    CanvasStrokeInclude? include,
  }) {
    return CanvasStrokeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CanvasStrokeImpl extends CanvasStroke {
  _CanvasStrokeImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required int sectionIndex,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         sectionIndex: sectionIndex,
         pointsJson: pointsJson,
         strokeColor: strokeColor,
         strokeWidth: strokeWidth,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CanvasStroke]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CanvasStroke copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    int? sectionIndex,
    String? pointsJson,
    int? strokeColor,
    double? strokeWidth,
    DateTime? createdAt,
  }) {
    return CanvasStroke(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      sectionIndex: sectionIndex ?? this.sectionIndex,
      pointsJson: pointsJson ?? this.pointsJson,
      strokeColor: strokeColor ?? this.strokeColor,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CanvasStrokeUpdateTable extends _is.UpdateTable<CanvasStrokeTable> {
  CanvasStrokeUpdateTable(super.table);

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

  _is.ColumnValue<String, String> pointsJson(String value) => _is.ColumnValue(
    table.pointsJson,
    value,
  );

  _is.ColumnValue<int, int> strokeColor(int value) => _is.ColumnValue(
    table.strokeColor,
    value,
  );

  _is.ColumnValue<double, double> strokeWidth(double value) => _is.ColumnValue(
    table.strokeWidth,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CanvasStrokeTable extends _is.Table<int?> {
  CanvasStrokeTable({super.tableRelation}) : super(tableName: 'canvas_stroke') {
    updateTable = CanvasStrokeUpdateTable(this);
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
    pointsJson = _is.ColumnString(
      'pointsJson',
      this,
    );
    strokeColor = _is.ColumnInt(
      'strokeColor',
      this,
    );
    strokeWidth = _is.ColumnDouble(
      'strokeWidth',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CanvasStrokeUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnInt sectionIndex;

  late final _is.ColumnString pointsJson;

  late final _is.ColumnInt strokeColor;

  late final _is.ColumnDouble strokeWidth;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    participantId,
    sectionIndex,
    pointsJson,
    strokeColor,
    strokeWidth,
    createdAt,
  ];
}

class CanvasStrokeInclude extends _is.IncludeObject {
  CanvasStrokeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CanvasStroke.t;
}

class CanvasStrokeIncludeList extends _is.IncludeList {
  CanvasStrokeIncludeList._({
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CanvasStroke.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CanvasStroke.t;
}

class CanvasStrokeRepository {
  const CanvasStrokeRepository._();

  /// Returns a list of [CanvasStroke]s matching the given query parameters.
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
  Future<List<CanvasStroke>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CanvasStroke>(
      where: where?.call(CanvasStroke.t),
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CanvasStroke]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CanvasStroke.t`.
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
  _ida.Stream<List<CanvasStroke>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CanvasStroke>(
      where: where?.call(CanvasStroke.t),
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CanvasStroke] matching the given query parameters.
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
  Future<CanvasStroke?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    int? offset,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CanvasStroke>(
      where: where?.call(CanvasStroke.t),
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CanvasStroke] by its [id] or null if no such row exists.
  Future<CanvasStroke?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CanvasStroke>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CanvasStroke]s in the list and returns the inserted rows.
  ///
  /// The returned [CanvasStroke]s will have their `id` fields set.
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
  Future<List<CanvasStroke>> insert(
    _is.DatabaseSession session,
    List<CanvasStroke> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CanvasStroke>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CanvasStroke] and returns the inserted row.
  ///
  /// The returned [CanvasStroke] will have its `id` field set.
  Future<CanvasStroke> insertRow(
    _is.DatabaseSession session,
    CanvasStroke row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CanvasStroke>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CanvasStroke]s in the list and returns the resulting rows.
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
  /// The returned [CanvasStroke]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasStroke>> upsert(
    _is.DatabaseSession session,
    List<CanvasStroke> rows, {
    required _is.ColumnSelections<CanvasStrokeTable> conflictColumns,
    _is.ColumnSelections<CanvasStrokeTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasStrokeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CanvasStroke>(
      rows,
      conflictColumns: conflictColumns(CanvasStroke.t),
      updateColumns: updateColumns?.call(CanvasStroke.t),
      updateWhere: updateWhere?.call(CanvasStroke.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CanvasStroke] and returns the resulting row.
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
  /// The returned [CanvasStroke] will have its `id` field set.
  Future<CanvasStroke?> upsertRow(
    _is.DatabaseSession session,
    CanvasStroke row, {
    required _is.ColumnSelections<CanvasStrokeTable> conflictColumns,
    _is.ColumnSelections<CanvasStrokeTable>? updateColumns,
    _is.WhereExpressionBuilder<CanvasStrokeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CanvasStroke>(
      row,
      conflictColumns: conflictColumns(CanvasStroke.t),
      updateColumns: updateColumns?.call(CanvasStroke.t),
      updateWhere: updateWhere?.call(CanvasStroke.t),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasStroke]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasStroke>> update(
    _is.DatabaseSession session,
    List<CanvasStroke> rows, {
    _is.ColumnSelections<CanvasStrokeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CanvasStroke>(
      rows,
      columns: columns?.call(CanvasStroke.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CanvasStroke]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CanvasStroke> updateRow(
    _is.DatabaseSession session,
    CanvasStroke row, {
    _is.ColumnSelections<CanvasStrokeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CanvasStroke>(
      row,
      columns: columns?.call(CanvasStroke.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CanvasStroke] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CanvasStroke?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CanvasStrokeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CanvasStroke>(
      id,
      columnValues: columnValues(CanvasStroke.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CanvasStroke]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CanvasStroke>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CanvasStrokeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CanvasStrokeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CanvasStroke>(
      columnValues: columnValues(CanvasStroke.t.updateTable),
      where: where(CanvasStroke.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CanvasStroke]s in the list and returns the deleted rows.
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
  Future<List<CanvasStroke>> delete(
    _is.DatabaseSession session,
    List<CanvasStroke> rows, {
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CanvasStroke>(
      rows,
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CanvasStroke].
  Future<CanvasStroke> deleteRow(
    _is.DatabaseSession session,
    CanvasStroke row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CanvasStroke>(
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
  Future<List<CanvasStroke>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasStrokeTable> where,
    _is.OrderByBuilder<CanvasStrokeTable>? orderBy,
    _is.OrderByListBuilder<CanvasStrokeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CanvasStroke>(
      where: where(CanvasStroke.t),
      orderBy: orderBy?.call(CanvasStroke.t),
      orderByList: orderByList?.call(CanvasStroke.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CanvasStrokeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CanvasStroke>(
      where: where?.call(CanvasStroke.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CanvasStroke] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CanvasStrokeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CanvasStroke>(
      where: where(CanvasStroke.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
