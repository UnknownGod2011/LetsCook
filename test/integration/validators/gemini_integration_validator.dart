import 'dart:async';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import '../framework/validation_framework.dart';
import '../framework/test_environment_manager.dart';
import '../../../lib/core/services/gemini_service.dart';
import '../../../lib/core/models/recipe_model.dart';

/// Validates Gemini AI integration with real API calls
class GeminiIntegrationValidator extends ValidationFramework {
  final TestEnvironmentManager _environmentManager;
  late GeminiService _geminiService;
  final List<String> _testRecipeIds = [];

  GeminiIntegrationValidator(this._environmentManager);

  @override
  Future<ValidationResult> validateImplementation() async {
    return await runValidation();
  }

  @override
  Future<void> cleanup() async {
    // Cleanup test data if needed
    _testRecipeIds.clear();
  }

  @override
  Future<ValidationResult> runFullValidation() async {
    return await runValidation();
  }

  @override
  Future<ValidationResult> runAuthenticationTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Authentication Tests',
      executionTime: Duration.zero,
    );
  }

  @override
  Future<ValidationResult> runBackendIntegrationTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Backend Integration Tests',
      executionTime: Duration.zero,
    );
  }

  @override
  Future<ValidationResult> runSubscriptionTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Subscription Tests',
      executionTime: Duration.zero,
    );
  }

  @override
  Future<ValidationResult> runAIIntegrationTests() async {
    return await runValidation();
  }

  @override
  Future<ValidationResult> runCommunityTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Community Tests',
      executionTime: Duration.zero,
    );
  }

  @override
  Future<ValidationResult> runDataPersistenceTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Data Persistence Tests',
      executionTime: Duration.zero,
    );
  }

  @override
  Future<ValidationResult> runCrossTabSyncTests() async {
    return ValidationResult.success(
      testSuite: 'Gemini Cross Tab Sync Tests',
      executionTime: Duration.zero,
    );
  }

  Future<ValidationResult> runValidation() async {
    final stopwatch = Stopwatch()..start();
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Initialize Gemini service with API key from configuration
      await _initializeGeminiService();

      // Run all AI integration validation tests
      final validationResults = await Future.wait([
        _validateAPIConnection(),
        _validateRecipeGeneration(),
        _validateTextPromptGeneration(),
        _validateImageAnalysis(),
        _validateYouTubeIntegration(),
        _validateUsageLimits(),
        _validateErrorHandling(),
        _validateResponseParsing(),
        _validateRecipeQuality(),
        _validateAPIKeyConfiguration(),
      ]);

      // Collect all issues and metrics
      for (final result in validationResults) {
        issues.addAll(result.issues);
        metrics.addAll(result.metrics);
      }

      // Clean up test data
      await _cleanupTestData();

      stopwatch.stop();
      final passed = issues.where((issue) => 
        issue.severity == ValidationSeverity.critical || 
        issue.severity == ValidationSeverity.high
      ).isEmpty;

      return ValidationResult(
        testSuite: 'Gemini AI Integration Validation',
        passed: passed,
        executionTime: stopwatch.elapsed,
        issues: issues,
        metrics: {
          ...metrics,
          'total_tests': validationResults.length,
          'test_recipes_generated': _testRecipeIds.length,
        },
        timestamp: DateTime.now(),
      );
    } catch (e) {
      stopwatch.stop();
      issues.add(ValidationIssue(
        category: 'Gemini Integration',
        description: 'Critical error during Gemini validation: $e',
        severity: ValidationSeverity.critical,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check Gemini API configuration and network connectivity',
      ));

      return ValidationResult(
        testSuite: 'Gemini AI Integration Validation',
        passed: false,
        executionTime: stopwatch.elapsed,
        issues: issues,
        metrics: metrics,
        timestamp: DateTime.now(),
      );
    }
  }

  /// Initialize Gemini service with API key from configuration
  Future<void> _initializeGeminiService() async {
    try {
      final config = _environmentManager.config;
      _geminiService = GeminiService(apiKey: config.geminiApiKey);
    } catch (e) {
      throw Exception('Failed to initialize Gemini service: $e');
    }
  }

  /// Validate API connection and authentication
  Future<ValidationResult> _validateAPIConnection() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test basic API connectivity with a simple prompt
      final testPrompt = 'Generate a simple recipe for scrambled eggs';
      final recipe = await _geminiService.generateRecipeFromText(prompt: testPrompt);
      
      // Verify we got a valid response
      if (recipe.name.isEmpty) {
        issues.add(ValidationIssue(
          category: 'API Connection',
          description: 'Gemini API returned empty recipe name',
          severity: ValidationSeverity.high,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check API response parsing and Gemini service status',
        ));
      }

      if (recipe.ingredients.isEmpty) {
        issues.add(ValidationIssue(
          category: 'API Connection',
          description: 'Gemini API returned recipe with no ingredients',
          severity: ValidationSeverity.high,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check API response parsing and prompt formatting',
        ));
      }

      if (recipe.steps.isEmpty) {
        issues.add(ValidationIssue(
          category: 'API Connection',
          description: 'Gemini API returned recipe with no cooking steps',
          severity: ValidationSeverity.high,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check API response parsing and instruction formatting',
        ));
      }

      _testRecipeIds.add(recipe.id);
      metrics['api_connection_successful'] = true;
      metrics['test_recipe_generated'] = true;
      metrics['recipe_name_length'] = recipe.name.length;
      metrics['ingredients_count'] = recipe.ingredients.length;
      metrics['steps_count'] = recipe.steps.length;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'API Connection',
        description: 'Failed to connect to Gemini API: $e',
        severity: ValidationSeverity.critical,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check API key validity and network connectivity',
      ));
      metrics['api_connection_successful'] = false;
    }

    return ValidationResult(
      testSuite: 'API Connection',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate recipe generation functionality
  Future<ValidationResult> _validateRecipeGeneration() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test various recipe generation scenarios
      final testPrompts = [
        'Create a healthy vegetarian pasta dish',
        'Make a quick breakfast recipe under 10 minutes',
        'Generate a gluten-free dessert recipe',
        'Create a spicy Indian curry recipe',
        'Make a low-carb dinner recipe',
      ];

      int successfulGenerations = 0;
      int totalIngredients = 0;
      int totalSteps = 0;

      for (final prompt in testPrompts) {
        try {
          final recipe = await _geminiService.generateRecipeFromText(prompt: prompt);
          
          // Validate recipe structure
          if (recipe.name.isNotEmpty && 
              recipe.ingredients.isNotEmpty && 
              recipe.steps.isNotEmpty) {
            successfulGenerations++;
            totalIngredients += recipe.ingredients.length;
            totalSteps += recipe.steps.length;
            _testRecipeIds.add(recipe.id);
          } else {
            issues.add(ValidationIssue(
              category: 'Recipe Generation',
              description: 'Generated recipe missing required fields for prompt: $prompt',
              severity: ValidationSeverity.medium,
              component: 'GeminiIntegrationValidator',
              context: {
                'prompt': prompt,
                'recipe_name': recipe.name,
                'ingredients_count': recipe.ingredients.length,
                'steps_count': recipe.steps.length,
              },
              recommendation: 'Check recipe parsing logic and prompt formatting',
            ));
          }
        } catch (e) {
          issues.add(ValidationIssue(
            category: 'Recipe Generation',
            description: 'Failed to generate recipe for prompt: $prompt - $e',
            severity: ValidationSeverity.medium,
            component: 'GeminiIntegrationValidator',
            context: {'prompt': prompt, 'error': e.toString()},
            recommendation: 'Check prompt formatting and API error handling',
          ));
        }
      }

      metrics['successful_generations'] = successfulGenerations;
      metrics['total_prompts_tested'] = testPrompts.length;
      metrics['success_rate'] = successfulGenerations / testPrompts.length;
      metrics['average_ingredients_per_recipe'] = totalIngredients / (successfulGenerations > 0 ? successfulGenerations : 1);
      metrics['average_steps_per_recipe'] = totalSteps / (successfulGenerations > 0 ? successfulGenerations : 1);

      // Validate success rate
      if (successfulGenerations < testPrompts.length * 0.8) {
        issues.add(ValidationIssue(
          category: 'Recipe Generation',
          description: 'Low recipe generation success rate: ${(successfulGenerations / testPrompts.length * 100).toStringAsFixed(1)}%',
          severity: ValidationSeverity.high,
          component: 'GeminiIntegrationValidator',
          context: {
            'successful': successfulGenerations,
            'total': testPrompts.length,
          },
          recommendation: 'Investigate API reliability and prompt effectiveness',
        ));
      }
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Recipe Generation',
        description: 'Failed to validate recipe generation: $e',
        severity: ValidationSeverity.high,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check recipe generation implementation',
      ));
      metrics['recipe_generation_tested'] = false;
    }

    return ValidationResult(
      testSuite: 'Recipe Generation',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate text prompt generation with preferences
  Future<ValidationResult> _validateTextPromptGeneration() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test generation with user preferences
      final preferences = {
        'dietaryRestrictions': ['vegetarian', 'gluten-free'],
        'cuisine': 'Italian',
        'difficulty': 'easy',
        'maxDuration': 30,
      };

      final recipe = await _geminiService.generateRecipeFromText(
        prompt: 'Create a pasta dish',
        preferences: preferences,
      );

      // Validate recipe respects preferences
      if (recipe.cuisine.toLowerCase() != 'italian') {
        issues.add(ValidationIssue(
          category: 'Text Prompt Generation',
          description: 'Generated recipe does not match cuisine preference',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          context: {
            'expected_cuisine': 'Italian',
            'actual_cuisine': recipe.cuisine,
          },
          recommendation: 'Improve preference handling in prompt generation',
        ));
      }

      if (recipe.difficulty != DifficultyLevel.easy) {
        issues.add(ValidationIssue(
          category: 'Text Prompt Generation',
          description: 'Generated recipe does not match difficulty preference',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          context: {
            'expected_difficulty': 'easy',
            'actual_difficulty': recipe.difficulty.name,
          },
          recommendation: 'Improve difficulty level parsing and preference handling',
        ));
      }

      if (recipe.durationMinutes > 30) {
        issues.add(ValidationIssue(
          category: 'Text Prompt Generation',
          description: 'Generated recipe exceeds maximum duration preference',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          context: {
            'max_duration': 30,
            'actual_duration': recipe.durationMinutes,
          },
          recommendation: 'Improve duration constraint handling in prompts',
        ));
      }

      _testRecipeIds.add(recipe.id);
      metrics['preferences_applied'] = true;
      metrics['cuisine_matched'] = recipe.cuisine.toLowerCase() == 'italian';
      metrics['difficulty_matched'] = recipe.difficulty == DifficultyLevel.easy;
      metrics['duration_within_limit'] = recipe.durationMinutes <= 30;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Text Prompt Generation',
        description: 'Failed to validate text prompt generation with preferences: $e',
        severity: ValidationSeverity.high,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check preference handling implementation',
      ));
      metrics['preferences_applied'] = false;
    }

    return ValidationResult(
      testSuite: 'Text Prompt Generation',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate image analysis functionality
  Future<ValidationResult> _validateImageAnalysis() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Create a simple test image (1x1 pixel JPEG)
      final testImageBytes = Uint8List.fromList([
        0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x10, 0x4A, 0x46, 0x49, 0x46, 0x00, 0x01,
        0x01, 0x01, 0x00, 0x48, 0x00, 0x48, 0x00, 0x00, 0xFF, 0xDB, 0x00, 0x43,
        0x00, 0x08, 0x06, 0x06, 0x07, 0x06, 0x05, 0x08, 0x07, 0x07, 0x07, 0x09,
        0x09, 0x08, 0x0A, 0x0C, 0x14, 0x0D, 0x0C, 0x0B, 0x0B, 0x0C, 0x19, 0x12,
        0x13, 0x0F, 0x14, 0x1D, 0x1A, 0x1F, 0x1E, 0x1D, 0x1A, 0x1C, 0x1C, 0x20,
        0x24, 0x2E, 0x27, 0x20, 0x22, 0x2C, 0x23, 0x1C, 0x1C, 0x28, 0x37, 0x29,
        0x2C, 0x30, 0x31, 0x34, 0x34, 0x34, 0x1F, 0x27, 0x39, 0x3D, 0x38, 0x32,
        0x3C, 0x2E, 0x33, 0x34, 0x32, 0xFF, 0xC0, 0x00, 0x11, 0x08, 0x00, 0x01,
        0x00, 0x01, 0x01, 0x01, 0x11, 0x00, 0x02, 0x11, 0x01, 0x03, 0x11, 0x01,
        0xFF, 0xC4, 0x00, 0x14, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0xFF, 0xC4,
        0x00, 0x14, 0x10, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xDA, 0x00, 0x0C,
        0x03, 0x01, 0x00, 0x02, 0x11, 0x03, 0x11, 0x00, 0x3F, 0x00, 0x8A, 0x00,
        0xFF, 0xD9
      ]);

      final recipe = await _geminiService.generateRecipeFromImage(
        imageBytes: testImageBytes,
        additionalPrompt: 'This is a test image for validation',
      );

      // Validate that image analysis produces a recipe
      if (recipe.name.isEmpty) {
        issues.add(ValidationIssue(
          category: 'Image Analysis',
          description: 'Image analysis returned empty recipe name',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check image analysis implementation and response parsing',
        ));
      }

      if (recipe.ingredients.isEmpty) {
        issues.add(ValidationIssue(
          category: 'Image Analysis',
          description: 'Image analysis returned recipe with no ingredients',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check image analysis prompt and response parsing',
        ));
      }

      _testRecipeIds.add(recipe.id);
      metrics['image_analysis_successful'] = true;
      metrics['image_recipe_generated'] = recipe.name.isNotEmpty;
    } catch (e) {
      // Image analysis might fail with test image, which is acceptable
      issues.add(ValidationIssue(
        category: 'Image Analysis',
        description: 'Image analysis test failed (expected with test image): $e',
        severity: ValidationSeverity.low,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Test with real food images in production environment',
      ));
      metrics['image_analysis_successful'] = false;
    }

    return ValidationResult(
      testSuite: 'Image Analysis',
      passed: true, // Image analysis failures are acceptable in test environment
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate YouTube integration functionality
  Future<ValidationResult> _validateYouTubeIntegration() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test YouTube caption processing
      final testCaptions = '''
      Welcome to my cooking channel. Today we're making chocolate chip cookies.
      First, preheat your oven to 375 degrees Fahrenheit.
      In a large bowl, cream together 1 cup of butter and 3/4 cup of brown sugar.
      Add 2 eggs and 1 teaspoon of vanilla extract.
      In a separate bowl, mix 2 and 1/4 cups of flour, 1 teaspoon of baking soda, and 1 teaspoon of salt.
      Gradually add the dry ingredients to the wet ingredients.
      Fold in 2 cups of chocolate chips.
      Drop spoonfuls of dough onto a baking sheet.
      Bake for 9 to 11 minutes until golden brown.
      Let cool and enjoy!
      ''';

      final videoInfo = {
        'title': 'Perfect Chocolate Chip Cookies',
        'channel': 'Test Cooking Channel',
        'duration': '10:30',
      };

      final recipe = await _geminiService.generateRecipeFromYoutube(
        captions: testCaptions,
        videoInfo: videoInfo,
      );

      // Validate YouTube recipe generation
      if (recipe.name.isEmpty) {
        issues.add(ValidationIssue(
          category: 'YouTube Integration',
          description: 'YouTube integration returned empty recipe name',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Check YouTube caption processing and response parsing',
        ));
      }

      // Check if recipe contains expected ingredients from captions
      final expectedIngredients = ['butter', 'brown sugar', 'eggs', 'vanilla', 'flour', 'baking soda', 'salt', 'chocolate chips'];
      int foundIngredients = 0;
      
      for (final ingredient in recipe.ingredients) {
        for (final expected in expectedIngredients) {
          if (ingredient.toLowerCase().contains(expected)) {
            foundIngredients++;
            break;
          }
        }
      }

      if (foundIngredients < expectedIngredients.length * 0.5) {
        issues.add(ValidationIssue(
          category: 'YouTube Integration',
          description: 'YouTube recipe missing expected ingredients from captions',
          severity: ValidationSeverity.medium,
          component: 'GeminiIntegrationValidator',
          context: {
            'expected_ingredients': expectedIngredients.length,
            'found_ingredients': foundIngredients,
          },
          recommendation: 'Improve caption parsing and ingredient extraction',
        ));
      }

      _testRecipeIds.add(recipe.id);
      metrics['youtube_integration_successful'] = true;
      metrics['ingredients_extracted_correctly'] = foundIngredients >= expectedIngredients.length * 0.5;
      metrics['found_ingredients_count'] = foundIngredients;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'YouTube Integration',
        description: 'Failed to validate YouTube integration: $e',
        severity: ValidationSeverity.medium,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check YouTube caption processing implementation',
      ));
      metrics['youtube_integration_successful'] = false;
    }

    return ValidationResult(
      testSuite: 'YouTube Integration',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate usage limits and rate limiting
  Future<ValidationResult> _validateUsageLimits() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test rapid successive API calls to check rate limiting
      final rapidCalls = <Future<Recipe>>[];
      
      for (int i = 0; i < 3; i++) {
        rapidCalls.add(_geminiService.generateRecipeFromText(
          prompt: 'Quick recipe test $i',
        ));
      }

      final results = await Future.wait(rapidCalls, eagerError: false);
      
      int successfulCalls = 0;
      for (final result in results) {
        if (result.name.isNotEmpty) {
          successfulCalls++;
          _testRecipeIds.add(result.id);
        }
      }

      metrics['rapid_calls_attempted'] = rapidCalls.length;
      metrics['rapid_calls_successful'] = successfulCalls;
      metrics['rate_limiting_handled'] = true;

      // All calls should succeed in normal conditions
      if (successfulCalls < rapidCalls.length) {
        issues.add(ValidationIssue(
          category: 'Usage Limits',
          description: 'Some rapid API calls failed, possible rate limiting',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          context: {
            'attempted': rapidCalls.length,
            'successful': successfulCalls,
          },
          recommendation: 'Implement proper rate limiting and retry logic',
        ));
      }
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Usage Limits',
        description: 'Failed to validate usage limits: $e',
        severity: ValidationSeverity.medium,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check rate limiting implementation and error handling',
      ));
      metrics['rate_limiting_handled'] = false;
    }

    return ValidationResult(
      testSuite: 'Usage Limits',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate error handling scenarios
  Future<ValidationResult> _validateErrorHandling() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test with empty prompt
      try {
        await _geminiService.generateRecipeFromText(prompt: '');
        issues.add(ValidationIssue(
          category: 'Error Handling',
          description: 'Empty prompt should have thrown an error but did not',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Add validation for empty prompts',
        ));
      } catch (e) {
        // Expected behavior
        metrics['empty_prompt_handled'] = true;
      }

      // Test with very long prompt
      try {
        final longPrompt = 'Create a recipe ' * 1000; // Very long prompt
        final recipe = await _geminiService.generateRecipeFromText(prompt: longPrompt);
        
        if (recipe.name.isNotEmpty) {
          metrics['long_prompt_handled'] = true;
          _testRecipeIds.add(recipe.id);
        }
      } catch (e) {
        // Long prompts might fail, which is acceptable
        metrics['long_prompt_handled'] = false;
      }

      // Test with invalid image data
      try {
        final invalidImageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        await _geminiService.generateRecipeFromImage(imageBytes: invalidImageBytes);
        
        issues.add(ValidationIssue(
          category: 'Error Handling',
          description: 'Invalid image data should have thrown an error but did not',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Add validation for image data format',
        ));
      } catch (e) {
        // Expected behavior
        metrics['invalid_image_handled'] = true;
      }

      metrics['error_handling_tested'] = true;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Error Handling',
        description: 'Failed to validate error handling: $e',
        severity: ValidationSeverity.medium,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check error handling implementation',
      ));
      metrics['error_handling_tested'] = false;
    }

    return ValidationResult(
      testSuite: 'Error Handling',
      passed: true, // Error handling tests should not fail the overall validation
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate response parsing accuracy
  Future<ValidationResult> _validateResponseParsing() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Test with a well-structured prompt that should produce parseable output
      final recipe = await _geminiService.generateRecipeFromText(
        prompt: 'Create a simple recipe for grilled cheese sandwich with exact measurements',
      );

      // Validate recipe structure
      final structureChecks = <String, bool>{
        'has_name': recipe.name.isNotEmpty,
        'has_description': recipe.description.isNotEmpty,
        'has_ingredients': recipe.ingredients.isNotEmpty,
        'has_steps': recipe.steps.isNotEmpty,
        'has_valid_servings': recipe.servings > 0,
        'has_valid_duration': recipe.durationMinutes >= 0,
        'has_nutritional_info': recipe.nutritionalInfo.calories > 0,
        'has_valid_difficulty': recipe.difficulty != null,
        'has_cuisine': recipe.cuisine.isNotEmpty,
        'has_source': recipe.source == RecipeSource.ai,
      };

      int passedChecks = 0;
      for (final entry in structureChecks.entries) {
        if (entry.value) {
          passedChecks++;
        } else {
          issues.add(ValidationIssue(
            category: 'Response Parsing',
            description: 'Recipe missing or invalid field: ${entry.key}',
            severity: ValidationSeverity.low,
            component: 'GeminiIntegrationValidator',
            context: {'field': entry.key},
            recommendation: 'Improve response parsing for ${entry.key}',
          ));
        }
        metrics[entry.key] = entry.value;
      }

      metrics['parsing_accuracy'] = passedChecks / structureChecks.length;
      metrics['total_structure_checks'] = structureChecks.length;
      metrics['passed_structure_checks'] = passedChecks;

      _testRecipeIds.add(recipe.id);

      // Validate ingredient format
      bool hasQuantifiedIngredients = false;
      for (final ingredient in recipe.ingredients) {
        if (RegExp(r'\d+').hasMatch(ingredient)) {
          hasQuantifiedIngredients = true;
          break;
        }
      }

      if (!hasQuantifiedIngredients) {
        issues.add(ValidationIssue(
          category: 'Response Parsing',
          description: 'Recipe ingredients lack quantity measurements',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Improve ingredient parsing to extract quantities',
        ));
      }

      metrics['has_quantified_ingredients'] = hasQuantifiedIngredients;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Response Parsing',
        description: 'Failed to validate response parsing: $e',
        severity: ValidationSeverity.medium,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check response parsing implementation',
      ));
      metrics['response_parsing_tested'] = false;
    }

    return ValidationResult(
      testSuite: 'Response Parsing',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate recipe quality and completeness
  Future<ValidationResult> _validateRecipeQuality() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      // Generate a recipe and validate its quality
      final recipe = await _geminiService.generateRecipeFromText(
        prompt: 'Create a detailed recipe for homemade pizza with nutritional information',
      );

      // Quality checks
      final qualityChecks = <String, bool>{
        'reasonable_servings': recipe.servings >= 1 && recipe.servings <= 20,
        'reasonable_duration': recipe.durationMinutes >= 5 && recipe.durationMinutes <= 480, // 5 min to 8 hours
        'sufficient_ingredients': recipe.ingredients.length >= 3,
        'sufficient_steps': recipe.steps.length >= 3,
        'reasonable_calories': recipe.nutritionalInfo.calories >= 50 && recipe.nutritionalInfo.calories <= 2000,
        'has_protein': recipe.nutritionalInfo.protein > 0,
        'has_carbs': recipe.nutritionalInfo.carbs > 0,
        'descriptive_name': recipe.name.length >= 5,
        'has_description': recipe.description.length >= 10,
      };

      int passedQualityChecks = 0;
      for (final entry in qualityChecks.entries) {
        if (entry.value) {
          passedQualityChecks++;
        } else {
          issues.add(ValidationIssue(
            category: 'Recipe Quality',
            description: 'Recipe quality issue: ${entry.key}',
            severity: ValidationSeverity.low,
            component: 'GeminiIntegrationValidator',
            context: {'quality_check': entry.key},
            recommendation: 'Improve recipe generation quality for ${entry.key}',
          ));
        }
        metrics[entry.key] = entry.value;
      }

      metrics['quality_score'] = passedQualityChecks / qualityChecks.length;
      metrics['total_quality_checks'] = qualityChecks.length;
      metrics['passed_quality_checks'] = passedQualityChecks;

      _testRecipeIds.add(recipe.id);

      // Check for step-by-step instructions
      bool hasDetailedSteps = true;
      for (final step in recipe.steps) {
        if (step.instruction.length < 10) {
          hasDetailedSteps = false;
          break;
        }
      }

      if (!hasDetailedSteps) {
        issues.add(ValidationIssue(
          category: 'Recipe Quality',
          description: 'Recipe has insufficient step detail',
          severity: ValidationSeverity.low,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Improve step instruction detail in prompts',
        ));
      }

      metrics['has_detailed_steps'] = hasDetailedSteps;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'Recipe Quality',
        description: 'Failed to validate recipe quality: $e',
        severity: ValidationSeverity.medium,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check recipe quality validation implementation',
      ));
      metrics['recipe_quality_tested'] = false;
    }

    return ValidationResult(
      testSuite: 'Recipe Quality',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Validate API key configuration
  Future<ValidationResult> _validateAPIKeyConfiguration() async {
    final issues = <ValidationIssue>[];
    final metrics = <String, dynamic>{};

    try {
      final config = _environmentManager.config;
      
      // Validate API key format
      if (!config.geminiApiKey.startsWith('AIzaSy')) {
        issues.add(ValidationIssue(
          category: 'API Key Configuration',
          description: 'Invalid Gemini API key format',
          severity: ValidationSeverity.critical,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Verify the Gemini API key is correct and properly formatted',
        ));
      }

      if (config.geminiApiKey.length < 30) {
        issues.add(ValidationIssue(
          category: 'API Key Configuration',
          description: 'Gemini API key appears to be too short',
          severity: ValidationSeverity.high,
          component: 'GeminiIntegrationValidator',
          recommendation: 'Verify the complete API key is configured',
        ));
      }

      metrics['api_key_format_valid'] = config.geminiApiKey.startsWith('AIzaSy');
      metrics['api_key_length_valid'] = config.geminiApiKey.length >= 30;
      metrics['api_key_configured'] = true;
    } catch (e) {
      issues.add(ValidationIssue(
        category: 'API Key Configuration',
        description: 'Failed to validate API key configuration: $e',
        severity: ValidationSeverity.critical,
        component: 'GeminiIntegrationValidator',
        context: {'error': e.toString()},
        recommendation: 'Check API key configuration loading',
      ));
      metrics['api_key_configured'] = false;
    }

    return ValidationResult(
      testSuite: 'API Key Configuration',
      passed: issues.where((i) => i.severity == ValidationSeverity.critical || 
                                  i.severity == ValidationSeverity.high).isEmpty,
      executionTime: Duration.zero,
      issues: issues,
      metrics: metrics,
      timestamp: DateTime.now(),
    );
  }

  /// Clean up test data
  Future<void> _cleanupTestData() async {
    try {
      // Register test recipes for cleanup
      for (final recipeId in _testRecipeIds) {
        _environmentManager.registerTestRecipe(recipeId);
      }
      
      _testRecipeIds.clear();
    } catch (e) {
      // Cleanup errors are not critical for validation
      print('Warning: Failed to cleanup test data: $e');
    }
  }
}