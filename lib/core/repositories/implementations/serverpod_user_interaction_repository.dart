import '../user_interaction_repository.dart';
import '../../models/user_interaction_model.dart';
import '../../services/serverpod_client_service.dart';
import 'package:letscook_server_client/letscook_server_client.dart' as server;

class ServerpodUserInteractionRepository implements UserInteractionRepository {
  final ServerpodClientService _serverpodClient;
  
  // Local cache for offline support
  final List<UserInteraction> _cachedInteractions = [];
  final Map<String, UserInteractionSummary> _cachedSummaries = {};
  
  ServerpodUserInteractionRepository({
    required ServerpodClientService serverpodClient,
  }) : _serverpodClient = serverpodClient;

  @override
  Future<void> addInteraction(UserInteraction interaction) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      // For now, add to local cache
      _cachedInteractions.add(interaction);
      _updateSummary(interaction);
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to add interaction: ${e.toString()}',
        code: 'add_error',
      );
    }
  }

  @override
  Future<void> removeInteraction(String interactionId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      final interaction = _cachedInteractions.firstWhere(
        (i) => i.id == interactionId,
        orElse: () => throw const UserInteractionException(
          message: 'Interaction not found',
          code: 'interaction_not_found',
        ),
      );
      
      _cachedInteractions.removeWhere((i) => i.id == interactionId);
      _updateSummaryAfterRemoval(interaction);
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      if (e is UserInteractionException) {
        rethrow;
      }
      throw UserInteractionException(
        message: 'Failed to remove interaction: ${e.toString()}',
        code: 'remove_error',
      );
    }
  }

  @override
  Future<void> removeLike(String targetId, String targetType) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      _cachedInteractions.removeWhere((interaction) =>
          interaction.targetId == targetId &&
          interaction.type == InteractionType.like);
      
      final summary = _cachedSummaries[targetId];
      if (summary != null) {
        _cachedSummaries[targetId] = summary.copyWith(
          likes: summary.likes > 0 ? summary.likes - 1 : 0,
          isLikedByUser: false,
        );
      }
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to remove like: ${e.toString()}',
        code: 'remove_like_error',
      );
    }
  }

  @override
  Future<void> removeSave(String targetId, String targetType) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      _cachedInteractions.removeWhere((interaction) =>
          interaction.targetId == targetId &&
          interaction.type == InteractionType.save);
      
      final summary = _cachedSummaries[targetId];
      if (summary != null) {
        _cachedSummaries[targetId] = summary.copyWith(
          saves: summary.saves > 0 ? summary.saves - 1 : 0,
          isSavedByUser: false,
        );
      }
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to remove save: ${e.toString()}',
        code: 'remove_save_error',
      );
    }
  }

  @override
  Future<List<UserInteraction>> getUserInteractions({
    required String userId,
    InteractionType? type,
    int? limit,
    int? offset,
  }) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      var userInteractions = _cachedInteractions
          .where((interaction) => interaction.userId == userId)
          .toList();
      
      if (type != null) {
        userInteractions = userInteractions
            .where((interaction) => interaction.type == type)
            .toList();
      }
      
      // Sort by creation date (newest first)
      userInteractions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      // Apply pagination
      final startIndex = offset ?? 0;
      final endIndex = limit != null ? startIndex + limit : userInteractions.length;
      
      if (startIndex >= userInteractions.length) {
        return [];
      }
      
      return userInteractions.sublist(
        startIndex,
        endIndex > userInteractions.length ? userInteractions.length : endIndex,
      );
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get user interactions: ${e.toString()}',
        code: 'get_interactions_error',
      );
    }
  }

  @override
  Future<UserInteractionSummary> getInteractionSummary(String targetId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Check cache first
      if (_cachedSummaries.containsKey(targetId)) {
        return _cachedSummaries[targetId]!;
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      // Generate mock summary based on targetId
      final mockSummary = UserInteractionSummary(
        targetId: targetId,
        likes: 15 + (targetId.hashCode % 50),
        saves: 5 + (targetId.hashCode % 20),
        shares: 2 + (targetId.hashCode % 10),
        comments: 3 + (targetId.hashCode % 15),
        views: 50 + (targetId.hashCode % 200),
        cooks: 8 + (targetId.hashCode % 25),
        averageRating: 4.0 + ((targetId.hashCode % 10) / 10.0),
      );
      
      _cachedSummaries[targetId] = mockSummary;
      return mockSummary;
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get interaction summary: ${e.toString()}',
        code: 'get_summary_error',
      );
    }
  }

  @override
  Future<List<UserInteractionSummary>> getBulkInteractionSummaries(
    List<String> targetIds,
  ) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod bulk endpoint
      final summaries = <UserInteractionSummary>[];
      for (final targetId in targetIds) {
        summaries.add(await getInteractionSummary(targetId));
      }
      
      return summaries;
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get bulk interaction summaries: ${e.toString()}',
        code: 'get_bulk_summaries_error',
      );
    }
  }

  @override
  Future<List<String>> getUserLikedItems(String userId, String targetType) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      return _cachedInteractions
          .where((interaction) =>
              interaction.userId == userId &&
              interaction.type == InteractionType.like &&
              interaction.metadata?['targetType'] == targetType)
          .map((interaction) => interaction.targetId)
          .toList();
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get user liked items: ${e.toString()}',
        code: 'get_liked_items_error',
      );
    }
  }

  @override
  Future<List<String>> getUserSavedItems(String userId, String targetType) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      return _cachedInteractions
          .where((interaction) =>
              interaction.userId == userId &&
              interaction.type == InteractionType.save &&
              interaction.metadata?['targetType'] == targetType)
          .map((interaction) => interaction.targetId)
          .toList();
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get user saved items: ${e.toString()}',
        code: 'get_saved_items_error',
      );
    }
  }

  @override
  Future<List<String>> getUserCookedRecipes(String userId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      return _cachedInteractions
          .where((interaction) =>
              interaction.userId == userId &&
              interaction.type == InteractionType.cook)
          .map((interaction) => interaction.targetId)
          .toList();
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get user cooked recipes: ${e.toString()}',
        code: 'get_cooked_recipes_error',
      );
    }
  }

  @override
  Future<Map<String, double>> getUserRatings(String userId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      final ratings = <String, double>{};
      
      for (final interaction in _cachedInteractions) {
        if (interaction.userId == userId &&
            interaction.type == InteractionType.rate &&
            interaction.metadata?['rating'] != null) {
          ratings[interaction.targetId] = interaction.metadata!['rating'];
        }
      }
      
      return ratings;
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to get user ratings: ${e.toString()}',
        code: 'get_ratings_error',
      );
    }
  }

  @override
  Future<void> bulkUpdateInteractions(List<UserInteraction> interactions) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod bulk update endpoint
      for (final interaction in interactions) {
        _cachedInteractions.add(interaction);
        _updateSummary(interaction);
      }
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to bulk update interactions: ${e.toString()}',
        code: 'bulk_update_error',
      );
    }
  }

  @override
  Future<Map<String, dynamic>> syncInteractions(String userId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would sync with Serverpod backend
      final userInteractions = _cachedInteractions.where((i) => i.userId == userId);
      
      return {
        'syncedCount': userInteractions.length,
        'lastSyncTime': DateTime.now().toIso8601String(),
        'status': 'success',
      };
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to sync interactions: ${e.toString()}',
        code: 'sync_error',
      );
    }
  }

  @override
  Future<void> clearUserInteractions(String userId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod clear endpoint
      _cachedInteractions.removeWhere((interaction) => interaction.userId == userId);
      
      // Update summaries to remove user-specific data
      for (final entry in _cachedSummaries.entries) {
        _cachedSummaries[entry.key] = entry.value.copyWith(
          isLikedByUser: false,
          isSavedByUser: false,
          isCookedByUser: false,
          userRating: null,
        );
      }
      
      // TODO: Sync with Serverpod backend
    } catch (e) {
      throw UserInteractionException(
        message: 'Failed to clear user interactions: ${e.toString()}',
        code: 'clear_interactions_error',
      );
    }
  }

  // Helper methods
  void _updateSummary(UserInteraction interaction) {
    final currentSummary = _cachedSummaries[interaction.targetId] ??
        UserInteractionSummary(targetId: interaction.targetId);
    
    UserInteractionSummary updatedSummary = currentSummary;
    
    switch (interaction.type) {
      case InteractionType.like:
        updatedSummary = currentSummary.copyWith(
          likes: currentSummary.likes + 1,
          isLikedByUser: true,
        );
        break;
      case InteractionType.save:
        updatedSummary = currentSummary.copyWith(
          saves: currentSummary.saves + 1,
          isSavedByUser: true,
        );
        break;
      case InteractionType.share:
        updatedSummary = currentSummary.copyWith(
          shares: currentSummary.shares + 1,
        );
        break;
      case InteractionType.comment:
        updatedSummary = currentSummary.copyWith(
          comments: currentSummary.comments + 1,
        );
        break;
      case InteractionType.view:
        updatedSummary = currentSummary.copyWith(
          views: currentSummary.views + 1,
        );
        break;
      case InteractionType.cook:
        updatedSummary = currentSummary.copyWith(
          cooks: currentSummary.cooks + 1,
          isCookedByUser: true,
        );
        break;
      case InteractionType.rate:
        final rating = interaction.metadata?['rating'] as double?;
        if (rating != null) {
          updatedSummary = currentSummary.copyWith(
            userRating: rating,
          );
        }
        break;
    }
    
    _cachedSummaries[interaction.targetId] = updatedSummary;
  }

  void _updateSummaryAfterRemoval(UserInteraction interaction) {
    final currentSummary = _cachedSummaries[interaction.targetId];
    if (currentSummary == null) return;
    
    UserInteractionSummary updatedSummary = currentSummary;
    
    switch (interaction.type) {
      case InteractionType.like:
        updatedSummary = currentSummary.copyWith(
          likes: currentSummary.likes > 0 ? currentSummary.likes - 1 : 0,
          isLikedByUser: false,
        );
        break;
      case InteractionType.save:
        updatedSummary = currentSummary.copyWith(
          saves: currentSummary.saves > 0 ? currentSummary.saves - 1 : 0,
          isSavedByUser: false,
        );
        break;
      case InteractionType.share:
        updatedSummary = currentSummary.copyWith(
          shares: currentSummary.shares > 0 ? currentSummary.shares - 1 : 0,
        );
        break;
      case InteractionType.comment:
        updatedSummary = currentSummary.copyWith(
          comments: currentSummary.comments > 0 ? currentSummary.comments - 1 : 0,
        );
        break;
      case InteractionType.cook:
        updatedSummary = currentSummary.copyWith(
          cooks: currentSummary.cooks > 0 ? currentSummary.cooks - 1 : 0,
          isCookedByUser: false,
        );
        break;
      case InteractionType.rate:
        updatedSummary = currentSummary.copyWith(
          userRating: null,
        );
        break;
      case InteractionType.view:
        // Views are typically not decremented
        break;
    }
    
    _cachedSummaries[interaction.targetId] = updatedSummary;
  }
  
  // Cache management
  Future<void> clearCache() async {
    _cachedInteractions.clear();
    _cachedSummaries.clear();
  }
}