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

abstract class TugInput
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TugInput._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.team,
    required this.inputStrength,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TugInput({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    required double inputStrength,
    DateTime? createdAt,
  }) = _TugInputImpl;

  factory TugInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugInput(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      team: jsonSerialization['team'] as String,
      inputStrength: (jsonSerialization['inputStrength'] as num).toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TugInputTable();

  static const db = TugInputRepository._();

  @override
  int? id;

  int sessionId;

  int participantId;

  String team;

  double inputStrength;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TugInput]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TugInput copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? team,
    double? inputStrength,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugInput',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'inputStrength': inputStrength,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugInput',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'inputStrength': inputStrength,
      'createdAt': createdAt.toJson(),
    };
  }

  static TugInputInclude include() {
    return TugInputInclude._();
  }

  static TugInputIncludeList includeList({
    _is.WhereExpressionBuilder<TugInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    TugInputInclude? include,
  }) {
    return TugInputIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugInputImpl extends TugInput {
  _TugInputImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    required double inputStrength,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         team: team,
         inputStrength: inputStrength,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TugInput]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TugInput copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? team,
    double? inputStrength,
    DateTime? createdAt,
  }) {
    return TugInput(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      team: team ?? this.team,
      inputStrength: inputStrength ?? this.inputStrength,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TugInputUpdateTable extends _is.UpdateTable<TugInputTable> {
  TugInputUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<String, String> team(String value) => _is.ColumnValue(
    table.team,
    value,
  );

  _is.ColumnValue<double, double> inputStrength(double value) =>
      _is.ColumnValue(
        table.inputStrength,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TugInputTable extends _is.Table<int?> {
  TugInputTable({super.tableRelation}) : super(tableName: 'tug_input') {
    updateTable = TugInputUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    team = _is.ColumnString(
      'team',
      this,
    );
    inputStrength = _is.ColumnDouble(
      'inputStrength',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TugInputUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnString team;

  late final _is.ColumnDouble inputStrength;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    participantId,
    team,
    inputStrength,
    createdAt,
  ];
}

class TugInputInclude extends _is.IncludeObject {
  TugInputInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TugInput.t;
}

class TugInputIncludeList extends _is.IncludeList {
  TugInputIncludeList._({
    _is.WhereExpressionBuilder<TugInputTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TugInput.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TugInput.t;
}

class TugInputRepository {
  const TugInputRepository._();

  /// Returns a list of [TugInput]s matching the given query parameters.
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
  Future<List<TugInput>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TugInput>(
      where: where?.call(TugInput.t),
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TugInput]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TugInput.t`.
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
  _ida.Stream<List<TugInput>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TugInput>(
      where: where?.call(TugInput.t),
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TugInput] matching the given query parameters.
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
  Future<TugInput?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugInputTable>? where,
    int? offset,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TugInput>(
      where: where?.call(TugInput.t),
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TugInput] by its [id] or null if no such row exists.
  Future<TugInput?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TugInput>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TugInput]s in the list and returns the inserted rows.
  ///
  /// The returned [TugInput]s will have their `id` fields set.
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
  Future<List<TugInput>> insert(
    _is.DatabaseSession session,
    List<TugInput> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TugInput>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TugInput] and returns the inserted row.
  ///
  /// The returned [TugInput] will have its `id` field set.
  Future<TugInput> insertRow(
    _is.DatabaseSession session,
    TugInput row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TugInput>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TugInput]s in the list and returns the resulting rows.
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
  /// The returned [TugInput]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugInput>> upsert(
    _is.DatabaseSession session,
    List<TugInput> rows, {
    required _is.ColumnSelections<TugInputTable> conflictColumns,
    _is.ColumnSelections<TugInputTable>? updateColumns,
    _is.WhereExpressionBuilder<TugInputTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TugInput>(
      rows,
      conflictColumns: conflictColumns(TugInput.t),
      updateColumns: updateColumns?.call(TugInput.t),
      updateWhere: updateWhere?.call(TugInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TugInput] and returns the resulting row.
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
  /// The returned [TugInput] will have its `id` field set.
  Future<TugInput?> upsertRow(
    _is.DatabaseSession session,
    TugInput row, {
    required _is.ColumnSelections<TugInputTable> conflictColumns,
    _is.ColumnSelections<TugInputTable>? updateColumns,
    _is.WhereExpressionBuilder<TugInputTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TugInput>(
      row,
      conflictColumns: conflictColumns(TugInput.t),
      updateColumns: updateColumns?.call(TugInput.t),
      updateWhere: updateWhere?.call(TugInput.t),
      transaction: transaction,
    );
  }

  /// Updates all [TugInput]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugInput>> update(
    _is.DatabaseSession session,
    List<TugInput> rows, {
    _is.ColumnSelections<TugInputTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TugInput>(
      rows,
      columns: columns?.call(TugInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TugInput]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TugInput> updateRow(
    _is.DatabaseSession session,
    TugInput row, {
    _is.ColumnSelections<TugInputTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TugInput>(
      row,
      columns: columns?.call(TugInput.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TugInput] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TugInput?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TugInputUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TugInput>(
      id,
      columnValues: columnValues(TugInput.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TugInput]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugInput>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TugInputUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TugInputTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TugInput>(
      columnValues: columnValues(TugInput.t.updateTable),
      where: where(TugInput.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TugInput]s in the list and returns the deleted rows.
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
  Future<List<TugInput>> delete(
    _is.DatabaseSession session,
    List<TugInput> rows, {
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TugInput>(
      rows,
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TugInput].
  Future<TugInput> deleteRow(
    _is.DatabaseSession session,
    TugInput row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TugInput>(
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
  Future<List<TugInput>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugInputTable> where,
    _is.OrderByBuilder<TugInputTable>? orderBy,
    _is.OrderByListBuilder<TugInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TugInput>(
      where: where(TugInput.t),
      orderBy: orderBy?.call(TugInput.t),
      orderByList: orderByList?.call(TugInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugInputTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TugInput>(
      where: where?.call(TugInput.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TugInput] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugInputTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TugInput>(
      where: where(TugInput.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
