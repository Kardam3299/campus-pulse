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
import 'package:campus_pulse_client/src/protocol/protocol.dart' as _il98xzab;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../pulse/campus_signal.dart' as _igm0x6yo;
import '../pulse/campus_zone.dart' as _il8zytv8;
import '../pulse/zone_checkin.dart' as _i2p3n16f;

abstract class PulseEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PulseEvent._({
    required this.eventType,
    this.zone,
    this.signal,
    this.checkIn,
    this.removedSignalId,
    required this.campusEnergyScore,
    required this.totalActiveStudents,
    required this.timestamp,
  });

  factory PulseEvent({
    required String eventType,
    _il8zytv8.CampusZone? zone,
    _igm0x6yo.CampusSignal? signal,
    _i2p3n16f.ZoneCheckIn? checkIn,
    int? removedSignalId,
    required int campusEnergyScore,
    required int totalActiveStudents,
    required DateTime timestamp,
  }) = _PulseEventImpl;

  factory PulseEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseEvent(
      eventType: jsonSerialization['eventType'] as String,
      zone: jsonSerialization['zone'] == null
          ? null
          : _il98xzab.Protocol().deserialize<_il8zytv8.CampusZone>(
              jsonSerialization['zone'],
            ),
      signal: jsonSerialization['signal'] == null
          ? null
          : _il98xzab.Protocol().deserialize<_igm0x6yo.CampusSignal>(
              jsonSerialization['signal'],
            ),
      checkIn: jsonSerialization['checkIn'] == null
          ? null
          : _il98xzab.Protocol().deserialize<_i2p3n16f.ZoneCheckIn>(
              jsonSerialization['checkIn'],
            ),
      removedSignalId: jsonSerialization['removedSignalId'] as int?,
      campusEnergyScore: jsonSerialization['campusEnergyScore'] as int,
      totalActiveStudents: jsonSerialization['totalActiveStudents'] as int,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String eventType;

  _il8zytv8.CampusZone? zone;

  _igm0x6yo.CampusSignal? signal;

  _i2p3n16f.ZoneCheckIn? checkIn;

  int? removedSignalId;

  int campusEnergyScore;

  int totalActiveStudents;

  DateTime timestamp;

  /// Returns a shallow copy of this [PulseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PulseEvent copyWith({
    String? eventType,
    _il8zytv8.CampusZone? zone = const _UndefinedPulseEvent$zone(),
    _igm0x6yo.CampusSignal? signal = const _UndefinedPulseEvent$signal(),
    _i2p3n16f.ZoneCheckIn? checkIn = const _UndefinedPulseEvent$checkIn(),
    int? removedSignalId,
    int? campusEnergyScore,
    int? totalActiveStudents,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseEvent',
      'eventType': eventType,
      if (zone != null) 'zone': zone?.toJson(),
      if (signal != null) 'signal': signal?.toJson(),
      if (checkIn != null) 'checkIn': checkIn?.toJson(),
      if (removedSignalId != null) 'removedSignalId': removedSignalId,
      'campusEnergyScore': campusEnergyScore,
      'totalActiveStudents': totalActiveStudents,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PulseEvent',
      'eventType': eventType,
      if (zone != null) 'zone': zone?.toJsonForProtocol(),
      if (signal != null) 'signal': signal?.toJsonForProtocol(),
      if (checkIn != null) 'checkIn': checkIn?.toJsonForProtocol(),
      if (removedSignalId != null) 'removedSignalId': removedSignalId,
      'campusEnergyScore': campusEnergyScore,
      'totalActiveStudents': totalActiveStudents,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPulseEvent$zone extends _isc.UndefinedSentinel
    implements _il8zytv8.CampusZone {
  const _UndefinedPulseEvent$zone();
}

class _UndefinedPulseEvent$signal extends _isc.UndefinedSentinel
    implements _igm0x6yo.CampusSignal {
  const _UndefinedPulseEvent$signal();
}

class _UndefinedPulseEvent$checkIn extends _isc.UndefinedSentinel
    implements _i2p3n16f.ZoneCheckIn {
  const _UndefinedPulseEvent$checkIn();
}

class _PulseEventImpl extends PulseEvent {
  _PulseEventImpl({
    required String eventType,
    _il8zytv8.CampusZone? zone,
    _igm0x6yo.CampusSignal? signal,
    _i2p3n16f.ZoneCheckIn? checkIn,
    int? removedSignalId,
    required int campusEnergyScore,
    required int totalActiveStudents,
    required DateTime timestamp,
  }) : super._(
         eventType: eventType,
         zone: zone,
         signal: signal,
         checkIn: checkIn,
         removedSignalId: removedSignalId,
         campusEnergyScore: campusEnergyScore,
         totalActiveStudents: totalActiveStudents,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [PulseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PulseEvent copyWith({
    String? eventType,
    _il8zytv8.CampusZone? zone = const _UndefinedPulseEvent$zone(),
    _igm0x6yo.CampusSignal? signal = const _UndefinedPulseEvent$signal(),
    _i2p3n16f.ZoneCheckIn? checkIn = const _UndefinedPulseEvent$checkIn(),
    Object? removedSignalId = _Undefined,
    int? campusEnergyScore,
    int? totalActiveStudents,
    DateTime? timestamp,
  }) {
    return PulseEvent(
      eventType: eventType ?? this.eventType,
      zone: zone is _isc.UndefinedSentinel ? this.zone?.copyWith() : zone,
      signal: signal is _isc.UndefinedSentinel
          ? this.signal?.copyWith()
          : signal,
      checkIn: checkIn is _isc.UndefinedSentinel
          ? this.checkIn?.copyWith()
          : checkIn,
      removedSignalId: removedSignalId is int?
          ? removedSignalId
          : this.removedSignalId,
      campusEnergyScore: campusEnergyScore ?? this.campusEnergyScore,
      totalActiveStudents: totalActiveStudents ?? this.totalActiveStudents,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
