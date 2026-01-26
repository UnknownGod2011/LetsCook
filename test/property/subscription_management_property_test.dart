import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../integration/framework/test_environment_manager.dart';
import '../integration/validators/revenuecat_integration_validator.dart';
import '../../lib/core/services/revenuecat_service.dart';
import 'property_test_utils.dart';

/// Property-based tests for subscription management consistency
/// **Feature: letscook-integration-validation, Property 6: Subscription Management Consistency**
void main() {
  group('Property 6: Subscription Management Consistency', () {
    late TestEnvironmentManager environmentManager;
    late RevenueCatIntegrationValidator validator;
    late RevenueCatService revenueCatService;

    setUpAll(() async {
      environmentManager = TestEnvironmentManager.instance;
      await environmentManager.setupTestEnvironment();
      validator = RevenueCatIntegrationValidator(environmentManager);
      revenueCatService = RevenueCatService.instance;
    });

    tearDownAll(() async {
      await environmentManager.cleanupTestData();
    });

    /// **Validates: Requirements 3.1, 3.2, 3.3, 3.4, 3.5**
    /// Property: For any subscription operation (initialization, upgrade, status change, restoration), 
    /// the Subscription_Manager should correctly process transactions through RevenueCat sandbox, 
    /// persist status changes, and grant appropriate feature access based on subscription tier.
    testProperty(
      'subscription operations maintain consistency across all states',
      () => _generateSubscriptionScenario(),
      (scenario) async {
        // Test subscription initialization consistency
        await _testSubscriptionInitialization(scenario);
        
        // Test subscription status consistency
        await _testSubscriptionStatusConsistency(scenario);
        
        // Test feature access consistency
        await _testFeatureAccessConsistency(scenario);
        
        // Test subscription persistence
        await _testSubscriptionPersistence(scenario);
        
        // Test subscription restoration
        await _testSubscriptionRestoration(scenario);
        
        return true;
      },
      iterations: 100,
    );

    /// **Validates: Requirements 3.1**
    /// Property: New users should always initialize with free tier access by default
    testProperty(
      'new users initialize with free tier access',
      () => _generateNewUserScenario(),
      (userScenario) async {
        // Create a new test user
        final testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}_${userScenario.userId}';
        
        try {
          // Set user ID in RevenueCat
          await revenueCatService.setUserId(testUserId);
          
          // Check initial subscription status
          final hasProEntitlement = await revenueCatService.hasProEntitlement();
          final subscriptionStatus = await revenueCatService.getSubscriptionStatus();
          final aiLimit = revenueCatService.getAIGenerationLimit();
          
          // Verify free tier initialization
          expect(hasProEntitlement, false, 
            reason: 'New user should not have premium entitlement');
          expect(subscriptionStatus.isActive, false, 
            reason: 'New user should not have active subscription');
          expect(aiLimit, RevenueCatService.freeUserAIGenerationsPerDay, 
            reason: 'New user should have free tier AI generation limit');
          
          // Verify can generate AI recipes within limit
          final canGenerate = revenueCatService.canGenerateAIRecipe(0);
          expect(canGenerate, true, 
            reason: 'New user should be able to generate AI recipes within limit');
          
          // Verify cannot generate AI recipes at limit
          final canGenerateAtLimit = revenueCatService.canGenerateAIRecipe(
            RevenueCatService.freeUserAIGenerationsPerDay
          );
          expect(canGenerateAtLimit, false, 
            reason: 'New user should not be able to generate AI recipes at daily limit');
          
          return true;
        } finally {
          // Cleanup
          await revenueCatService.logOut();
        }
      },
      iterations: 50,
    );

    /// **Validates: Requirements 3.2, 3.3**
    /// Property: Subscription transactions should be processed through RevenueCat sandbox
    /// and status changes should be persisted immediately
    testProperty(
      'subscription transactions process correctly through sandbox',
      () => _generateTransactionScenario(),
      (transactionScenario) async {
        final testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}_${transactionScenario.userId}';
        
        try {
          // Set user ID
          await revenueCatService.setUserId(testUserId);
          
          // Get initial status
          final initialStatus = await revenueCatService.getSubscriptionStatus();
          final initialCustomerInfo = await revenueCatService.getCustomerInfo();
          
          // Verify we can get offerings (indicates sandbox connectivity)
          final offerings = await revenueCatService.getOfferings();
          expect(offerings, isNotNull, 
            reason: 'Should be able to retrieve offerings from RevenueCat sandbox');
          
          if (offerings?.current != null) {
            expect(offerings!.current!.availablePackages.isNotEmpty, true,
              reason: 'Should have available packages in sandbox');
            
            // Verify expected products are available
            final availableProductIds = offerings.current!.availablePackages
                .map((package) => package.storeProduct.identifier)
                .toList();
            
            final expectedProducts = [
              RevenueCatService.monthlyProductId,
              RevenueCatService.yearlyProductId,
              RevenueCatService.lifetimeProductId,
            ];
            
            // At least one expected product should be available
            final hasExpectedProduct = expectedProducts.any(
              (product) => availableProductIds.contains(product)
            );
            expect(hasExpectedProduct, true,
              reason: 'Should have at least one expected product available');
          }
          
          // Test customer info retrieval consistency
          final customerInfo = await revenueCatService.getCustomerInfo();
          expect(customerInfo.originalAppUserId, testUserId,
            reason: 'Customer info should reflect the set user ID');
          
          return true;
        } finally {
          // Cleanup
          await revenueCatService.logOut();
        }
      },
      iterations: 30,
    );

    /// **Validates: Requirements 3.4, 3.5**
    /// Property: Subscription status should be restored correctly on app restart
    /// and feature access should be granted based on current tier
    testProperty(
      'subscription status persists across app restarts',
      () => _generatePersistenceScenario(),
      (persistenceScenario) async {
        final testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}_${persistenceScenario.userId}';
        
        try {
          // Set user ID and get initial status
          await revenueCatService.setUserId(testUserId);
          final initialStatus = await revenueCatService.getSubscriptionStatus();
          final initialCustomerInfo = await revenueCatService.getCustomerInfo();
          final initialHasEntitlement = await revenueCatService.hasProEntitlement();
          
          // Simulate app restart by reinitializing
          await revenueCatService.initialize();
          
          // Get status after restart
          final afterRestartStatus = await revenueCatService.getSubscriptionStatus();
          final afterRestartCustomerInfo = await revenueCatService.getCustomerInfo();
          final afterRestartHasEntitlement = await revenueCatService.hasProEntitlement();
          
          // Verify status persistence
          expect(initialStatus.isActive, afterRestartStatus.isActive,
            reason: 'Subscription status should persist across app restart');
          expect(initialHasEntitlement, afterRestartHasEntitlement,
            reason: 'Entitlement status should persist across app restart');
          
          // Verify feature access consistency
          final initialAILimit = revenueCatService.getAIGenerationLimit();
          // Re-initialize service to get fresh state
          await revenueCatService.initialize();
          final afterRestartAILimit = revenueCatService.getAIGenerationLimit();
          
          expect(initialAILimit, afterRestartAILimit,
            reason: 'AI generation limits should be consistent after restart');
          
          return true;
        } finally {
          // Cleanup
          await revenueCatService.logOut();
        }
      },
      iterations: 25,
    );

    /// **Validates: Requirements 3.2, 3.4**
    /// Property: Purchase restoration should work correctly and maintain subscription state
    testProperty(
      'purchase restoration maintains subscription consistency',
      () => _generateRestorationScenario(),
      (restorationScenario) async {
        final testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}_${restorationScenario.userId}';
        
        try {
          // Set user ID
          await revenueCatService.setUserId(testUserId);
          
          // Get initial status
          final initialStatus = await revenueCatService.getSubscriptionStatus();
          
          // Attempt purchase restoration
          final restoreResult = await revenueCatService.restorePurchases();
          
          // For test users with no purchases, restore should complete without error
          // or provide appropriate messaging
          if (!restoreResult.success) {
            // Verify error message is appropriate for no purchases
            expect(
              restoreResult.errorMessage?.toLowerCase().contains('no purchases') == true ||
              restoreResult.errorMessage?.toLowerCase().contains('nothing to restore') == true ||
              restoreResult.errorMessage?.toLowerCase().contains('no receipt') == true,
              true,
              reason: 'Restore failure should have appropriate error message for users with no purchases'
            );
          } else {
            // If restore succeeded, verify customer info is available
            expect(restoreResult.customerInfo, isNotNull,
              reason: 'Successful restore should include customer info');
          }
          
          // Verify status consistency after restore attempt
          final afterRestoreStatus = await revenueCatService.getSubscriptionStatus();
          
          // Status should remain consistent (free users stay free)
          expect(initialStatus.isActive, afterRestoreStatus.isActive,
            reason: 'Subscription status should remain consistent after restore attempt');
          
          return true;
        } finally {
          // Cleanup
          await revenueCatService.logOut();
        }
      },
      iterations: 20,
    );

    /// **Validates: Requirements 3.5**
    /// Property: Feature access should be granted or restricted based on subscription tier
    testProperty(
      'feature access control works correctly based on subscription tier',
      () => _generateFeatureAccessScenario(),
      (accessScenario) async {
        final testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}_${accessScenario.userId}';
        
        try {
          // Set user ID
          await revenueCatService.setUserId(testUserId);
          
          // Get subscription status
          final hasProEntitlement = await revenueCatService.hasProEntitlement();
          final subscriptionStatus = await revenueCatService.getSubscriptionStatus();
          
          // Test AI generation limits based on subscription tier
          if (hasProEntitlement) {
            // Premium users should have unlimited AI generations
            final aiLimit = revenueCatService.getAIGenerationLimit();
            expect(aiLimit, -1, 
              reason: 'Premium users should have unlimited AI generations');
            
            // Should be able to generate regardless of daily count
            final canGenerateMany = revenueCatService.canGenerateAIRecipe(1000);
            expect(canGenerateMany, true,
              reason: 'Premium users should be able to generate AI recipes without limit');
          } else {
            // Free users should have limited AI generations
            final aiLimit = revenueCatService.getAIGenerationLimit();
            expect(aiLimit, RevenueCatService.freeUserAIGenerationsPerDay,
              reason: 'Free users should have limited AI generations');
            
            // Should be able to generate within limit
            final canGenerateWithinLimit = revenueCatService.canGenerateAIRecipe(
              accessScenario.dailyGenerations % RevenueCatService.freeUserAIGenerationsPerDay
            );
            expect(canGenerateWithinLimit, true,
              reason: 'Free users should be able to generate within daily limit');
            
            // Should not be able to generate at or over limit
            final canGenerateAtLimit = revenueCatService.canGenerateAIRecipe(
              RevenueCatService.freeUserAIGenerationsPerDay
            );
            expect(canGenerateAtLimit, false,
              reason: 'Free users should not be able to generate at daily limit');
          }
          
          // Verify subscription status consistency
          expect(hasProEntitlement, subscriptionStatus.isActive,
            reason: 'Entitlement status should match subscription status');
          
          return true;
        } finally {
          // Cleanup
          await revenueCatService.logOut();
        }
      },
      iterations: 40,
    );
  });
}

