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

abstract class SignalReaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SignalReaction._({
    this.id,
    required this.signalId,
    required this.actorKey,
    required this.reactionType,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SignalReaction({
    int? id,
    required int signalId,
    required String actorKey,
    required String reactionType,
    DateTime? createdAt,
  }) = _SignalReactionImpl;

  factory SignalReaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return SignalReaction(
      id: jsonSerialization['id'] as int?,
      signalId: jsonSerialization['signalId'] as int,
      actorKey: jsonSerialization['actorKey'] as String,
      reactionType: jsonSerialization['reactionType'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int signalId;

  String actorKey;

  String reactionType;

  DateTime createdAt;

  /// Returns a shallow copy of this [SignalReaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SignalReaction copyWith({
    int? id,
    int? signalId,
    String? actorKey,
    String? reactionType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SignalReaction',
      if (id != null) 'id': id,
      'signalId': signalId,
      'actorKey': actorKey,
      'reactionType': reactionType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SignalReaction',
      if (id != null) 'id': id,
      'signalId': signalId,
      'actorKey': actorKey,
      'reactionType': reactionType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SignalReactionImpl extends SignalReaction {
  _SignalReactionImpl({
    int? id,
    required int signalId,
    required String actorKey,
    required String reactionType,
    DateTime? createdAt,
  }) : super._(
         id: id,
         signalId: signalId,
         actorKey: actorKey,
         reactionType: reactionType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SignalReaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SignalReaction copyWith({
    Object? id = _Undefined,
    int? signalId,
    String? actorKey,
    String? reactionType,
    DateTime? createdAt,
  }) {
    return SignalReaction(
      id: id is int? ? id : this.id,
      signalId: signalId ?? this.signalId,
      actorKey: actorKey ?? this.actorKey,
      reactionType: reactionType ?? this.reactionType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
