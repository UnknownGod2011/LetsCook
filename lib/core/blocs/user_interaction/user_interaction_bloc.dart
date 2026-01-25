import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../repositories/user_interaction_repository.dart';
import '../../models/user_interaction_model.dart';
import 'user_interaction_event.dart';
import 'user_interaction_state.dart';

class UserInteractionBloc extends Bloc<UserInteractionEvent, UserInteractionState> {
  final UserInteractionRepository _repository;
  final String _userId;
  final _uuid = const Uuid();

  UserInteractionBloc({
    required UserInteractionRepository repository,
    required String userId,
  })  : _repository = repository,
        _userId = userId,
        super(const UserInteractionInitial()) {
    
    on<UserInteractionToggleLike>(_onToggleLike);
    on<UserInteractionToggleSave>(_onToggleSave);
    on<UserInteractionShare>(_onShare);
    on<UserInteractionAddComment>(_onAddComment);
    on<UserInteractionMarkAsCooked>(_onMarkAsCooked);
    on<UserInteractionRateRecipe>(_onRateRecipe);
    on<UserInteractionLoadSummary>(_onLoadSummary);
    on<UserInteractionLoadUserHistory>(_onLoadUserHistory);
    on<UserInteractionSyncRequested>(_onSyncRequested);
    on<UserInteractionBulkUpdate>(_onBulkUpdate);
  }

