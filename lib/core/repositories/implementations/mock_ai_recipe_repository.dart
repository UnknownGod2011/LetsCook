import '../ai_recipe_repository.dart';
import '../../models/ai_recipe_model.dart';

class MockAIRecipeRepository implements AIRecipeRepository {
  final List<AIRecipeRequest> _requests = [];
  final List<AIRecipeResponse> _responses = [];
  final Map<String, AIUsageLimit> _usageLimits = {};

  @override
  Future<void> saveRequest(AIRecipeRequest request) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _requests.add(request);
  }

  @override
  Future<void> saveResponse(AIRecipeResponse response) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _responses.add(response);
  }

  @override
  Future<AIRecipeRequest> getRequest(String requestId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    try {
      return _requests.firstWhere((request) => request.id == requestId);
    } catch (e) {
      throw const AIRecipeException(
        message: 'Request not found',
        code: 'request_not_found',
      );
    }
  }

  @override
  Future<AIRecipeResponse> getResponse(String responseId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    try {
      return _responses.firstWhere((response) => response.id == responseId);
    } catch (e) {
      throw const AIRecipeException(
        message: 'Response not found',
        code: 'response_not_found',
      );
    }
  }

  @override
  Future<List<AIRecipeRequest>> getUserRequests({
    required String userId,
    int? limit,
    int? offset,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    var userRequests = _requests
        .where((request) => request.userId == userId)
        .toList();
    
    // Sort by creation date (newest first)
    userRequests.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    // Apply pagination
    final startIndex = offset ?? 0;
    final endIndex = limit != null ? startIndex + limit : userRequests.length;
    
    if (startIndex >= userRequests.length) {
      return [];
    }
    
    return userRequests.sublist(
      startIndex,
      endIndex > userRequests.length ? userRequests.length : endIndex,
    );
  }

  @override
  Future<List<AIRecipeResponse>> getUserResponses({
    required String userId,
    int? limit,
    int? offset,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Get user's request IDs first
    final userRequestIds = _requests
        .where((request) => request.userId == userId)
        .map((request) => request.id)
        .toSet();
    
    var userResponses = _responses
        .where((response) => userRequestIds.contains(response.requestId))
        .toList();
    
    // Sort by creation date (newest first)
    userResponses.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    // Apply pagination
    final startIndex = offset ?? 0;
    final endIndex = limit != null ? startIndex + limit : userResponses.length;
    
    if (startIndex >= userResponses.length) {
      return [];
    }
    
    return userResponses.sublist(
      startIndex,
      endIndex > userResponses.length ? userResponses.length : endIndex,
    );
  }

  @override
  Future<AIUsageLimit> getUserUsageLimit(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_usageLimits.containsKey(userId)) {
      return _usageLimits[userId]!;
    }
    
    // Create default usage limit for new user
    final defaultLimit = AIUsageLimit(
      userId: userId,
      dailyLimit: 5, // Free users get 5 requests per day
      dailyUsed: 0,
      monthlyLimit: 50, // Free users get 50 requests per month
      monthlyUsed: 0,
      lastReset: DateTime.now(),
      isPremium: false,
    );
    
    _usageLimits[userId] = defaultLimit;
    return defaultLimit;
  }

  @override
  Future<void> updateUsageLimit(AIUsageLimit usageLimit) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _usageLimits[usageLimit.userId] = usageLimit;
  }

  @override
  Future<void> incrementUsage(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    final currentLimit = await getUserUsageLimit(userId);
    final updatedLimit = currentLimit.copyWith(
      dailyUsed: currentLimit.dailyUsed + 1,
      monthlyUsed: currentLimit.monthlyUsed + 1,
    );
    
    _usageLimits[userId] = updatedLimit;
  }

  @override
  Future<void> resetDailyUsage(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    final currentLimit = _usageLimits[userId];
    if (currentLimit != null) {
      _usageLimits[userId] = currentLimit.copyWith(
        dailyUsed: 0,
        lastReset: DateTime.now(),
      );
    }
  }

  @override
  Future<void> resetMonthlyUsage(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    final currentLimit = _usageLimits[userId];
    if (currentLimit != null) {
      _usageLimits[userId] = currentLimit.copyWith(
        monthlyUsed: 0,
        lastReset: DateTime.now(),
      );
    }
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Find and update request status
    final requestIndex = _requests.indexWhere((r) => r.id == requestId);
    if (requestIndex == -1) {
      throw const AIRecipeException(
        message: 'Request not found',
        code: 'request_not_found',
      );
    }
    
    // In a real implementation, this would cancel the ongoing AI generation
    // For mock, we'll just mark any associated response as cancelled
    final responseIndex = _responses.indexWhere((r) => r.requestId == requestId);
    if (responseIndex != -1) {
      _responses[responseIndex] = _responses[responseIndex].copyWith(
        status: AIResponseStatus.failed,
        errorMessage: 'Request cancelled by user',
      );
    }
  }

  @override
  Future<void> deleteRequest(String requestId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    _requests.removeWhere((request) => request.id == requestId);
    _responses.removeWhere((response) => response.requestId == requestId);
  }

  @override
  Future<void> saveGeneratedRecipe(String responseId, bool saveToProfile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Mock implementation - in real app, this would save the recipe to user's profile
    // and possibly to the community if requested
  }

  @override
  Future<void> shareGeneratedRecipe(String responseId, bool shareToCommunity) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Mock implementation - in real app, this would share the recipe
    // to social platforms or community feed
  }

  @override
  Future<Map<String, dynamic>> getUsageStatistics(String userId) async {
    await Future.delayed(const Duration(milliseconds: 250));
    
    final userRequests = _requests.where((r) => r.userId == userId).toList();
    final userResponses = _responses.where((r) => 
        userRequests.any((req) => req.id == r.requestId)).toList();
    
    final successfulResponses = userResponses
        .where((r) => r.status == AIResponseStatus.completed)
        .length;
    
    final failedResponses = userResponses
        .where((r) => r.status == AIResponseStatus.failed)
        .length;
    
    final textRequests = userRequests
        .where((r) => r.type == AIRequestType.text)
        .length;
    
    final imageRequests = userRequests
        .where((r) => r.type == AIRequestType.image)
        .length;
    
    final youtubeRequests = userRequests
        .where((r) => r.type == AIRequestType.youtube)
        .length;
    
    return {
      'totalRequests': userRequests.length,
      'successfulResponses': successfulResponses,
      'failedResponses': failedResponses,
      'textRequests': textRequests,
      'imageRequests': imageRequests,
      'youtubeRequests': youtubeRequests,
      'averageResponseTime': 2.5, // Mock average in seconds
      'lastRequestDate': userRequests.isNotEmpty 
          ? userRequests.last.createdAt.toIso8601String()
          : null,
    };
  }
}