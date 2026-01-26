import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/user_model.dart';
import 'package:letscook/core/models/recipe_model.dart';
import 'package:letscook/core/models/community_model.dart';

/// Property-based testing utilities for LetsCook app
/// 
/// This file provides generators and utilities for property-based testing
/// following the design document requirements.

/// Run a property test with the specified number of iterations
void testProperty<T>(
  String description,
  T Function() generator,
  Future<bool> Function(T) property, {
  int iterations = 100,
}) {
  test(description, () async {
    for (int i = 0; i < iterations; i++) {
      final testCase = generator();
      final result = await property(testCase);
      expect(
        result,
        isTrue,
        reason: 'Property failed for test case: $testCase (iteration ${i + 1})',
      );
    }
  });
}

class PropertyTestUtils {
  static final Random _random = Random();
  
  // Expose random for use in other test files
  static Random get random => _random;
  
  /// Number of iterations for property tests (minimum 100 as per design)
  static const int propertyTestIterations = 100;
  
  /// Run a property test with the specified number of iterations
  static void runPropertyTest<T>(
    String description,
    T Function() generator,
    bool Function(T) property, {
    int iterations = propertyTestIterations,
  }) {
    test(description, () {
      for (int i = 0; i < iterations; i++) {
        final testCase = generator();
        expect(
          property(testCase),
          isTrue,
          reason: 'Property failed for test case: $testCase (iteration ${i + 1})',
        );
      }
    });
  }
  
  /// Generate random string of specified length
  static String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return String.fromCharCodes(
      Iterable.generate(length, (_) => chars.codeUnitAt(_random.nextInt(chars.length))),
    );
  }
  
  /// Generate random email address
  static String generateRandomEmail() {
    final username = generateRandomString(5 + _random.nextInt(10));
    final domain = generateRandomString(3 + _random.nextInt(7));
    final tld = ['com', 'org', 'net', 'edu'][_random.nextInt(4)];
    return '$username@$domain.$tld';
  }
  
  /// Generate random User
  static User generateRandomUser() {
    return User(
      id: generateRandomString(10),
      email: generateRandomEmail(),
      name: generateRandomString(5 + _random.nextInt(15)),
      profileImageUrl: _random.nextBool() ? 'https://example.com/image.jpg' : null,
      isPremium: _random.nextBool(),
      createdAt: DateTime.now().subtract(Duration(days: _random.nextInt(365))),
      preferences: generateRandomUserPreferences(),
    );
  }
  
  /// Generate random UserPreferences
  static UserPreferences generateRandomUserPreferences() {
    final restrictions = ['vegetarian', 'vegan', 'gluten-free', 'dairy-free', 'nut-free'];
    final cuisines = ['Italian', 'Mexican', 'Indian', 'Chinese', 'Mediterranean', 'Thai'];
    
    return UserPreferences(
      dietaryRestrictions: _generateRandomSublist(restrictions),
      favoritesCuisines: _generateRandomSublist(cuisines),
      notificationsEnabled: _random.nextBool(),
      preferredUnits: _random.nextBool() ? 'metric' : 'imperial',
    );
  }
  
  /// Generate random Recipe
  static Recipe generateRandomRecipe() {
    final cuisines = ['Italian', 'Mexican', 'Indian', 'Chinese', 'Mediterranean', 'Thai'];
    final difficulties = ['easy', 'medium', 'hard'];
    final tags = ['vegetarian', 'vegan', 'gluten-free', 'quick', 'healthy', 'comfort-food'];
    
    return Recipe(
      id: generateRandomString(10),
      name: generateRandomString(10 + _random.nextInt(20)),
      description: generateRandomString(50 + _random.nextInt(100)),
      imageUrl: 'https://example.com/recipe${_random.nextInt(1000)}.jpg',
      rating: _random.nextDouble() * 5,
      durationMinutes: 15 + _random.nextInt(180),
      servings: 1 + _random.nextInt(8),
      ingredients: _generateRandomIngredients(),
      steps: _generateRandomCookingSteps(),
      authorName: generateRandomString(5 + _random.nextInt(15)),
      authorId: _random.nextBool() ? generateRandomString(10) : null,
      isCommunity: _random.nextBool(),
      createdAt: DateTime.now().subtract(Duration(days: _random.nextInt(365))),
      nutritionalInfo: generateRandomNutritionalInfo(),
      tags: _generateRandomSublist(tags),
      cuisine: cuisines[_random.nextInt(cuisines.length)],
      difficulty: DifficultyLevel.values[_random.nextInt(DifficultyLevel.values.length)],
      source: RecipeSource.values[_random.nextInt(RecipeSource.values.length)],
    );
  }
  
  /// Generate random NutritionalInfo
  static NutritionalInfo generateRandomNutritionalInfo() {
    return NutritionalInfo(
      calories: 100 + _random.nextInt(800),
      protein: _random.nextDouble() * 50,
      carbs: _random.nextDouble() * 100,
      fat: _random.nextDouble() * 30,
      fiber: _random.nextDouble() * 20,
      highlights: ['Test Highlight'],
      sugar: _random.nextDouble() * 50,
      sodium: _random.nextDouble() * 2000,
    );
  }
  
  /// Generate random CommunityPost
  static CommunityPost generateRandomCommunityPost() {
    return CommunityPost(
      id: generateRandomString(10),
      authorId: generateRandomString(10),
      authorName: generateRandomString(5 + _random.nextInt(15)),
      authorImageUrl: _random.nextBool() ? 'https://example.com/avatar.jpg' : null,
      recipe: generateRandomRecipe(),
      caption: _random.nextBool() ? generateRandomString(20 + _random.nextInt(100)) : null,
      imageUrls: _generateRandomImageUrls(),
      likes: _random.nextInt(1000),
      comments: _random.nextInt(100),
      shares: _random.nextInt(50),
      isLiked: _random.nextBool(),
      isSaved: _random.nextBool(),
      createdAt: DateTime.now().subtract(Duration(days: _random.nextInt(30))),
      commentsList: _generateRandomComments(),
    );
  }
  
  /// Generate random Comment
  static Comment generateRandomComment() {
    return Comment(
      id: generateRandomString(10),
      postId: generateRandomString(10),
      authorId: generateRandomString(10),
      authorName: generateRandomString(5 + _random.nextInt(15)),
      authorImageUrl: _random.nextBool() ? 'https://example.com/avatar.jpg' : null,
      content: generateRandomString(10 + _random.nextInt(200)),
      createdAt: DateTime.now().subtract(Duration(hours: _random.nextInt(24 * 7))),
      likes: _random.nextInt(50),
      isLiked: _random.nextBool(),
      replies: [], // Keep simple for now
    );
  }
  
  // Helper methods
  
  static List<String> _generateRandomSublist(List<String> source) {
    final count = _random.nextInt(source.length + 1);
    final shuffled = List<String>.from(source)..shuffle(_random);
    return shuffled.take(count).toList();
  }
  
  static List<String> _generateRandomIngredients() {
    final ingredients = [
      '1 cup flour', '2 eggs', '1/2 cup milk', '1 tsp salt', '2 tbsp oil',
      '1 onion, diced', '2 cloves garlic', '1 can tomatoes', '1 lb pasta',
      '1/4 cup cheese', '2 cups vegetables', '1 tsp spices'
    ];
    return _generateRandomSublist(ingredients);
  }
  
  static List<CookingStep> _generateRandomCookingSteps() {
    final stepCount = 3 + _random.nextInt(8);
    return List.generate(stepCount, (index) {
      return CookingStep(
        stepNumber: index + 1,
        instruction: generateRandomString(20 + _random.nextInt(80)),
        cookingTime: Duration(minutes: 5 + _random.nextInt(30)),
        imageUrl: _random.nextBool() ? 'https://example.com/step${index + 1}.jpg' : null,
        requiredIngredients: _random.nextBool() ? _generateRandomSublist(['ingredient1', 'ingredient2']) : [],
      );
    });
  }
  
  static List<String> _generateRandomImageUrls() {
    final count = _random.nextInt(4);
    return List.generate(count, (index) => 'https://example.com/image$index.jpg');
  }
  
  static List<Comment> _generateRandomComments() {
    final count = _random.nextInt(6);
    return List.generate(count, (_) => generateRandomComment());
  }
}