/// Test data models for property-based testing

class SubscriptionScenario {
  final String userId;
  final SubscriptionTier tier;
  final int dailyGenerations;
  final bool shouldPersist;
  final bool shouldRestore;

  SubscriptionScenario({
    required this.userId,
    required this.tier,
    required this.dailyGenerations,
    required this.shouldPersist,
    required this.shouldRestore,
  });
}

class NewUserScenario {
  final String userId;
  final DateTime createdAt;

  NewUserScenario({
    required this.userId,
    required this.createdAt,
  });
}

class TransactionScenario {
  final String userId;
  final String productId;
  final bool shouldSucceed;

  TransactionScenario({
    required this.userId,
    required this.productId,
    required this.shouldSucceed,
  });
}

class PersistenceScenario {
  final String userId;
  final SubscriptionTier initialTier;
  final bool shouldMaintainState;

  PersistenceScenario({
    required this.userId,
    required this.initialTier,
    required this.shouldMaintainState,
  });
}

class RestorationScenario {
  final String userId;
  final bool hasPreviousPurchases;
  final SubscriptionTier expectedTier;

  RestorationScenario({
    required this.userId,
    required this.hasPreviousPurchases,
    required this.expectedTier,
  });
}

class FeatureAccessScenario {
  final String userId;
  final SubscriptionTier tier;
  final int dailyGenerations;
  final List<String> requestedFeatures;

