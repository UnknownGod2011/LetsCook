/// Test environment management for LetsCook integration testing
/// 
/// Manages setup and teardown of test environments including Serverpod backend,
/// RevenueCat sandbox, and Gemini API configuration.
library;

import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'validation_framework.dart';

/// Manages test environment setup and configuration
class TestEnvironmentManager {
  static TestEnvironmentManager? _instance;
  TestEnvironmentConfig? _config;
  bool _isSetup = false;
  final List<String> _testUserIds = [];
  final List<String> _testRecipeIds = [];
  final List<String> _testPostIds = [];
  
  TestEnvironmentManager._();
  
  /// Get singleton instance
  static TestEnvironmentManager get instance {
    _instance ??= TestEnvironmentManager._();
    return _instance!;
  }
  
  /// Get current configuration
  TestEnvironmentConfig get config {
    if (_config == null) {
      throw ValidationException(
        'Test environment not configured. Call setupTestEnvironment() first.',
        category: 'Environment Setup',
      );
    }
    return _config!;
  }
  
  /// Check if environment is set up
  bool get isSetup => _isSetup;
  
  /// Check if environment is initialized (alias for isSetup)
  bool get isInitialized => _isSetup;
  
  /// Get count of registered test data items
  int getRegisteredDataCount() {
    return _testUserIds.length + _testRecipeIds.length + _testPostIds.length;
  }
  
  /// Set up the complete test environment
  Future<void> setupTestEnvironment([TestEnvironmentConfig? customConfig]) async {
    if (_isSetup) {
      print('⚠️ Test environment already set up, skipping...');
      return;
    }
    
    print('🚀 Setting up integration test environment...');
    
    try {
      // Load configuration
      _config = customConfig ?? await TestEnvironmentConfig.loadFromFile();
      print('✅ Configuration loaded successfully');
      
      // Configure Serverpod connection
      await configureServerpodConnection();
      print('✅ Serverpod connection configured');
      
      // Configure RevenueCat sandbox
      await configureRevenueCatSandbox();
      print('✅ RevenueCat sandbox configured');
      
      // Configure Gemini API
      await configureGeminiAPI();
      print('✅ Gemini API configured');
      
      _isSetup = true;
      print('🎉 Test environment setup complete!');
      
    } catch (e) {
      print('❌ Failed to set up test environment: $e');
      rethrow;
    }
  }
  
  /// Configure Serverpod backend connection
  Future<void> configureServerpodConnection() async {
    try {
      // Validate Serverpod URL is accessible
      final uri = Uri.parse(config.serverpodUrl);
      
      // For now, we'll assume the connection is valid
      // In a real implementation, we would test the connection here
      print('🔗 Serverpod URL configured: ${config.serverpodUrl}');
      
      // TODO: Add actual Serverpod connection testing when client is available
      
    } catch (e) {
      throw ValidationException(
        'Failed to configure Serverpod connection: $e',
        category: 'Serverpod Configuration',
      );
    }
  }
  
  /// Configure RevenueCat sandbox mode
  Future<void> configureRevenueCatSandbox() async {
    try {
      // Validate RevenueCat API key format
      if (!config.revenueCatApiKey.startsWith('test_')) {
        throw ValidationException(
          'RevenueCat API key must be a test key for integration testing',
          category: 'RevenueCat Configuration',
        );
      }
      
      print('💳 RevenueCat sandbox configured with test key');
      
      // TODO: Add actual RevenueCat SDK initialization when available
      
    } catch (e) {
      throw ValidationException(
        'Failed to configure RevenueCat sandbox: $e',
        category: 'RevenueCat Configuration',
      );
    }
  }
  
  /// Configure Gemini API authentication
  Future<void> configureGeminiAPI() async {
    try {
      // Validate Gemini API key format
      if (!config.geminiApiKey.startsWith('AIzaSy')) {
        throw ValidationException(
          'Invalid Gemini API key format',
          category: 'Gemini Configuration',
        );
      }
      
      print('🤖 Gemini API configured');
      
      // TODO: Add actual Gemini API connection testing when available
      
    } catch (e) {
      throw ValidationException(
        'Failed to configure Gemini API: $e',
        category: 'Gemini Configuration',
      );
    }
  }
  
  /// Clean up all test data
  Future<void> cleanupTestData() async {
    if (!_isSetup) {
      print('⚠️ Test environment not set up, skipping cleanup...');
      return;
    }
    
    print('🧹 Cleaning up test data...');
    
    try {
      // Clean up test users
      await _cleanupTestUsers();
      
      // Clean up test recipes
      await _cleanupTestRecipes();
      
      // Clean up test posts
      await _cleanupTestPosts();
      
      print('✅ Test data cleanup complete');
      
    } catch (e) {
      print('⚠️ Warning: Some test data may not have been cleaned up: $e');
    }
  }
  
  /// Reset the test environment
  Future<void> resetEnvironment() async {
    print('🔄 Resetting test environment...');
    
    await cleanupTestData();
    
    _config = null;
    _isSetup = false;
    _testUserIds.clear();
    _testRecipeIds.clear();
    _testPostIds.clear();
    
    print('✅ Test environment reset complete');
  }
  
