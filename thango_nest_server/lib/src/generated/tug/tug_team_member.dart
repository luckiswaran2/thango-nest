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

abstract class TugTeamMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TugTeamMember._({
    this.id,
    required this.sessionId,
    required this.participantId,
    required this.team,
    int? totalPulls,
    this.lastInputAt,
  }) : totalPulls = totalPulls ?? 0;

  factory TugTeamMember({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    int? totalPulls,
    DateTime? lastInputAt,
  }) = _TugTeamMemberImpl;

  factory TugTeamMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugTeamMember(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      team: jsonSerialization['team'] as String,
      totalPulls: jsonSerialization['totalPulls'] as int?,
      lastInputAt: jsonSerialization['lastInputAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastInputAt'],
            ),
    );
  }

  static final t = TugTeamMemberTable();

  static const db = TugTeamMemberRepository._();

  @override
  int? id;

  int sessionId;

  int participantId;

  String team;

  int totalPulls;

  DateTime? lastInputAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TugTeamMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TugTeamMember copyWith({
    int? id,
    int? sessionId,
    int? participantId,
    String? team,
    int? totalPulls,
    DateTime? lastInputAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugTeamMember',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'totalPulls': totalPulls,
      if (lastInputAt != null) 'lastInputAt': lastInputAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugTeamMember',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'participantId': participantId,
      'team': team,
      'totalPulls': totalPulls,
      if (lastInputAt != null) 'lastInputAt': lastInputAt?.toJson(),
    };
  }

  static TugTeamMemberInclude include() {
    return TugTeamMemberInclude._();
  }

  static TugTeamMemberIncludeList includeList({
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    TugTeamMemberInclude? include,
  }) {
    return TugTeamMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugTeamMemberImpl extends TugTeamMember {
  _TugTeamMemberImpl({
    int? id,
    required int sessionId,
    required int participantId,
    required String team,
    int? totalPulls,
    DateTime? lastInputAt,
  }) : super._(
         id: id,
         sessionId: sessionId,
         participantId: participantId,
         team: team,
         totalPulls: totalPulls,
         lastInputAt: lastInputAt,
       );

  /// Returns a shallow copy of this [TugTeamMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TugTeamMember copyWith({
    Object? id = _Undefined,
    int? sessionId,
    int? participantId,
    String? team,
    int? totalPulls,
    DateTime? lastInputAt = const _is.$UndefinedDateTime(),
  }) {
    return TugTeamMember(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      participantId: participantId ?? this.participantId,
      team: team ?? this.team,
      totalPulls: totalPulls ?? this.totalPulls,
      lastInputAt: lastInputAt is _is.UndefinedSentinel
          ? this.lastInputAt
          : lastInputAt,
    );
  }
}

class TugTeamMemberUpdateTable extends _is.UpdateTable<TugTeamMemberTable> {
  TugTeamMemberUpdateTable(super.table);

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

  _is.ColumnValue<int, int> totalPulls(int value) => _is.ColumnValue(
    table.totalPulls,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastInputAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastInputAt,
        value,
      );
}

class TugTeamMemberTable extends _is.Table<int?> {
  TugTeamMemberTable({super.tableRelation})
    : super(tableName: 'tug_team_member') {
    updateTable = TugTeamMemberUpdateTable(this);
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
    totalPulls = _is.ColumnInt(
      'totalPulls',
      this,
      hasDefault: true,
    );
    lastInputAt = _is.ColumnDateTime(
      'lastInputAt',
      this,
    );
  }

  late final TugTeamMemberUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnString team;

  late final _is.ColumnInt totalPulls;

  late final _is.ColumnDateTime lastInputAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    participantId,
    team,
    totalPulls,
    lastInputAt,
  ];
}

class TugTeamMemberInclude extends _is.IncludeObject {
  TugTeamMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TugTeamMember.t;
}

