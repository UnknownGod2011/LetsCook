/// Simple validation test to verify the framework works without environment setup
library;

import 'package:flutter_test/flutter_test.dart';
import 'framework/validation_framework.dart';
import 'validators/data_consistency_validator.dart';
import 'validators/revenuecat_integration_validator.dart';
import 'validators/gemini_integration_validator.dart';
import 'framework/test_environment_manager.dart';

void main() {
  group('Simple Validation Framework Test', () {
    test('should instantiate validators without errors', () {
      // Test that validators can be created without compilation errors
      expect(() => DataConsistencyValidator(), returnsNormally);
      expect(() => RevenueCatIntegrationValidator(TestEnvironmentManager.instance), returnsNormally);
      expect(() => GeminiIntegrationValidator(TestEnvironmentManager.instance), returnsNormally);
    });
    
    test('should create validation results', () {
      final result = ValidationResult.success(
        testSuite: 'Test Suite',
        executionTime: Duration(milliseconds: 100),
        metrics: {'test': true},
      );
      
      expect(result.passed, isTrue);
      expect(result.testSuite, equals('Test Suite'));
      expect(result.executionTime.inMilliseconds, equals(100));
      expect(result.issues, isEmpty);
    });
    
    test('should create validation issues', () {
      final issue = ValidationIssue(
        category: 'Test Category',
        description: 'Test description',
        severity: ValidationSeverity.info,
        component: 'Test Component',
      );
      
      expect(issue.category, equals('Test Category'));
      expect(issue.description, equals('Test description'));
      expect(issue.severity, equals(ValidationSeverity.info));
      expect(issue.component, equals('Test Component'));
    });
    
    test('should handle validation exceptions', () {
      const exception = ValidationException(
        'Test error',
        category: 'Test Category',
        component: 'Test Component',
      );
      
      expect(exception.message, equals('Test error'));
      expect(exception.category, equals('Test Category'));
      expect(exception.component, equals('Test Component'));
    });
    
    test('should create validation issues from exceptions', () {
      final exception = Exception('Test exception');
      final issue = ValidationUtils.issueFromException(
        exception,
        severity: ValidationSeverity.medium,
        component: 'Test Component',
      );
      
      expect(issue.category, equals('Unexpected Error'));
      expect(issue.description, contains('Test exception'));
      expect(issue.severity, equals(ValidationSeverity.medium));
      expect(issue.component, equals('Test Component'));
    });
  });
}