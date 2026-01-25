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
import 'package:serverpod/serverpod.dart' as _i1;
import 'interaction_target_type.dart' as _i2;

abstract class InteractionSummary
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  InteractionSummary._({
    required this.targetId,
    required this.targetType,
    required this.likes,
    required this.saves,
    required this.shares,
    required this.comments,
    required this.userHasLiked,
    required this.userHasSaved,
    required this.userHasShared,
  });

  factory InteractionSummary({
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required int likes,
    required int saves,
    required int shares,
    required int comments,
    required bool userHasLiked,
    required bool userHasSaved,
    required bool userHasShared,
  }) = _InteractionSummaryImpl;

  factory InteractionSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return InteractionSummary(
      targetId: jsonSerialization['targetId'] as int,
      targetType: _i2.InteractionTargetType.fromJson(
        (jsonSerialization['targetType'] as String),
      ),
      likes: jsonSerialization['likes'] as int,
      saves: jsonSerialization['saves'] as int,
      shares: jsonSerialization['shares'] as int,
      comments: jsonSerialization['comments'] as int,
      userHasLiked: jsonSerialization['userHasLiked'] as bool,
      userHasSaved: jsonSerialization['userHasSaved'] as bool,
      userHasShared: jsonSerialization['userHasShared'] as bool,
    );
  }

  int targetId;

  _i2.InteractionTargetType targetType;

  int likes;

  int saves;

  int shares;

  int comments;

  bool userHasLiked;

  bool userHasSaved;

  bool userHasShared;

  /// Returns a shallow copy of this [InteractionSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  InteractionSummary copyWith({
    int? targetId,
    _i2.InteractionTargetType? targetType,
    int? likes,
    int? saves,
    int? shares,
    int? comments,
    bool? userHasLiked,
    bool? userHasSaved,
    bool? userHasShared,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InteractionSummary',
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'likes': likes,
      'saves': saves,
      'shares': shares,
      'comments': comments,
      'userHasLiked': userHasLiked,
      'userHasSaved': userHasSaved,
      'userHasShared': userHasShared,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InteractionSummary',
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'likes': likes,
      'saves': saves,
      'shares': shares,
      'comments': comments,
      'userHasLiked': userHasLiked,
      'userHasSaved': userHasSaved,
      'userHasShared': userHasShared,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _InteractionSummaryImpl extends InteractionSummary {
  _InteractionSummaryImpl({
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required int likes,
    required int saves,
    required int shares,
    required int comments,
    required bool userHasLiked,
    required bool userHasSaved,
    required bool userHasShared,
  }) : super._(
         targetId: targetId,
         targetType: targetType,
         likes: likes,
         saves: saves,
         shares: shares,
         comments: comments,
         userHasLiked: userHasLiked,
         userHasSaved: userHasSaved,
         userHasShared: userHasShared,
       );

  /// Returns a shallow copy of this [InteractionSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  InteractionSummary copyWith({
    int? targetId,
    _i2.InteractionTargetType? targetType,
    int? likes,
    int? saves,
    int? shares,
    int? comments,
    bool? userHasLiked,
    bool? userHasSaved,
    bool? userHasShared,
  }) {
    return InteractionSummary(
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      likes: likes ?? this.likes,
      saves: saves ?? this.saves,
      shares: shares ?? this.shares,
      comments: comments ?? this.comments,
      userHasLiked: userHasLiked ?? this.userHasLiked,
      userHasSaved: userHasSaved ?? this.userHasSaved,
      userHasShared: userHasShared ?? this.userHasShared,
    );
  }
}
