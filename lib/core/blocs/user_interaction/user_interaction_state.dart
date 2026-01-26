import 'package:equatable/equatable.dart';
import '../../models/user_interaction_model.dart';

abstract class UserInteractionState extends Equatable {
  const UserInteractionState();

  @override
  List<Object?> get props => [];
}

class UserInteractionInitial extends UserInteractionState {
  const UserInteractionInitial();
}

class UserInteractionLoading extends UserInteractionState {
  const UserInteractionLoading();
}

class UserInteractionLoaded extends UserInteractionState {
  final Map<String, UserInteractionSummary> summaries;
  final List<UserInteraction> userHistory;
  final bool hasReachedMax;

  const UserInteractionLoaded({
    this.summaries = const {},
    this.userHistory = const [],
    this.hasReachedMax = false,
  });

  UserInteractionLoaded copyWith({
    Map<String, UserInteractionSummary>? summaries,
    List<UserInteraction>? userHistory,
    bool? hasReachedMax,
  }) {
    return UserInteractionLoaded(
      summaries: summaries ?? this.summaries,
      userHistory: userHistory ?? this.userHistory,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  UserInteractionSummary? getSummary(String targetId) {
    return summaries[targetId];
  }

  bool isLiked(String targetId) {
    return summaries[targetId]?.isLikedByUser ?? false;
  }

  bool isSaved(String targetId) {
    return summaries[targetId]?.isSavedByUser ?? false;
  }

  bool isCooked(String targetId) {
    return summaries[targetId]?.isCookedByUser ?? false;
  }

  double? getUserRating(String targetId) {
    return summaries[targetId]?.userRating;
  }

  @override
  List<Object?> get props => [summaries, userHistory, hasReachedMax];
}

class UserInteractionOperationSuccess extends UserInteractionState {
  final String message;
  final InteractionType type;
  final String targetId;
  final UserInteractionSummary? updatedSummary;

  const UserInteractionOperationSuccess({
    required this.message,
    required this.type,
    required this.targetId,
    this.updatedSummary,
  });

  @override
  List<Object?> get props => [message, type, targetId, updatedSummary];
}

class UserInteractionShareRequested extends UserInteractionState {
  final String targetId;
  final String targetType;
  final UserInteractionSummary? updatedSummary;

  const UserInteractionShareRequested({
    required this.targetId,
    required this.targetType,
    this.updatedSummary,
  });

  @override
  List<Object?> get props => [targetId, targetType, updatedSummary];
}

class UserInteractionError extends UserInteractionState {
  final String message;
  final String? errorCode;
  final InteractionType? failedType;
  final String? targetId;

  const UserInteractionError({
    required this.message,
    this.errorCode,
    this.failedType,
    this.targetId,
  });

  @override
  List<Object?> get props => [message, errorCode, failedType, targetId];
}

class UserInteractionSyncing extends UserInteractionState {
  const UserInteractionSyncing();
}

class UserInteractionSyncComplete extends UserInteractionState {
  final int syncedCount;
  final DateTime syncTime;

  const UserInteractionSyncComplete({
    required this.syncedCount,
    required this.syncTime,
  });

  @override
  List<Object?> get props => [syncedCount, syncTime];
}