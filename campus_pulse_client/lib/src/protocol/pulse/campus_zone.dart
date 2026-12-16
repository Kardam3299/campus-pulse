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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CampusZone
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      powerOutlets: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['powerOutlets'],
      ),
      activeCheckIns: jsonSerialization['activeCheckIns'] as int?,
      vibeSummary: jsonSerialization['vibeSummary'] as String,
      latitudeOffset: (jsonSerialization['latitudeOffset'] as num).toDouble(),
      longitudeOffset: (jsonSerialization['longitudeOffset'] as num).toDouble(),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [CampusZone]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
