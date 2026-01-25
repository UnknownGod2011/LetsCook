import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/recipe_model.dart';

void main() {
  group('Recipe Model Tests', () {
    late Recipe testRecipe;
    late NutritionalInfo testNutrition;
    late List<CookingStep> testSteps;

    setUp(() {
      testNutrition = const NutritionalInfo(
        calories: 350,
        protein: 15.5,
        carbs: 45.0,
        fat: 12.0,
        fiber: 8.0,
        highlights: ['High Fiber', 'Good Protein'],
        sugar: 5.0,
        sodium: 200.0,
      );

      testSteps = [
        const CookingStep(
          stepNumber: 1,
          instruction: 'Chop vegetables',
          cookingTime: Duration(minutes: 10),
          requiredIngredients: ['onions', 'carrots'],
        ),
        const CookingStep(
          stepNumber: 2,
          instruction: 'Cook in pan',
          cookingTime: Duration(minutes: 15),
          requiredIngredients: ['oil'],
        ),
      ];

      testRecipe = Recipe(
        id: 'recipe_1',
        name: 'Vegetable Stir Fry',
        description: 'A delicious vegetable stir fry',
        imageUrl: 'https://example.com/image.jpg',
        ingredients: ['onions', 'carrots', 'oil', 'soy sauce'],
        steps: testSteps,
        nutritionalInfo: testNutrition,
        source: RecipeSource.letscook,
        createdAt: DateTime(2024, 1, 1),
        authorName: 'Chef Test',
        durationMinutes: 25,
        servings: 4,
        cuisine: 'Asian',
      );
    });

    test('should create recipe with valid data', () {
      expect(testRecipe.id, 'recipe_1');
      expect(testRecipe.name, 'Vegetable Stir Fry');
      expect(testRecipe.source, RecipeSource.letscook);
      expect(testRecipe.difficulty, DifficultyLevel.medium);
      expect(testRecipe.isCommunity, false);
      expect(testRecipe.rating, 0.0);
    });

    test('should serialize to JSON correctly', () {
      final json = testRecipe.toJson();

      expect(json['id'], 'recipe_1');
      expect(json['name'], 'Vegetable Stir Fry');
      expect(json['source'], 'letscook');
      expect(json['difficulty'], 'medium');
      expect(json['durationMinutes'], 25);
      expect(json['servings'], 4);
      expect(json['ingredients'], ['onions', 'carrots', 'oil', 'soy sauce']);
      expect(json['steps'], hasLength(2));
      expect(json['nutritionalInfo'], isA<Map<String, dynamic>>());
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'recipe_2',
        'name': 'Test Recipe',
        'description': 'Test description',
        'imageUrl': 'https://test.com/image.jpg',
        'ingredients': ['ingredient1', 'ingredient2'],
        'steps': [
          {
            'stepNumber': 1,
            'instruction': 'Test step',
            'cookingTimeMinutes': 5,
            'requiredIngredients': ['ingredient1'],
          }
        ],
        'nutritionalInfo': {
          'calories': 200,
          'protein': 10.0,
          'carbs': 20.0,
          'fat': 5.0,
          'fiber': 3.0,
          'highlights': ['Low Fat'],
        },
        'source': 'community',
        'createdAt': '2024-01-01T00:00:00.000Z',
        'authorName': 'Test Author',
        'rating': 4.5,
        'durationMinutes': 30,
        'servings': 2,
        'tags': ['vegetarian', 'quick'],
        'cuisine': 'Italian',
        'difficulty': 'easy',
        'isCommunity': true,
      };

      final recipe = Recipe.fromJson(json);

      expect(recipe.id, 'recipe_2');
      expect(recipe.name, 'Test Recipe');
      expect(recipe.source, RecipeSource.community);
      expect(recipe.difficulty, DifficultyLevel.easy);
      expect(recipe.rating, 4.5);
      expect(recipe.isCommunity, true);
      expect(recipe.tags, ['vegetarian', 'quick']);
      expect(recipe.steps, hasLength(1));
    });

    test('should handle copyWith correctly', () {
      final updatedRecipe = testRecipe.copyWith(
        name: 'Updated Recipe',
        rating: 4.8,
        difficulty: DifficultyLevel.hard,
      );

      expect(updatedRecipe.name, 'Updated Recipe');
      expect(updatedRecipe.rating, 4.8);
      expect(updatedRecipe.difficulty, DifficultyLevel.hard);
      expect(updatedRecipe.id, testRecipe.id); // unchanged
      expect(updatedRecipe.source, testRecipe.source); // unchanged
    });
  });

  group('CookingStep Tests', () {
    test('should create cooking step with valid data', () {
      const step = CookingStep(
        stepNumber: 1,
        instruction: 'Heat oil in pan',
        cookingTime: Duration(minutes: 5),
        requiredIngredients: ['oil'],
      );

      expect(step.stepNumber, 1);
      expect(step.instruction, 'Heat oil in pan');
      expect(step.cookingTime, const Duration(minutes: 5));
      expect(step.requiredIngredients, ['oil']);
    });

    test('should serialize and deserialize correctly', () {
      const step = CookingStep(
        stepNumber: 2,
        instruction: 'Add vegetables',
        cookingTime: Duration(minutes: 10),
        imageUrl: 'https://example.com/step.jpg',
        requiredIngredients: ['onions', 'carrots'],
      );

      final json = step.toJson();
      final restored = CookingStep.fromJson(json);

      expect(restored.stepNumber, 2);
      expect(restored.instruction, 'Add vegetables');
      expect(restored.cookingTime, const Duration(minutes: 10));
      expect(restored.imageUrl, 'https://example.com/step.jpg');
      expect(restored.requiredIngredients, ['onions', 'carrots']);
    });
  });

  group('NutritionalInfo Tests', () {
    test('should create nutritional info with valid data', () {
      const nutrition = NutritionalInfo(
        calories: 300,
        protein: 20.0,
        carbs: 40.0,
        fat: 10.0,
        fiber: 5.0,
        highlights: ['High Protein', 'Low Fat'],
        sugar: 8.0,
        sodium: 150.0,
      );

      expect(nutrition.calories, 300);
      expect(nutrition.protein, 20.0);
      expect(nutrition.highlights, ['High Protein', 'Low Fat']);
      expect(nutrition.sugar, 8.0);
      expect(nutrition.sodium, 150.0);
    });

    test('should serialize and deserialize correctly', () {
      const nutrition = NutritionalInfo(
        calories: 250,
        protein: 12.5,
        carbs: 35.0,
        fat: 8.0,
        fiber: 6.0,
        highlights: ['Balanced'],
      );

      final json = nutrition.toJson();
      final restored = NutritionalInfo.fromJson(json);

      expect(restored.calories, 250);
      expect(restored.protein, 12.5);
      expect(restored.carbs, 35.0);
      expect(restored.fat, 8.0);
      expect(restored.fiber, 6.0);
      expect(restored.highlights, ['Balanced']);
      expect(restored.sugar, null);
      expect(restored.sodium, null);
    });

    test('should handle copyWith correctly', () {
      const nutrition = NutritionalInfo(
        calories: 200,
        protein: 10.0,
        carbs: 30.0,
        fat: 5.0,
        fiber: 4.0,
        highlights: ['Original'],
      );

      final updated = nutrition.copyWith(
        calories: 250,
        highlights: ['Updated'],
      );

      expect(updated.calories, 250);
      expect(updated.highlights, ['Updated']);
      expect(updated.protein, 10.0); // unchanged
      expect(updated.carbs, 30.0); // unchanged
    });
  });

  group('Enum Tests', () {
    test('should handle RecipeSource enum correctly', () {
      expect(RecipeSource.letscook.name, 'letscook');
      expect(RecipeSource.community.name, 'community');
      expect(RecipeSource.ai.name, 'ai');
    });

    test('should handle DifficultyLevel enum correctly', () {
      expect(DifficultyLevel.easy.name, 'easy');
      expect(DifficultyLevel.medium.name, 'medium');
      expect(DifficultyLevel.hard.name, 'hard');
    });
  });
}