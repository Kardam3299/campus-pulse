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

abstract class ZoneCheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? userId,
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
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      userName: jsonSerialization['userName'] as String,
      crowdEstimate: jsonSerialization['crowdEstimate'] as int,
      noiseLevel: jsonSerialization['noiseLevel'] as String,
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int zoneId;

  _isc.UuidValue? userId;

  String userName;

  int crowdEstimate;

  String noiseLevel;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [ZoneCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ZoneCheckIn copyWith({
    int? id,
    int? zoneId,
    _isc.UuidValue? userId = const _isc.$UndefinedUuidValue(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ZoneCheckInImpl extends ZoneCheckIn {
  _ZoneCheckInImpl({
    int? id,
    required int zoneId,
    _isc.UuidValue? userId,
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
  @_isc.useResult
  @override
  ZoneCheckIn copyWith({
    Object? id = _Undefined,
    int? zoneId,
    _isc.UuidValue? userId = const _isc.$UndefinedUuidValue(),
    String? userName,
    int? crowdEstimate,
    String? noiseLevel,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return ZoneCheckIn(
      id: id is int? ? id : this.id,
      zoneId: zoneId ?? this.zoneId,
      userId: userId is _isc.UndefinedSentinel ? this.userId : userId,
      userName: userName ?? this.userName,
      crowdEstimate: crowdEstimate ?? this.crowdEstimate,
      noiseLevel: noiseLevel ?? this.noiseLevel,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