/// Test data generators for specific scenarios
class TestDataGenerators {
  /// Generate valid authentication credentials
  static Map<String, String> generateValidCredentials() {
    return {
      'email': PropertyTestUtils.generateRandomEmail(),
      'password': PropertyTestUtils.generateRandomString(8 + PropertyTestUtils._random.nextInt(8)),
    };
  }
  
  /// Generate invalid authentication credentials
  static Map<String, String> generateInvalidCredentials() {
    final scenarios = [
      {'email': '', 'password': 'validpassword'},
      {'email': 'invalid-email', 'password': 'validpassword'},
      {'email': PropertyTestUtils.generateRandomEmail(), 'password': ''},
      {'email': PropertyTestUtils.generateRandomEmail(), 'password': '123'}, // too short
    ];
    
    return scenarios[PropertyTestUtils._random.nextInt(scenarios.length)];
  }
  
  /// Generate search query with expected priority
  static Map<String, dynamic> generateSearchQuery() {
    final queryTypes = ['dish_name', 'cuisine', 'nutrition'];
    final type = queryTypes[PropertyTestUtils._random.nextInt(queryTypes.length)];
    
    switch (type) {
      case 'dish_name':
        return {
          'query': PropertyTestUtils.generateRandomString(5 + PropertyTestUtils._random.nextInt(10)),
          'expectedPriority': 1,
          'type': 'dish_name',
        };
      case 'cuisine':
        final cuisines = ['Italian', 'Mexican', 'Indian', 'Chinese'];
        return {
          'query': cuisines[PropertyTestUtils._random.nextInt(cuisines.length)],
          'expectedPriority': 2,
          'type': 'cuisine',
        };
      case 'nutrition':
        final nutritionTerms = ['high protein', 'low carb', 'high fiber'];
        return {
          'query': nutritionTerms[PropertyTestUtils._random.nextInt(nutritionTerms.length)],
          'expectedPriority': 3,
          'type': 'nutrition',
        };
      default:
        throw StateError('Unknown query type: $type');
    }
  }
}