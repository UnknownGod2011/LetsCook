/// Integration validation framework for LetsCook app
/// 
/// This framework provides comprehensive end-to-end testing of the LetsCook app's
/// critical functionality with real backend services including Serverpod, RevenueCat,
/// and Gemini AI integration.
library;

import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

/// Abstract base class for the validation framework
abstract class ValidationFramework {
  /// Run complete validation suite
  Future<ValidationResult> runFullValidation();
  
  /// Run authentication-specific tests
  Future<ValidationResult> runAuthenticationTests();
  
  /// Run backend integration tests
  Future<ValidationResult> runBackendIntegrationTests();
  
  /// Run subscription system tests
  Future<ValidationResult> runSubscriptionTests();
  
  /// Run AI integration tests
  Future<ValidationResult> runAIIntegrationTests();
  
  /// Run community features tests
  Future<ValidationResult> runCommunityTests();
  
  /// Run data persistence tests
  Future<ValidationResult> runDataPersistenceTests();
  
  /// Run cross-tab synchronization tests
  Future<ValidationResult> runCrossTabSyncTests();
  
  /// Validate implementation (for individual validators)
  Future<ValidationResult> validateImplementation();
  
  /// Cleanup resources
  Future<void> cleanup();
}

/// Comprehensive validation result containing test outcomes and metrics
class ValidationResult {
  final String testSuite;
  final bool passed;
  final Duration executionTime;
  final List<ValidationIssue> issues;
  final Map<String, dynamic> metrics;
  final DateTime timestamp;
  
  const ValidationResult({
    required this.testSuite,
    required this.passed,
    required this.executionTime,
    required this.issues,
    required this.metrics,
    required this.timestamp,
  });
  
  /// Create a successful validation result
  factory ValidationResult.success({
    required String testSuite,
    required Duration executionTime,
    Map<String, dynamic> metrics = const {},
  }) {
    return ValidationResult(
      testSuite: testSuite,
      passed: true,
      executionTime: executionTime,
      issues: [],
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }
  
  /// Create a failed validation result
  factory ValidationResult.failure({
    required String testSuite,
    required Duration executionTime,
    required List<ValidationIssue> issues,
    Map<String, dynamic> metrics = const {},
  }) {
    return ValidationResult(
      testSuite: testSuite,
      passed: false,
      executionTime: executionTime,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }
  
  /// Combine multiple validation results
  static ValidationResult combine(List<ValidationResult> results) {
    if (results.isEmpty) {
      return ValidationResult.success(
        testSuite: 'Empty Test Suite',
        executionTime: Duration.zero,
      );
    }
    
    final allIssues = results.expand((r) => r.issues).toList();
    final totalTime = results.fold<Duration>(
      Duration.zero,
      (sum, result) => sum + result.executionTime,
    );
    final combinedMetrics = <String, dynamic>{};
    
    for (final result in results) {
      combinedMetrics.addAll(result.metrics);
    }
    
    return ValidationResult(
      testSuite: 'Combined Test Suite',
      passed: results.every((r) => r.passed),
      executionTime: totalTime,
      issues: allIssues,
      metrics: combinedMetrics,
      timestamp: DateTime.now(),
    );
  }
  
  @override
  String toString() {
    final status = passed ? '✅ PASSED' : '❌ FAILED';
    final issueCount = issues.length;
    return '$status - $testSuite (${executionTime.inMilliseconds}ms, $issueCount issues)';
  }
}

/// Represents a validation issue found during testing
class ValidationIssue {
  final String category;
  final String description;
  final ValidationSeverity severity;
  final String? component;
  final Map<String, dynamic>? context;
  final String? recommendation;
  
  const ValidationIssue({
    required this.category,
    required this.description,
    required this.severity,
    this.component,
    this.context,
    this.recommendation,
  });
  
  @override
  String toString() {
    final severityIcon = switch (severity) {
      ValidationSeverity.critical => '🔴',
      ValidationSeverity.high => '🟠',
      ValidationSeverity.medium => '🟡',
      ValidationSeverity.low => '🔵',
      ValidationSeverity.info => 'ℹ️',
      ValidationSeverity.warning => '🟡',
    };
    
    return '$severityIcon [$category] $description${component != null ? ' (Component: $component)' : ''}';
  }
}

/// Severity levels for validation issues
enum ValidationSeverity { 
  critical, 
  high, 
  medium, 
  low, 
  info,
  warning
}

/// Configuration for test environment setup
class TestEnvironmentConfig {
  final String serverpodUrl;
  final String revenueCatApiKey;
  final String geminiApiKey;
  final bool useSandboxMode;
  final Map<String, String> additionalConfig;
  
  const TestEnvironmentConfig({
    required this.serverpodUrl,
    required this.revenueCatApiKey,
    required this.geminiApiKey,
    this.useSandboxMode = true,
    this.additionalConfig = const {},
  });
  
  /// Check if configuration is valid
  bool get isValid {
    return serverpodUrl.isNotEmpty &&
           revenueCatApiKey.isNotEmpty &&
           geminiApiKey.isNotEmpty;
  }
  
  /// Load configuration from api_keys_config.txt file
  static Future<TestEnvironmentConfig> loadFromFile([String? filePath]) async {
    final configFile = File(filePath ?? 'api_keys_config.txt');
    
    if (!await configFile.exists()) {
      throw ValidationException(
        'Configuration file not found: ${configFile.path}',
        category: 'Configuration',
      );
    }
    
    final content = await configFile.readAsString();
    final lines = content.split('\n');
    
    String? geminiApiKey;
    String? revenueCatApiKey;
    
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('AIzaSy')) {
        geminiApiKey = trimmed;
      } else if (trimmed.startsWith('test_') && trimmed.contains('FywWatsgrtvZSeygQKhqzUjoRTn')) {
        revenueCatApiKey = trimmed;
      }
    }
    
    if (geminiApiKey == null) {
      throw ValidationException(
        'Gemini API key not found in configuration file',
        category: 'Configuration',
      );
    }
    
    if (revenueCatApiKey == null) {
      throw ValidationException(
        'RevenueCat API key not found in configuration file',
        category: 'Configuration',
      );
    }
    
    return TestEnvironmentConfig(
      serverpodUrl: 'http://localhost:8080', // Default Serverpod URL
      revenueCatApiKey: revenueCatApiKey,
      geminiApiKey: geminiApiKey,
      useSandboxMode: true,
    );
  }
}

