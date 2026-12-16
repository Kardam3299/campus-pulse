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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iszc04ui.CampusSignal>,
          _isc.getType<_irscwg8g.CampusZone>,
          _isc.getType<_ip9lt8wr.PulseEvent>,
          _isc.getType<_ij0obxed.PulseException>,
          _isc.getType<_iq5y8dvb.PulseSnapshot>,
          _isc.getType<_imxt51d0.SignalCategory>,
          _isc.getType<_i1joqrt1.SignalReaction>,
          _isc.getType<_i1v8l84v.ZoneCheckIn>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iszc04ui.CampusSignal?>,
          _isc.getType<_irscwg8g.CampusZone?>,
          _isc.getType<_ip9lt8wr.PulseEvent?>,
          _isc.getType<_ij0obxed.PulseException?>,
          _isc.getType<_iq5y8dvb.PulseSnapshot?>,
          _isc.getType<_imxt51d0.SignalCategory?>,
          _isc.getType<_i1joqrt1.SignalReaction?>,
          _isc.getType<_i1v8l84v.ZoneCheckIn?>,
          _isc.getType<List<_irscwg8g.CampusZone>>,
          _isc.getType<List<_iszc04ui.CampusSignal>>,
          _isc.getType<List<_i1v8l84v.ZoneCheckIn>>,
          _isc.getType<List<int>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iszc04ui.CampusSignal?>()) {
      return (data != null ? _iszc04ui.CampusSignal.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irscwg8g.CampusZone?>()) {
      return (data != null ? _irscwg8g.CampusZone.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip9lt8wr.PulseEvent?>()) {
      return (data != null ? _ip9lt8wr.PulseEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij0obxed.PulseException?>()) {
      return (data != null ? _ij0obxed.PulseException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq5y8dvb.PulseSnapshot?>()) {
      return (data != null ? _iq5y8dvb.PulseSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imxt51d0.SignalCategory?>()) {
      return (data != null ? _imxt51d0.SignalCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1joqrt1.SignalReaction?>()) {
      return (data != null ? _i1joqrt1.SignalReaction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1v8l84v.ZoneCheckIn?>()) {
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('campus_pulse', this);
    _iacc.Protocol().registerHostProtocol('campus_pulse', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
