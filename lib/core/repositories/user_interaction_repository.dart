import '../models/user_interaction_model.dart';

abstract class UserInteractionRepository {
  Future<void> addInteraction(UserInteraction interaction);
  
  Future<void> removeInteraction(String interactionId);
  
  Future<void> removeLike(String targetId, String targetType);
  
  Future<void> removeSave(String targetId, String targetType);
  
  Future<List<UserInteraction>> getUserInteractions({
    required String userId,
    InteractionType? type,
    int? limit,
    int? offset,
  });
  
  Future<UserInteractionSummary> getInteractionSummary(String targetId);
  
  Future<List<UserInteractionSummary>> getBulkInteractionSummaries(
    List<String> targetIds,
  );
  
  Future<List<String>> getUserLikedItems(String userId, String targetType);
  
  Future<List<String>> getUserSavedItems(String userId, String targetType);
  
  Future<List<String>> getUserCookedRecipes(String userId);
  
  Future<Map<String, double>> getUserRatings(String userId);
  
  Future<void> bulkUpdateInteractions(List<UserInteraction> interactions);
  
  Future<Map<String, dynamic>> syncInteractions(String userId);
  
  Future<void> clearUserInteractions(String userId);
}

class UserInteractionException implements Exception {
  final String message;
  final String? code;
  
  const UserInteractionException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'UserInteractionException: $message';
}