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

abstract class PulseSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PulseSnapshot._({
    required this.zones,
    required this.signals,
    required this.recentCheckIns,
    required this.boostedSignalIds,
    required this.rsvpedSignalIds,
    required this.campusEnergyScore,
    required this.totalActiveStudents,
  });

  factory PulseSnapshot({
    required List<_il8zytv8.CampusZone> zones,
    required List<_igm0x6yo.CampusSignal> signals,
    required List<_i2p3n16f.ZoneCheckIn> recentCheckIns,
    required List<int> boostedSignalIds,
    required List<int> rsvpedSignalIds,
    required int campusEnergyScore,
    required int totalActiveStudents,
  }) = _PulseSnapshotImpl;

  factory PulseSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseSnapshot(
      zones: _il98xzab.Protocol().deserialize<List<_il8zytv8.CampusZone>>(
        jsonSerialization['zones'],
      ),
      signals: _il98xzab.Protocol().deserialize<List<_igm0x6yo.CampusSignal>>(
        jsonSerialization['signals'],
      ),
      recentCheckIns: _il98xzab.Protocol()
          .deserialize<List<_i2p3n16f.ZoneCheckIn>>(
            jsonSerialization['recentCheckIns'],
          ),
      boostedSignalIds: _il98xzab.Protocol().deserialize<List<int>>(
        jsonSerialization['boostedSignalIds'],
      ),
      rsvpedSignalIds: _il98xzab.Protocol().deserialize<List<int>>(
        jsonSerialization['rsvpedSignalIds'],
      ),
      campusEnergyScore: jsonSerialization['campusEnergyScore'] as int,
      totalActiveStudents: jsonSerialization['totalActiveStudents'] as int,
    );
  }

  List<_il8zytv8.CampusZone> zones;

  List<_igm0x6yo.CampusSignal> signals;

  List<_i2p3n16f.ZoneCheckIn> recentCheckIns;

  List<int> boostedSignalIds;

  List<int> rsvpedSignalIds;

  int campusEnergyScore;

  int totalActiveStudents;

  /// Returns a shallow copy of this [PulseSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PulseSnapshot copyWith({
    List<_il8zytv8.CampusZone>? zones,
    List<_igm0x6yo.CampusSignal>? signals,
    List<_i2p3n16f.ZoneCheckIn>? recentCheckIns,
    List<int>? boostedSignalIds,
    List<int>? rsvpedSignalIds,
    int? campusEnergyScore,
    int? totalActiveStudents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseSnapshot',
      'zones': zones.toJson(valueToJson: (v) => v.toJson()),
      'signals': signals.toJson(valueToJson: (v) => v.toJson()),
      'recentCheckIns': recentCheckIns.toJson(valueToJson: (v) => v.toJson()),
      'boostedSignalIds': boostedSignalIds.toJson(),
      'rsvpedSignalIds': rsvpedSignalIds.toJson(),
      'campusEnergyScore': campusEnergyScore,
      'totalActiveStudents': totalActiveStudents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PulseSnapshot',
      'zones': zones.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'signals': signals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentCheckIns': recentCheckIns.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'boostedSignalIds': boostedSignalIds.toJson(),
      'rsvpedSignalIds': rsvpedSignalIds.toJson(),
      'campusEnergyScore': campusEnergyScore,
      'totalActiveStudents': totalActiveStudents,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PulseSnapshotImpl extends PulseSnapshot {
  _PulseSnapshotImpl({
    required List<_il8zytv8.CampusZone> zones,
    required List<_igm0x6yo.CampusSignal> signals,
    required List<_i2p3n16f.ZoneCheckIn> recentCheckIns,
    required List<int> boostedSignalIds,
    required List<int> rsvpedSignalIds,
    required int campusEnergyScore,
    required int totalActiveStudents,
  }) : super._(
         zones: zones,
         signals: signals,
         recentCheckIns: recentCheckIns,
         boostedSignalIds: boostedSignalIds,
         rsvpedSignalIds: rsvpedSignalIds,
         campusEnergyScore: campusEnergyScore,
         totalActiveStudents: totalActiveStudents,
       );

  /// Returns a shallow copy of this [PulseSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PulseSnapshot copyWith({
    List<_il8zytv8.CampusZone>? zones,
    List<_igm0x6yo.CampusSignal>? signals,
    List<_i2p3n16f.ZoneCheckIn>? recentCheckIns,
    List<int>? boostedSignalIds,
    List<int>? rsvpedSignalIds,
    int? campusEnergyScore,
    int? totalActiveStudents,
  }) {
    return PulseSnapshot(
      zones: zones ?? this.zones.map((e0) => e0.copyWith()).toList(),
      signals: signals ?? this.signals.map((e0) => e0.copyWith()).toList(),
      recentCheckIns:
          recentCheckIns ??
          this.recentCheckIns.map((e0) => e0.copyWith()).toList(),
      boostedSignalIds:
          boostedSignalIds ?? this.boostedSignalIds.map((e0) => e0).toList(),
      rsvpedSignalIds:
          rsvpedSignalIds ?? this.rsvpedSignalIds.map((e0) => e0).toList(),
      campusEnergyScore: campusEnergyScore ?? this.campusEnergyScore,
      totalActiveStudents: totalActiveStudents ?? this.totalActiveStudents,
    );
  }
}
