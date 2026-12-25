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

abstract class ConcertSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ConcertSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.active,
       activePattern = activePattern ?? 'wave',
       activeColor = activeColor ?? 4294929226,
       secondaryColor = secondaryColor ?? 4294948941,
       intensity = intensity ?? 0.8,
       beatIntervalMs = beatIntervalMs ?? 600,
       startAt = startAt ?? DateTime.now(),
       currentSequence = currentSequence ?? 1,
       version = version ?? 1,
       createdAt = createdAt ?? DateTime.now();

  factory ConcertSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt,
  }) = _ConcertSessionImpl;

  factory ConcertSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConcertSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      activePattern: jsonSerialization['activePattern'] as String?,
      activeColor: jsonSerialization['activeColor'] as int?,
      secondaryColor: jsonSerialization['secondaryColor'] as int?,
      intensity: (jsonSerialization['intensity'] as num?)?.toDouble(),
      beatIntervalMs: jsonSerialization['beatIntervalMs'] as int?,
      startAt: jsonSerialization['startAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startAt']),
      currentSequence: jsonSerialization['currentSequence'] as int?,
      version: jsonSerialization['version'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = ConcertSessionTable();

  static const db = ConcertSessionRepository._();

  @override
  int? id;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  String activePattern;

  int activeColor;

  int secondaryColor;

  double intensity;

  int beatIntervalMs;

  DateTime startAt;

  int currentSequence;

  int version;

  DateTime createdAt;

  DateTime? endedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConcertSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConcertSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConcertSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'activePattern': activePattern,
      'activeColor': activeColor,
      'secondaryColor': secondaryColor,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
      'startAt': startAt.toJson(),
      'currentSequence': currentSequence,
      'version': version,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConcertSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'activePattern': activePattern,
      'activeColor': activeColor,
      'secondaryColor': secondaryColor,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
      'startAt': startAt.toJson(),
      'currentSequence': currentSequence,
      'version': version,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  static ConcertSessionInclude include() {
    return ConcertSessionInclude._();
  }

  static ConcertSessionIncludeList includeList({
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    ConcertSessionInclude? include,
  }) {
    return ConcertSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConcertSessionImpl extends ConcertSession {
  _ConcertSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         activePattern: activePattern,
         activeColor: activeColor,
         secondaryColor: secondaryColor,
         intensity: intensity,
         beatIntervalMs: beatIntervalMs,
         startAt: startAt,
         currentSequence: currentSequence,
         version: version,
         createdAt: createdAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [ConcertSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConcertSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? activePattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    DateTime? startAt,
    int? currentSequence,
    int? version,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  }) {
    return ConcertSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      activePattern: activePattern ?? this.activePattern,
      activeColor: activeColor ?? this.activeColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      intensity: intensity ?? this.intensity,
      beatIntervalMs: beatIntervalMs ?? this.beatIntervalMs,
      startAt: startAt ?? this.startAt,
      currentSequence: currentSequence ?? this.currentSequence,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class ConcertSessionUpdateTable extends _is.UpdateTable<ConcertSessionTable> {
  ConcertSessionUpdateTable(super.table);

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

  _is.ColumnValue<String, String> activePattern(String value) =>
      _is.ColumnValue(
        table.activePattern,
        value,
      );

  _is.ColumnValue<int, int> activeColor(int value) => _is.ColumnValue(
    table.activeColor,
    value,
  );

  _is.ColumnValue<int, int> secondaryColor(int value) => _is.ColumnValue(
    table.secondaryColor,
    value,
  );

  _is.ColumnValue<double, double> intensity(double value) => _is.ColumnValue(
    table.intensity,
    value,
  );

  _is.ColumnValue<int, int> beatIntervalMs(int value) => _is.ColumnValue(
    table.beatIntervalMs,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startAt(DateTime value) =>
      _is.ColumnValue(
        table.startAt,
        value,
      );

  _is.ColumnValue<int, int> currentSequence(int value) => _is.ColumnValue(
    table.currentSequence,
    value,
  );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class ConcertSessionTable extends _is.Table<int?> {
  ConcertSessionTable({super.tableRelation})
    : super(tableName: 'concert_session') {
    updateTable = ConcertSessionUpdateTable(this);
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
    activePattern = _is.ColumnString(
      'activePattern',
      this,
      hasDefault: true,
    );
    activeColor = _is.ColumnInt(
      'activeColor',
      this,
      hasDefault: true,
    );
    secondaryColor = _is.ColumnInt(
      'secondaryColor',
      this,
      hasDefault: true,
    );
    intensity = _is.ColumnDouble(
      'intensity',
      this,
      hasDefault: true,
    );
    beatIntervalMs = _is.ColumnInt(
      'beatIntervalMs',
      this,
      hasDefault: true,
    );
    startAt = _is.ColumnDateTime(
      'startAt',
      this,
      hasDefault: true,
    );
    currentSequence = _is.ColumnInt(
      'currentSequence',
      this,
      hasDefault: true,
    );
    version = _is.ColumnInt(
      'version',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final ConcertSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_iscgt8z6.ActivityStatus> status;

  late final _is.ColumnString activePattern;

  late final _is.ColumnInt activeColor;

  late final _is.ColumnInt secondaryColor;

  late final _is.ColumnDouble intensity;

  late final _is.ColumnInt beatIntervalMs;

  late final _is.ColumnDateTime startAt;

  late final _is.ColumnInt currentSequence;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    status,
    activePattern,
    activeColor,
    secondaryColor,
    intensity,
    beatIntervalMs,
    startAt,
    currentSequence,
    version,
    createdAt,
    endedAt,
  ];
}

class ConcertSessionInclude extends _is.IncludeObject {
  ConcertSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConcertSession.t;
}

class ConcertSessionIncludeList extends _is.IncludeList {
  ConcertSessionIncludeList._({
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConcertSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConcertSession.t;
}

class ConcertSessionRepository {
  const ConcertSessionRepository._();

  /// Returns a list of [ConcertSession]s matching the given query parameters.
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
  Future<List<ConcertSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConcertSession>(
      where: where?.call(ConcertSession.t),
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConcertSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConcertSession.t`.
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
  _ida.Stream<List<ConcertSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConcertSession>(
      where: where?.call(ConcertSession.t),
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConcertSession] matching the given query parameters.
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
  Future<ConcertSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConcertSession>(
      where: where?.call(ConcertSession.t),
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConcertSession] by its [id] or null if no such row exists.
  Future<ConcertSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConcertSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConcertSession]s in the list and returns the inserted rows.
  ///
  /// The returned [ConcertSession]s will have their `id` fields set.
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
  Future<List<ConcertSession>> insert(
    _is.DatabaseSession session,
    List<ConcertSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConcertSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConcertSession] and returns the inserted row.
  ///
  /// The returned [ConcertSession] will have its `id` field set.
  Future<ConcertSession> insertRow(
    _is.DatabaseSession session,
    ConcertSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConcertSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConcertSession]s in the list and returns the resulting rows.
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
  /// The returned [ConcertSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertSession>> upsert(
    _is.DatabaseSession session,
    List<ConcertSession> rows, {
    required _is.ColumnSelections<ConcertSessionTable> conflictColumns,
    _is.ColumnSelections<ConcertSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ConcertSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConcertSession>(
      rows,
      conflictColumns: conflictColumns(ConcertSession.t),
      updateColumns: updateColumns?.call(ConcertSession.t),
      updateWhere: updateWhere?.call(ConcertSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConcertSession] and returns the resulting row.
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
  /// The returned [ConcertSession] will have its `id` field set.
  Future<ConcertSession?> upsertRow(
    _is.DatabaseSession session,
    ConcertSession row, {
    required _is.ColumnSelections<ConcertSessionTable> conflictColumns,
    _is.ColumnSelections<ConcertSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ConcertSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConcertSession>(
      row,
      conflictColumns: conflictColumns(ConcertSession.t),
      updateColumns: updateColumns?.call(ConcertSession.t),
      updateWhere: updateWhere?.call(ConcertSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConcertSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertSession>> update(
    _is.DatabaseSession session,
    List<ConcertSession> rows, {
    _is.ColumnSelections<ConcertSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConcertSession>(
      rows,
      columns: columns?.call(ConcertSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConcertSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConcertSession> updateRow(
    _is.DatabaseSession session,
    ConcertSession row, {
    _is.ColumnSelections<ConcertSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConcertSession>(
      row,
      columns: columns?.call(ConcertSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConcertSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConcertSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConcertSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConcertSession>(
      id,
      columnValues: columnValues(ConcertSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConcertSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConcertSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConcertSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ConcertSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConcertSession>(
      columnValues: columnValues(ConcertSession.t.updateTable),
      where: where(ConcertSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConcertSession]s in the list and returns the deleted rows.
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
  Future<List<ConcertSession>> delete(
    _is.DatabaseSession session,
    List<ConcertSession> rows, {
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConcertSession>(
      rows,
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConcertSession].
  Future<ConcertSession> deleteRow(
    _is.DatabaseSession session,
    ConcertSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConcertSession>(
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
  Future<List<ConcertSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConcertSessionTable> where,
    _is.OrderByBuilder<ConcertSessionTable>? orderBy,
    _is.OrderByListBuilder<ConcertSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConcertSession>(
      where: where(ConcertSession.t),
      orderBy: orderBy?.call(ConcertSession.t),
      orderByList: orderByList?.call(ConcertSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConcertSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConcertSession>(
      where: where?.call(ConcertSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConcertSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConcertSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConcertSession>(
      where: where(ConcertSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