/// Custom exception for validation framework errors
class ValidationException implements Exception {
  final String message;
  final String category;
  final String? component;
  final Map<String, dynamic>? context;
  
  const ValidationException(
    this.message, {
    required this.category,
    this.component,
    this.context,
  });
  
  @override
  String toString() => 'ValidationException [$category]: $message';
}

/// Utility class for validation framework operations
class ValidationUtils {
  /// Create a validation issue from an exception
  static ValidationIssue issueFromException(
    Exception exception, {
    ValidationSeverity severity = ValidationSeverity.high,
    String? component,
  }) {
    if (exception is ValidationException) {
      return ValidationIssue(
        category: exception.category,
        description: exception.message,
        severity: severity,
        component: component ?? exception.component,
        context: exception.context,
      );
    }
    
    return ValidationIssue(
      category: 'Unexpected Error',
      description: exception.toString(),
      severity: severity,
      component: component,
    );
  }
  
  /// Measure execution time of an async operation
  static Future<T> measureTime<T>(
    Future<T> Function() operation,
    void Function(Duration duration) onComplete,
  ) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await operation();
      return result;
    } finally {
      stopwatch.stop();
      onComplete(stopwatch.elapsed);
    }
  }
  
  /// Retry an operation with exponential backoff
  static Future<T> retryWithBackoff<T>(
    Future<T> Function() operation, {
    int maxRetries = 3,
    Duration initialDelay = const Duration(seconds: 1),
    double backoffMultiplier = 2.0,
  }) async {
    var delay = initialDelay;
    
    for (int attempt = 0; attempt < maxRetries; attempt++) {
      try {
        return await operation();
      } catch (e) {
        if (attempt == maxRetries - 1) rethrow;
        
        await Future.delayed(delay);
        delay = Duration(
          milliseconds: (delay.inMilliseconds * backoffMultiplier).round(),
        );
      }
    }
    
    throw StateError('Retry logic failed unexpectedly');
  }
}