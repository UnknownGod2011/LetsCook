/// Test configuration for LetsCook app
library;
/// 
/// This file provides centralized configuration for all tests,
/// including property-based testing parameters and test utilities.

import 'dart:io';

class TestConfig {
  // Private constructor to prevent instantiation
  TestConfig._();
  
  /// Number of iterations for property-based tests
  /// Minimum 100 as specified in design document
  static const int propertyTestIterations = 100;
  
  /// Timeout for async tests
  static const Duration asyncTestTimeout = Duration(seconds: 30);
  
  /// Test data generation seed for reproducible tests
  static const int testSeed = 42;
  
  /// Enable verbose test logging
  static const bool verboseLogging = false;
  
  /// Test user IDs for consistent testing
  static const String testUserId = 'test_user_123';
  static const String testUserEmail = 'test@letscook.com';
  static const String testUserName = 'Test User';
  
  /// Test recipe IDs
  static const String testRecipeId = 'test_recipe_123';
  static const String testCommunityPostId = 'test_post_123';
  
  /// Mock API responses
  static const String mockJwtToken = 'mock_jwt_token_for_testing';
  static const String mockGeminiResponse = 'Mock AI generated recipe content';
  
  /// Test timeouts for different operations
  static const Duration authTimeout = Duration(seconds: 5);
  static const Duration apiTimeout = Duration(seconds: 10);
  static const Duration aiTimeout = Duration(seconds: 15);
  
  /// Property test configuration
  static const Map<String, int> propertyTestConfig = {
    'authentication': 100,
    'recipe_management': 100,
    'user_interactions': 100,
    'ai_generation': 50, // Fewer iterations for AI tests due to complexity
    'cross_tab_sync': 150, // More iterations for critical sync functionality
    'integration_validation': 100, // Integration test iterations
  };
  
  /// Integration test configuration
  static const Duration integrationTestTimeout = Duration(minutes: 5);
  static const bool enableRealBackendTesting = true;
  static const bool cleanupTestDataAfterRun = true;
  
  /// Test environment setup
  static void setupTestEnvironment() {
    // Configure test-specific settings
    if (verboseLogging) {
      print('🧪 Test environment initialized');
      print('   - Property test iterations: $propertyTestIterations');
      print('   - Test seed: $testSeed');
    }
  }
  
  /// Cleanup test environment
  static void teardownTestEnvironment() {
    if (verboseLogging) {
      print('🧹 Test environment cleaned up');
    }
  }
}

/// Test tags for organizing test suites
class TestTags {
  static const String unit = 'unit';
  static const String property = 'property';
  static const String integration = 'integration';
  static const String authentication = 'authentication';
  static const String recipe = 'recipe';
  static const String community = 'community';
  static const String ai = 'ai';
  static const String subscription = 'subscription';
  static const String ui = 'ui';
  static const String performance = 'performance';
  static const String backend = 'backend';
  static const String validation = 'validation';
}

/// Test groups for property-based testing
class PropertyTestGroups {
  static const String authentication = 'Authentication Properties';
  static const String recipeManagement = 'Recipe Management Properties';
  static const String userInteractions = 'User Interaction Properties';
  static const String aiGeneration = 'AI Generation Properties';
  static const String crossTabSync = 'Cross-Tab Synchronization Properties';
  static const String uiConsistency = 'UI Consistency Properties';
  static const String dataIntegrity = 'Data Integrity Properties';
  static const String backendIntegration = 'Backend Integration Properties';
  static const String subscriptionManagement = 'Subscription Management Properties';
  static const String communityFeatures = 'Community Features Properties';
}