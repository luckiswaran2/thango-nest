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

abstract class QuestGuess
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuestGuess._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.submittedAnswer,
    required this.isCorrect,
    DateTime? submittedAt,
  }) : submittedAt = submittedAt ?? DateTime.now();

  factory QuestGuess({
    int? id,
    required int sessionId,
    required int participantId,
    required String submittedAnswer,
    required bool isCorrect,
    DateTime? submittedAt,
  }) = _QuestGuessImpl;

  factory QuestGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestGuess(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      submittedAnswer: jsonSerialization['submittedAnswer'] as String,
      isCorrect: _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  static final t = QuestGuessTable();

  static const db = QuestGuessRepository._();

  @override
  int? id;

  int sessionId;

  int participantId;

  String submittedAnswer;

  bool isCorrect;

  DateTime submittedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuestGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestGuess copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? submittedAnswer,
    bool? isCorrect,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestGuess',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'submittedAnswer': submittedAnswer,
      'isCorrect': isCorrect,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestGuess',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'submittedAnswer': submittedAnswer,
      'isCorrect': isCorrect,
      'submittedAt': submittedAt.toJson(),
    };
  }

  static QuestGuessInclude include() {
    return QuestGuessInclude._();
  }

  static QuestGuessIncludeList includeList({
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    QuestGuessInclude? include,
  }) {
    return QuestGuessIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestGuessImpl extends QuestGuess {
  _QuestGuessImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String submittedAnswer,
    required bool isCorrect,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         submittedAnswer: submittedAnswer,
         isCorrect: isCorrect,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [QuestGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestGuess copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? submittedAnswer,
    bool? isCorrect,
    DateTime? submittedAt,
  }) {
    return QuestGuess(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      submittedAnswer: submittedAnswer ?? this.submittedAnswer,
      isCorrect: isCorrect ?? this.isCorrect,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

class QuestGuessUpdateTable extends _is.UpdateTable<QuestGuessTable> {
  QuestGuessUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<String, String> submittedAnswer(String value) =>
      _is.ColumnValue(
        table.submittedAnswer,
        value,
      );

  _is.ColumnValue<bool, bool> isCorrect(bool value) => _is.ColumnValue(
    table.isCorrect,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );
}

class QuestGuessTable extends _is.Table<int?> {
  QuestGuessTable({super.tableRelation}) : super(tableName: 'quest_guess') {
    updateTable = QuestGuessUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    submittedAnswer = _is.ColumnString(
      'submittedAnswer',
      this,
    );
    isCorrect = _is.ColumnBool(
      'isCorrect',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
  }

  late final QuestGuessUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnString submittedAnswer;

  late final _is.ColumnBool isCorrect;

  late final _is.ColumnDateTime submittedAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    participantId,
    submittedAnswer,
    isCorrect,
    submittedAt,
  ];
}

class QuestGuessInclude extends _is.IncludeObject {
  QuestGuessInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuestGuess.t;
}

class QuestGuessIncludeList extends _is.IncludeList {
  QuestGuessIncludeList._({
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestGuess.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuestGuess.t;
}

class QuestGuessRepository {
  const QuestGuessRepository._();

  /// Returns a list of [QuestGuess]s matching the given query parameters.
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
  Future<List<QuestGuess>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestGuess>(
      where: where?.call(QuestGuess.t),
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestGuess]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuestGuess.t`.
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
  _ida.Stream<List<QuestGuess>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestGuess>(
      where: where?.call(QuestGuess.t),
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestGuess] matching the given query parameters.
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
  Future<QuestGuess?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestGuess>(
      where: where?.call(QuestGuess.t),
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestGuess] by its [id] or null if no such row exists.
  Future<QuestGuess?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestGuess>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestGuess]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestGuess]s will have their `id` fields set.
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
  Future<List<QuestGuess>> insert(
    _is.DatabaseSession session,
    List<QuestGuess> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestGuess>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestGuess] and returns the inserted row.
  ///
  /// The returned [QuestGuess] will have its `id` field set.
  Future<QuestGuess> insertRow(
    _is.DatabaseSession session,
    QuestGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestGuess>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestGuess]s in the list and returns the resulting rows.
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
  /// The returned [QuestGuess]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestGuess>> upsert(
    _is.DatabaseSession session,
    List<QuestGuess> rows, {
    required _is.ColumnSelections<QuestGuessTable> conflictColumns,
    _is.ColumnSelections<QuestGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestGuessTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestGuess>(
      rows,
      conflictColumns: conflictColumns(QuestGuess.t),
      updateColumns: updateColumns?.call(QuestGuess.t),
      updateWhere: updateWhere?.call(QuestGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestGuess] and returns the resulting row.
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
  /// The returned [QuestGuess] will have its `id` field set.
  Future<QuestGuess?> upsertRow(
    _is.DatabaseSession session,
    QuestGuess row, {
    required _is.ColumnSelections<QuestGuessTable> conflictColumns,
    _is.ColumnSelections<QuestGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestGuessTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestGuess>(
      row,
      conflictColumns: conflictColumns(QuestGuess.t),
      updateColumns: updateColumns?.call(QuestGuess.t),
      updateWhere: updateWhere?.call(QuestGuess.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestGuess]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestGuess>> update(
    _is.DatabaseSession session,
    List<QuestGuess> rows, {
    _is.ColumnSelections<QuestGuessTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestGuess>(
      rows,
      columns: columns?.call(QuestGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestGuess]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestGuess> updateRow(
    _is.DatabaseSession session,
    QuestGuess row, {
    _is.ColumnSelections<QuestGuessTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestGuess>(
      row,
      columns: columns?.call(QuestGuess.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestGuess] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestGuess?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuestGuessUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestGuess>(
      id,
      columnValues: columnValues(QuestGuess.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestGuess]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestGuess>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestGuessUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestGuessTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestGuess>(
      columnValues: columnValues(QuestGuess.t.updateTable),
      where: where(QuestGuess.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestGuess]s in the list and returns the deleted rows.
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
  Future<List<QuestGuess>> delete(
    _is.DatabaseSession session,
    List<QuestGuess> rows, {
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestGuess>(
      rows,
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestGuess].
  Future<QuestGuess> deleteRow(
    _is.DatabaseSession session,
    QuestGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestGuess>(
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
  Future<List<QuestGuess>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestGuessTable> where,
    _is.OrderByBuilder<QuestGuessTable>? orderBy,
    _is.OrderByListBuilder<QuestGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestGuess>(
      where: where(QuestGuess.t),
      orderBy: orderBy?.call(QuestGuess.t),
      orderByList: orderByList?.call(QuestGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestGuessTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestGuess>(
      where: where?.call(QuestGuess.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestGuess] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestGuessTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestGuess>(
      where: where(QuestGuess.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
