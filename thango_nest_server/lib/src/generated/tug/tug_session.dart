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

abstract class TugSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TugSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    this.winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       teamAScore = teamAScore ?? 0.0,
       teamBScore = teamBScore ?? 0.0,
       ropePosition = ropePosition ?? 0.0,
       ropeVelocity = ropeVelocity ?? 0.0,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory TugSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt,
  }) = _TugSessionImpl;

  factory TugSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return TugSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      teamAScore: (jsonSerialization['teamAScore'] as num?)?.toDouble(),
      teamBScore: (jsonSerialization['teamBScore'] as num?)?.toDouble(),
      ropePosition: (jsonSerialization['ropePosition'] as num?)?.toDouble(),
      ropeVelocity: (jsonSerialization['ropeVelocity'] as num?)?.toDouble(),
      winningTeam: jsonSerialization['winningTeam'] as String?,
      version: jsonSerialization['version'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = TugSessionTable();

  static const db = TugSessionRepository._();

  @override
  int? id;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  double teamAScore;

  double teamBScore;

  double ropePosition;

  double ropeVelocity;

  String? winningTeam;

  int version;

  DateTime startedAt;

  DateTime updatedAt;

  DateTime? endedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TugSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TugSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TugSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'teamAScore': teamAScore,
      'teamBScore': teamBScore,
      'ropePosition': ropePosition,
      'ropeVelocity': ropeVelocity,
      if (winningTeam != null) 'winningTeam': winningTeam,
      'version': version,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TugSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'teamAScore': teamAScore,
      'teamBScore': teamBScore,
      'ropePosition': ropePosition,
      'ropeVelocity': ropeVelocity,
      if (winningTeam != null) 'winningTeam': winningTeam,
      'version': version,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  static TugSessionInclude include() {
    return TugSessionInclude._();
  }

  static TugSessionIncludeList includeList({
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    TugSessionInclude? include,
  }) {
    return TugSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TugSessionImpl extends TugSession {
  _TugSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    String? winningTeam,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         teamAScore: teamAScore,
         teamBScore: teamBScore,
         ropePosition: ropePosition,
         ropeVelocity: ropeVelocity,
         winningTeam: winningTeam,
         version: version,
         startedAt: startedAt,
         updatedAt: updatedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [TugSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TugSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    double? teamAScore,
    double? teamBScore,
    double? ropePosition,
    double? ropeVelocity,
    Object? winningTeam = _Undefined,
    int? version,
    DateTime? startedAt,
    DateTime? updatedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  }) {
    return TugSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      teamAScore: teamAScore ?? this.teamAScore,
      teamBScore: teamBScore ?? this.teamBScore,
      ropePosition: ropePosition ?? this.ropePosition,
      ropeVelocity: ropeVelocity ?? this.ropeVelocity,
      winningTeam: winningTeam is String? ? winningTeam : this.winningTeam,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class TugSessionUpdateTable extends _is.UpdateTable<TugSessionTable> {
  TugSessionUpdateTable(super.table);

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

  _is.ColumnValue<double, double> teamAScore(double value) => _is.ColumnValue(
    table.teamAScore,
    value,
  );

  _is.ColumnValue<double, double> teamBScore(double value) => _is.ColumnValue(
    table.teamBScore,
    value,
  );

  _is.ColumnValue<double, double> ropePosition(double value) => _is.ColumnValue(
    table.ropePosition,
    value,
  );

  _is.ColumnValue<double, double> ropeVelocity(double value) => _is.ColumnValue(
    table.ropeVelocity,
    value,
  );

  _is.ColumnValue<String, String> winningTeam(String? value) => _is.ColumnValue(
    table.winningTeam,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class TugSessionTable extends _is.Table<int?> {
  TugSessionTable({super.tableRelation}) : super(tableName: 'tug_session') {
    updateTable = TugSessionUpdateTable(this);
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
    teamAScore = _is.ColumnDouble(
      'teamAScore',
      this,
      hasDefault: true,
    );
    teamBScore = _is.ColumnDouble(
      'teamBScore',
      this,
      hasDefault: true,
    );
    ropePosition = _is.ColumnDouble(
      'ropePosition',
      this,
      hasDefault: true,
    );
    ropeVelocity = _is.ColumnDouble(
      'ropeVelocity',
      this,
      hasDefault: true,
    );
    winningTeam = _is.ColumnString(
      'winningTeam',
      this,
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final TugSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_iscgt8z6.ActivityStatus> status;

  late final _is.ColumnDouble teamAScore;

  late final _is.ColumnDouble teamBScore;

  late final _is.ColumnDouble ropePosition;

  late final _is.ColumnDouble ropeVelocity;

  late final _is.ColumnString winningTeam;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    status,
    teamAScore,
    teamBScore,
    ropePosition,
    ropeVelocity,
    winningTeam,
    version,
    startedAt,
    updatedAt,
    endedAt,
  ];
}

class TugSessionInclude extends _is.IncludeObject {
  TugSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TugSession.t;
}

class TugSessionIncludeList extends _is.IncludeList {
  TugSessionIncludeList._({
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TugSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TugSession.t;
}

class TugSessionRepository {
  const TugSessionRepository._();

  /// Returns a list of [TugSession]s matching the given query parameters.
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
  Future<List<TugSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TugSession>(
      where: where?.call(TugSession.t),
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TugSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TugSession.t`.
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
  _ida.Stream<List<TugSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TugSession>(
      where: where?.call(TugSession.t),
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TugSession] matching the given query parameters.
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
  Future<TugSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TugSession>(
      where: where?.call(TugSession.t),
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TugSession] by its [id] or null if no such row exists.
  Future<TugSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TugSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TugSession]s in the list and returns the inserted rows.
  ///
  /// The returned [TugSession]s will have their `id` fields set.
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
  Future<List<TugSession>> insert(
    _is.DatabaseSession session,
    List<TugSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TugSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TugSession] and returns the inserted row.
  ///
  /// The returned [TugSession] will have its `id` field set.
  Future<TugSession> insertRow(
    _is.DatabaseSession session,
    TugSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TugSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TugSession]s in the list and returns the resulting rows.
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
  /// The returned [TugSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugSession>> upsert(
    _is.DatabaseSession session,
    List<TugSession> rows, {
    required _is.ColumnSelections<TugSessionTable> conflictColumns,
    _is.ColumnSelections<TugSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TugSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TugSession>(
      rows,
      conflictColumns: conflictColumns(TugSession.t),
      updateColumns: updateColumns?.call(TugSession.t),
      updateWhere: updateWhere?.call(TugSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TugSession] and returns the resulting row.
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
  /// The returned [TugSession] will have its `id` field set.
  Future<TugSession?> upsertRow(
    _is.DatabaseSession session,
    TugSession row, {
    required _is.ColumnSelections<TugSessionTable> conflictColumns,
    _is.ColumnSelections<TugSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TugSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TugSession>(
      row,
      conflictColumns: conflictColumns(TugSession.t),
      updateColumns: updateColumns?.call(TugSession.t),
      updateWhere: updateWhere?.call(TugSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [TugSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugSession>> update(
    _is.DatabaseSession session,
    List<TugSession> rows, {
    _is.ColumnSelections<TugSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TugSession>(
      rows,
      columns: columns?.call(TugSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TugSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TugSession> updateRow(
    _is.DatabaseSession session,
    TugSession row, {
    _is.ColumnSelections<TugSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TugSession>(
      row,
      columns: columns?.call(TugSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TugSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TugSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TugSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TugSession>(
      id,
      columnValues: columnValues(TugSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TugSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TugSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TugSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TugSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TugSession>(
      columnValues: columnValues(TugSession.t.updateTable),
      where: where(TugSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TugSession]s in the list and returns the deleted rows.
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
  Future<List<TugSession>> delete(
    _is.DatabaseSession session,
    List<TugSession> rows, {
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TugSession>(
      rows,
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TugSession].
  Future<TugSession> deleteRow(
    _is.DatabaseSession session,
    TugSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TugSession>(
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
  Future<List<TugSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugSessionTable> where,
    _is.OrderByBuilder<TugSessionTable>? orderBy,
    _is.OrderByListBuilder<TugSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TugSession>(
      where: where(TugSession.t),
      orderBy: orderBy?.call(TugSession.t),
      orderByList: orderByList?.call(TugSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TugSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TugSession>(
      where: where?.call(TugSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TugSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TugSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TugSession>(
      where: where(TugSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
