import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Script to reset subscription to free version
/// This clears all stored subscription and AI generation data
Future<void> main() async {
  try {
    print('Resetting subscription to free version...');
    
    // Initialize Hive
    await Hive.initFlutter();
    
    // Get shared preferences instance
    final prefs = await SharedPreferences.getInstance();
    
    // Open Hive boxes
    final settingsBox = await Hive.openBox('settings');
    final cacheBox = await Hive.openBox('cache');
    
    // Clear AI generation data from Hive settings
    await settingsBox.delete('ai_generations');
    await settingsBox.delete('last_reset_date');
    
    // Clear all subscription related data from SharedPreferences
    final keys = prefs.getKeys();
    final keysToRemove = keys.where((key) => 
      key.contains('revenuecat') || 
      key.contains('subscription') || 
      key.contains('premium') ||
      key.contains('customer_info') ||
      key.contains('entitlement')
    ).toList();
    
    print('Found ${keysToRemove.length} SharedPreferences keys to remove:');
    for (final key in keysToRemove) {
      print('  - $key');
      await prefs.remove(key);
    }
    
    // Clear cache
    await cacheBox.clear();
    
    print('✅ Successfully reset subscription to free version!');
    print('✅ Cleared AI generation counters!');
    print('✅ User is now on free plan with 3 daily AI generations');
    
    // Close boxes
    await settingsBox.close();
    await cacheBox.close();
    
  } catch (e) {
    print('❌ Error resetting subscription: $e');
    exit(1);
  }
}