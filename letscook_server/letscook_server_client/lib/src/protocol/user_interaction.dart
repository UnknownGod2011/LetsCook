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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'interaction_target_type.dart' as _i2;
import 'interaction_type.dart' as _i3;
import 'package:letscook_server_client/src/protocol/protocol.dart' as _i4;

abstract class UserInteraction implements _i1.SerializableModel {
  UserInteraction._({
    this.id,
    required this.userId,
    required this.targetId,
    required this.targetType,
    required this.type,
    required this.createdAt,
    this.metadata,
  });

  factory UserInteraction({
    int? id,
    required int userId,
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required _i3.InteractionType type,
    required DateTime createdAt,
    Map<String, String>? metadata,
  }) = _UserInteractionImpl;

  factory UserInteraction.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserInteraction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      targetId: jsonSerialization['targetId'] as int,
      targetType: _i2.InteractionTargetType.fromJson(
        (jsonSerialization['targetType'] as String),
      ),
      type: _i3.InteractionType.fromJson((jsonSerialization['type'] as String)),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      metadata: jsonSerialization['metadata'] == null
          ? null
          : _i4.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['metadata'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int targetId;

  _i2.InteractionTargetType targetType;

  _i3.InteractionType type;

  DateTime createdAt;

  Map<String, String>? metadata;

  /// Returns a shallow copy of this [UserInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserInteraction copyWith({
    int? id,
    int? userId,
    int? targetId,
    _i2.InteractionTargetType? targetType,
    _i3.InteractionType? type,
    DateTime? createdAt,
    Map<String, String>? metadata,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'type': type.toJson(),
      'createdAt': createdAt.toJson(),
      if (metadata != null) 'metadata': metadata?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserInteractionImpl extends UserInteraction {
  _UserInteractionImpl({
    int? id,
    required int userId,
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required _i3.InteractionType type,
    required DateTime createdAt,
    Map<String, String>? metadata,
  }) : super._(
         id: id,
         userId: userId,
         targetId: targetId,
         targetType: targetType,
         type: type,
         createdAt: createdAt,
         metadata: metadata,
       );

  /// Returns a shallow copy of this [UserInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserInteraction copyWith({
    Object? id = _Undefined,
    int? userId,
    int? targetId,
    _i2.InteractionTargetType? targetType,
    _i3.InteractionType? type,
    DateTime? createdAt,
    Object? metadata = _Undefined,
  }) {
    return UserInteraction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata is Map<String, String>?
          ? metadata
          : this.metadata?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
    );
  }
}