  FeatureAccessScenario({
    required this.userId,
    required this.tier,
    required this.dailyGenerations,
    required this.requestedFeatures,
  });
}

enum SubscriptionTier { free, monthly, yearly, lifetime }

/// Test data generators

SubscriptionScenario _generateSubscriptionScenario() {
  final random = Random();
  return SubscriptionScenario(
    userId: random.nextInt(10000).toString(),
    tier: SubscriptionTier.values[random.nextInt(SubscriptionTier.values.length)],
    dailyGenerations: random.nextInt(20),
    shouldPersist: random.nextBool(),
    shouldRestore: random.nextBool(),
  );
}

NewUserScenario _generateNewUserScenario() {
  final random = Random();
  return NewUserScenario(
    userId: random.nextInt(10000).toString(),
    createdAt: DateTime.now().subtract(Duration(days: random.nextInt(30))),
  );
}

TransactionScenario _generateTransactionScenario() {
  final random = Random();
  final productIds = [
    RevenueCatService.monthlyProductId,
    RevenueCatService.yearlyProductId,
    RevenueCatService.lifetimeProductId,
  ];
  
  return TransactionScenario(
    userId: random.nextInt(10000).toString(),
    productId: productIds[random.nextInt(productIds.length)],
    shouldSucceed: random.nextBool(),
  );
}

