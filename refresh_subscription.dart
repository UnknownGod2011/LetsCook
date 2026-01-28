import 'dart:io';
import 'package:flutter/material.dart';
import 'lib/core/services/revenuecat_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('🔄 Refreshing Subscription Status...');
  print('=====================================');
  
  try {
    // Initialize RevenueCat
    await RevenueCatService.instance.initialize();
    
    // Force refresh by restoring purchases
    print('🔄 Restoring purchases to refresh status...');
    final restoreResult = await RevenueCatService.instance.restorePurchases();
    
    if (restoreResult.success) {
      print('✅ Purchases restored successfully!');
      print('🌟 Has Pro Entitlement: ${restoreResult.hasProEntitlement}');
      
      if (restoreResult.hasProEntitlement) {
        print('🎉 LetsCook Pro is now active!');
        print('💡 Please restart the app to see the changes.');
      } else {
        print('💡 No active subscription found.');
      }
    } else {
      print('⚠️  Restore failed: ${restoreResult.errorMessage}');
    }
    
    // Double-check the status
    final hasProEntitlement = await RevenueCatService.instance.hasProEntitlement();
    print('🔍 Current Pro Status: $hasProEntitlement');
    
  } catch (e) {
    print('❌ Error: $e');
  }
  
  print('=====================================');
  print('✅ Refresh completed!');
  exit(0);
}