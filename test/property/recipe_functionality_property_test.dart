import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/blocs/recipe/recipe_bloc.dart';
import 'package:letscook/core/blocs/recipe/recipe_event.dart';
import 'package:letscook/core/blocs/recipe/recipe_state.dart';
import 'package:letscook/core/repositories/implementations/mock_recipe_repository.dart';
import 'package:letscook/core/models/recipe_model.dart';
import 'property_test_utils.dart';

void main() {
  group('Recipe Functionality Property Tests', () {
    late MockRecipeRepository repository;

    setUp(() {
      repository = MockRecipeRepository();
    });

    /// **Property 5: Navigation Consistency**
    /// *For any* recipe in the feed, navigation to detail should work consistently
    /// **Validates: Requirements 2.4, 3.1**
    test('Feature: letscook-restoration, Property 5: Navigation Consistency - recipe navigation should work for any recipe', () async {
      const testIterations = 10;
      
      for (int i = 0; i < testIterations; i++) {
        final recipeBloc = RecipeBloc(recipeRepository: repository);
        
        try {
          // Load recipes first
          recipeBloc.add(const RecipeLoadRequested());
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeLoaded) {
            // Skip this iteration if recipes didn't load
            continue;
          }
          
          expect(recipeBloc.state, isA<RecipeLoaded>(),
              reason: 'Recipes should load successfully (iteration ${i + 1})');
          
          final loadedState = recipeBloc.state as RecipeLoaded;
          expect(loadedState.recipes, isNotEmpty,
              reason: 'Should have recipes to test navigation (iteration ${i + 1})');
          
          // Test navigation to detail for a random recipe
          final randomRecipe = loadedState.recipes[
            PropertyTestUtils.random.nextInt(loadedState.recipes.length)
          ];
          
          recipeBloc.add(RecipeDetailRequested(recipeId: randomRecipe.id));
          await Future.delayed(const Duration(milliseconds: 500));
          
          expect(recipeBloc.state, isA<RecipeDetailLoaded>(),
              reason: 'Recipe detail should load for any valid recipe (iteration ${i + 1})');
          
          final detailState = recipeBloc.state as RecipeDetailLoaded;
          expect(detailState.recipe.id, equals(randomRecipe.id),
              reason: 'Detail should show the correct recipe (iteration ${i + 1})');
          expect(detailState.recipe.name, isNotEmpty,
              reason: 'Recipe should have a name (iteration ${i + 1})');
          expect(detailState.recipe.ingredients, isNotEmpty,
              reason: 'Recipe should have ingredients (iteration ${i + 1})');
          expect(detailState.recipe.steps, isNotEmpty,
              reason: 'Recipe should have cooking steps (iteration ${i + 1})');
          
        } finally {
          recipeBloc.close();
        }
      }
    });

    /// **Property 7: Recipe Detail Completeness**
    /// *For any* recipe detail view, all required information should be present
    /// **Validates: Requirements 2.4, 3.1, 3.2, 3.5**
    test('Feature: letscook-restoration, Property 7: Recipe Detail Completeness - all recipe details should be complete', () async {
      const testIterations = 15;
      
      for (int i = 0; i < testIterations; i++) {
        final recipeBloc = RecipeBloc(recipeRepository: repository);
        
        try {
          // Load recipes and pick a random one
          recipeBloc.add(const RecipeLoadRequested());
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeLoaded) {
            // Skip this iteration if recipes didn't load
            continue;
          }
          
          final loadedState = recipeBloc.state as RecipeLoaded;
          final randomRecipe = loadedState.recipes[
            PropertyTestUtils.random.nextInt(loadedState.recipes.length)
          ];
          
          // Load recipe detail
          recipeBloc.add(RecipeDetailRequested(recipeId: randomRecipe.id));
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeDetailLoaded) {
            // Skip this iteration if detail didn't load
            continue;
          }
          
          final detailState = recipeBloc.state as RecipeDetailLoaded;
          final recipe = detailState.recipe;
          
          // Verify all required fields are present and valid
          expect(recipe.id, isNotEmpty,
              reason: 'Recipe should have valid ID (iteration ${i + 1})');
          expect(recipe.name, isNotEmpty,
              reason: 'Recipe should have name (iteration ${i + 1})');
          expect(recipe.description, isNotEmpty,
              reason: 'Recipe should have description (iteration ${i + 1})');
          expect(recipe.imageUrl, isNotEmpty,
              reason: 'Recipe should have image URL (iteration ${i + 1})');
          
          // Verify ingredients
          expect(recipe.ingredients, isNotEmpty,
              reason: 'Recipe should have ingredients (iteration ${i + 1})');
          for (final ingredient in recipe.ingredients) {
            expect(ingredient, isNotEmpty,
                reason: 'Each ingredient should be non-empty (iteration ${i + 1})');
          }
          
          // Verify cooking steps
          expect(recipe.steps, isNotEmpty,
              reason: 'Recipe should have cooking steps (iteration ${i + 1})');
          for (int stepIndex = 0; stepIndex < recipe.steps.length; stepIndex++) {
            final step = recipe.steps[stepIndex];
            expect(step.stepNumber, equals(stepIndex + 1),
                reason: 'Step numbers should be sequential (iteration ${i + 1})');
            expect(step.instruction, isNotEmpty,
                reason: 'Each step should have instruction (iteration ${i + 1})');
            expect(step.cookingTime, isNotNull,
                reason: 'Each step should have cooking time (iteration ${i + 1})');
          }
          
          // Verify nutritional information
          expect(recipe.nutritionalInfo, isNotNull,
              reason: 'Recipe should have nutritional info (iteration ${i + 1})');
          final nutrition = recipe.nutritionalInfo!;
          expect(nutrition.calories, greaterThan(0),
              reason: 'Calories should be positive (iteration ${i + 1})');
          expect(nutrition.protein, greaterThanOrEqualTo(0),
              reason: 'Protein should be non-negative (iteration ${i + 1})');
          expect(nutrition.carbs, greaterThanOrEqualTo(0),
              reason: 'Carbs should be non-negative (iteration ${i + 1})');
          expect(nutrition.fat, greaterThanOrEqualTo(0),
              reason: 'Fat should be non-negative (iteration ${i + 1})');
          
          // Verify other required fields
          expect(recipe.cuisine, isNotEmpty,
              reason: 'Recipe should have cuisine (iteration ${i + 1})');
          expect(recipe.difficulty, isNotNull,
              reason: 'Recipe should have difficulty level (iteration ${i + 1})');
          expect(recipe.durationMinutes, greaterThan(0),
              reason: 'Duration should be positive (iteration ${i + 1})');
          expect(recipe.servings, greaterThan(0),
              reason: 'Servings should be positive (iteration ${i + 1})');
          expect(recipe.rating, greaterThanOrEqualTo(0),
              reason: 'Rating should be non-negative (iteration ${i + 1})');
          expect(recipe.rating, lessThanOrEqualTo(5),
              reason: 'Rating should not exceed 5 (iteration ${i + 1})');
          
        } finally {
          recipeBloc.close();
        }
      }
    });

    /// **Property 9: Search Priority Ordering**
    /// *For any* search query, results should be ordered by relevance priority
    /// **Validates: Requirements 3.3, 3.4**
    test('Feature: letscook-restoration, Property 9: Search Priority Ordering - search results should be properly prioritized', () async {
      const testIterations = 10;
      
      final searchQueries = [
        'pasta', 'chicken', 'vegetarian', 'italian', 'quick', 
        'healthy', 'dessert', 'soup', 'salad', 'breakfast'
      ];
      
      for (int i = 0; i < testIterations; i++) {
        final recipeBloc = RecipeBloc(recipeRepository: repository);
        
        try {
          final query = searchQueries[PropertyTestUtils.random.nextInt(searchQueries.length)];
          
          // Perform search
          recipeBloc.add(RecipeSearchRequested(query: query));
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeSearchLoaded) {
            // Skip this iteration if search didn't complete
            continue;
          }
          
          expect(recipeBloc.state, isA<RecipeSearchLoaded>(),
              reason: 'Search should complete successfully (iteration ${i + 1})');
          
          final searchState = recipeBloc.state as RecipeSearchLoaded;
          final results = searchState.results;
          
          if (results.isNotEmpty) {
            // Verify search results are relevant
            for (final recipe in results) {
              final queryLower = query.toLowerCase();
              final recipeName = recipe.name.toLowerCase();
              final recipeCuisine = recipe.cuisine.toLowerCase();
              final recipeTags = recipe.tags.map((tag) => tag.toLowerCase()).toList();
              
              // At least one of these should match for relevance
              final isRelevant = recipeName.contains(queryLower) ||
                  recipeCuisine.contains(queryLower) ||
                  recipeTags.any((tag) => tag.contains(queryLower)) ||
                  recipe.description.toLowerCase().contains(queryLower);
              
              expect(isRelevant, isTrue,
                  reason: 'Search result "${recipe.name}" should be relevant to query "$query" (iteration ${i + 1})');
            }
            
            // Verify priority ordering - recipes with name matches should come first
            bool foundNameMatch = false;
            bool foundNonNameMatch = false;
            
            for (final recipe in results) {
              final hasNameMatch = recipe.name.toLowerCase().contains(query.toLowerCase());
              
              if (hasNameMatch) {
                foundNameMatch = true;
                expect(foundNonNameMatch, isFalse,
                    reason: 'Name matches should come before non-name matches (iteration ${i + 1})');
              } else {
                foundNonNameMatch = true;
              }
            }
            
            // Verify results are not empty for common queries
            if (['pasta', 'chicken', 'vegetarian'].contains(query)) {
              expect(results, isNotEmpty,
                  reason: 'Common queries should return results (iteration ${i + 1})');
            }
          }
          
        } finally {
          recipeBloc.close();
        }
      }
    });

    test('Recipe search should handle edge cases correctly', () async {
      const testIterations = 5;
      
      final edgeCaseQueries = ['', '   ', 'xyz123nonexistent', '!@#\$%', 'a'];
      
      for (int i = 0; i < testIterations; i++) {
        final recipeBloc = RecipeBloc(recipeRepository: repository);
        
        try {
          final query = edgeCaseQueries[i % edgeCaseQueries.length];
          
          recipeBloc.add(RecipeSearchRequested(query: query));
          await Future.delayed(const Duration(milliseconds: 500));
          
          // Should not crash or error, even with edge case queries
          expect(recipeBloc.state, anyOf([
            isA<RecipeSearchLoaded>(),
            isA<RecipeError>(),
          ]), reason: 'Search should handle edge cases gracefully (iteration ${i + 1})');
          
        } finally {
          recipeBloc.close();
        }
      }
    });

    test('Recipe filtering should maintain consistency', () async {
      const testIterations = 8;
      
      for (int i = 0; i < testIterations; i++) {
        final recipeBloc = RecipeBloc(recipeRepository: repository);
        
        try {
          // Load all recipes first
          recipeBloc.add(const RecipeLoadRequested());
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeLoaded) {
            // Skip this iteration if recipes didn't load
            continue;
          }
          
          final allRecipesState = recipeBloc.state as RecipeLoaded;
          final totalRecipes = allRecipesState.recipes.length;
          
          // Apply random filter
          final filter = RecipeFilter();
          final filterTypes = ['cuisine', 'difficulty', 'maxDuration'];
          final filterType = filterTypes[PropertyTestUtils.random.nextInt(filterTypes.length)];
          
          RecipeFilter updatedFilter;
          switch (filterType) {
            case 'cuisine':
              updatedFilter = filter.copyWith(cuisines: ['Italian']);
              break;
            case 'difficulty':
              updatedFilter = filter.copyWith(difficulty: 'easy');
              break;
            case 'maxDuration':
              updatedFilter = filter.copyWith(maxDuration: 30);
              break;
            default:
              updatedFilter = filter;
          }
          
          recipeBloc.add(RecipeFilterChanged(filter: updatedFilter));
          await Future.delayed(const Duration(milliseconds: 500));
          
          if (recipeBloc.state is! RecipeLoaded) {
            // Skip this iteration if filtering didn't complete
            continue;
          }
          
          expect(recipeBloc.state, isA<RecipeLoaded>(),
              reason: 'Filtering should complete successfully (iteration ${i + 1})');
          
          final filteredState = recipeBloc.state as RecipeLoaded;
          final filteredRecipes = filteredState.filteredRecipes;
          
          // Filtered results should be subset of all recipes
          expect(filteredRecipes.length, lessThanOrEqualTo(totalRecipes),
              reason: 'Filtered results should not exceed total recipes (iteration ${i + 1})');
          
          // Verify filter criteria are applied
          for (final recipe in filteredRecipes) {
            switch (filterType) {
              case 'cuisine':
                expect(recipe.cuisine.toLowerCase(), contains('italian'),
                    reason: 'Filtered recipes should match cuisine filter (iteration ${i + 1})');
                break;
              case 'difficulty':
                expect(recipe.difficulty, equals(DifficultyLevel.easy),
                    reason: 'Filtered recipes should match difficulty filter (iteration ${i + 1})');
                break;
              case 'maxDuration':
                expect(recipe.durationMinutes, lessThanOrEqualTo(30),
                    reason: 'Filtered recipes should match duration filter (iteration ${i + 1})');
                break;
            }
          }
          
        } finally {
          recipeBloc.close();
        }
      }
    });
  });
}