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
    try {
      await _resetIfNewDay();
      
      final generations = await _storageService.getSetting<int>(_aiGenerationsKey);
      return generations ?? 0;
    } catch (e) {
      // If storage is not initialized, return 0
      print('Storage not initialized, returning 0 generations: $e');
      return 0;
    }
  }
  
  /// Check if user can generate an AI recipe
  Future<bool> canGenerateAIRecipe() async {
    // Always check current subscription status
    final isPremium = await _revenueCatService.hasProEntitlement();
    
    // Premium users have unlimited generations
    if (isPremium) {
      return true;
    }
    
    final todayGenerations = await getTodayGenerations();
    return todayGenerations < RevenueCatService.freeUserAIGenerationsPerDay;
  }
  
  /// Increment AI generation count
  Future<void> incrementGenerationCount() async {
    // Always check current subscription status
    final isPremium = await _revenueCatService.hasProEntitlement();
    
    // Don't count for premium users
    if (isPremium) {
      return;
    }
    
    await _resetIfNewDay();
    
    final currentCount = await getTodayGenerations();
    await _storageService.saveSetting(_aiGenerationsKey, currentCount + 1);
  }
  
  /// Get remaining AI generations for today
  Future<int> getRemainingGenerations() async {
    // Always check current subscription status
    final isPremium = await _revenueCatService.hasProEntitlement();
    
    // Premium users have unlimited
    if (isPremium) {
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
    try {
      final today = DateTime.now();
      final todayString = '${today.year}-${today.month}-${today.day}';
      
      final lastResetDate = await _storageService.getSetting<String>(_lastResetDateKey);
      
      if (lastResetDate != todayString) {
        // It's a new day, reset the counter
        await _storageService.saveSetting(_aiGenerationsKey, 0);
        await _storageService.saveSetting(_lastResetDateKey, todayString);
      }
    } catch (e) {
      // If storage is not initialized, skip reset
      print('Storage not initialized, skipping reset: $e');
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
    try {
      // Always check current subscription status
      final isPremium = await _revenueCatService.hasProEntitlement();
      
      final todayGenerations = await getTodayGenerations();
      final remainingGenerations = isPremium ? -1 : await getRemainingGenerations();
      final limit = isPremium ? -1 : RevenueCatService.freeUserAIGenerationsPerDay;
      
      return {
        'todayGenerations': todayGenerations,
        'remainingGenerations': isPremium ? 999 : remainingGenerations, // Show 999 for premium users in UI
        'dailyLimit': limit,
        'isPremiumUser': isPremium,
        'hasUnlimitedAccess': isPremium,
        'usagePercentage': isPremium ? 0.0 : (todayGenerations / RevenueCatService.freeUserAIGenerationsPerDay),
      };
    } catch (e) {
      // If there's any error, return safe defaults for free user
      print('Error getting usage stats, returning free user defaults: $e');
      return {
        'todayGenerations': 0,
        'remainingGenerations': RevenueCatService.freeUserAIGenerationsPerDay,
        'dailyLimit': RevenueCatService.freeUserAIGenerationsPerDay,
        'isPremiumUser': false,
        'hasUnlimitedAccess': false,
        'usagePercentage': 0.0,
      };
    }
  }
  
  /// Check if user has hit the daily limit
  Future<bool> hasHitDailyLimit() async {
    // Always check current subscription status
    final isPremium = await _revenueCatService.hasProEntitlement();
    
    if (isPremium) {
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