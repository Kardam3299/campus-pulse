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
import '../pulse/signal_category.dart' as _i68i455f;

abstract class CampusSignal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusSignal._({
    this.id,
    required this.zoneId,
    required this.zoneName,
    required this.title,
    required this.description,
    required this.category,
    this.authorUserId,
    required this.authorName,
    int? boostCount,
    int? rsvpCount,
    this.spotsLeft,
    required this.expiresAt,
    DateTime? createdAt,
    bool? isActive,
  }) : boostCount = boostCount ?? 0,
       rsvpCount = rsvpCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       isActive = isActive ?? true;

  factory CampusSignal({
    int? id,
    required int zoneId,
    required String zoneName,
    required String title,
    required String description,
    required _i68i455f.SignalCategory category,
    _is.UuidValue? authorUserId,
    required String authorName,
    int? boostCount,
    int? rsvpCount,
    int? spotsLeft,
    required DateTime expiresAt,
    DateTime? createdAt,
    bool? isActive,
  }) = _CampusSignalImpl;

  factory CampusSignal.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusSignal(
      id: jsonSerialization['id'] as int?,
      zoneId: jsonSerialization['zoneId'] as int,
      zoneName: jsonSerialization['zoneName'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _i68i455f.SignalCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      authorUserId: jsonSerialization['authorUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authorUserId'],
            ),
      authorName: jsonSerialization['authorName'] as String,
      boostCount: jsonSerialization['boostCount'] as int?,
      rsvpCount: jsonSerialization['rsvpCount'] as int?,
      spotsLeft: jsonSerialization['spotsLeft'] as int?,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = CampusSignalTable();

  static const db = CampusSignalRepository._();

  @override
  int? id;

  int zoneId;

  String zoneName;

  String title;

  String description;

  _i68i455f.SignalCategory category;

  _is.UuidValue? authorUserId;

  String authorName;

  int boostCount;

  int rsvpCount;

  int? spotsLeft;

  DateTime expiresAt;

  DateTime createdAt;

  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusSignal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusSignal copyWith({
    int? id,
    int? zoneId,
    String? zoneName,
    String? title,
    String? description,
    _i68i455f.SignalCategory? category,
    _is.UuidValue? authorUserId = const _is.$UndefinedUuidValue(),
    String? authorName,
    int? boostCount,
    int? rsvpCount,
    int? spotsLeft,
    DateTime? expiresAt,
    DateTime? createdAt,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusSignal',
      if (id != null) 'id': id,
      'zoneId': zoneId,
      'zoneName': zoneName,
      'title': title,
      'description': description,
      'category': category.toJson(),
      if (authorUserId != null) 'authorUserId': authorUserId?.toJson(),
      'authorName': authorName,
      'boostCount': boostCount,
      'rsvpCount': rsvpCount,
      if (spotsLeft != null) 'spotsLeft': spotsLeft,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusSignal',
      if (id != null) 'id': id,
      'zoneId': zoneId,
      'zoneName': zoneName,
      'title': title,
      'description': description,
      'category': category.toJson(),
      if (authorUserId != null) 'authorUserId': authorUserId?.toJson(),
      'authorName': authorName,
      'boostCount': boostCount,
      'rsvpCount': rsvpCount,
      if (spotsLeft != null) 'spotsLeft': spotsLeft,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      'isActive': isActive,
    };
  }

  static CampusSignalInclude include() {
    return CampusSignalInclude._();
  }

  static CampusSignalIncludeList includeList({
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    CampusSignalInclude? include,
  }) {
    return CampusSignalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusSignalImpl extends CampusSignal {
  _CampusSignalImpl({
    int? id,
    required int zoneId,
    required String zoneName,
    required String title,
    required String description,
    required _i68i455f.SignalCategory category,
    _is.UuidValue? authorUserId,
    required String authorName,
    int? boostCount,
    int? rsvpCount,
    int? spotsLeft,
    required DateTime expiresAt,
    DateTime? createdAt,
    bool? isActive,
  }) : super._(
         id: id,
         zoneId: zoneId,
         zoneName: zoneName,
         title: title,
         description: description,
         category: category,
         authorUserId: authorUserId,
         authorName: authorName,
         boostCount: boostCount,
         rsvpCount: rsvpCount,
         spotsLeft: spotsLeft,
         expiresAt: expiresAt,
         createdAt: createdAt,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [CampusSignal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusSignal copyWith({
    Object? id = _Undefined,
    int? zoneId,
    String? zoneName,
    String? title,
    String? description,
    _i68i455f.SignalCategory? category,
    _is.UuidValue? authorUserId = const _is.$UndefinedUuidValue(),
    String? authorName,
    int? boostCount,
    int? rsvpCount,
    Object? spotsLeft = _Undefined,
    DateTime? expiresAt,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return CampusSignal(
      id: id is int? ? id : this.id,
      zoneId: zoneId ?? this.zoneId,
      zoneName: zoneName ?? this.zoneName,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      authorUserId: authorUserId is _is.UndefinedSentinel
          ? this.authorUserId
          : authorUserId,
      authorName: authorName ?? this.authorName,
      boostCount: boostCount ?? this.boostCount,
      rsvpCount: rsvpCount ?? this.rsvpCount,
      spotsLeft: spotsLeft is int? ? spotsLeft : this.spotsLeft,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

class CampusSignalUpdateTable extends _is.UpdateTable<CampusSignalTable> {
  CampusSignalUpdateTable(super.table);

  _is.ColumnValue<int, int> zoneId(int value) => _is.ColumnValue(
    table.zoneId,
    value,
  );

  _is.ColumnValue<String, String> zoneName(String value) => _is.ColumnValue(
    table.zoneName,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_i68i455f.SignalCategory, _i68i455f.SignalCategory> category(
    _i68i455f.SignalCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authorUserId,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<int, int> boostCount(int value) => _is.ColumnValue(
    table.boostCount,
    value,
  );

  _is.ColumnValue<int, int> rsvpCount(int value) => _is.ColumnValue(
    table.rsvpCount,
    value,
  );

  _is.ColumnValue<int, int> spotsLeft(int? value) => _is.ColumnValue(
    table.spotsLeft,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class CampusSignalTable extends _is.Table<int?> {
  CampusSignalTable({super.tableRelation}) : super(tableName: 'campus_signal') {
    updateTable = CampusSignalUpdateTable(this);
    zoneId = _is.ColumnInt(
      'zoneId',
      this,
    );
    zoneName = _is.ColumnString(
      'zoneName',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    authorUserId = _is.ColumnUuid(
      'authorUserId',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    boostCount = _is.ColumnInt(
      'boostCount',
      this,
      hasDefault: true,
    );
    rsvpCount = _is.ColumnInt(
      'rsvpCount',
      this,
      hasDefault: true,
    );
    spotsLeft = _is.ColumnInt(
      'spotsLeft',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final CampusSignalUpdateTable updateTable;

  late final _is.ColumnInt zoneId;

  late final _is.ColumnString zoneName;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_i68i455f.SignalCategory> category;

  late final _is.ColumnUuid authorUserId;

  late final _is.ColumnString authorName;

  late final _is.ColumnInt boostCount;

  late final _is.ColumnInt rsvpCount;

  late final _is.ColumnInt spotsLeft;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    zoneId,
    zoneName,
    title,
    description,
    category,
    authorUserId,
    authorName,
    boostCount,
    rsvpCount,
    spotsLeft,
    expiresAt,
    createdAt,
    isActive,
  ];
}

class CampusSignalInclude extends _is.IncludeObject {
  CampusSignalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusSignal.t;
}

class CampusSignalIncludeList extends _is.IncludeList {
  CampusSignalIncludeList._({
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusSignal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusSignal.t;
}

class CampusSignalRepository {
  const CampusSignalRepository._();

  /// Returns a list of [CampusSignal]s matching the given query parameters.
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
  Future<List<CampusSignal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusSignal>(
      where: where?.call(CampusSignal.t),
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusSignal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusSignal.t`.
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
  _ida.Stream<List<CampusSignal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusSignal>(
      where: where?.call(CampusSignal.t),
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusSignal] matching the given query parameters.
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
  Future<CampusSignal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusSignal>(
      where: where?.call(CampusSignal.t),
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusSignal] by its [id] or null if no such row exists.
  Future<CampusSignal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusSignal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusSignal]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusSignal]s will have their `id` fields set.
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
  Future<List<CampusSignal>> insert(
    _is.DatabaseSession session,
    List<CampusSignal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusSignal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusSignal] and returns the inserted row.
  ///
  /// The returned [CampusSignal] will have its `id` field set.
  Future<CampusSignal> insertRow(
    _is.DatabaseSession session,
    CampusSignal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusSignal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusSignal]s in the list and returns the resulting rows.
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
  /// The returned [CampusSignal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusSignal>> upsert(
    _is.DatabaseSession session,
    List<CampusSignal> rows, {
    required _is.ColumnSelections<CampusSignalTable> conflictColumns,
    _is.ColumnSelections<CampusSignalTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusSignalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusSignal>(
      rows,
      conflictColumns: conflictColumns(CampusSignal.t),
      updateColumns: updateColumns?.call(CampusSignal.t),
      updateWhere: updateWhere?.call(CampusSignal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusSignal] and returns the resulting row.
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
  /// The returned [CampusSignal] will have its `id` field set.
  Future<CampusSignal?> upsertRow(
    _is.DatabaseSession session,
    CampusSignal row, {
    required _is.ColumnSelections<CampusSignalTable> conflictColumns,
    _is.ColumnSelections<CampusSignalTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusSignalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusSignal>(
      row,
      conflictColumns: conflictColumns(CampusSignal.t),
      updateColumns: updateColumns?.call(CampusSignal.t),
      updateWhere: updateWhere?.call(CampusSignal.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusSignal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusSignal>> update(
    _is.DatabaseSession session,
    List<CampusSignal> rows, {
    _is.ColumnSelections<CampusSignalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusSignal>(
      rows,
      columns: columns?.call(CampusSignal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusSignal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusSignal> updateRow(
    _is.DatabaseSession session,
    CampusSignal row, {
    _is.ColumnSelections<CampusSignalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusSignal>(
      row,
      columns: columns?.call(CampusSignal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusSignal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusSignal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusSignalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusSignal>(
      id,
      columnValues: columnValues(CampusSignal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusSignal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusSignal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusSignalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusSignalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusSignal>(
      columnValues: columnValues(CampusSignal.t.updateTable),
      where: where(CampusSignal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusSignal]s in the list and returns the deleted rows.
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
  Future<List<CampusSignal>> delete(
    _is.DatabaseSession session,
    List<CampusSignal> rows, {
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusSignal>(
      rows,
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusSignal].
  Future<CampusSignal> deleteRow(
    _is.DatabaseSession session,
    CampusSignal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusSignal>(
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
  Future<List<CampusSignal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusSignalTable> where,
    _is.OrderByBuilder<CampusSignalTable>? orderBy,
    _is.OrderByListBuilder<CampusSignalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusSignal>(
      where: where(CampusSignal.t),
      orderBy: orderBy?.call(CampusSignal.t),
      orderByList: orderByList?.call(CampusSignal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusSignalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusSignal>(
      where: where?.call(CampusSignal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusSignal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusSignalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusSignal>(
      where: where(CampusSignal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
