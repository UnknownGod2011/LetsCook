import 'dart:io';
import 'package:flutter/material.dart';
import 'lib/core/services/revenuecat_service.dart';

void main() async {
  print('🔍 Testing Subscription Status Detection');
  print('=====================================');
  
  try {
    final revenueCatService = RevenueCatService.instance;
    
    print('1. Initializing RevenueCat...');
    await revenueCatService.initialize();
    print('✅ RevenueCat initialized');
    
    print('\n2. Checking subscription status...');
    final hasProEntitlement = await revenueCatService.hasProEntitlement();
    print('Has Pro Entitlement: $hasProEntitlement');
    
    print('\n3. Getting customer info...');
    try {
      final customerInfo = await revenueCatService.getCustomerInfo();
      print('Customer Info:');
      print('  - Original App User ID: ${customerInfo.originalAppUserId}');
      print('  - Active Entitlements: ${customerInfo.entitlements.active.keys.toList()}');
      print('  - All Entitlements: ${customerInfo.entitlements.all.keys.toList()}');
      
      // Check specific entitlement
      const entitlementId = 'LetsCook Pro';
      if (customerInfo.entitlements.active.containsKey(entitlementId)) {
        final entitlement = customerInfo.entitlements.active[entitlementId]!;
        print('  - $entitlementId Entitlement:');
        print('    * Product ID: ${entitlement.productIdentifier}');
        print('    * Is Active: ${entitlement.isActive}');
        print('    * Will Renew: ${entitlement.willRenew}');
        print('    * Expiration: ${entitlement.expirationDate}');
      } else {
        print('  - $entitlementId entitlement NOT FOUND in active entitlements');
        
        // Check if it exists in all entitlements
        if (customerInfo.entitlements.all.containsKey(entitlementId)) {
          final entitlement = customerInfo.entitlements.all[entitlementId]!;
          print('  - $entitlementId found in ALL entitlements:');
          print('    * Product ID: ${entitlement.productIdentifier}');
          print('    * Is Active: ${entitlement.isActive}');
          print('    * Will Renew: ${entitlement.willRenew}');
          print('    * Expiration: ${entitlement.expirationDate}');
        }
      }
      
      // Check all active entitlements
      print('\n  - All Active Entitlements:');
      for (final entry in customerInfo.entitlements.active.entries) {
        print('    * ${entry.key}: ${entry.value.productIdentifier} (Active: ${entry.value.isActive})');
      }
      
    } catch (e) {
      print('❌ Error getting customer info: $e');
    }
    
    print('\n4. Getting subscription status...');
    final subscriptionStatus = await revenueCatService.getSubscriptionStatus();
    print('Subscription Status:');
    print('  - Is Active: ${subscriptionStatus.isActive}');
    print('  - Product ID: ${subscriptionStatus.productIdentifier}');
    print('  - Expiration: ${subscriptionStatus.expirationDate}');
    print('  - Will Renew: ${subscriptionStatus.willRenew}');
    print('  - Is Lifetime: ${subscriptionStatus.isLifetime}');
    
    print('\n5. Getting offerings...');
    final offerings = await revenueCatService.getOfferings();
    if (offerings?.current != null) {
      print('Available Packages:');
      for (final package in offerings!.current!.availablePackages) {
        print('  - ${package.identifier}: ${package.storeProduct.identifier}');
      }
    } else {
      print('❌ No offerings available');
    }
    
    print('\n6. Cached premium status: ${revenueCatService.isPremiumUser}');
    
  } catch (e) {
    print('❌ Error during testing: $e');
  }
  
  print('\n=====================================');
  print('🏁 Test completed');
}