import 'dart:math' as math;
import '../../../lib/core/models/user_model.dart';
import '../../../lib/core/models/recipe_model.dart';
import '../../../lib/core/models/community_model.dart';
import '../framework/test_environment_manager.dart';

/// Comprehensive test data generators for integration testing
class TestDataGenerators {
  static final math.Random _random = math.Random();
  static final TestEnvironmentManager _environmentManager = TestEnvironmentManager.instance;
  
  /// Generate test user with automatic cleanup registration
  static Future<TestUser> generateTestUser({
    String? id,
    String? email,
    String? name,
    bool isPremium = false,
    UserPreferences? preferences,
    bool registerForCleanup = true,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final userId = id ?? 'test_user_$timestamp';
    
    final testUser = TestUser(
      id: userId,
      email: email ?? 'test_$timestamp@example.com',
      name: name ?? 'Test User $timestamp',
      profileImageUrl: '',
      createdAt: DateTime.now(),
      preferences: preferences ?? _generateRandomUserPreferences(),
      isPremium: isPremium,
      testMetadata: TestUserMetadata(
        createdForTest: true,
        testSuite: 'integration_validation',
        createdAt: DateTime.now(),
      ),
    );
    
    if (registerForCleanup) {
      _environmentManager.registerTestUser(userId);
    }
    
    return testUser;
  }
  
  /// Generate multiple test users
  static Future<List<TestUser>> generateTestUsers(
    int count, {
    bool mixPremiumUsers = true,
    bool registerForCleanup = true,
  }) async {
    final users = <TestUser>[];
    
    for (int i = 0; i < count; i++) {
      final isPremium = mixPremiumUsers ? _random.nextBool() : false;
      final user = await generateTestUser(
        isPremium: isPremium,
        registerForCleanup: registerForCleanup,
      );
      users.add(user);
    }
    
    return users;
  }
  
  /// Generate test recipe with automatic cleanup registration
  static Future<TestRecipe> generateTestRecipe({
    String? id,
    String? authorId,
    String? name,
    RecipeSource source = RecipeSource.community,
    DifficultyLevel? difficulty,
    List<String>? tags,
    bool registerForCleanup = true,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final recipeId = id ?? 'test_recipe_$timestamp';
    
    final testRecipe = TestRecipe(
      id: recipeId,
      name: name ?? _generateRecipeName(),
      description: _generateRecipeDescription(),
      imageUrl: _generateImageUrl('recipe'),
      rating: 3.0 + _random.nextDouble() * 2.0, // 3.0 - 5.0
      durationMinutes: 15 + _random.nextInt(120), // 15-135 minutes
      servings: 2 + _random.nextInt(6), // 2-7 servings
      ingredients: _generateIngredients(),
      steps: _generateCookingSteps(),
      authorName: 'Test Chef',
      authorId: authorId ?? 'test_author_$timestamp',
      createdAt: DateTime.now(),
      nutritionalInfo: _generateNutritionalInfo(),
      tags: tags ?? _generateRecipeTags(),
      cuisine: _generateCuisine(),
      difficulty: difficulty ?? _generateDifficulty(),
      source: source,
      testMetadata: TestRecipeMetadata(
        createdForTest: true,
        testSuite: 'integration_validation',
        createdAt: DateTime.now(),
      ),
    );
    
    if (registerForCleanup) {
      _environmentManager.registerTestRecipe(recipeId);
    }
    
    return testRecipe;
  }
  
  /// Generate multiple test recipes
  static Future<List<TestRecipe>> generateTestRecipes(
    int count, {
    String? authorId,
    List<RecipeSource>? sources,
    bool registerForCleanup = true,
  }) async {
    final recipes = <TestRecipe>[];
    final availableSources = sources ?? RecipeSource.values;
    
    for (int i = 0; i < count; i++) {
      final source = availableSources[_random.nextInt(availableSources.length)];
      final recipe = await generateTestRecipe(
        authorId: authorId,
        source: source,
        registerForCleanup: registerForCleanup,
      );
      recipes.add(recipe);
    }
    
    return recipes;
  }
  
  /// Generate test community post with automatic cleanup registration
  static Future<TestCommunityPost> generateTestCommunityPost({
    String? id,
    String? authorId,
    String? recipeId,
    String? title,
    String? content,
    bool registerForCleanup = true,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final postId = id ?? 'test_post_$timestamp';
    
    final testPost = TestCommunityPost(
      id: postId,
      title: title ?? _generatePostTitle(),
      content: content ?? _generatePostContent(),
      authorId: authorId ?? 'test_author_$timestamp',
      authorName: 'Test Author',
      recipeId: recipeId,
      imageUrls: _generatePostImages(),
      createdAt: DateTime.now(),
      likes: _random.nextInt(100),
      comments: _generateComments(),
      tags: _generatePostTags(),
      testMetadata: TestCommunityPostMetadata(
        createdForTest: true,
        testSuite: 'integration_validation',
        createdAt: DateTime.now(),
      ),
    );
    
    if (registerForCleanup) {
      _environmentManager.registerTestPost(postId);
    }
    
    return testPost;
  }
  
  /// Generate multiple test community posts
  static Future<List<TestCommunityPost>> generateTestCommunityPosts(
    int count, {
    String? authorId,
    List<String>? recipeIds,
    bool registerForCleanup = true,
  }) async {
    final posts = <TestCommunityPost>[];
    
    for (int i = 0; i < count; i++) {
      final recipeId = recipeIds?.isNotEmpty == true 
          ? recipeIds![_random.nextInt(recipeIds.length)]
          : null;
      
      final post = await generateTestCommunityPost(
        authorId: authorId,
        recipeId: recipeId,
        registerForCleanup: registerForCleanup,
      );
      posts.add(post);
    }
    
    return posts;
  }
  
  /// Generate test user interaction data
  static TestUserInteraction generateTestUserInteraction({
    String? userId,
    String? targetId,
    InteractionType? type,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    
    return TestUserInteraction(
      id: 'test_interaction_$timestamp',
      userId: userId ?? 'test_user_$timestamp',
      targetId: targetId ?? 'test_target_$timestamp',
      type: type ?? _generateInteractionType(),
      createdAt: DateTime.now(),
      metadata: {
        'test_generated': true,
        'test_suite': 'integration_validation',
      },
    );
  }
  
  /// Generate multiple test user interactions
  static List<TestUserInteraction> generateTestUserInteractions(
    int count, {
    String? userId,
    List<String>? targetIds,
  }) {
    final interactions = <TestUserInteraction>[];
    
    for (int i = 0; i < count; i++) {
      final targetId = targetIds?.isNotEmpty == true 
          ? targetIds![_random.nextInt(targetIds.length)]
          : null;
      
      final interaction = generateTestUserInteraction(
        userId: userId,
        targetId: targetId,
      );
      interactions.add(interaction);
    }
    
    return interactions;
  }
  
  /// Generate test subscription data
  static TestSubscription generateTestSubscription({
    String? userId,
    SubscriptionTier? tier,
    DateTime? expiresAt,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    
    return TestSubscription(
      id: 'test_subscription_$timestamp',
      userId: userId ?? 'test_user_$timestamp',
      tier: tier ?? _generateSubscriptionTier(),
      status: SubscriptionStatus.active,
      startDate: DateTime.now().subtract(Duration(days: _random.nextInt(30))),
      expiresAt: expiresAt ?? DateTime.now().add(Duration(days: 30 + _random.nextInt(335))),
      features: _generateSubscriptionFeatures(tier),
      testMetadata: {
        'test_generated': true,
        'test_suite': 'integration_validation',
      },
    );
  }
  
  /// Generate comprehensive test dataset
  static Future<TestDataset> generateComprehensiveTestDataset({
    int userCount = 5,
    int recipeCount = 15,
    int postCount = 10,
    int interactionCount = 25,
    bool registerForCleanup = true,
  }) async {
    print('🏗️ Generating comprehensive test dataset...');
    
    // Generate users
    final users = await generateTestUsers(userCount, registerForCleanup: registerForCleanup);
    print('✅ Generated $userCount test users');
    
    // Generate recipes (some by test users)
    final recipes = <TestRecipe>[];
    for (int i = 0; i < recipeCount; i++) {
      final authorId = _random.nextBool() && users.isNotEmpty 
          ? users[_random.nextInt(users.length)].id
          : null;
      
      final recipe = await generateTestRecipe(
        authorId: authorId,
        registerForCleanup: registerForCleanup,
      );
      recipes.add(recipe);
    }
    print('✅ Generated $recipeCount test recipes');
    
    // Generate community posts
    final posts = <TestCommunityPost>[];
    for (int i = 0; i < postCount; i++) {
      final authorId = users.isNotEmpty 
          ? users[_random.nextInt(users.length)].id
          : null;
      final recipeId = recipes.isNotEmpty && _random.nextBool()
          ? recipes[_random.nextInt(recipes.length)].id
          : null;
      
      final post = await generateTestCommunityPost(
        authorId: authorId,
        recipeId: recipeId,
        registerForCleanup: registerForCleanup,
      );
      posts.add(post);
    }
    print('✅ Generated $postCount test community posts');
    
    // Generate user interactions
    final interactions = <TestUserInteraction>[];
    final targetIds = [...recipes.map((r) => r.id), ...posts.map((p) => p.id)];
    
    for (int i = 0; i < interactionCount; i++) {
      final userId = users.isNotEmpty 
          ? users[_random.nextInt(users.length)].id
          : null;
      final targetId = targetIds.isNotEmpty
          ? targetIds[_random.nextInt(targetIds.length)]
          : null;
      
      final interaction = generateTestUserInteraction(
        userId: userId,
        targetId: targetId,
      );
      interactions.add(interaction);
    }
    print('✅ Generated $interactionCount test interactions');
    
    // Generate subscriptions for some users
    final subscriptions = <TestSubscription>[];
    for (final user in users) {
      if (user.isPremium) {
        final subscription = generateTestSubscription(userId: user.id);
        subscriptions.add(subscription);
      }
    }
    print('✅ Generated ${subscriptions.length} test subscriptions');
    
    final dataset = TestDataset(
      users: users,
      recipes: recipes,
      posts: posts,
      interactions: interactions,
      subscriptions: subscriptions,
      metadata: TestDatasetMetadata(
        generatedAt: DateTime.now(),
        testSuite: 'integration_validation',
        totalItems: users.length + recipes.length + posts.length + interactions.length + subscriptions.length,
      ),
    );
    
    print('🎉 Comprehensive test dataset generated successfully!');
    return dataset;
  }
  
  // Private helper methods
  
  static UserPreferences _generateRandomUserPreferences() {
    final dietaryOptions = ['vegetarian', 'vegan', 'gluten-free', 'dairy-free', 'keto'];
    final cuisineOptions = ['Italian', 'Mexican', 'Asian', 'Mediterranean', 'American'];
    
    return UserPreferences(
      dietaryRestrictions: _selectRandomItems(dietaryOptions, 0, 3),
      favoritesCuisines: _selectRandomItems(cuisineOptions, 1, 4),
      notificationsEnabled: _random.nextBool(),
      preferredUnits: _random.nextBool() ? 'metric' : 'imperial',
    );
  }
  
  static String _generateRecipeName() {
    final adjectives = ['Delicious', 'Crispy', 'Creamy', 'Spicy', 'Fresh', 'Savory'];
    final dishes = ['Pasta', 'Salad', 'Soup', 'Curry', 'Stir-fry', 'Sandwich'];
    
    final adjective = adjectives[_random.nextInt(adjectives.length)];
    final dish = dishes[_random.nextInt(dishes.length)];
    
    return '$adjective Test $dish';
  }
  
  static String _generateRecipeDescription() {
    final descriptions = [
      'A delicious test recipe perfect for any occasion.',
      'Easy to make test dish with amazing flavors.',
      'Traditional test recipe with a modern twist.',
      'Quick and healthy test meal for busy days.',
      'Comfort food test recipe that everyone loves.',
    ];
    
    return descriptions[_random.nextInt(descriptions.length)];
  }
  
  static String _generateImageUrl(String type) {
    return 'https://test-images.example.com/$type/${_random.nextInt(1000)}.jpg';
  }
  
  static List<String> _generateIngredients() {
    final ingredients = [
      '2 cups test flour',
      '1 cup test milk',
      '2 test eggs',
      '1 tsp test salt',
      '1 tbsp test oil',
      '1 cup test vegetables',
      '2 cloves test garlic',
      '1 test onion',
    ];
    
    return _selectRandomItems(ingredients, 4, 8);
  }
  
  static List<CookingStep> _generateCookingSteps() {
    final steps = [
      'Prepare all test ingredients according to recipe requirements.',
      'Heat test oil in a large pan over medium heat.',
      'Add test vegetables and cook until tender.',
      'Season with test salt and pepper to taste.',
      'Combine all test ingredients in a mixing bowl.',
      'Cook according to test specifications until done.',
      'Serve hot and enjoy your test creation!',
    ];
    
    final selectedSteps = _selectRandomItems(steps, 3, 6);
    
    return selectedSteps.asMap().entries.map((entry) {
      return CookingStep(
        stepNumber: entry.key + 1,
        instruction: entry.value,
        cookingTime: Duration(minutes: 5 + _random.nextInt(15)),
      );
    }).toList();
  }
  
  static NutritionalInfo _generateNutritionalInfo() {
    return NutritionalInfo(
      calories: 200 + _random.nextInt(600),
      protein: 10.0 + _random.nextDouble() * 30,
      carbs: 20.0 + _random.nextDouble() * 50,
      fat: 5.0 + _random.nextDouble() * 25,
      fiber: 2.0 + _random.nextDouble() * 10,
      sugar: 3.0 + _random.nextDouble() * 15,
      sodium: 200.0 + _random.nextDouble() * 800,
      highlights: ['Test Recipe'],
    );
  }
  
  static List<String> _generateRecipeTags() {
    final tags = ['test', 'easy', 'quick', 'healthy', 'comfort-food', 'family-friendly'];
    return _selectRandomItems(tags, 2, 4);
  }
  
  static String _generateCuisine() {
    final cuisines = ['Italian', 'Mexican', 'Asian', 'Mediterranean', 'American', 'Test Cuisine'];
    return cuisines[_random.nextInt(cuisines.length)];
  }
  
  static DifficultyLevel _generateDifficulty() {
    return DifficultyLevel.values[_random.nextInt(DifficultyLevel.values.length)];
  }
  
  static String _generatePostTitle() {
    final titles = [
      'Amazing Test Recipe Discovery!',
      'My Latest Test Kitchen Creation',
      'Perfect Test Meal for Beginners',
      'Test Recipe That Changed My Life',
      'Quick Test Dish Everyone Should Try',
    ];
    
    return titles[_random.nextInt(titles.length)];
  }
  
  static String _generatePostContent() {
    final contents = [
      'Just tried this amazing test recipe and had to share! The flavors are incredible.',
      'Been experimenting in my test kitchen and came up with this gem. Hope you enjoy!',
      'This test recipe is perfect for busy weeknights. Quick, easy, and delicious.',
      'Found this test recipe online and made some modifications. Turned out great!',
      'My family loves this test dish. It\'s become our new favorite comfort food.',
    ];
    
    return contents[_random.nextInt(contents.length)];
  }
  
  static List<String> _generatePostImages() {
    final imageCount = _random.nextInt(4); // 0-3 images
    final images = <String>[];
    
    for (int i = 0; i < imageCount; i++) {
      images.add(_generateImageUrl('post'));
    }
    
    return images;
  }
  
  static List<Comment> _generateComments() {
    final commentCount = _random.nextInt(6); // 0-5 comments
    final comments = <Comment>[];
    
    for (int i = 0; i < commentCount; i++) {
      comments.add(Comment(
        id: 'test_comment_${DateTime.now().millisecondsSinceEpoch}_$i',
        postId: 'test_post_${DateTime.now().millisecondsSinceEpoch}',
        authorId: 'test_commenter_$i',
        authorName: 'Test Commenter $i',
        content: _generateCommentContent(),
        createdAt: DateTime.now().subtract(Duration(hours: _random.nextInt(24))),
      ));
    }
    
    return comments;
  }
  
  static String _generateCommentContent() {
    final comments = [
      'This looks amazing! Can\'t wait to try it.',
      'Thanks for sharing this test recipe!',
      'Made this last night and it was delicious.',
      'Great test recipe, very easy to follow.',
      'My kids loved this test dish!',
    ];
    
    return comments[_random.nextInt(comments.length)];
  }
  
  static List<String> _generatePostTags() {
    final tags = ['test-recipe', 'cooking', 'food', 'delicious', 'homemade'];
    return _selectRandomItems(tags, 1, 3);
  }
  
  static InteractionType _generateInteractionType() {
    return InteractionType.values[_random.nextInt(InteractionType.values.length)];
  }
  
  static SubscriptionTier _generateSubscriptionTier() {
    return SubscriptionTier.values[_random.nextInt(SubscriptionTier.values.length)];
  }
  
  static List<String> _generateSubscriptionFeatures(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.premium:
        return ['unlimited_ai_recipes', 'advanced_search', 'recipe_export', 'priority_support'];
      case SubscriptionTier.basic:
        return ['limited_ai_recipes', 'basic_search'];
      default:
        return ['basic_features'];
    }
  }
  
  static List<T> _selectRandomItems<T>(List<T> items, int minCount, int maxCount) {
    final count = minCount + _random.nextInt(maxCount - minCount + 1);
    final shuffled = List<T>.from(items)..shuffle(_random);
    return shuffled.take(count).toList();
  }
}

/// Test data models with metadata

class TestUser extends User {
  final TestUserMetadata testMetadata;
  final bool isPremium;

  TestUser({
    required String id,
    required String email,
    required String name,
    required String profileImageUrl,
    required DateTime createdAt,
    required UserPreferences preferences,
    required this.testMetadata,
    this.isPremium = false,
  }) : super(
          id: id,
          email: email,
          name: name,
          profileImageUrl: profileImageUrl,
          createdAt: createdAt,
          preferences: preferences,
        );
}

class TestRecipe extends Recipe {
  final TestRecipeMetadata testMetadata;

  TestRecipe({
    required String id,
    required String name,
    required String description,
    required String imageUrl,
    required double rating,
    required int durationMinutes,
    required int servings,
    required List<String> ingredients,
    required List<CookingStep> steps,
    required String authorName,
    required String authorId,
    required DateTime createdAt,
    required NutritionalInfo nutritionalInfo,
    required List<String> tags,
    required String cuisine,
    required DifficultyLevel difficulty,
    required RecipeSource source,
    required this.testMetadata,
  }) : super(
          id: id,
          name: name,
          description: description,
          imageUrl: imageUrl,
          rating: rating,
          durationMinutes: durationMinutes,
          servings: servings,
          ingredients: ingredients,
          steps: steps,
          authorName: authorName,
          authorId: authorId,
          createdAt: createdAt,
          nutritionalInfo: nutritionalInfo,
          tags: tags,
          cuisine: cuisine,
          difficulty: difficulty,
          source: source,
        );
}

class TestCommunityPost extends CommunityPost {
  final TestCommunityPostMetadata testMetadata;

  TestCommunityPost({
    required String id,
    required String title,
    required String content,
    required String authorId,
    required String authorName,
    String? recipeId,
    required List<String> imageUrls,
    required DateTime createdAt,
    required int likes,
    required List<Comment> comments,
    required List<String> tags,
    required this.testMetadata,
  }) : super(
          id: id,
          authorId: authorId,
          authorName: authorName,
          recipe: Recipe(
            id: recipeId ?? 'mock_recipe_${DateTime.now().millisecondsSinceEpoch}',
            name: title,
            description: content,
            imageUrl: imageUrls.isNotEmpty ? imageUrls.first : '',
            rating: 4.5,
            durationMinutes: 30,
            servings: 4,
            ingredients: ['Mock ingredient'],
            steps: [CookingStep(stepNumber: 1, instruction: 'Mock step', cookingTime: Duration(minutes: 5))],
            authorName: authorName,
            createdAt: createdAt,
            nutritionalInfo: NutritionalInfo(
              calories: 200,
              protein: 10,
              carbs: 20,
              fat: 5,
              fiber: 3,
              highlights: [],
              sugar: 2,
              sodium: 100,
            ),
            tags: [],
            cuisine: 'International',
            difficulty: DifficultyLevel.easy,
            source: RecipeSource.community,
          ),
          caption: content,
          imageUrls: imageUrls,
          createdAt: createdAt,
          likes: likes,
          commentsList: comments,
        );
}

class TestUserInteraction {
  final String id;
  final String userId;
  final String targetId;
  final InteractionType type;
  final DateTime createdAt;
  final Map<String, dynamic> metadata;

  TestUserInteraction({
    required this.id,
    required this.userId,
    required this.targetId,
    required this.type,
    required this.createdAt,
    required this.metadata,
  });
}

class TestSubscription {
  final String id;
  final String userId;
  final SubscriptionTier tier;
  final SubscriptionStatus status;
  final DateTime startDate;
  final DateTime expiresAt;
  final List<String> features;
  final Map<String, dynamic> testMetadata;

  TestSubscription({
    required this.id,
    required this.userId,
    required this.tier,
    required this.status,
    required this.startDate,
    required this.expiresAt,
    required this.features,
    required this.testMetadata,
  });
}

class TestDataset {
  final List<TestUser> users;
  final List<TestRecipe> recipes;
  final List<TestCommunityPost> posts;
  final List<TestUserInteraction> interactions;
  final List<TestSubscription> subscriptions;
  final TestDatasetMetadata metadata;

  TestDataset({
    required this.users,
    required this.recipes,
    required this.posts,
    required this.interactions,
    required this.subscriptions,
    required this.metadata,
  });
}

/// Metadata classes

class TestUserMetadata {
  final bool createdForTest;
  final String testSuite;
  final DateTime createdAt;

  TestUserMetadata({
    required this.createdForTest,
    required this.testSuite,
    required this.createdAt,
  });
}

class TestRecipeMetadata {
  final bool createdForTest;
  final String testSuite;
  final DateTime createdAt;

  TestRecipeMetadata({
    required this.createdForTest,
    required this.testSuite,
    required this.createdAt,
  });
}

class TestCommunityPostMetadata {
  final bool createdForTest;
  final String testSuite;
  final DateTime createdAt;

  TestCommunityPostMetadata({
    required this.createdForTest,
    required this.testSuite,
    required this.createdAt,
  });
}

class TestDatasetMetadata {
  final DateTime generatedAt;
  final String testSuite;
  final int totalItems;

  TestDatasetMetadata({
    required this.generatedAt,
    required this.testSuite,
    required this.totalItems,
  });
}

/// Enums

enum InteractionType {
  like,
  save,
  share,
  comment,
  view,
}

enum SubscriptionTier {
  free,
  basic,
  premium,
}

enum SubscriptionStatus {
  active,
  expired,
  cancelled,
  pending,
}