  Future<void> _onToggleLike(
    UserInteractionToggleLike event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final currentState = state;
      UserInteractionSummary? currentSummary;
      
      if (currentState is UserInteractionLoaded) {
        currentSummary = currentState.getSummary(event.targetId);
      }

      final isCurrentlyLiked = currentSummary?.isLikedByUser ?? false;
      
      // Optimistic update
      final updatedSummary = (currentSummary ?? UserInteractionSummary(targetId: event.targetId))
          .copyWith(
            isLikedByUser: !isCurrentlyLiked,
            likes: isCurrentlyLiked 
                ? (currentSummary?.likes ?? 1) - 1 
                : (currentSummary?.likes ?? 0) + 1,
          );

      if (currentState is UserInteractionLoaded) {
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.targetId] = updatedSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      // Perform actual operation
      if (isCurrentlyLiked) {
        await _repository.removeLike(event.targetId, event.targetType);
      } else {
        final interaction = UserInteraction(
          id: _uuid.v4(),
          userId: _userId,
          targetId: event.targetId,
          type: InteractionType.like,
          createdAt: DateTime.now(),
          metadata: {'targetType': event.targetType},
        );
        await _repository.addInteraction(interaction);
      }

      // Get updated summary from server
      final serverSummary = await _repository.getInteractionSummary(event.targetId);
      
      if (state is UserInteractionLoaded) {
        final currentLoadedState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentLoadedState.summaries);
        updatedSummaries[event.targetId] = serverSummary;
        
        emit(currentLoadedState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: isCurrentlyLiked ? 'Removed like' : 'Added like',
        type: InteractionType.like,
        targetId: event.targetId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.like,
        targetId: event.targetId,
      ));
    }
  }

  Future<void> _onToggleSave(
    UserInteractionToggleSave event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final currentState = state;
      UserInteractionSummary? currentSummary;
      
      if (currentState is UserInteractionLoaded) {
        currentSummary = currentState.getSummary(event.targetId);
      }

      final isCurrentlySaved = currentSummary?.isSavedByUser ?? false;
      
      // Optimistic update
      final updatedSummary = (currentSummary ?? UserInteractionSummary(targetId: event.targetId))
          .copyWith(
            isSavedByUser: !isCurrentlySaved,
            saves: isCurrentlySaved 
                ? (currentSummary?.saves ?? 1) - 1 
                : (currentSummary?.saves ?? 0) + 1,
          );

      if (currentState is UserInteractionLoaded) {
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.targetId] = updatedSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      // Perform actual operation
      if (isCurrentlySaved) {
        await _repository.removeSave(event.targetId, event.targetType);
      } else {
        final interaction = UserInteraction(
          id: _uuid.v4(),
          userId: _userId,
          targetId: event.targetId,
          type: InteractionType.save,
          createdAt: DateTime.now(),
          metadata: {'targetType': event.targetType},
        );
        await _repository.addInteraction(interaction);
      }

      // Get updated summary from server
      final serverSummary = await _repository.getInteractionSummary(event.targetId);
      
      if (state is UserInteractionLoaded) {
        final currentLoadedState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentLoadedState.summaries);
        updatedSummaries[event.targetId] = serverSummary;
        
        emit(currentLoadedState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: isCurrentlySaved ? 'Removed from saved' : 'Added to saved',
        type: InteractionType.save,
        targetId: event.targetId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.save,
        targetId: event.targetId,
      ));
    }
  }

  Future<void> _onShare(
    UserInteractionShare event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final interaction = UserInteraction(
        id: _uuid.v4(),
        userId: _userId,
        targetId: event.targetId,
        type: InteractionType.share,
        createdAt: DateTime.now(),
        metadata: {
          'targetType': event.targetType,
          'platform': event.platform,
        },
      );

      await _repository.addInteraction(interaction);

      // Update share count
      final serverSummary = await _repository.getInteractionSummary(event.targetId);
      
      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.targetId] = serverSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: 'Shared successfully',
        type: InteractionType.share,
        targetId: event.targetId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.share,
        targetId: event.targetId,
      ));
    }
  }

  Future<void> _onAddComment(
    UserInteractionAddComment event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final interaction = UserInteraction(
        id: _uuid.v4(),
        userId: _userId,
        targetId: event.targetId,
        type: InteractionType.comment,
        createdAt: DateTime.now(),
        metadata: {
          'targetType': event.targetType,
          'content': event.content,
          'parentCommentId': event.parentCommentId,
        },
      );

      await _repository.addInteraction(interaction);

      // Update comment count
      final serverSummary = await _repository.getInteractionSummary(event.targetId);
      
      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.targetId] = serverSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: 'Comment added successfully',
        type: InteractionType.comment,
        targetId: event.targetId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.comment,
        targetId: event.targetId,
      ));
    }
  }

  Future<void> _onMarkAsCooked(
    UserInteractionMarkAsCooked event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final interaction = UserInteraction(
        id: _uuid.v4(),
        userId: _userId,
        targetId: event.recipeId,
        type: InteractionType.cook,
        createdAt: DateTime.now(),
        metadata: {
          'rating': event.rating,
          'review': event.review,
        },
      );

      await _repository.addInteraction(interaction);

      // If rating provided, also add rating interaction
      if (event.rating != null) {
        final ratingInteraction = UserInteraction(
          id: _uuid.v4(),
          userId: _userId,
          targetId: event.recipeId,
          type: InteractionType.rate,
          createdAt: DateTime.now(),
          metadata: {
            'rating': event.rating,
            'review': event.review,
          },
        );
        await _repository.addInteraction(ratingInteraction);
      }

      // Update summary
      final serverSummary = await _repository.getInteractionSummary(event.recipeId);
      
      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.recipeId] = serverSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: 'Marked as cooked successfully',
        type: InteractionType.cook,
        targetId: event.recipeId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.cook,
        targetId: event.recipeId,
      ));
    }
  }

  Future<void> _onRateRecipe(
    UserInteractionRateRecipe event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final interaction = UserInteraction(
        id: _uuid.v4(),
        userId: _userId,
        targetId: event.recipeId,
        type: InteractionType.rate,
        createdAt: DateTime.now(),
        metadata: {
          'rating': event.rating,
          'review': event.review,
        },
      );

      await _repository.addInteraction(interaction);

      // Update summary
      final serverSummary = await _repository.getInteractionSummary(event.recipeId);
      
      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.recipeId] = serverSummary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      }

      emit(UserInteractionOperationSuccess(
        message: 'Rating submitted successfully',
        type: InteractionType.rate,
        targetId: event.recipeId,
        updatedSummary: serverSummary,
      ));
    } catch (e) {
      emit(UserInteractionError(
        message: e.toString(),
        failedType: InteractionType.rate,
        targetId: event.recipeId,
      ));
    }
  }

  Future<void> _onLoadSummary(
    UserInteractionLoadSummary event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      final summary = await _repository.getInteractionSummary(event.targetId);
      
      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        updatedSummaries[event.targetId] = summary;
        
        emit(currentState.copyWith(summaries: updatedSummaries));
      } else {
        emit(UserInteractionLoaded(summaries: {event.targetId: summary}));
      }
    } catch (e) {
      emit(UserInteractionError(message: e.toString()));
    }
  }

  Future<void> _onLoadUserHistory(
    UserInteractionLoadUserHistory event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      if (state is! UserInteractionLoaded) {
        emit(const UserInteractionLoading());
      }

      final history = await _repository.getUserInteractions(
        userId: _userId,
        type: event.type,
        limit: event.limit ?? 50,
        offset: event.offset ?? 0,
      );

      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final updatedHistory = event.offset == 0 
            ? history 
            : [...currentState.userHistory, ...history];
        
        emit(currentState.copyWith(
          userHistory: updatedHistory,
          hasReachedMax: history.length < (event.limit ?? 50),
        ));
      } else {
        emit(UserInteractionLoaded(
          userHistory: history,
          hasReachedMax: history.length < (event.limit ?? 50),
        ));
      }
    } catch (e) {
      emit(UserInteractionError(message: e.toString()));
    }
  }

  Future<void> _onSyncRequested(
    UserInteractionSyncRequested event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      emit(const UserInteractionSyncing());
      
      final syncResult = await _repository.syncInteractions(_userId);
      
      emit(UserInteractionSyncComplete(
        syncedCount: syncResult['syncedCount'] ?? 0,
        syncTime: DateTime.now(),
      ));
    } catch (e) {
      emit(UserInteractionError(message: e.toString()));
    }
  }

  Future<void> _onBulkUpdate(
    UserInteractionBulkUpdate event,
    Emitter<UserInteractionState> emit,
  ) async {
    try {
      await _repository.bulkUpdateInteractions(event.interactions);
      
      // Reload summaries for affected targets
      final targetIds = event.interactions.map((i) => i.targetId).toSet();
      final updatedSummaries = <String, UserInteractionSummary>{};
      
      for (final targetId in targetIds) {
        final summary = await _repository.getInteractionSummary(targetId);
        updatedSummaries[targetId] = summary;
      }

      if (state is UserInteractionLoaded) {
        final currentState = state as UserInteractionLoaded;
        final allSummaries = Map<String, UserInteractionSummary>.from(currentState.summaries);
        allSummaries.addAll(updatedSummaries);
        
        emit(currentState.copyWith(summaries: allSummaries));
      }

      emit(const UserInteractionOperationSuccess(
        message: 'Bulk update completed',
        type: InteractionType.like, // Default type for bulk operations
        targetId: 'bulk',
      ));
    } catch (e) {
      emit(UserInteractionError(message: e.toString()));
    }
  }
}