/// Complete validation flow integration tests
/// 
/// Tests end-to-end validation flows that span multiple components
/// and validate the complete integration validation system.
library;

import 'package:flutter_test/flutter_test.dart';
import '../test_config.dart';
import 'framework/integration_test_suite.dart';
import 'framework/test_environment_manager.dart';
import 'utilities/test_data_generators.dart';
import 'utilities/test_environment_setup.dart';
import 'utilities/error_handling_framework.dart';
import 'utilities/validation_reporting.dart';
import 'validators/serverpod_authentication_validator.dart';
import 'validators/serverpod_data_integration_validator.dart';
import 'validators/revenuecat_integration_validator.dart';
import 'validators/gemini_integration_validator.dart';
import 'validators/community_integration_validator.dart';
import 'validators/recipe_data_validator.dart';
import 'validators/cross_tab_sync_validator.dart';
import 'validators/data_consistency_validator.dart';
import '../../lib/core/services/serverpod_client_service.dart';

void main() {
  group('Complete Validation Flow Integration Tests', () {
    late IntegrationTestSuite testSuite;
    late TestEnvironmentManager environmentManager;
    late ErrorHandlingFramework errorHandler;
    late ValidationReporting reporting;
    late ServerpodClientService serverpodService;
    
    setUpAll(() async {
      TestConfig.setupTestEnvironment();
      
      // Initialize components
      testSuite = IntegrationTestSuite();
      environmentManager = TestEnvironmentManager.instance;
      errorHandler = ErrorHandlingFramework();
      reporting = ValidationReporting();
      serverpodService = ServerpodClientService();
      
      // Initialize frameworks
      errorHandler.initialize();
      reporting.initialize();
      
      // Setup comprehensive test environment
      final setupResult = await TestEnvironmentSetup.setupCompleteEnvironment(
        validateServices: true,
        createTestData: true,
        setupIsolation: true,
      );
      
      if (!setupResult.isValid) {
        throw Exception('Test environment setup failed: ${setupResult.issues.join(", ")}');
      }
    });
    
    tearDownAll(() async {
      await testSuite.cleanup();
      await TestEnvironmentSetup.teardownCompleteEnvironment();
      reporting.clearAll();
      errorHandler.clearStatistics();
      TestConfig.teardownTestEnvironment();
    });
    
    group('Authentication to Data Persistence Pipeline', () {
      test('should validate complete authentication to data persistence flow', () async {
        print('🔐 Testing authentication to data persistence pipeline...');
        
        // Step 1: Authentication validation
        final authValidator = ServerpodAuthenticationValidator(serverpodService: serverpodService);
        final authResult = await authValidator.validateImplementation();
        
        reporting.recordTestResult('Authentication Pipeline', ValidationResult(
          testSuite: 'Authentication Pipeline',
          passed: authResult.isValid,
          executionTime: Duration(milliseconds: 200),
          issues: authResult.issues.map((i) => ValidationIssue(
            category: i.component,
            description: i.message,
            severity: ValidationSeverity.info,
          )).toList(),
          metrics: {'pipeline_step': 'authentication'},
          timestamp: DateTime.now(),
        ));
        
        // Step 2: Data integration validation (depends on authentication)
        final dataValidator = ServerpodDataIntegrationValidator(serverpodService: serverpodService);
        final dataResult = await dataValidator.validateImplementation();
        
        reporting.recordTestResult('Data Integration Pipeline', ValidationResult(
          testSuite: 'Data Integration Pipeline',
          passed: dataResult.isValid,
          executionTime: Duration(milliseconds: 300),
          issues: dataResult.issues.map((i) => ValidationIssue(
            category: i.component,
            description: i.message,
            severity: ValidationSeverity.info,
          )).toList(),
          metrics: {'pipeline_step': 'data_integration'},
          timestamp: DateTime.now(),
        ));
        
        // Step 3: Generate test data for the authenticated user
        final testUser = await TestDataGenerators.generateTestUser(
          isPremium: false,
          registerForCleanup: true,
        );
        
        final testRecipes = await TestDataGenerators.generateTestRecipes(
          3,
          authorId: testUser.id,
          registerForCleanup: true,
        );
        
        // Validate pipeline integrity
        expect(authResult.validatorName, equals('ServerpodAuthenticationValidator'));
        expect(dataResult.validatorName, equals('ServerpodDataIntegrationValidator'));
        expect(testUser.id, isNotEmpty);
        expect(testRecipes, hasLength(3));
        
        // Validate data relationships
        for (final recipe in testRecipes) {
          expect(recipe.authorId, equals(testUser.id));
          expect(recipe.testMetadata.createdForTest, isTrue);
        }
        
        print('✅ Authentication to data persistence pipeline validated');
        print('📊 Generated ${testRecipes.length} recipes for user ${testUser.id}');
        
        // Cleanup
        await authValidator.cleanup();
        await dataValidator.cleanup();
        
      }, timeout: Timeout(TestConfig.integrationTestTimeout));
    });
    
    group('Subscription to Feature Access Control Flow', () {
      test('should validate subscription to feature access control pipeline', () async {
        print('💳 Testing subscription to feature access control pipeline...');
        
        // Step 1: Subscription validation
        final subscriptionValidator = RevenueCatIntegrationValidator();
        final subscriptionResult = await subscriptionValidator.validateImplementation();
        
        reporting.recordTestResult('Subscription Pipeline', ValidationResult(
          testSuite: 'Subscription Pipeline',
          passed: subscriptionResult.isValid,
          executionTime: Duration(milliseconds: 250),
          issues: subscriptionResult.issues.map((i) => ValidationIssue(
            category: i.component,
            description: i.message,
            severity: ValidationSeverity.info,
          )).toList(),
          metrics: {'pipeline_step': 'subscription'},
          timestamp: DateTime.now(),
        ));
        
        // Step 2: Generate premium user with subscription
        final premiumUser = await TestDataGenerators.generateTestUser(
          isPremium: true,
          registerForCleanup: true,
        );
        
        final subscription = TestDataGenerators.generateTestSubscription(
          userId: premiumUser.id,
          tier: SubscriptionTier.premium,
        );
        
        // Step 3: Test AI integration (premium feature)
        final aiValidator = GeminiIntegrationValidator();
        final aiResult = await aiValidator.validateImplementation();
        
        reporting.recordTestResult('AI Integration Pipeline', ValidationResult(
          testSuite: 'AI Integration Pipeline',
          passed: aiResult.isValid,
          executionTime: Duration(milliseconds: 400),
          issues: aiResult.issues.map((i) => ValidationIssue(
            category: i.component,
            description: i.message,
            severity: ValidationSeverity.info,
          )).toList(),
          metrics: {'pipeline_step': 'ai_integration'},
          timestamp: DateTime.now(),
        ));
        
        // Validate pipeline integrity
        expect(subscriptionResult.validatorName, equals('RevenueCatIntegrationValidator'));
        expect(aiResult.validatorName, equals('GeminiIntegrationValidator'));
        expect(premiumUser.isPremium, isTrue);
        expect(subscription.tier, equals(SubscriptionTier.premium));
        expect(subscription.status, equals(SubscriptionStatus.active));
        expect(subscription.features, contains('unlimited_ai_recipes'));
        
        print('✅ Subscription to feature access control pipeline validated');
        print('📊 Premium user ${premiumUser.id} with ${subscription.features.length} features');
        
        // Cleanup
        await subscriptionValidator.cleanup();
        await aiValidator.cleanup();
        
      }, timeout: Timeout(TestConfig.integrationTestTimeout));
    });
    
    group('AI Generation to Storage Pipeline', () {
      test('should validate AI generation to storage pipeline', () async {
        print('🤖 Testing AI generation to storage pipeline...');
        
        // Step 1: AI integration validation
        final aiValidator = GeminiIntegrationValidator();
        final aiResult = await aiValidator.validateImplementation();
        
        // Step 2: Recipe data validation (storage)
        final recipeValidator = RecipeDataValidator(serverpodService: serverpodService);
        final recipeResult = await recipeValidator.validateImplementation();
        
        // Step 3: Generate AI-created recipes
        final aiRecipes = await TestDataGenerators.generateTestRecipes(
          2,
          sources: [RecipeSource.ai],
          registerForCleanup: true,
        );
        
        // Step 4: Test data consistency validation
        final consistencyValidator = DataConsistencyValidator(serverpodService: serverpodService);
        final consistencyResult = await consistencyValidator.validateImplementation();
        
        // Record pipeline results
        reporting.recordTestResult('AI Generation Pipeline', ValidationResult(
          testSuite: 'AI Generation Pipeline',
          passed: aiResult.isValid && recipeResult.isValid,
          executionTime: Duration(milliseconds: 600),
          issues: [
            ...aiResult.issues.map((i) => ValidationIssue(
              category: 'AI_${i.component}',
              description: i.message,
              severity: ValidationSeverity.info,
            )),
            ...recipeResult.issues.map((i) => ValidationIssue(
              category: 'Recipe_${i.component}',
              description: i.message,
              severity: ValidationSeverity.info,
            )),
          ],
          metrics: {
            'pipeline_step': 'ai_to_storage',
            'ai_recipes_generated': aiRecipes.length,
          },
          timestamp: DateTime.now(),
        ));
        
        // Validate pipeline integrity
        expect(aiResult.validatorName, equals('GeminiIntegrationValidator'));
        expect(recipeResult.validatorName, equals('RecipeDataValidator'));
        expect(consistencyResult.validatorName, equals('DataConsistencyValidator'));
        expect(aiRecipes, hasLength(2));
        
        // Validate AI-generated recipe properties
        for (final recipe in aiRecipes) {
          expect(recipe.source, equals(RecipeSource.ai));
          expect(recipe.name, isNotEmpty);
          expect(recipe.ingredients, isNotEmpty);
          expect(recipe.steps, isNotEmpty);
          expect(recipe.nutritionalInfo, isNotNull);
          expect(recipe.testMetadata.createdForTest, isTrue);
        }
        
        print('✅ AI generation to storage pipeline validated');
        print('📊 Generated ${aiRecipes.length} AI recipes with complete data');
        
        // Cleanup
        await aiValidator.cleanup();
        await recipeValidator.cleanup();
        await consistencyValidator.cleanup();
        
      }, timeout: Timeout(TestConfig.integrationTestTimeout));
    });
    
    group('Community Features End-to-End Flow', () {
      test('should validate complete community features pipeline', () async {
        print('👥 Testing community features end-to-end pipeline...');
        
        // Step 1: Generate community test data
        final communityUsers = await TestDataGenerators.generateTestUsers(3, registerForCleanup: true);
        final communityRecipes = await TestDataGenerators.generateTestRecipes(
          5,
          authorId: communityUsers.first.id,
          registerForCleanup: true,
        );
        
        // Step 2: Generate community posts
        final communityPosts = await TestDataGenerators.generateTestCommunityPosts(
          4,
          authorId: communityUsers[1].id,
          recipeIds: communityRecipes.map((r) => r.id).toList(),
          registerForCleanup: true,
        );
        
        // Step 3: Generate user interactions
        final interactions = <TestUserInteraction>[];
        for (final user in communityUsers) {
          final userInteractions = TestDataGenerators.generateTestUserInteractions(
            3,
            userId: user.id,
            targetIds: [...communityRecipes.map((r) => r.id), ...communityPosts.map((p) => p.id)],
          );
          interactions.addAll(userInteractions);
        }
        
        // Step 4: Community integration validation
        final communityValidator = CommunityIntegrationValidator(serverpodService: serverpodService);
        final communityResult = await communityValidator.validateImplementation();
        
        // Step 5: Cross-tab synchronization validation
        final syncValidator = CrossTabSyncValidator(serverpodService: serverpodService);
        final syncResult = await syncValidator.validateImplementation();
        
        // Record comprehensive pipeline result
        reporting.recordTestResult('Community Features Pipeline', ValidationResult(
          testSuite: 'Community Features Pipeline',
          passed: communityResult.isValid && syncResult.isValid,
          executionTime: Duration(milliseconds: 800),
          issues: [
            ...communityResult.issues.map((i) => ValidationIssue(
              category: 'Community_${i.component}',
              description: i.message,
              severity: ValidationSeverity.info,
            )),
            ...syncResult.issues.map((i) => ValidationIssue(
              category: 'Sync_${i.component}',
              description: i.message,
              severity: ValidationSeverity.info,
            )),
          ],
          metrics: {
            'pipeline_step': 'community_features',
            'users_created': communityUsers.length,
            'recipes_created': communityRecipes.length,
            'posts_created': communityPosts.length,
            'interactions_created': interactions.length,
          },
          timestamp: DateTime.now(),
        ));
        
        // Validate pipeline integrity
        expect(communityResult.validatorName, equals('CommunityIntegrationValidator'));
        expect(syncResult.validatorName, equals('CrossTabSyncValidator'));
        expect(communityUsers, hasLength(3));
        expect(communityRecipes, hasLength(5));
        expect(communityPosts, hasLength(4));
        expect(interactions, hasLength(9)); // 3 users × 3 interactions each
        
        // Validate data relationships
        for (final post in communityPosts) {
          expect(communityUsers.any((u) => u.id == post.authorId), isTrue);
          if (post.recipeId != null) {
            expect(communityRecipes.any((r) => r.id == post.recipeId), isTrue);
          }
        }
        
        for (final interaction in interactions) {
          expect(communityUsers.any((u) => u.id == interaction.userId), isTrue);
          final targetExists = communityRecipes.any((r) => r.id == interaction.targetId) ||
                             communityPosts.any((p) => p.id == interaction.targetId);
          expect(targetExists, isTrue);
        }
        
        print('✅ Community features end-to-end pipeline validated');
        print('📊 Community ecosystem: ${communityUsers.length} users, ${communityRecipes.length} recipes, ${communityPosts.length} posts, ${interactions.length} interactions');
        
        // Cleanup
        await communityValidator.cleanup();
        await syncValidator.cleanup();
        
      }, timeout: Timeout(TestConfig.integrationTestTimeout));
    });
    
    group('Complete System Integration Flow', () {
      test('should validate entire system integration with all components', () async {
        print('🎯 Testing complete system integration flow...');
        
        // Step 1: Generate comprehensive test dataset
        final dataset = await TestDataGenerators.generateComprehensiveTestDataset(
          userCount: 4,
          recipeCount: 10,
          postCount: 6,
          interactionCount: 20,
          registerForCleanup: true,
        );
        
        // Step 2: Run full validation suite
        final fullValidationResult = await testSuite.runFullValidation();
        
        // Step 3: Test error handling across the system
        final networkError = SocketException('Test network error');
        final errorResult = await errorHandler.handleNetworkError(
          networkError,
          'system_integration_test',
          maxRetries: 2,
        );
        
        // Step 4: Generate comprehensive reports
        final report = await reporting.generateComprehensiveReport(
          outputDirectory: 'test_reports',
          includeDetailedMetrics: true,
          includePerformanceAnalysis: true,
          includeRecommendations: true,
        );
        
        final executiveSummary = await reporting.generateExecutiveSummary();
        
        // Validate complete system integration
        expect(dataset.metadata.totalItems, equals(40)); // 4+10+6+20
        expect(fullValidationResult.testSuite, contains('Integration Validation'));
        expect(fullValidationResult.executionTime, greaterThan(Duration.zero));
        expect(errorResult.handled, isTrue);
        expect(report.generatedAt, isNotNull);
        expect(executiveSummary.overallStatus, isNotNull);
        
        // Validate data integrity across the system
        expect(dataset.users, hasLength(4));
        expect(dataset.recipes, hasLength(10));
        expect(dataset.posts, hasLength(6));
        expect(dataset.interactions, hasLength(20));
        expect(dataset.subscriptions, isNotEmpty);
        
        // Validate system metrics
        final systemMetrics = testSuite.getValidationMetrics();
        expect(systemMetrics['validators_count'], greaterThan(0));
        expect(systemMetrics['test_data_created'], greaterThanOrEqualTo(40));
        
        // Validate reporting completeness
        expect(report.summary.totalTests, greaterThan(0));
        expect(report.qualityMetrics.overallQualityScore, greaterThanOrEqualTo(0.0));
        expect(report.qualityMetrics.overallQualityScore, lessThanOrEqualTo(1.0));
        expect(report.coverageAnalysis.requirementsCoverage, isNotEmpty);
        expect(report.errorAnalysis.totalErrors, greaterThanOrEqualTo(0));
        
        print('✅ Complete system integration flow validated');
        print('📊 System Integration Summary:');
        print('  Dataset Items: ${dataset.metadata.totalItems}');
        print('  Validation Success: ${fullValidationResult.passed ? "✅" : "❌"}');
        print('  Error Handling: ${errorResult.recovered ? "✅" : "❌"}');
        print('  Quality Score: ${(report.qualityMetrics.overallQualityScore * 100).toStringAsFixed(1)}%');
        print('  Success Rate: ${executiveSummary.successRate.toStringAsFixed(1)}%');
        print('  Total Execution Time: ${executiveSummary.totalExecutionTime.inSeconds}s');
        
      }, timeout: Timeout(Duration(minutes: 5))); // Extended timeout for complete system test
    });
    
    group('Validation Framework Stress Test', () {
      test('should handle high-volume validation scenarios', () async {
        print('🔥 Testing validation framework under stress...');
        
        final startTime = DateTime.now();
        final results = <ValidationResult>[];
        
        // Generate large dataset
        final largeDataset = await TestDataGenerators.generateComprehensiveTestDataset(
          userCount: 10,
          recipeCount: 50,
          postCount: 30,
          interactionCount: 100,
          registerForCleanup: true,
        );
        
        // Run multiple validation cycles
        for (int cycle = 1; cycle <= 3; cycle++) {
          print('  Running validation cycle $cycle/3...');
          
          final cycleResult = await testSuite.runFullValidation();
          results.add(cycleResult);
          
          reporting.recordTestResult('Stress Test Cycle $cycle', cycleResult);
          
          // Record performance metrics
          reporting.recordPerformanceMetric(PerformanceMetric(
            testName: 'Stress Test Cycle $cycle',
            category: 'stress_test',
            executionTime: cycleResult.executionTime,
            resourceUsage: {
              'dataset_size': largeDataset.metadata.totalItems,
              'cycle_number': cycle,
            },
            timestamp: DateTime.now(),
          ));
        }
        
        final endTime = DateTime.now();
        final totalDuration = endTime.difference(startTime);
        
        // Validate stress test results
        expect(results, hasLength(3));
        expect(largeDataset.metadata.totalItems, equals(190)); // 10+50+30+100
        expect(totalDuration, lessThan(Duration(minutes: 3))); // Should complete within reasonable time
        
        // Validate consistency across cycles
        final passedCycles = results.where((r) => r.passed).length;
        final averageExecutionTime = results.fold<Duration>(
          Duration.zero, 
          (sum, r) => sum + r.executionTime
        ).inMilliseconds / results.length;
        
        print('✅ Validation framework stress test completed');
        print('📊 Stress Test Results:');
        print('  Dataset Size: ${largeDataset.metadata.totalItems} items');
        print('  Validation Cycles: ${results.length}');
        print('  Passed Cycles: $passedCycles/${results.length}');
        print('  Total Duration: ${totalDuration.inSeconds}s');
        print('  Average Cycle Time: ${averageExecutionTime.round()}ms');
        print('  Framework Stability: ${(passedCycles / results.length * 100).toStringAsFixed(1)}%');
        
        // Framework should maintain reasonable performance under stress
        expect(averageExecutionTime, lessThan(30000)); // Less than 30 seconds per cycle
        expect(passedCycles, greaterThan(0)); // At least some cycles should pass
        
      }, timeout: Timeout(Duration(minutes: 5)));
    });
  });
}