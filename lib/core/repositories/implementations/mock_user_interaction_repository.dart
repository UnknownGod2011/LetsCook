import '../user_interaction_repository.dart';
import '../../models/user_interaction_model.dart';

class MockUserInteractionRepository implements UserInteractionRepository {
  final List<UserInteraction> _interactions = [];
  final Map<String, UserInteractionSummary> _summaries = {};

  @override
  Future<void> addInteraction(UserInteraction interaction) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _interactions.add(interaction);
    _updateSummary(interaction);
  }

  @override
  Future<void> removeInteraction(String interactionId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final interaction = _interactions.firstWhere(
      (i) => i.id == interactionId,
      orElse: () => throw const UserInteractionException(
        message: 'Interaction not found',
        code: 'interaction_not_found',
      ),
    );
    
    _interactions.removeWhere((i) => i.id == interactionId);
    _updateSummaryAfterRemoval(interaction);
  }

  @override
  Future<void> removeLike(String targetId, String targetType) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    _interactions.removeWhere((interaction) =>
        interaction.targetId == targetId &&
        interaction.type == InteractionType.like);
    
    final summary = _summaries[targetId];
    if (summary != null) {
      _summaries[targetId] = summary.copyWith(
        likes: summary.likes > 0 ? summary.likes - 1 : 0,
        isLikedByUser: false,
      );
    }
  }

  @override
  Future<void> removeSave(String targetId, String targetType) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    _interactions.removeWhere((interaction) =>
        interaction.targetId == targetId &&
        interaction.type == InteractionType.save);
    
    final summary = _summaries[targetId];
    if (summary != null) {
      _summaries[targetId] = summary.copyWith(
        saves: summary.saves > 0 ? summary.saves - 1 : 0,
        isSavedByUser: false,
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
    await Future.delayed(const Duration(milliseconds: 300));
    
    var userInteractions = _interactions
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
  }

  @override
  Future<UserInteractionSummary> getInteractionSummary(String targetId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_summaries.containsKey(targetId)) {
      return _summaries[targetId]!;
    }
    
    // Check if this is a community post and get actual comment count
    int actualComments = 0;
    int actualLikes = 0;
    int actualShares = 0;
    
    // Import dummy data to get actual counts
    try {
      // Find the community post with this targetId
      final communityPosts = _getCommunityPosts();
      final post = communityPosts.firstWhere(
        (p) => p.id == targetId,
        orElse: () => null,
      );
      
      if (post != null) {
        actualComments = post.commentsList.length;
        actualLikes = post.likes;
        actualShares = post.shares;
      }
    } catch (e) {
      // Fallback to default values if dummy data not accessible
    }
    
    // Generate summary with actual data if available, otherwise use mock data
    final mockSummary = UserInteractionSummary(
      targetId: targetId,
      likes: actualLikes > 0 ? actualLikes : (15 + (targetId.hashCode % 50)),
      saves: 5 + (targetId.hashCode % 20),
      shares: actualShares > 0 ? actualShares : (2 + (targetId.hashCode % 10)),
      comments: actualComments > 0 ? actualComments : (3 + (targetId.hashCode % 15)),
      views: 50 + (targetId.hashCode % 200),
      cooks: 8 + (targetId.hashCode % 25),
      averageRating: 4.0 + ((targetId.hashCode % 10) / 10.0),
    );
    
    _summaries[targetId] = mockSummary;
    return mockSummary;
  }

  // Helper method to get community posts (will be replaced with proper import)
  List<dynamic> _getCommunityPosts() {
    // This is a temporary solution - in a real app this would come from the repository
    // For now, return empty list and let the UI handle the actual data
    return [];
  }

  @override
  Future<List<UserInteractionSummary>> getBulkInteractionSummaries(
    List<String> targetIds,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final summaries = <UserInteractionSummary>[];
    for (final targetId in targetIds) {
      summaries.add(await getInteractionSummary(targetId));
    }
    
    return summaries;
  }

  @override
  Future<List<String>> getUserLikedItems(String userId, String targetType) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _interactions
        .where((interaction) =>
            interaction.userId == userId &&
            interaction.type == InteractionType.like &&
            interaction.metadata?['targetType'] == targetType)
        .map((interaction) => interaction.targetId)
        .toList();
  }

  @override
  Future<List<String>> getUserSavedItems(String userId, String targetType) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _interactions
        .where((interaction) =>
            interaction.userId == userId &&
            interaction.type == InteractionType.save &&
            interaction.metadata?['targetType'] == targetType)
        .map((interaction) => interaction.targetId)
        .toList();
  }

  @override
  Future<List<String>> getUserCookedRecipes(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _interactions
        .where((interaction) =>
            interaction.userId == userId &&
            interaction.type == InteractionType.cook)
        .map((interaction) => interaction.targetId)
        .toList();
  }

  @override
  Future<Map<String, double>> getUserRatings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final ratings = <String, double>{};
    
    for (final interaction in _interactions) {
      if (interaction.userId == userId &&
          interaction.type == InteractionType.rate &&
          interaction.metadata?['rating'] != null) {
        ratings[interaction.targetId] = interaction.metadata!['rating'];
      }
    }
    
    return ratings;
  }

  @override
  Future<void> bulkUpdateInteractions(List<UserInteraction> interactions) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    for (final interaction in interactions) {
      _interactions.add(interaction);
      _updateSummary(interaction);
    }
  }

  @override
  Future<Map<String, dynamic>> syncInteractions(String userId) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock sync operation
    return {
      'syncedCount': _interactions.where((i) => i.userId == userId).length,
      'lastSyncTime': DateTime.now().toIso8601String(),
    };
  }

  @override
  Future<void> clearUserInteractions(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    _interactions.removeWhere((interaction) => interaction.userId == userId);
    
    // Update summaries to remove user-specific data
    for (final entry in _summaries.entries) {
      _summaries[entry.key] = entry.value.copyWith(
        isLikedByUser: false,
        isSavedByUser: false,
        isCookedByUser: false,
        userRating: null,
      );
    }
  }

  void _updateSummary(UserInteraction interaction) {
    final currentSummary = _summaries[interaction.targetId] ??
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
    
    _summaries[interaction.targetId] = updatedSummary;
  }

  void _updateSummaryAfterRemoval(UserInteraction interaction) {
    final currentSummary = _summaries[interaction.targetId];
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
    
    _summaries[interaction.targetId] = updatedSummary;
  }
}