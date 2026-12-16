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

abstract class SignalReaction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SignalReaction._({
    this.id,
    required this.signalId,
    required this.actorKey,
    required this.reactionType,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SignalReaction({
    int? id,
    required int signalId,
    required String actorKey,
    required String reactionType,
    DateTime? createdAt,
  }) = _SignalReactionImpl;

  factory SignalReaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return SignalReaction(
      id: jsonSerialization['id'] as int?,
      signalId: jsonSerialization['signalId'] as int,
      actorKey: jsonSerialization['actorKey'] as String,
      reactionType: jsonSerialization['reactionType'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SignalReactionTable();

  static const db = SignalReactionRepository._();

  @override
  int? id;

  int signalId;

  String actorKey;

  String reactionType;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SignalReaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SignalReaction copyWith({
    int? id,
    int? signalId,
    String? actorKey,
    String? reactionType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SignalReaction',
      if (id != null) 'id': id,
      'signalId': signalId,
      'actorKey': actorKey,
      'reactionType': reactionType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SignalReaction',
      if (id != null) 'id': id,
      'signalId': signalId,
      'actorKey': actorKey,
      'reactionType': reactionType,
      'createdAt': createdAt.toJson(),
    };
  }

  static SignalReactionInclude include() {
    return SignalReactionInclude._();
  }

  static SignalReactionIncludeList includeList({
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    SignalReactionInclude? include,
  }) {
    return SignalReactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SignalReactionImpl extends SignalReaction {
  _SignalReactionImpl({
    int? id,
    required int signalId,
    required String actorKey,
    required String reactionType,
    DateTime? createdAt,
  }) : super._(
         id: id,
         signalId: signalId,
         actorKey: actorKey,
         reactionType: reactionType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SignalReaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SignalReaction copyWith({
    Object? id = _Undefined,
    int? signalId,
    String? actorKey,
    String? reactionType,
    DateTime? createdAt,
  }) {
    return SignalReaction(
      id: id is int? ? id : this.id,
      signalId: signalId ?? this.signalId,
      actorKey: actorKey ?? this.actorKey,
      reactionType: reactionType ?? this.reactionType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SignalReactionUpdateTable extends _is.UpdateTable<SignalReactionTable> {
  SignalReactionUpdateTable(super.table);

  _is.ColumnValue<int, int> signalId(int value) => _is.ColumnValue(
    table.signalId,
    value,
  );

  _is.ColumnValue<String, String> actorKey(String value) => _is.ColumnValue(
    table.actorKey,
    value,
  );

  _is.ColumnValue<String, String> reactionType(String value) => _is.ColumnValue(
    table.reactionType,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SignalReactionTable extends _is.Table<int?> {
  SignalReactionTable({super.tableRelation})
    : super(tableName: 'signal_reaction') {
    updateTable = SignalReactionUpdateTable(this);
    signalId = _is.ColumnInt(
      'signalId',
      this,
    );
    actorKey = _is.ColumnString(
      'actorKey',
      this,
    );
    reactionType = _is.ColumnString(
      'reactionType',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SignalReactionUpdateTable updateTable;

  late final _is.ColumnInt signalId;

  late final _is.ColumnString actorKey;

  late final _is.ColumnString reactionType;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    signalId,
    actorKey,
    reactionType,
    createdAt,
  ];
}

class SignalReactionInclude extends _is.IncludeObject {
  SignalReactionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SignalReaction.t;
}

class SignalReactionIncludeList extends _is.IncludeList {
  SignalReactionIncludeList._({
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SignalReaction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SignalReaction.t;
}

class SignalReactionRepository {
  const SignalReactionRepository._();

  /// Returns a list of [SignalReaction]s matching the given query parameters.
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
  Future<List<SignalReaction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SignalReaction>(
      where: where?.call(SignalReaction.t),
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SignalReaction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SignalReaction.t`.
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
  _ida.Stream<List<SignalReaction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SignalReaction>(
      where: where?.call(SignalReaction.t),
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SignalReaction] matching the given query parameters.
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
  Future<SignalReaction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    int? offset,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SignalReaction>(
      where: where?.call(SignalReaction.t),
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SignalReaction] by its [id] or null if no such row exists.
  Future<SignalReaction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SignalReaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SignalReaction]s in the list and returns the inserted rows.
  ///
  /// The returned [SignalReaction]s will have their `id` fields set.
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
  Future<List<SignalReaction>> insert(
    _is.DatabaseSession session,
    List<SignalReaction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SignalReaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SignalReaction] and returns the inserted row.
  ///
  /// The returned [SignalReaction] will have its `id` field set.
  Future<SignalReaction> insertRow(
    _is.DatabaseSession session,
    SignalReaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SignalReaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SignalReaction]s in the list and returns the resulting rows.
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
  /// The returned [SignalReaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SignalReaction>> upsert(
    _is.DatabaseSession session,
    List<SignalReaction> rows, {
    required _is.ColumnSelections<SignalReactionTable> conflictColumns,
    _is.ColumnSelections<SignalReactionTable>? updateColumns,
    _is.WhereExpressionBuilder<SignalReactionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SignalReaction>(
      rows,
      conflictColumns: conflictColumns(SignalReaction.t),
      updateColumns: updateColumns?.call(SignalReaction.t),
      updateWhere: updateWhere?.call(SignalReaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SignalReaction] and returns the resulting row.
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
  /// The returned [SignalReaction] will have its `id` field set.
  Future<SignalReaction?> upsertRow(
    _is.DatabaseSession session,
    SignalReaction row, {
    required _is.ColumnSelections<SignalReactionTable> conflictColumns,
    _is.ColumnSelections<SignalReactionTable>? updateColumns,
    _is.WhereExpressionBuilder<SignalReactionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SignalReaction>(
      row,
      conflictColumns: conflictColumns(SignalReaction.t),
      updateColumns: updateColumns?.call(SignalReaction.t),
      updateWhere: updateWhere?.call(SignalReaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [SignalReaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SignalReaction>> update(
    _is.DatabaseSession session,
    List<SignalReaction> rows, {
    _is.ColumnSelections<SignalReactionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SignalReaction>(
      rows,
      columns: columns?.call(SignalReaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SignalReaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SignalReaction> updateRow(
    _is.DatabaseSession session,
    SignalReaction row, {
    _is.ColumnSelections<SignalReactionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SignalReaction>(
      row,
      columns: columns?.call(SignalReaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SignalReaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SignalReaction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SignalReactionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SignalReaction>(
      id,
      columnValues: columnValues(SignalReaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SignalReaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SignalReaction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SignalReactionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SignalReactionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SignalReaction>(
      columnValues: columnValues(SignalReaction.t.updateTable),
      where: where(SignalReaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SignalReaction]s in the list and returns the deleted rows.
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
  Future<List<SignalReaction>> delete(
    _is.DatabaseSession session,
    List<SignalReaction> rows, {
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SignalReaction>(
      rows,
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SignalReaction].
  Future<SignalReaction> deleteRow(
    _is.DatabaseSession session,
    SignalReaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SignalReaction>(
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
  Future<List<SignalReaction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SignalReactionTable> where,
    _is.OrderByBuilder<SignalReactionTable>? orderBy,
    _is.OrderByListBuilder<SignalReactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SignalReaction>(
      where: where(SignalReaction.t),
      orderBy: orderBy?.call(SignalReaction.t),
      orderByList: orderByList?.call(SignalReaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SignalReactionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SignalReaction>(
      where: where?.call(SignalReaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SignalReaction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SignalReactionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SignalReaction>(
      where: where(SignalReaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