class TugTeamMemberIncludeList extends _is.IncludeList {
  TugTeamMemberIncludeList._({
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TugTeamMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TugTeamMember.t;
}

class TugTeamMemberRepository {
  const TugTeamMemberRepository._();

  /// Returns a list of [TugTeamMember]s matching the given query parameters.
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
  Future<List<TugTeamMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TugTeamMember>(
      where: where?.call(TugTeamMember.t),
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TugTeamMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TugTeamMember.t`.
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
  _ida.Stream<List<TugTeamMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TugTeamMember>(
      where: where?.call(TugTeamMember.t),
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TugTeamMember] matching the given query parameters.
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
  Future<TugTeamMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TugTeamMember>(
      where: where?.call(TugTeamMember.t),
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TugTeamMember] by its [id] or null if no such row exists.
  Future<TugTeamMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TugTeamMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TugTeamMember]s in the list and returns the inserted rows.
  ///
  /// The returned [TugTeamMember]s will have their `id` fields set.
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
  Future<List<TugTeamMember>> insert(
    _is.DatabaseSession session,
    List<TugTeamMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TugTeamMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TugTeamMember] and returns the inserted row.
  ///
  /// The returned [TugTeamMember] will have its `id` field set.
  Future<TugTeamMember> insertRow(
    _is.DatabaseSession session,
    TugTeamMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TugTeamMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TugTeamMember]s in the list and returns the resulting rows.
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
  /// The returned [TugTeamMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugTeamMember>> upsert(
    _is.DatabaseSession session,
    List<TugTeamMember> rows, {
    required _is.ColumnSelections<TugTeamMemberTable> conflictColumns,
    _is.ColumnSelections<TugTeamMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<TugTeamMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TugTeamMember>(
      rows,
      conflictColumns: conflictColumns(TugTeamMember.t),
      updateColumns: updateColumns?.call(TugTeamMember.t),
      updateWhere: updateWhere?.call(TugTeamMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TugTeamMember] and returns the resulting row.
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
  /// The returned [TugTeamMember] will have its `id` field set.
  Future<TugTeamMember?> upsertRow(
    _is.DatabaseSession session,
    TugTeamMember row, {
    required _is.ColumnSelections<TugTeamMemberTable> conflictColumns,
    _is.ColumnSelections<TugTeamMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<TugTeamMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TugTeamMember>(
      row,
      conflictColumns: conflictColumns(TugTeamMember.t),
      updateColumns: updateColumns?.call(TugTeamMember.t),
      updateWhere: updateWhere?.call(TugTeamMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [TugTeamMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugTeamMember>> update(
    _is.DatabaseSession session,
    List<TugTeamMember> rows, {
    _is.ColumnSelections<TugTeamMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TugTeamMember>(
      rows,
      columns: columns?.call(TugTeamMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TugTeamMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TugTeamMember> updateRow(
    _is.DatabaseSession session,
    TugTeamMember row, {
    _is.ColumnSelections<TugTeamMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TugTeamMember>(
      row,
      columns: columns?.call(TugTeamMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TugTeamMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TugTeamMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TugTeamMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TugTeamMember>(
      id,
      columnValues: columnValues(TugTeamMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TugTeamMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugTeamMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TugTeamMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TugTeamMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TugTeamMember>(
      columnValues: columnValues(TugTeamMember.t.updateTable),
      where: where(TugTeamMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TugTeamMember]s in the list and returns the deleted rows.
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
  Future<List<TugTeamMember>> delete(
    _is.DatabaseSession session,
    List<TugTeamMember> rows, {
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TugTeamMember>(
      rows,
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TugTeamMember].
  Future<TugTeamMember> deleteRow(
    _is.DatabaseSession session,
    TugTeamMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TugTeamMember>(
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
  Future<List<TugTeamMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugTeamMemberTable> where,
    _is.OrderByBuilder<TugTeamMemberTable>? orderBy,
    _is.OrderByListBuilder<TugTeamMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TugTeamMember>(
      where: where(TugTeamMember.t),
      orderBy: orderBy?.call(TugTeamMember.t),
      orderByList: orderByList?.call(TugTeamMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugTeamMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TugTeamMember>(
      where: where?.call(TugTeamMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TugTeamMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugTeamMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TugTeamMember>(
      where: where(TugTeamMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
