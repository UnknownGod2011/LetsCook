import '../services/storage_service.dart';
import '../services/revenuecat_service.dart';

class AILimitService {
  static AILimitService? _instance;
  static AILimitService get instance => _instance ??= AILimitService._();
  
  AILimitService._();
  
  final StorageService _storageService = StorageServiceImpl();
  final RevenueCatService _revenueCatService = RevenueCatService.instance;
  
  static const String _aiGenerationsKey = 'ai_generations';
  static const String _lastResetDateKey = 'last_reset_date';
  
  /// Get the number of AI generations used today
  Future<int> getTodayGenerations() async {
    await _resetIfNewDay();
    
    final generations = await _storageService.getSetting<int>(_aiGenerationsKey);
    return generations ?? 0;
  }
  
  /// Check if user can generate an AI recipe
  Future<bool> canGenerateAIRecipe() async {
    // Premium users have unlimited generations
    if (_revenueCatService.isPremiumUser) {
      return true;
    }
    
    final todayGenerations = await getTodayGenerations();
    return todayGenerations < RevenueCatService.freeUserAIGenerationsPerDay;
  }
  
  /// Increment AI generation count
  Future<void> incrementGenerationCount() async {
    // Don't count for premium users
    if (_revenueCatService.isPremiumUser) {
      return;
    }
    
    await _resetIfNewDay();
    
    final currentCount = await getTodayGenerations();
    await _storageService.saveSetting(_aiGenerationsKey, currentCount + 1);
  }
  
  /// Get remaining AI generations for today
  Future<int> getRemainingGenerations() async {
    // Premium users have unlimited
    if (_revenueCatService.isPremiumUser) {
      return -1; // Indicates unlimited
    }
    
    final todayGenerations = await getTodayGenerations();
    final remaining = RevenueCatService.freeUserAIGenerationsPerDay - todayGenerations;
    return remaining > 0 ? remaining : 0;
  }
  
  /// Get AI generation limit for current user
  int getGenerationLimit() {
    return _revenueCatService.getAIGenerationLimit();
  }
  
  /// Check if it's a new day and reset counter if needed
  Future<void> _resetIfNewDay() async {
    final today = DateTime.now();
    final todayString = '${today.year}-${today.month}-${today.day}';
    
    final lastResetDate = await _storageService.getSetting<String>(_lastResetDateKey);
    
    if (lastResetDate != todayString) {
      // It's a new day, reset the counter
      await _storageService.saveSetting(_aiGenerationsKey, 0);
      await _storageService.saveSetting(_lastResetDateKey, todayString);
    }
  }
  
  /// Reset generation count (for testing or admin purposes)
  Future<void> resetGenerationCount() async {
    await _storageService.saveSetting(_aiGenerationsKey, 0);
    
    final today = DateTime.now();
    final todayString = '${today.year}-${today.month}-${today.day}';
    await _storageService.saveSetting(_lastResetDateKey, todayString);
  }
  
  /// Get usage statistics
  Future<Map<String, dynamic>> getUsageStats() async {
    final todayGenerations = await getTodayGenerations();
    final remainingGenerations = await getRemainingGenerations();
    final limit = getGenerationLimit();
    final isPremium = _revenueCatService.isPremiumUser;
    
    return {
      'todayGenerations': todayGenerations,
      'remainingGenerations': remainingGenerations,
      'dailyLimit': limit,
      'isPremiumUser': isPremium,
      'hasUnlimitedAccess': isPremium,
      'usagePercentage': isPremium ? 0.0 : (todayGenerations / RevenueCatService.freeUserAIGenerationsPerDay),
    };
  }
  
  /// Check if user has hit the daily limit
  Future<bool> hasHitDailyLimit() async {
    if (_revenueCatService.isPremiumUser) {
      return false;
    }
    
    final todayGenerations = await getTodayGenerations();
    return todayGenerations >= RevenueCatService.freeUserAIGenerationsPerDay;
  }
  
  /// Get time until limit resets (for free users)
  Duration getTimeUntilReset() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    return tomorrow.difference(now);
  }
  
  /// Format time until reset as human-readable string
  String formatTimeUntilReset() {
    final duration = getTimeUntilReset();
    
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }
}