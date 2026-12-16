/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'pulse/campus_signal.dart' as _iszc04ui;
import 'pulse/campus_zone.dart' as _irscwg8g;
import 'pulse/pulse_event.dart' as _ip9lt8wr;
import 'pulse/pulse_exception.dart' as _ij0obxed;
import 'pulse/pulse_snapshot.dart' as _iq5y8dvb;
import 'pulse/signal_category.dart' as _imxt51d0;
import 'pulse/signal_reaction.dart' as _i1joqrt1;
import 'pulse/zone_checkin.dart' as _i1v8l84v;
export 'greetings/greeting.dart';
export 'pulse/campus_signal.dart';
export 'pulse/campus_zone.dart';
export 'pulse/pulse_event.dart';
export 'pulse/pulse_exception.dart';
export 'pulse/pulse_snapshot.dart';
export 'pulse/signal_category.dart';
export 'pulse/signal_reaction.dart';
export 'pulse/zone_checkin.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iszc04ui.CampusSignal>,
          _is.getType<_irscwg8g.CampusZone>,
          _is.getType<_ip9lt8wr.PulseEvent>,
          _is.getType<_ij0obxed.PulseException>,
          _is.getType<_iq5y8dvb.PulseSnapshot>,
          _is.getType<_imxt51d0.SignalCategory>,
          _is.getType<_i1joqrt1.SignalReaction>,
          _is.getType<_i1v8l84v.ZoneCheckIn>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iszc04ui.CampusSignal?>,
          _is.getType<_irscwg8g.CampusZone?>,
          _is.getType<_ip9lt8wr.PulseEvent?>,
          _is.getType<_ij0obxed.PulseException?>,
          _is.getType<_iq5y8dvb.PulseSnapshot?>,
          _is.getType<_imxt51d0.SignalCategory?>,
          _is.getType<_i1joqrt1.SignalReaction?>,
          _is.getType<_i1v8l84v.ZoneCheckIn?>,
          _is.getType<List<_irscwg8g.CampusZone>>,
          _is.getType<List<_iszc04ui.CampusSignal>>,
          _is.getType<List<_i1v8l84v.ZoneCheckIn>>,
          _is.getType<List<int>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'CampusSignal',
          'CampusZone',
          'PulseEvent',
          'PulseException',
          'PulseSnapshot',
          'SignalCategory',
          'SignalReaction',
          'ZoneCheckIn',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'campus_signal',
      dartName: 'CampusSignal',
      schema: 'public',
      module: 'campus_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'zoneId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'zoneName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SignalCategory',
        ),
        _isp.ColumnDefinition(
          name: 'authorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'boostCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'rsvpCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'spotsLeft',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_signal_fk_0',
          columns: ['zoneId'],
          referenceTable: 'campus_zone',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_signal_zone_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'zoneId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'campus_signal_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_zone',
      dartName: 'CampusZone',
      schema: 'public',
      module: 'campus_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'buildingCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'crowdLevel',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'noiseLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'seatsAvailable',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'powerOutlets',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'activeCheckIns',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'vibeSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitudeOffset',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitudeOffset',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_zone_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'buildingCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'signal_reaction',
      dartName: 'SignalReaction',
      schema: 'public',
      module: 'campus_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'signalId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reactionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'signal_reaction_fk_0',
          columns: ['signalId'],
          referenceTable: 'campus_signal',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'signal_reaction_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'signalId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'actorKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reactionType',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'zone_checkin',
      dartName: 'ZoneCheckIn',
      schema: 'public',
      module: 'campus_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'zoneId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'userName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'crowdEstimate',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'noiseLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'zone_checkin_fk_0',
          columns: ['zoneId'],
          referenceTable: 'campus_zone',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'zone_checkin_zone_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'zoneId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'zone_checkin_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iszc04ui.CampusSignal) {
      return _iszc04ui.CampusSignal.fromJson(data) as T;
    }
    if (t == _irscwg8g.CampusZone) {
      return _irscwg8g.CampusZone.fromJson(data) as T;
    }
    if (t == _ip9lt8wr.PulseEvent) {
      return _ip9lt8wr.PulseEvent.fromJson(data) as T;
    }
    if (t == _ij0obxed.PulseException) {
      return _ij0obxed.PulseException.fromJson(data) as T;
    }
    if (t == _iq5y8dvb.PulseSnapshot) {
      return _iq5y8dvb.PulseSnapshot.fromJson(data) as T;
    }
    if (t == _imxt51d0.SignalCategory) {
      return _imxt51d0.SignalCategory.fromJson(data) as T;
    }
    if (t == _i1joqrt1.SignalReaction) {
      return _i1joqrt1.SignalReaction.fromJson(data) as T;
    }
    if (t == _i1v8l84v.ZoneCheckIn) {
      return _i1v8l84v.ZoneCheckIn.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iszc04ui.CampusSignal?>()) {
      return (data != null ? _iszc04ui.CampusSignal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irscwg8g.CampusZone?>()) {
      return (data != null ? _irscwg8g.CampusZone.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip9lt8wr.PulseEvent?>()) {
      return (data != null ? _ip9lt8wr.PulseEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij0obxed.PulseException?>()) {
      return (data != null ? _ij0obxed.PulseException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq5y8dvb.PulseSnapshot?>()) {
      return (data != null ? _iq5y8dvb.PulseSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imxt51d0.SignalCategory?>()) {
      return (data != null ? _imxt51d0.SignalCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1joqrt1.SignalReaction?>()) {
      return (data != null ? _i1joqrt1.SignalReaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1v8l84v.ZoneCheckIn?>()) {
      return (data != null ? _i1v8l84v.ZoneCheckIn.fromJson(data) : null) as T;
    }
    if (t == List<_irscwg8g.CampusZone>) {
      return (data as List)
              .map((e) => deserialize<_irscwg8g.CampusZone>(e))
              .toList()
          as T;
    }
    if (t == List<_iszc04ui.CampusSignal>) {
      return (data as List)
              .map((e) => deserialize<_iszc04ui.CampusSignal>(e))
              .toList()
          as T;
    }
    if (t == List<_i1v8l84v.ZoneCheckIn>) {
      return (data as List)
              .map((e) => deserialize<_i1v8l84v.ZoneCheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _iszc04ui.CampusSignal => 'CampusSignal',
      _irscwg8g.CampusZone => 'CampusZone',
      _ip9lt8wr.PulseEvent => 'PulseEvent',
      _ij0obxed.PulseException => 'PulseException',
      _iq5y8dvb.PulseSnapshot => 'PulseSnapshot',
      _imxt51d0.SignalCategory => 'SignalCategory',
      _i1joqrt1.SignalReaction => 'SignalReaction',
      _i1v8l84v.ZoneCheckIn => 'ZoneCheckIn',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'campus_pulse.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iszc04ui.CampusSignal():
        return 'CampusSignal';
      case _irscwg8g.CampusZone():
        return 'CampusZone';
      case _ip9lt8wr.PulseEvent():
        return 'PulseEvent';
      case _ij0obxed.PulseException():
        return 'PulseException';
      case _iq5y8dvb.PulseSnapshot():
        return 'PulseSnapshot';
      case _imxt51d0.SignalCategory():
        return 'SignalCategory';
      case _i1joqrt1.SignalReaction():
        return 'SignalReaction';
      case _i1v8l84v.ZoneCheckIn():
        return 'ZoneCheckIn';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'CampusSignal') {
      return deserialize<_iszc04ui.CampusSignal>(data['data']);
    }
    if (dataClassName == 'CampusZone') {
      return deserialize<_irscwg8g.CampusZone>(data['data']);
    }
    if (dataClassName == 'PulseEvent') {
      return deserialize<_ip9lt8wr.PulseEvent>(data['data']);
    }
    if (dataClassName == 'PulseException') {
      return deserialize<_ij0obxed.PulseException>(data['data']);
    }
    if (dataClassName == 'PulseSnapshot') {
      return deserialize<_iq5y8dvb.PulseSnapshot>(data['data']);
    }
    if (dataClassName == 'SignalCategory') {
      return deserialize<_imxt51d0.SignalCategory>(data['data']);
    }
    if (dataClassName == 'SignalReaction') {
      return deserialize<_i1joqrt1.SignalReaction>(data['data']);
    }
    if (dataClassName == 'ZoneCheckIn') {
      return deserialize<_i1v8l84v.ZoneCheckIn>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('campus_pulse', this);
    _iacs.Protocol().registerHostProtocol('campus_pulse', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iszc04ui.CampusSignal:
        return _iszc04ui.CampusSignal.t;
      case _irscwg8g.CampusZone:
        return _irscwg8g.CampusZone.t;
      case _i1joqrt1.SignalReaction:
        return _i1joqrt1.SignalReaction.t;
      case _i1v8l84v.ZoneCheckIn:
        return _i1v8l84v.ZoneCheckIn.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'campus_pulse';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
