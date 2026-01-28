import 'package:flutter/material.dart';
import 'lib/core/services/revenuecat_service.dart';

/// Simple script to reset RevenueCat user to free state
/// This logs out the current user and clears cached subscription data
Future<void> main() async {
  try {
    print('Resetting RevenueCat user to free state...');
    
    // Initialize Flutter binding
    WidgetsFlutterBinding.ensureInitialized();
    
    // Get RevenueCat service instance
    final revenueCatService = RevenueCatService.instance;
    
    // Initialize RevenueCat
    await revenueCatService.initialize();
    
    // Reset to free user
    await revenueCatService.resetToFreeUser();
    
    print('✅ Successfully reset to free user!');
    print('✅ You can now test the purchase flow');
    print('🔄 Restart the app to see the free state');
    
  } catch (e) {
    print('❌ Error resetting to free user: $e');
  }
}