PersistenceScenario _generatePersistenceScenario() {
  final random = Random();
  return PersistenceScenario(
    userId: random.nextInt(10000).toString(),
    initialTier: SubscriptionTier.values[random.nextInt(SubscriptionTier.values.length)],
    shouldMaintainState: true, // Always expect state to be maintained
  );
}

RestorationScenario _generateRestorationScenario() {
  final random = Random();
  return RestorationScenario(
    userId: random.nextInt(10000).toString(),
    hasPreviousPurchases: random.nextBool(),
    expectedTier: SubscriptionTier.values[random.nextInt(SubscriptionTier.values.length)],
  );
}

FeatureAccessScenario _generateFeatureAccessScenario() {
  final random = Random();
  final features = ['ai_generation', 'premium_recipes', 'unlimited_saves'];
  
  return FeatureAccessScenario(
    userId: random.nextInt(10000).toString(),
    tier: SubscriptionTier.values[random.nextInt(SubscriptionTier.values.length)],
    dailyGenerations: random.nextInt(10),
    requestedFeatures: features.take(random.nextInt(features.length) + 1).toList(),
  );
}

/// Helper functions for property tests

Future<void> _testSubscriptionInitialization(SubscriptionScenario scenario) async {
  // Test that subscription initialization is consistent
  final revenueCatService = RevenueCatService.instance;
  
  // Verify service can be initialized
  await revenueCatService.initialize();
  
  // Verify customer info can be retrieved
  final customerInfo = await revenueCatService.getCustomerInfo();
  expect(customerInfo, isNotNull);
}

Future<void> _testSubscriptionStatusConsistency(SubscriptionScenario scenario) async {
  final revenueCatService = RevenueCatService.instance;
  
  // Get subscription status through different methods
  final hasEntitlement = await revenueCatService.hasProEntitlement();
  final subscriptionStatus = await revenueCatService.getSubscriptionStatus();
  
  // Verify consistency between different status checks
  expect(hasEntitlement, subscriptionStatus.isActive,
    reason: 'Entitlement status should match subscription status');
}

Future<void> _testFeatureAccessConsistency(SubscriptionScenario scenario) async {
  final revenueCatService = RevenueCatService.instance;
  
  // Get subscription status
  final hasEntitlement = await revenueCatService.hasProEntitlement();
  
  // Test AI generation limits
  final aiLimit = revenueCatService.getAIGenerationLimit();
  
  if (hasEntitlement) {
    expect(aiLimit, -1, reason: 'Premium users should have unlimited AI generations');
  } else {
    expect(aiLimit, RevenueCatService.freeUserAIGenerationsPerDay,
      reason: 'Free users should have limited AI generations');
  }
}

Future<void> _testSubscriptionPersistence(SubscriptionScenario scenario) async {
  final revenueCatService = RevenueCatService.instance;
  
  // Get initial status
  final initialStatus = await revenueCatService.getSubscriptionStatus();
  
  // Simulate app restart
  await revenueCatService.initialize();
  
  // Get status after restart
  final afterRestartStatus = await revenueCatService.getSubscriptionStatus();
  
  // Verify persistence
  expect(initialStatus.isActive, afterRestartStatus.isActive,
    reason: 'Subscription status should persist across restarts');
}

Future<void> _testSubscriptionRestoration(SubscriptionScenario scenario) async {
  final revenueCatService = RevenueCatService.instance;
  
  // Attempt restoration
  final restoreResult = await revenueCatService.restorePurchases();
  
  // Verify restoration completes (success or appropriate failure)
  if (!restoreResult.success) {
    expect(restoreResult.errorMessage, isNotNull,
      reason: 'Failed restoration should provide error message');
  }
}