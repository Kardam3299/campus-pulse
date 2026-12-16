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

abstract class ZoneCheckIn
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ZoneCheckIn._({
    this.id,
    required this.zoneId,
    this.userId,
    required this.userName,
    required this.crowdEstimate,
    required this.noiseLevel,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ZoneCheckIn({
    int? id,
    required int zoneId,
    _is.UuidValue? userId,
    required String userName,
    required int crowdEstimate,
    required String noiseLevel,
    String? note,
    DateTime? createdAt,
  }) = _ZoneCheckInImpl;

  factory ZoneCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return ZoneCheckIn(
      id: jsonSerialization['id'] as int?,
      zoneId: jsonSerialization['zoneId'] as int,
      userId: jsonSerialization['userId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      userName: jsonSerialization['userName'] as String,
      crowdEstimate: jsonSerialization['crowdEstimate'] as int,
      noiseLevel: jsonSerialization['noiseLevel'] as String,
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ZoneCheckInTable();

  static const db = ZoneCheckInRepository._();

  @override
  int? id;

  int zoneId;

  _is.UuidValue? userId;

  String userName;

  int crowdEstimate;

  String noiseLevel;

  String? note;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ZoneCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ZoneCheckIn copyWith({
    int? id,
    int? zoneId,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? userName,
    int? crowdEstimate,
    String? noiseLevel,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ZoneCheckIn',
      if (id != null) 'id': id,
      'zoneId': zoneId,
      if (userId != null) 'userId': userId?.toJson(),
      'userName': userName,
      'crowdEstimate': crowdEstimate,
      'noiseLevel': noiseLevel,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ZoneCheckIn',
      if (id != null) 'id': id,
      'zoneId': zoneId,
      if (userId != null) 'userId': userId?.toJson(),
      'userName': userName,
      'crowdEstimate': crowdEstimate,
      'noiseLevel': noiseLevel,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  static ZoneCheckInInclude include() {
    return ZoneCheckInInclude._();
  }

  static ZoneCheckInIncludeList includeList({
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    ZoneCheckInInclude? include,
  }) {
    return ZoneCheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ZoneCheckInImpl extends ZoneCheckIn {
  _ZoneCheckInImpl({
    int? id,
    required int zoneId,
    _is.UuidValue? userId,
    required String userName,
    required int crowdEstimate,
    required String noiseLevel,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         zoneId: zoneId,
         userId: userId,
         userName: userName,
         crowdEstimate: crowdEstimate,
         noiseLevel: noiseLevel,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ZoneCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ZoneCheckIn copyWith({
    Object? id = _Undefined,
    int? zoneId,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? userName,
    int? crowdEstimate,
    String? noiseLevel,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return ZoneCheckIn(
      id: id is int? ? id : this.id,
      zoneId: zoneId ?? this.zoneId,
      userId: userId is _is.UndefinedSentinel ? this.userId : userId,
      userName: userName ?? this.userName,
      crowdEstimate: crowdEstimate ?? this.crowdEstimate,
      noiseLevel: noiseLevel ?? this.noiseLevel,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ZoneCheckInUpdateTable extends _is.UpdateTable<ZoneCheckInTable> {
  ZoneCheckInUpdateTable(super.table);

  _is.ColumnValue<int, int> zoneId(int value) => _is.ColumnValue(
    table.zoneId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> userName(String value) => _is.ColumnValue(
    table.userName,
    value,
  );

  _is.ColumnValue<int, int> crowdEstimate(int value) => _is.ColumnValue(
    table.crowdEstimate,
    value,
  );

  _is.ColumnValue<String, String> noiseLevel(String value) => _is.ColumnValue(
    table.noiseLevel,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ZoneCheckInTable extends _is.Table<int?> {
  ZoneCheckInTable({super.tableRelation}) : super(tableName: 'zone_checkin') {
    updateTable = ZoneCheckInUpdateTable(this);
    zoneId = _is.ColumnInt(
      'zoneId',
      this,
    );
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    userName = _is.ColumnString(
      'userName',
      this,
    );
    crowdEstimate = _is.ColumnInt(
      'crowdEstimate',
      this,
    );
    noiseLevel = _is.ColumnString(
      'noiseLevel',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ZoneCheckInUpdateTable updateTable;

  late final _is.ColumnInt zoneId;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString userName;

  late final _is.ColumnInt crowdEstimate;

  late final _is.ColumnString noiseLevel;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    zoneId,
    userId,
    userName,
    crowdEstimate,
    noiseLevel,
    note,
    createdAt,
  ];
}

class ZoneCheckInInclude extends _is.IncludeObject {
  ZoneCheckInInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ZoneCheckIn.t;
}

class ZoneCheckInIncludeList extends _is.IncludeList {
  ZoneCheckInIncludeList._({
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ZoneCheckIn.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ZoneCheckIn.t;
}

class ZoneCheckInRepository {
  const ZoneCheckInRepository._();

  /// Returns a list of [ZoneCheckIn]s matching the given query parameters.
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
  Future<List<ZoneCheckIn>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ZoneCheckIn>(
      where: where?.call(ZoneCheckIn.t),
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ZoneCheckIn]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ZoneCheckIn.t`.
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
  _ida.Stream<List<ZoneCheckIn>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ZoneCheckIn>(
      where: where?.call(ZoneCheckIn.t),
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ZoneCheckIn] matching the given query parameters.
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
  Future<ZoneCheckIn?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    int? offset,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ZoneCheckIn>(
      where: where?.call(ZoneCheckIn.t),
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ZoneCheckIn] by its [id] or null if no such row exists.
  Future<ZoneCheckIn?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ZoneCheckIn>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ZoneCheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [ZoneCheckIn]s will have their `id` fields set.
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
  Future<List<ZoneCheckIn>> insert(
    _is.DatabaseSession session,
    List<ZoneCheckIn> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ZoneCheckIn>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ZoneCheckIn] and returns the inserted row.
  ///
  /// The returned [ZoneCheckIn] will have its `id` field set.
  Future<ZoneCheckIn> insertRow(
    _is.DatabaseSession session,
    ZoneCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ZoneCheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ZoneCheckIn]s in the list and returns the resulting rows.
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
  /// The returned [ZoneCheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ZoneCheckIn>> upsert(
    _is.DatabaseSession session,
    List<ZoneCheckIn> rows, {
    required _is.ColumnSelections<ZoneCheckInTable> conflictColumns,
    _is.ColumnSelections<ZoneCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<ZoneCheckInTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ZoneCheckIn>(
      rows,
      conflictColumns: conflictColumns(ZoneCheckIn.t),
      updateColumns: updateColumns?.call(ZoneCheckIn.t),
      updateWhere: updateWhere?.call(ZoneCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ZoneCheckIn] and returns the resulting row.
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
  /// The returned [ZoneCheckIn] will have its `id` field set.
  Future<ZoneCheckIn?> upsertRow(
    _is.DatabaseSession session,
    ZoneCheckIn row, {
    required _is.ColumnSelections<ZoneCheckInTable> conflictColumns,
    _is.ColumnSelections<ZoneCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<ZoneCheckInTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ZoneCheckIn>(
      row,
      conflictColumns: conflictColumns(ZoneCheckIn.t),
      updateColumns: updateColumns?.call(ZoneCheckIn.t),
      updateWhere: updateWhere?.call(ZoneCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates all [ZoneCheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ZoneCheckIn>> update(
    _is.DatabaseSession session,
    List<ZoneCheckIn> rows, {
    _is.ColumnSelections<ZoneCheckInTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ZoneCheckIn>(
      rows,
      columns: columns?.call(ZoneCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ZoneCheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ZoneCheckIn> updateRow(
    _is.DatabaseSession session,
    ZoneCheckIn row, {
    _is.ColumnSelections<ZoneCheckInTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ZoneCheckIn>(
      row,
      columns: columns?.call(ZoneCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ZoneCheckIn] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ZoneCheckIn?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ZoneCheckInUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ZoneCheckIn>(
      id,
      columnValues: columnValues(ZoneCheckIn.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ZoneCheckIn]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ZoneCheckIn>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ZoneCheckInUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ZoneCheckInTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ZoneCheckIn>(
      columnValues: columnValues(ZoneCheckIn.t.updateTable),
      where: where(ZoneCheckIn.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ZoneCheckIn]s in the list and returns the deleted rows.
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
  Future<List<ZoneCheckIn>> delete(
    _is.DatabaseSession session,
    List<ZoneCheckIn> rows, {
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ZoneCheckIn>(
      rows,
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ZoneCheckIn].
  Future<ZoneCheckIn> deleteRow(
    _is.DatabaseSession session,
    ZoneCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ZoneCheckIn>(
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
  Future<List<ZoneCheckIn>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ZoneCheckInTable> where,
    _is.OrderByBuilder<ZoneCheckInTable>? orderBy,
    _is.OrderByListBuilder<ZoneCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ZoneCheckIn>(
      where: where(ZoneCheckIn.t),
      orderBy: orderBy?.call(ZoneCheckIn.t),
      orderByList: orderByList?.call(ZoneCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ZoneCheckInTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ZoneCheckIn>(
      where: where?.call(ZoneCheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ZoneCheckIn] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ZoneCheckInTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ZoneCheckIn>(
      where: where(ZoneCheckIn.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
