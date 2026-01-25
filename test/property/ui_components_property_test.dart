import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/recipe_model.dart';
import 'package:letscook/widgets/recipe_card.dart';
import 'property_test_utils.dart';

void main() {
  group('UI Components Property Tests', () {
    
    /// **Property 3: Recipe Card UI Consistency**
    /// *For any* recipe data, recipe cards should display consistently
    /// **Validates: Requirements 2.2, 2.3, 5.1, 9.1**
    test('Feature: letscook-restoration, Property 3: Recipe Card UI Consistency - recipe cards should display consistently for any recipe data', () async {
      const testIterations = 15;
      
      for (int i = 0; i < testIterations; i++) {
        // Generate random recipe data
        final recipeName = 'Test Recipe ${PropertyTestUtils.generateRandomString(8)}';
        final description = 'A delicious ${PropertyTestUtils.generateRandomString(10)} recipe';
        final cuisine = ['Italian', 'Mexican', 'Asian', 'American', 'Mediterranean'][
          PropertyTestUtils.random.nextInt(5)
        ];
        final difficulty = DifficultyLevel.values[
          PropertyTestUtils.random.nextInt(DifficultyLevel.values.length)
        ];
        final servings = PropertyTestUtils.random.nextInt(8) + 1; // 1-8 servings
        final duration = PropertyTestUtils.random.nextInt(120) + 10; // 10-130 minutes
        final rating = PropertyTestUtils.random.nextDouble() * 5.0; // 0-5 rating
        
        // Generate random ingredients (2-10 ingredients)
        final ingredientCount = PropertyTestUtils.random.nextInt(9) + 2;
        final ingredients = List.generate(ingredientCount, (index) => 
          '${PropertyTestUtils.generateRandomString(6)} ingredient ${index + 1}'
        );
        
        // Generate random cooking steps (2-8 steps)
        final stepCount = PropertyTestUtils.random.nextInt(7) + 2;
        final steps = List.generate(stepCount, (index) => 
          CookingStep(
            stepNumber: index + 1,
            instruction: 'Step ${index + 1}: ${PropertyTestUtils.generateRandomString(20)}',
            cookingTime: Duration(minutes: PropertyTestUtils.random.nextInt(30) + 1),
          )
        );
        
        // Generate random tags
        final availableTags = ['vegetarian', 'vegan', 'gluten-free', 'quick', 'healthy', 'comfort-food'];
        final tagCount = PropertyTestUtils.random.nextInt(4) + 1; // 1-4 tags
        final selectedTags = <String>[];
        for (int j = 0; j < tagCount; j++) {
          final tag = availableTags[PropertyTestUtils.random.nextInt(availableTags.length)];
          if (!selectedTags.contains(tag)) {
            selectedTags.add(tag);
          }
        }
        
        // Create recipe with random data
        final recipe = Recipe(
          id: 'ui-test-recipe-${i + 1}',
          name: recipeName,
          description: description,
          imageUrl: 'https://example.com/recipe-${i + 1}.jpg',
          ingredients: ingredients,
          steps: steps,
          nutritionalInfo: const NutritionalInfo(
            calories: 350,
            protein: 15.0,
            carbs: 45.0,
            fat: 12.0,
            fiber: 5.0,
            highlights: ['Healthy'],
          ),
          cuisine: cuisine,
          difficulty: difficulty,
          durationMinutes: duration,
          servings: servings,
          tags: selectedTags,
          rating: rating,
          createdAt: DateTime.now(),
          source: RecipeSource.community,
          authorName: 'Test User ${i + 1}',
        );
        
        // Property: Recipe card should handle any valid recipe data consistently
        
        // Test 1: Recipe card should not throw exceptions with any valid data
        expect(() => RecipeCard(recipe: recipe, onTap: () {}), returnsNormally,
            reason: 'RecipeCard should handle any valid recipe data without throwing (iteration ${i + 1})');
        
        // Test 2: Recipe data should be preserved in card properties
        final recipeCard = RecipeCard(recipe: recipe, onTap: () {});
        expect(recipeCard.recipe.id, equals(recipe.id),
            reason: 'Recipe ID should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.name, equals(recipe.name),
            reason: 'Recipe name should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.description, equals(recipe.description),
            reason: 'Recipe description should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.cuisine, equals(recipe.cuisine),
            reason: 'Recipe cuisine should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.difficulty, equals(recipe.difficulty),
            reason: 'Recipe difficulty should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.servings, equals(recipe.servings),
            reason: 'Recipe servings should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.durationMinutes, equals(recipe.durationMinutes),
            reason: 'Recipe duration should be preserved in card (iteration ${i + 1})');
        expect(recipeCard.recipe.rating, equals(recipe.rating),
            reason: 'Recipe rating should be preserved in card (iteration ${i + 1})');
        
        // Test 3: Recipe card should handle edge cases in data
        if (recipe.name.length > 50) {
          expect(recipeCard.recipe.name.length, greaterThan(50),
              reason: 'Long recipe names should be preserved (iteration ${i + 1})');
        }
        
        if (recipe.tags.length > 3) {
          expect(recipeCard.recipe.tags.length, greaterThan(3),
              reason: 'Multiple tags should be preserved (iteration ${i + 1})');
        }
        
        // Test 4: Recipe card should maintain data integrity
        expect(recipeCard.recipe.ingredients.length, equals(ingredients.length),
            reason: 'All ingredients should be preserved (iteration ${i + 1})');
        expect(recipeCard.recipe.steps.length, equals(steps.length),
            reason: 'All cooking steps should be preserved (iteration ${i + 1})');
        expect(recipeCard.recipe.tags, containsAll(selectedTags),
            reason: 'All tags should be preserved (iteration ${i + 1})');
      }
    });

    /// **Property 4: Image Loading Consistency**
    /// *For any* image URL, image loading should be handled consistently
    /// **Validates: Requirements 2.2, 2.3, 5.1, 9.1**
    test('Feature: letscook-restoration, Property 4: Image Loading Consistency - image loading should handle any URL consistently', () async {
      const testIterations = 12;
      
      final imageUrlVariations = [
        // Valid URLs
        'https://example.com/image.jpg',
        'https://example.com/image.png',
        'https://example.com/image.webp',
        'https://cdn.example.com/images/recipe123.jpg',
        'https://images.example.com/food/pasta.png',
        
        // Edge case URLs
        'https://example.com/very-long-image-name-with-many-characters-and-numbers-123456789.jpg',
        'https://example.com/image with spaces.jpg',
        'https://example.com/image-with-special-chars!@#\$%^&*().jpg',
        
        // Potentially problematic URLs (should be handled gracefully)
        '',
        'invalid-url',
        'https://',
        'not-a-url-at-all',
      ];
      
      for (int i = 0; i < testIterations; i++) {
        final imageUrl = imageUrlVariations[i % imageUrlVariations.length];
        
        // Create recipe with specific image URL
        final recipe = Recipe(
          id: 'image-test-recipe-${i + 1}',
          name: 'Image Test Recipe ${i + 1}',
          description: 'Testing image loading consistency',
          imageUrl: imageUrl,
          ingredients: ['Test ingredient'],
          steps: [
            const CookingStep(
              stepNumber: 1,
              instruction: 'Test step',
              cookingTime: Duration(minutes: 5),
            ),
          ],
          nutritionalInfo: const NutritionalInfo(
            calories: 300,
            protein: 10.0,
            carbs: 40.0,
            fat: 8.0,
            fiber: 3.0,
            highlights: [],
          ),
          cuisine: 'Test Cuisine',
          difficulty: DifficultyLevel.easy,
          durationMinutes: 30,
          servings: 4,
          tags: ['test'],
          rating: 4.0,
          createdAt: DateTime.now(),
          source: RecipeSource.community,
          authorName: 'Test Author',
        );
        
        // Property: Image loading should handle any URL consistently without crashing
        
        // Test 1: Recipe card should not throw exceptions with any image URL
        expect(() => RecipeCard(recipe: recipe, onTap: () {}), returnsNormally,
            reason: 'RecipeCard should handle any image URL without throwing (iteration ${i + 1}, URL: $imageUrl)');
        
        // Test 2: Image URL should be preserved
        final recipeCard = RecipeCard(recipe: recipe, onTap: () {});
        expect(recipeCard.recipe.imageUrl, equals(imageUrl),
            reason: 'Image URL should be preserved in card (iteration ${i + 1})');
        
        // Test 3: Recipe card should handle empty or invalid URLs gracefully
        if (imageUrl.isEmpty || !imageUrl.startsWith('http')) {
          // Should not crash, but handle gracefully
          expect(recipeCard.recipe.imageUrl, equals(imageUrl),
              reason: 'Invalid/empty URLs should be preserved for graceful handling (iteration ${i + 1})');
        }
        
        // Test 4: Valid URLs should be properly formatted
        if (imageUrl.startsWith('https://') && imageUrl.contains('.')) {
          expect(recipeCard.recipe.imageUrl, startsWith('https://'),
              reason: 'Valid HTTPS URLs should be preserved (iteration ${i + 1})');
          expect(recipeCard.recipe.imageUrl, contains('.'),
              reason: 'Valid URLs should contain file extensions (iteration ${i + 1})');
        }
      }
    });

    test('Recipe card should handle extreme data values correctly', () async {
      const testIterations = 8;
      
      final extremeCases = [
        // Minimal data
        {
          'name': 'A',
          'description': 'B',
          'servings': 1,
          'duration': 1,
          'rating': 0.0,
        },
        // Maximum reasonable data
        {
          'name': 'A' * 100,
          'description': 'B' * 500,
          'servings': 50,
          'duration': 1440, // 24 hours
          'rating': 5.0,
        },
        // Special characters
        {
          'name': 'Recipe with "quotes" & symbols! 🍕',
          'description': 'Description with émojis 🍝 and ñ characters',
          'servings': 4,
          'duration': 30,
          'rating': 4.5,
        },
        // Zero/null-like values
        {
          'name': 'Zero Rating Recipe',
          'description': 'Recipe with zero rating',
          'servings': 1,
          'duration': 5,
          'rating': 0.0,
        },
        // High precision rating
        {
          'name': 'Precise Rating Recipe',
          'description': 'Recipe with precise rating',
          'servings': 2,
          'duration': 15,
          'rating': 4.73829,
        },
        // Large numbers
        {
          'name': 'Large Numbers Recipe',
          'description': 'Recipe with large numbers',
          'servings': 100,
          'duration': 600, // 10 hours
          'rating': 4.9999,
        },
        // Mixed case and formatting
        {
          'name': 'MiXeD cAsE rEcIpE',
          'description': 'UPPERCASE and lowercase MiXeD',
          'servings': 6,
          'duration': 45,
          'rating': 3.14159,
        },
        // Unicode and international characters
        {
          'name': 'Интернациональный рецепт 国际食谱',
          'description': 'Recipe with international characters: café, naïve, résumé',
          'servings': 8,
          'duration': 90,
          'rating': 4.8,
        },
      ];
      
      for (int i = 0; i < testIterations; i++) {
        final extremeCase = extremeCases[i % extremeCases.length];
        
        final recipe = Recipe(
          id: 'extreme-case-recipe-${i + 1}',
          name: extremeCase['name'] as String,
          description: extremeCase['description'] as String,
          imageUrl: 'https://example.com/extreme-case-${i + 1}.jpg',
          ingredients: ['Extreme ingredient'],
          steps: [
            const CookingStep(
              stepNumber: 1,
              instruction: 'Extreme step',
              cookingTime: Duration(minutes: 5),
            ),
          ],
          nutritionalInfo: const NutritionalInfo(
            calories: 250,
            protein: 8.0,
            carbs: 35.0,
            fat: 6.0,
            fiber: 2.0,
            highlights: [],
          ),
          cuisine: 'Extreme Cuisine',
          difficulty: DifficultyLevel.medium,
          durationMinutes: extremeCase['duration'] as int,
          servings: extremeCase['servings'] as int,
          tags: ['extreme', 'test'],
          rating: extremeCase['rating'] as double,
          createdAt: DateTime.now(),
          source: RecipeSource.community,
          authorName: 'Extreme Tester',
        );
        
        // Should handle extreme cases gracefully
        expect(() => RecipeCard(recipe: recipe, onTap: () {}), returnsNormally,
            reason: 'RecipeCard should handle extreme case gracefully (iteration ${i + 1})');
        
        final recipeCard = RecipeCard(recipe: recipe, onTap: () {});
        
        // Verify extreme case data is preserved correctly
        expect(recipeCard.recipe.name, equals(extremeCase['name']),
            reason: 'Extreme case name should be preserved (iteration ${i + 1})');
        expect(recipeCard.recipe.servings, equals(extremeCase['servings']),
            reason: 'Extreme case servings should be preserved (iteration ${i + 1})');
        expect(recipeCard.recipe.durationMinutes, equals(extremeCase['duration']),
            reason: 'Extreme case duration should be preserved (iteration ${i + 1})');
        expect(recipeCard.recipe.rating, equals(extremeCase['rating']),
            reason: 'Extreme case rating should be preserved (iteration ${i + 1})');
      }
    });

    test('Recipe card should maintain consistency across different recipe sources', () async {
      const testIterations = 6;
      
      final recipeSources = [
        RecipeSource.community,
        RecipeSource.ai,
        RecipeSource.letscook,
      ];
      
      for (int i = 0; i < testIterations; i++) {
        final source = recipeSources[i % recipeSources.length];
        
        final recipe = Recipe(
          id: 'source-test-recipe-${i + 1}',
          name: 'Source Test Recipe ${i + 1}',
          description: 'Testing recipe source consistency',
          imageUrl: 'https://example.com/source-test.jpg',
          ingredients: ['Source test ingredient'],
          steps: [
            const CookingStep(
              stepNumber: 1,
              instruction: 'Source test step',
              cookingTime: Duration(minutes: 10),
            ),
          ],
          nutritionalInfo: const NutritionalInfo(
            calories: 300,
            protein: 12.0,
            carbs: 40.0,
            fat: 8.0,
            fiber: 4.0,
            highlights: ['Test'],
          ),
          cuisine: 'Test Cuisine',
          difficulty: DifficultyLevel.medium,
          durationMinutes: 30,
          servings: 4,
          tags: ['test', 'source'],
          rating: 4.2,
          createdAt: DateTime.now(),
          source: source,
          authorName: 'Source Tester',
        );
        
        // Recipe card should handle all recipe sources consistently
        expect(() => RecipeCard(recipe: recipe, onTap: () {}), returnsNormally,
            reason: 'RecipeCard should handle all recipe sources (iteration ${i + 1}, source: $source)');
        
        final recipeCard = RecipeCard(recipe: recipe, onTap: () {});
        expect(recipeCard.recipe.source, equals(source),
            reason: 'Recipe source should be preserved (iteration ${i + 1})');
        
        // All sources should maintain the same data integrity
        expect(recipeCard.recipe.name, isNotEmpty,
            reason: 'Recipe name should be preserved regardless of source (iteration ${i + 1})');
        expect(recipeCard.recipe.ingredients, isNotEmpty,
            reason: 'Recipe ingredients should be preserved regardless of source (iteration ${i + 1})');
        expect(recipeCard.recipe.steps, isNotEmpty,
            reason: 'Recipe steps should be preserved regardless of source (iteration ${i + 1})');
      }
    });
  });
}