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

abstract class CampusZone
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusZone._({
    this.id,
    required this.name,
    required this.buildingCode,
    required this.category,
    required this.crowdLevel,
    required this.noiseLevel,
    required this.seatsAvailable,
    required this.powerOutlets,
    int? activeCheckIns,
    required this.vibeSummary,
    required this.latitudeOffset,
    required this.longitudeOffset,
    DateTime? updatedAt,
  }) : activeCheckIns = activeCheckIns ?? 0,
       updatedAt = updatedAt ?? DateTime.now();

  factory CampusZone({
    int? id,
    required String name,
    required String buildingCode,
    required String category,
    required int crowdLevel,
    required String noiseLevel,
    required int seatsAvailable,
    required bool powerOutlets,
    int? activeCheckIns,
    required String vibeSummary,
    required double latitudeOffset,
    required double longitudeOffset,
    DateTime? updatedAt,
  }) = _CampusZoneImpl;

  factory CampusZone.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusZone(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      buildingCode: jsonSerialization['buildingCode'] as String,
      category: jsonSerialization['category'] as String,
      crowdLevel: jsonSerialization['crowdLevel'] as int,
      noiseLevel: jsonSerialization['noiseLevel'] as String,
      seatsAvailable: jsonSerialization['seatsAvailable'] as int,
      powerOutlets: _is.BoolJsonExtension.fromJson(
        jsonSerialization['powerOutlets'],
      ),
      activeCheckIns: jsonSerialization['activeCheckIns'] as int?,
      vibeSummary: jsonSerialization['vibeSummary'] as String,
      latitudeOffset: (jsonSerialization['latitudeOffset'] as num).toDouble(),
      longitudeOffset: (jsonSerialization['longitudeOffset'] as num).toDouble(),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CampusZoneTable();

  static const db = CampusZoneRepository._();

  @override
  int? id;

  String name;

  String buildingCode;

  String category;

  int crowdLevel;

  String noiseLevel;

  int seatsAvailable;

  bool powerOutlets;

  int activeCheckIns;

  String vibeSummary;

  double latitudeOffset;

  double longitudeOffset;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusZone]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusZone copyWith({
    int? id,
    String? name,
    String? buildingCode,
    String? category,
    int? crowdLevel,
    String? noiseLevel,
    int? seatsAvailable,
    bool? powerOutlets,
    int? activeCheckIns,
    String? vibeSummary,
    double? latitudeOffset,
    double? longitudeOffset,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusZone',
      if (id != null) 'id': id,
      'name': name,
      'buildingCode': buildingCode,
      'category': category,
      'crowdLevel': crowdLevel,
      'noiseLevel': noiseLevel,
      'seatsAvailable': seatsAvailable,
      'powerOutlets': powerOutlets,
      'activeCheckIns': activeCheckIns,
      'vibeSummary': vibeSummary,
      'latitudeOffset': latitudeOffset,
      'longitudeOffset': longitudeOffset,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusZone',
      if (id != null) 'id': id,
      'name': name,
      'buildingCode': buildingCode,
      'category': category,
      'crowdLevel': crowdLevel,
      'noiseLevel': noiseLevel,
      'seatsAvailable': seatsAvailable,
      'powerOutlets': powerOutlets,
      'activeCheckIns': activeCheckIns,
      'vibeSummary': vibeSummary,
      'latitudeOffset': latitudeOffset,
      'longitudeOffset': longitudeOffset,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CampusZoneInclude include() {
    return CampusZoneInclude._();
  }

  static CampusZoneIncludeList includeList({
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    CampusZoneInclude? include,
  }) {
    return CampusZoneIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusZoneImpl extends CampusZone {
  _CampusZoneImpl({
    int? id,
    required String name,
    required String buildingCode,
    required String category,
    required int crowdLevel,
    required String noiseLevel,
    required int seatsAvailable,
    required bool powerOutlets,
    int? activeCheckIns,
    required String vibeSummary,
    required double latitudeOffset,
    required double longitudeOffset,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         buildingCode: buildingCode,
         category: category,
         crowdLevel: crowdLevel,
         noiseLevel: noiseLevel,
         seatsAvailable: seatsAvailable,
         powerOutlets: powerOutlets,
         activeCheckIns: activeCheckIns,
         vibeSummary: vibeSummary,
         latitudeOffset: latitudeOffset,
         longitudeOffset: longitudeOffset,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CampusZone]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusZone copyWith({
    Object? id = _Undefined,
    String? name,
    String? buildingCode,
    String? category,
    int? crowdLevel,
    String? noiseLevel,
    int? seatsAvailable,
    bool? powerOutlets,
    int? activeCheckIns,
    String? vibeSummary,
    double? latitudeOffset,
    double? longitudeOffset,
    DateTime? updatedAt,
  }) {
    return CampusZone(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      buildingCode: buildingCode ?? this.buildingCode,
      category: category ?? this.category,
      crowdLevel: crowdLevel ?? this.crowdLevel,
      noiseLevel: noiseLevel ?? this.noiseLevel,
      seatsAvailable: seatsAvailable ?? this.seatsAvailable,
      powerOutlets: powerOutlets ?? this.powerOutlets,
      activeCheckIns: activeCheckIns ?? this.activeCheckIns,
      vibeSummary: vibeSummary ?? this.vibeSummary,
      latitudeOffset: latitudeOffset ?? this.latitudeOffset,
      longitudeOffset: longitudeOffset ?? this.longitudeOffset,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CampusZoneUpdateTable extends _is.UpdateTable<CampusZoneTable> {
  CampusZoneUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> buildingCode(String value) => _is.ColumnValue(
    table.buildingCode,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<int, int> crowdLevel(int value) => _is.ColumnValue(
    table.crowdLevel,
    value,
  );

  _is.ColumnValue<String, String> noiseLevel(String value) => _is.ColumnValue(
    table.noiseLevel,
    value,
  );

  _is.ColumnValue<int, int> seatsAvailable(int value) => _is.ColumnValue(
    table.seatsAvailable,
    value,
  );

  _is.ColumnValue<bool, bool> powerOutlets(bool value) => _is.ColumnValue(
    table.powerOutlets,
    value,
  );

  _is.ColumnValue<int, int> activeCheckIns(int value) => _is.ColumnValue(
    table.activeCheckIns,
    value,
  );

  _is.ColumnValue<String, String> vibeSummary(String value) => _is.ColumnValue(
    table.vibeSummary,
    value,
  );

  _is.ColumnValue<double, double> latitudeOffset(double value) =>
      _is.ColumnValue(
        table.latitudeOffset,
        value,
      );

  _is.ColumnValue<double, double> longitudeOffset(double value) =>
      _is.ColumnValue(
        table.longitudeOffset,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CampusZoneTable extends _is.Table<int?> {
  CampusZoneTable({super.tableRelation}) : super(tableName: 'campus_zone') {
    updateTable = CampusZoneUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    buildingCode = _is.ColumnString(
      'buildingCode',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    crowdLevel = _is.ColumnInt(
      'crowdLevel',
      this,
    );
    noiseLevel = _is.ColumnString(
      'noiseLevel',
      this,
    );
    seatsAvailable = _is.ColumnInt(
      'seatsAvailable',
      this,
    );
    powerOutlets = _is.ColumnBool(
      'powerOutlets',
      this,
    );
    activeCheckIns = _is.ColumnInt(
      'activeCheckIns',
      this,
      hasDefault: true,
    );
    vibeSummary = _is.ColumnString(
      'vibeSummary',
      this,
    );
    latitudeOffset = _is.ColumnDouble(
      'latitudeOffset',
      this,
    );
    longitudeOffset = _is.ColumnDouble(
      'longitudeOffset',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final CampusZoneUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString buildingCode;

  late final _is.ColumnString category;

  late final _is.ColumnInt crowdLevel;

  late final _is.ColumnString noiseLevel;

  late final _is.ColumnInt seatsAvailable;

  late final _is.ColumnBool powerOutlets;

  late final _is.ColumnInt activeCheckIns;

  late final _is.ColumnString vibeSummary;

  late final _is.ColumnDouble latitudeOffset;

  late final _is.ColumnDouble longitudeOffset;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    buildingCode,
    category,
    crowdLevel,
    noiseLevel,
    seatsAvailable,
    powerOutlets,
    activeCheckIns,
    vibeSummary,
    latitudeOffset,
    longitudeOffset,
    updatedAt,
  ];
}

class CampusZoneInclude extends _is.IncludeObject {
  CampusZoneInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusZone.t;
}

class CampusZoneIncludeList extends _is.IncludeList {
  CampusZoneIncludeList._({
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusZone.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusZone.t;
}

class CampusZoneRepository {
  const CampusZoneRepository._();

  /// Returns a list of [CampusZone]s matching the given query parameters.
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
  Future<List<CampusZone>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusZone>(
      where: where?.call(CampusZone.t),
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusZone]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusZone.t`.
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
  _ida.Stream<List<CampusZone>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusZone>(
      where: where?.call(CampusZone.t),
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusZone] matching the given query parameters.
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
  Future<CampusZone?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusZone>(
      where: where?.call(CampusZone.t),
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusZone] by its [id] or null if no such row exists.
  Future<CampusZone?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusZone>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusZone]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusZone]s will have their `id` fields set.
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
  Future<List<CampusZone>> insert(
    _is.DatabaseSession session,
    List<CampusZone> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusZone>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusZone] and returns the inserted row.
  ///
  /// The returned [CampusZone] will have its `id` field set.
  Future<CampusZone> insertRow(
    _is.DatabaseSession session,
    CampusZone row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusZone>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusZone]s in the list and returns the resulting rows.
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
  /// The returned [CampusZone]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusZone>> upsert(
    _is.DatabaseSession session,
    List<CampusZone> rows, {
    required _is.ColumnSelections<CampusZoneTable> conflictColumns,
    _is.ColumnSelections<CampusZoneTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusZoneTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusZone>(
      rows,
      conflictColumns: conflictColumns(CampusZone.t),
      updateColumns: updateColumns?.call(CampusZone.t),
      updateWhere: updateWhere?.call(CampusZone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusZone] and returns the resulting row.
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
  /// The returned [CampusZone] will have its `id` field set.
  Future<CampusZone?> upsertRow(
    _is.DatabaseSession session,
    CampusZone row, {
    required _is.ColumnSelections<CampusZoneTable> conflictColumns,
    _is.ColumnSelections<CampusZoneTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusZoneTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusZone>(
      row,
      conflictColumns: conflictColumns(CampusZone.t),
      updateColumns: updateColumns?.call(CampusZone.t),
      updateWhere: updateWhere?.call(CampusZone.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusZone]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusZone>> update(
    _is.DatabaseSession session,
    List<CampusZone> rows, {
    _is.ColumnSelections<CampusZoneTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusZone>(
      rows,
      columns: columns?.call(CampusZone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusZone]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusZone> updateRow(
    _is.DatabaseSession session,
    CampusZone row, {
    _is.ColumnSelections<CampusZoneTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusZone>(
      row,
      columns: columns?.call(CampusZone.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusZone] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusZone?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusZoneUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusZone>(
      id,
      columnValues: columnValues(CampusZone.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusZone]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusZone>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusZoneUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusZoneTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusZone>(
      columnValues: columnValues(CampusZone.t.updateTable),
      where: where(CampusZone.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusZone]s in the list and returns the deleted rows.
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
  Future<List<CampusZone>> delete(
    _is.DatabaseSession session,
    List<CampusZone> rows, {
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusZone>(
      rows,
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusZone].
  Future<CampusZone> deleteRow(
    _is.DatabaseSession session,
    CampusZone row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusZone>(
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
  Future<List<CampusZone>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusZoneTable> where,
    _is.OrderByBuilder<CampusZoneTable>? orderBy,
    _is.OrderByListBuilder<CampusZoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusZone>(
      where: where(CampusZone.t),
      orderBy: orderBy?.call(CampusZone.t),
      orderByList: orderByList?.call(CampusZone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusZoneTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusZone>(
      where: where?.call(CampusZone.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusZone] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusZoneTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusZone>(
      where: where(CampusZone.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
