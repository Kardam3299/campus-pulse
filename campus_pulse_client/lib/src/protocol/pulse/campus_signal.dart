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
import '../pulse/signal_category.dart' as _i68i455f;

abstract class CampusSignal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? authorUserId,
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
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authorUserId'],
            ),
      authorName: jsonSerialization['authorName'] as String,
      boostCount: jsonSerialization['boostCount'] as int?,
      rsvpCount: jsonSerialization['rsvpCount'] as int?,
      spotsLeft: jsonSerialization['spotsLeft'] as int?,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int zoneId;

  String zoneName;

  String title;

  String description;

  _i68i455f.SignalCategory category;

  _isc.UuidValue? authorUserId;

  String authorName;

  int boostCount;

  int rsvpCount;

  int? spotsLeft;

  DateTime expiresAt;

  DateTime createdAt;

  bool isActive;

  /// Returns a shallow copy of this [CampusSignal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusSignal copyWith({
    int? id,
    int? zoneId,
    String? zoneName,
    String? title,
    String? description,
    _i68i455f.SignalCategory? category,
    _isc.UuidValue? authorUserId = const _isc.$UndefinedUuidValue(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
    _isc.UuidValue? authorUserId,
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
  @_isc.useResult
  @override
  CampusSignal copyWith({
    Object? id = _Undefined,
    int? zoneId,
    String? zoneName,
    String? title,
    String? description,
    _i68i455f.SignalCategory? category,
    _isc.UuidValue? authorUserId = const _isc.$UndefinedUuidValue(),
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
      authorUserId: authorUserId is _isc.UndefinedSentinel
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
