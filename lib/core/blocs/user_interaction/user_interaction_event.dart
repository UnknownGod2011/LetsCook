import 'package:equatable/equatable.dart';
import '../../models/user_interaction_model.dart';

abstract class UserInteractionEvent extends Equatable {
  const UserInteractionEvent();

  @override
  List<Object?> get props => [];
}

class UserInteractionToggleLike extends UserInteractionEvent {
  final String targetId;
  final String targetType; // 'recipe' or 'post'

  const UserInteractionToggleLike({
    required this.targetId,
    required this.targetType,
  });

  @override
  List<Object?> get props => [targetId, targetType];
}

class UserInteractionToggleSave extends UserInteractionEvent {
  final String targetId;
  final String targetType; // 'recipe' or 'post'

  const UserInteractionToggleSave({
    required this.targetId,
    required this.targetType,
  });

  @override
  List<Object?> get props => [targetId, targetType];
}

class UserInteractionShare extends UserInteractionEvent {
  final String targetId;
  final String targetType; // 'recipe' or 'post'
  final String? platform;

  const UserInteractionShare({
    required this.targetId,
    required this.targetType,
    this.platform,
  });

  @override
  List<Object?> get props => [targetId, targetType, platform];
}

class UserInteractionAddComment extends UserInteractionEvent {
  final String targetId;
  final String targetType; // 'recipe' or 'post'
  final String content;
  final String? parentCommentId;

  const UserInteractionAddComment({
    required this.targetId,
    required this.targetType,
    required this.content,
    this.parentCommentId,
  });

  @override
  List<Object?> get props => [targetId, targetType, content, parentCommentId];
}

class UserInteractionMarkAsCooked extends UserInteractionEvent {
  final String recipeId;
  final double? rating;
  final String? review;

  const UserInteractionMarkAsCooked({
    required this.recipeId,
    this.rating,
    this.review,
  });

  @override
  List<Object?> get props => [recipeId, rating, review];
}

class UserInteractionRateRecipe extends UserInteractionEvent {
  final String recipeId;
  final double rating;
  final String? review;

  const UserInteractionRateRecipe({
    required this.recipeId,
    required this.rating,
    this.review,
  });

  @override
  List<Object?> get props => [recipeId, rating, review];
}

class UserInteractionLoadSummary extends UserInteractionEvent {
  final String targetId;

  const UserInteractionLoadSummary({required this.targetId});

  @override
  List<Object?> get props => [targetId];
}

class UserInteractionLoadUserHistory extends UserInteractionEvent {
  final InteractionType? type;
  final int? limit;
  final int? offset;

  const UserInteractionLoadUserHistory({
    this.type,
    this.limit,
    this.offset,
  });

  @override
  List<Object?> get props => [type, limit, offset];
}

class UserInteractionSyncRequested extends UserInteractionEvent {
  const UserInteractionSyncRequested();
}

class UserInteractionBulkUpdate extends UserInteractionEvent {
  final List<UserInteraction> interactions;

  const UserInteractionBulkUpdate({required this.interactions});

  @override
  List<Object?> get props => [interactions];
}