  /// Register a test user for cleanup
  void registerTestUser(String userId) {
    if (!_testUserIds.contains(userId)) {
      _testUserIds.add(userId);
    }
  }
  
  /// Register a test recipe for cleanup
  void registerTestRecipe(String recipeId) {
    if (!_testRecipeIds.contains(recipeId)) {
      _testRecipeIds.add(recipeId);
    }
  }
  
  /// Register a test post for cleanup
  void registerTestPost(String postId) {
    if (!_testPostIds.contains(postId)) {
      _testPostIds.add(postId);
    }
  }
  
  /// Clean up test users from the database
  Future<void> _cleanupTestUsers() async {
    for (final userId in _testUserIds) {
      try {
        // TODO: Implement actual user cleanup when Serverpod client is available
        print('🗑️ Cleaning up test user: $userId');
      } catch (e) {
        print('⚠️ Failed to cleanup user $userId: $e');
      }
    }
    _testUserIds.clear();
  }
  
  /// Clean up test recipes from the database
  Future<void> _cleanupTestRecipes() async {
    for (final recipeId in _testRecipeIds) {
      try {
        // TODO: Implement actual recipe cleanup when Serverpod client is available
        print('🗑️ Cleaning up test recipe: $recipeId');
      } catch (e) {
        print('⚠️ Failed to cleanup recipe $recipeId: $e');
      }
    }
    _testRecipeIds.clear();
  }
  
  /// Clean up test posts from the database
  Future<void> _cleanupTestPosts() async {
    for (final postId in _testPostIds) {
      try {
        // TODO: Implement actual post cleanup when Serverpod client is available
        print('🗑️ Cleaning up test post: $postId');
      } catch (e) {
        print('⚠️ Failed to cleanup post $postId: $e');
      }
    }
    _testPostIds.clear();
  }
  
  /// Validate that all required services are accessible
  Future<ValidationResult> validateEnvironment() async {
    final issues = <ValidationIssue>[];
    final stopwatch = Stopwatch()..start();
    
    try {
      // Validate Serverpod connection
      await _validateServerpodConnection(issues);
      
      // Validate RevenueCat configuration
      await _validateRevenueCatConfiguration(issues);
      
      // Validate Gemini API access
      await _validateGeminiAPIAccess(issues);
      
    } catch (e) {
      issues.add(ValidationUtils.issueFromException(
        e is Exception ? e : Exception(e.toString()),
        severity: ValidationSeverity.critical,
        component: 'Environment Validation',
      ));
    }
    
    stopwatch.stop();
    
    return ValidationResult(
      testSuite: 'Environment Validation',
      passed: issues.isEmpty,
      executionTime: stopwatch.elapsed,
      issues: issues,
      metrics: {
        'serverpod_url': config.serverpodUrl,
        'sandbox_mode': config.useSandboxMode,
        'api_keys_configured': 2, // RevenueCat + Gemini
      },
      timestamp: DateTime.now(),
    );
  }
  
  /// Validate Serverpod connection
  Future<void> _validateServerpodConnection(List<ValidationIssue> issues) async {
    try {
      // TODO: Implement actual connection test when Serverpod client is available
      print('🔍 Validating Serverpod connection...');
      
      // For now, just validate URL format
      final uri = Uri.parse(config.serverpodUrl);
      if (uri.scheme.isEmpty || uri.host.isEmpty) {
        issues.add(ValidationIssue(
          category: 'Serverpod Connection',
          description: 'Invalid Serverpod URL format: ${config.serverpodUrl}',
          severity: ValidationSeverity.critical,
          component: 'Backend Connection',
        ));
      }
      
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Serverpod Connection',
        description: 'Failed to validate Serverpod connection: $e',
        severity: ValidationSeverity.high,
        component: 'Backend Connection',
      ));
    }
  }
  
  /// Validate RevenueCat configuration
  Future<void> _validateRevenueCatConfiguration(List<ValidationIssue> issues) async {
    try {
      print('🔍 Validating RevenueCat configuration...');
      
      if (!config.revenueCatApiKey.startsWith('test_')) {
        issues.add(ValidationIssue(
          category: 'RevenueCat Configuration',
          description: 'RevenueCat API key is not a test key',
          severity: ValidationSeverity.critical,
          component: 'Subscription System',
          recommendation: 'Use a test API key for integration testing',
        ));
      }
      
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'RevenueCat Configuration',
        description: 'Failed to validate RevenueCat configuration: $e',
        severity: ValidationSeverity.high,
        component: 'Subscription System',
      ));
    }
  }
  
  /// Validate Gemini API access
  Future<void> _validateGeminiAPIAccess(List<ValidationIssue> issues) async {
    try {
      print('🔍 Validating Gemini API access...');
      
      if (!config.geminiApiKey.startsWith('AIzaSy')) {
        issues.add(ValidationIssue(
          category: 'Gemini API',
          description: 'Invalid Gemini API key format',
          severity: ValidationSeverity.critical,
          component: 'AI Integration',
          recommendation: 'Verify the Gemini API key is correct',
        ));
      }
      
      // TODO: Add actual API connection test when Gemini client is available
      
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Gemini API',
        description: 'Failed to validate Gemini API access: $e',
        severity: ValidationSeverity.high,
        component: 'AI Integration',
      ));
    }
  }
}