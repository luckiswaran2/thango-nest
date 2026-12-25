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

abstract class QuestSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuestSession._({
    this.id,
    required this.roomId,
    _iscgt8z6.ActivityStatus? status,
    required this.mysteryTitle,
    required this.mysteryDescription,
    this.answerHash,
    this.answerReveal,
    int? guessesRemaining,
    bool? isSolved,
    this.winningParticipantId,
    int? version,
    DateTime? startedAt,
    this.endedAt,
  }) : status = status ?? _iscgt8z6.ActivityStatus.waiting,
       guessesRemaining = guessesRemaining ?? 5,
       isSolved = isSolved ?? false,
       version = version ?? 1,
       startedAt = startedAt ?? DateTime.now();

  factory QuestSession({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    required String mysteryTitle,
    required String mysteryDescription,
    String? answerHash,
    String? answerReveal,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _QuestSessionImpl;

  factory QuestSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _iscgt8z6.ActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      mysteryTitle: jsonSerialization['mysteryTitle'] as String,
      mysteryDescription: jsonSerialization['mysteryDescription'] as String,
      answerHash: jsonSerialization['answerHash'] as String?,
      answerReveal: jsonSerialization['answerReveal'] as String?,
      guessesRemaining: jsonSerialization['guessesRemaining'] as int?,
      isSolved: jsonSerialization['isSolved'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSolved']),
      winningParticipantId: jsonSerialization['winningParticipantId'] as int?,
      version: jsonSerialization['version'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = QuestSessionTable();

  static const db = QuestSessionRepository._();

  @override
  int? id;

  int roomId;

  _iscgt8z6.ActivityStatus status;

  String mysteryTitle;

  String mysteryDescription;

  String? answerHash;

  String? answerReveal;

  int guessesRemaining;

  bool isSolved;

  int? winningParticipantId;

  int version;

  DateTime startedAt;

  DateTime? endedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuestSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestSession copyWith({
    int? id,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    String? answerHash,
    String? answerReveal,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      if (answerHash != null) 'answerHash': answerHash,
      if (answerReveal != null) 'answerReveal': answerReveal,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      'status': status.toJson(),
      'mysteryTitle': mysteryTitle,
      'mysteryDescription': mysteryDescription,
      'guessesRemaining': guessesRemaining,
      'isSolved': isSolved,
      if (winningParticipantId != null)
        'winningParticipantId': winningParticipantId,
      'version': version,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  static QuestSessionInclude include() {
    return QuestSessionInclude._();
  }

  static QuestSessionIncludeList includeList({
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    QuestSessionInclude? include,
  }) {
    return QuestSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestSessionImpl extends QuestSession {
  _QuestSessionImpl({
    int? id,
    required int roomId,
    _iscgt8z6.ActivityStatus? status,
    required String mysteryTitle,
    required String mysteryDescription,
    String? answerHash,
    String? answerReveal,
    int? guessesRemaining,
    bool? isSolved,
    int? winningParticipantId,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         status: status,
         mysteryTitle: mysteryTitle,
         mysteryDescription: mysteryDescription,
         answerHash: answerHash,
         answerReveal: answerReveal,
         guessesRemaining: guessesRemaining,
         isSolved: isSolved,
         winningParticipantId: winningParticipantId,
         version: version,
         startedAt: startedAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [QuestSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    _iscgt8z6.ActivityStatus? status,
    String? mysteryTitle,
    String? mysteryDescription,
    Object? answerHash = _Undefined,
    Object? answerReveal = _Undefined,
    int? guessesRemaining,
    bool? isSolved,
    Object? winningParticipantId = _Undefined,
    int? version,
    DateTime? startedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  }) {
    return QuestSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      mysteryTitle: mysteryTitle ?? this.mysteryTitle,
      mysteryDescription: mysteryDescription ?? this.mysteryDescription,
      answerHash: answerHash is String? ? answerHash : this.answerHash,
      answerReveal: answerReveal is String? ? answerReveal : this.answerReveal,
      guessesRemaining: guessesRemaining ?? this.guessesRemaining,
      isSolved: isSolved ?? this.isSolved,
      winningParticipantId: winningParticipantId is int?
          ? winningParticipantId
          : this.winningParticipantId,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class QuestSessionUpdateTable extends _is.UpdateTable<QuestSessionTable> {
  QuestSessionUpdateTable(super.table);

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

  _is.ColumnValue<String, String> mysteryTitle(String value) => _is.ColumnValue(
    table.mysteryTitle,
    value,
  );

  _is.ColumnValue<String, String> mysteryDescription(String value) =>
      _is.ColumnValue(
        table.mysteryDescription,
        value,
      );

  _is.ColumnValue<String, String> answerHash(String? value) => _is.ColumnValue(
    table.answerHash,
    value,
  );

  _is.ColumnValue<String, String> answerReveal(String? value) =>
      _is.ColumnValue(
        table.answerReveal,
        value,
      );

  _is.ColumnValue<int, int> guessesRemaining(int value) => _is.ColumnValue(
    table.guessesRemaining,
    value,
  );

  _is.ColumnValue<bool, bool> isSolved(bool value) => _is.ColumnValue(
    table.isSolved,
    value,
  );

  _is.ColumnValue<int, int> winningParticipantId(int? value) => _is.ColumnValue(
    table.winningParticipantId,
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

class QuestSessionTable extends _is.Table<int?> {
  QuestSessionTable({super.tableRelation}) : super(tableName: 'quest_session') {
    updateTable = QuestSessionUpdateTable(this);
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
    mysteryTitle = _is.ColumnString(
      'mysteryTitle',
      this,
    );
    mysteryDescription = _is.ColumnString(
      'mysteryDescription',
      this,
    );
    answerHash = _is.ColumnString(
      'answerHash',
      this,
    );
    answerReveal = _is.ColumnString(
      'answerReveal',
      this,
    );
    guessesRemaining = _is.ColumnInt(
      'guessesRemaining',
      this,
      hasDefault: true,
    );
    isSolved = _is.ColumnBool(
      'isSolved',
      this,
      hasDefault: true,
    );
    winningParticipantId = _is.ColumnInt(
      'winningParticipantId',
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
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final QuestSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_iscgt8z6.ActivityStatus> status;

  late final _is.ColumnString mysteryTitle;

  late final _is.ColumnString mysteryDescription;

  late final _is.ColumnString answerHash;

  late final _is.ColumnString answerReveal;

  late final _is.ColumnInt guessesRemaining;

  late final _is.ColumnBool isSolved;

  late final _is.ColumnInt winningParticipantId;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    status,
    mysteryTitle,
    mysteryDescription,
    answerHash,
    answerReveal,
    guessesRemaining,
    isSolved,
    winningParticipantId,
    version,
    startedAt,
    endedAt,
  ];
}

class QuestSessionInclude extends _is.IncludeObject {
  QuestSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuestSession.t;
}

class QuestSessionIncludeList extends _is.IncludeList {
  QuestSessionIncludeList._({
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuestSession.t;
}

class QuestSessionRepository {
  const QuestSessionRepository._();

  /// Returns a list of [QuestSession]s matching the given query parameters.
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
  Future<List<QuestSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestSession>(
      where: where?.call(QuestSession.t),
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuestSession.t`.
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
  _ida.Stream<List<QuestSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestSession>(
      where: where?.call(QuestSession.t),
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestSession] matching the given query parameters.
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
  Future<QuestSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestSession>(
      where: where?.call(QuestSession.t),
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestSession] by its [id] or null if no such row exists.
  Future<QuestSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestSession]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestSession]s will have their `id` fields set.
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
  Future<List<QuestSession>> insert(
    _is.DatabaseSession session,
    List<QuestSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestSession] and returns the inserted row.
  ///
  /// The returned [QuestSession] will have its `id` field set.
  Future<QuestSession> insertRow(
    _is.DatabaseSession session,
    QuestSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestSession]s in the list and returns the resulting rows.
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
  /// The returned [QuestSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestSession>> upsert(
    _is.DatabaseSession session,
    List<QuestSession> rows, {
    required _is.ColumnSelections<QuestSessionTable> conflictColumns,
    _is.ColumnSelections<QuestSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestSession>(
      rows,
      conflictColumns: conflictColumns(QuestSession.t),
      updateColumns: updateColumns?.call(QuestSession.t),
      updateWhere: updateWhere?.call(QuestSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestSession] and returns the resulting row.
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
  /// The returned [QuestSession] will have its `id` field set.
  Future<QuestSession?> upsertRow(
    _is.DatabaseSession session,
    QuestSession row, {
    required _is.ColumnSelections<QuestSessionTable> conflictColumns,
    _is.ColumnSelections<QuestSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestSession>(
      row,
      conflictColumns: conflictColumns(QuestSession.t),
      updateColumns: updateColumns?.call(QuestSession.t),
      updateWhere: updateWhere?.call(QuestSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestSession>> update(
    _is.DatabaseSession session,
    List<QuestSession> rows, {
    _is.ColumnSelections<QuestSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestSession>(
      rows,
      columns: columns?.call(QuestSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestSession> updateRow(
    _is.DatabaseSession session,
    QuestSession row, {
    _is.ColumnSelections<QuestSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestSession>(
      row,
      columns: columns?.call(QuestSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuestSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestSession>(
      id,
      columnValues: columnValues(QuestSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestSession>(
      columnValues: columnValues(QuestSession.t.updateTable),
      where: where(QuestSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestSession]s in the list and returns the deleted rows.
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
  Future<List<QuestSession>> delete(
    _is.DatabaseSession session,
    List<QuestSession> rows, {
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestSession>(
      rows,
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestSession].
  Future<QuestSession> deleteRow(
    _is.DatabaseSession session,
    QuestSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestSession>(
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
  Future<List<QuestSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestSessionTable> where,
    _is.OrderByBuilder<QuestSessionTable>? orderBy,
    _is.OrderByListBuilder<QuestSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestSession>(
      where: where(QuestSession.t),
      orderBy: orderBy?.call(QuestSession.t),
      orderByList: orderByList?.call(QuestSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestSession>(
      where: where?.call(QuestSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestSession>(
      where: where(QuestSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
