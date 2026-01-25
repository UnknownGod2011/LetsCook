import '../models/ai_recipe_model.dart';

abstract class AIRecipeRepository {
  Future<void> saveRequest(AIRecipeRequest request);
  
  Future<void> saveResponse(AIRecipeResponse response);
  
  Future<AIRecipeRequest> getRequest(String requestId);
  
  Future<AIRecipeResponse> getResponse(String responseId);
  
  Future<List<AIRecipeRequest>> getUserRequests({
    required String userId,
    int? limit,
    int? offset,
  });
  
  Future<List<AIRecipeResponse>> getUserResponses({
    required String userId,
    int? limit,
    int? offset,
  });
  
  Future<AIUsageLimit> getUserUsageLimit(String userId);
  
  Future<void> updateUsageLimit(AIUsageLimit usageLimit);
  
  Future<void> incrementUsage(String userId);
  
  Future<void> resetDailyUsage(String userId);
  
  Future<void> resetMonthlyUsage(String userId);
  
  Future<void> cancelRequest(String requestId);
  
  Future<void> deleteRequest(String requestId);
  
  Future<void> saveGeneratedRecipe(String responseId, bool saveToProfile);
  
  Future<void> shareGeneratedRecipe(String responseId, bool shareToCommunity);
  
  Future<Map<String, dynamic>> getUsageStatistics(String userId);
}

class AIRecipeException implements Exception {
  final String message;
  final String? code;
  
  const AIRecipeException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'AIRecipeException: $message';
}