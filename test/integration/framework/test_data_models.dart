/// Test data models for LetsCook integration testing
/// 
/// Provides data models for creating and managing test data during
/// integration testing with real backend services.
library;

import 'dart:math';

/// Test user model for integration testing
class TestUser {
  final String id;
  final String email;
  final String password;
  final String name;
  final SubscriptionStatus subscriptionStatus;
  final DateTime createdAt;
  final bool shouldCleanup;
  
  const TestUser({
    required this.id,
    required this.email,
    required this.password,
    required this.name,
    required this.subscriptionStatus,
    required this.createdAt,
    this.shouldCleanup = true,
  });
  
  /// Create a test user with random data
  factory TestUser.random({
    SubscriptionStatus? subscriptionStatus,
    bool shouldCleanup = true,
  }) {
    final random = Random();
    final userId = 'test_user_${random.nextInt(999999).toString().padLeft(6, '0')}';
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    
    return TestUser(
      id: userId,
      email: 'test_$timestamp@letscook-integration.test',
      password: 'TestPassword123!',
      name: 'Test User $userId',
      subscriptionStatus: subscriptionStatus ?? SubscriptionStatus.free,
      createdAt: DateTime.now(),
      shouldCleanup: shouldCleanup,
    );
  }
  
  /// Create a premium test user
  factory TestUser.premium({bool shouldCleanup = true}) {
    return TestUser.random(
      subscriptionStatus: SubscriptionStatus.premium,
      shouldCleanup: shouldCleanup,
    );
  }
  
  /// Create a free tier test user
  factory TestUser.free({bool shouldCleanup = true}) {
    return TestUser.random(
      subscriptionStatus: SubscriptionStatus.free,
      shouldCleanup: shouldCleanup,
    );
  }
  
  @override
  String toString() => 'TestUser(id: $id, email: $email, status: $subscriptionStatus)';
}

/// Subscription status for test users
enum SubscriptionStatus {
  free,
  premium,
  expired,
}

/// Test recipe model for integration testing
class TestRecipe {
  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final List<CookingStep> steps;
  final String authorId;
  final RecipeSource source;
  final bool shouldCleanup;
  final Map<String, dynamic> metadata;
  
  const TestRecipe({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.authorId,
    required this.source,
    this.shouldCleanup = true,
    this.metadata = const {},
  });
  
  /// Create a test recipe with random data
  factory TestRecipe.random({
    required String authorId,
    RecipeSource? source,
    bool shouldCleanup = true,
  }) {
    final random = Random();
    final recipeId = 'test_recipe_${random.nextInt(999999).toString().padLeft(6, '0')}';
    
    final recipeNames = [
      'Test Vegetarian Pasta',
      'Mock Quinoa Salad',
      'Sample Lentil Curry',
      'Test Veggie Stir Fry',
      'Mock Chickpea Soup',
    ];
    
    final ingredients = [
      '2 cups pasta',
      '1 cup vegetables',
      '2 tbsp olive oil',
      '1 tsp salt',
      '1/2 tsp pepper',
    ];
    
    final steps = [
      CookingStep(
        stepNumber: 1,
        instruction: 'Prepare ingredients',
        duration: Duration(minutes: 5),
      ),
      CookingStep(
        stepNumber: 2,
        instruction: 'Cook according to recipe',
        duration: Duration(minutes: 15),
      ),
      CookingStep(
        stepNumber: 3,
        instruction: 'Serve hot',
        duration: Duration(minutes: 2),
      ),
    ];
    
    return TestRecipe(
      id: recipeId,
      name: recipeNames[random.nextInt(recipeNames.length)],
      description: 'A delicious test recipe for integration testing',
      ingredients: ingredients,
      steps: steps,
      authorId: authorId,
      source: source ?? RecipeSource.community,
      shouldCleanup: shouldCleanup,
      metadata: {
        'created_at': DateTime.now().toIso8601String(),
        'test_recipe': true,
      },
    );
  }
  
  /// Create an AI-generated test recipe
  factory TestRecipe.aiGenerated({
    required String authorId,
    bool shouldCleanup = true,
  }) {
    return TestRecipe.random(
      authorId: authorId,
      source: RecipeSource.ai,
      shouldCleanup: shouldCleanup,
    );
  }
  
  /// Create a community test recipe
  factory TestRecipe.community({
    required String authorId,
    bool shouldCleanup = true,
  }) {
    return TestRecipe.random(
      authorId: authorId,
      source: RecipeSource.community,
      shouldCleanup: shouldCleanup,
    );
  }
  
  @override
  String toString() => 'TestRecipe(id: $id, name: $name, source: $source)';
}

/// Cooking step for recipes
class CookingStep {
  final int stepNumber;
  final String instruction;
  final Duration? duration;
  final String? temperature;
  
  const CookingStep({
    required this.stepNumber,
    required this.instruction,
    this.duration,
    this.temperature,
  });
  
  @override
  String toString() => 'Step $stepNumber: $instruction';
}

/// Source of recipe creation
enum RecipeSource {
  ai,
  community,
  default_,
}

/// Test community post model for integration testing
class TestCommunityPost {
  final String id;
  final String authorId;
  final String title;
  final String content;
  final String? recipeId;
  final List<String> imageUrls;
  final DateTime createdAt;
  final bool shouldCleanup;
  final Map<String, dynamic> metadata;
  
  const TestCommunityPost({
    required this.id,
    required this.authorId,
    required this.title,
    required this.content,
    this.recipeId,
    this.imageUrls = const [],
    required this.createdAt,
    this.shouldCleanup = true,
    this.metadata = const {},
  });
  
  /// Create a test community post with random data
  factory TestCommunityPost.random({
    required String authorId,
    String? recipeId,
    bool shouldCleanup = true,
  }) {
    final random = Random();
    final postId = 'test_post_${random.nextInt(999999).toString().padLeft(6, '0')}';
    
    final titles = [
      'My Amazing Test Recipe',
      'Check out this delicious dish!',
      'Perfect for integration testing',
      'Community recipe sharing test',
      'Vegetarian delight test post',
    ];
    
    final contents = [
      'This is a test post for integration testing. The recipe is amazing!',
      'Sharing my latest creation for testing purposes.',
      'Integration test content with recipe details.',
      'Community post content for validation testing.',
      'Test post with detailed recipe information.',
    ];
    
    return TestCommunityPost(
      id: postId,
      authorId: authorId,
      title: titles[random.nextInt(titles.length)],
      content: contents[random.nextInt(contents.length)],
      recipeId: recipeId,
      createdAt: DateTime.now(),
      shouldCleanup: shouldCleanup,
      metadata: {
        'test_post': true,
        'created_for_testing': true,
      },
    );
  }
  
  @override
  String toString() => 'TestCommunityPost(id: $id, title: $title, author: $authorId)';
}

/// Test interaction model for user interactions
class TestInteraction {
  final String id;
  final String userId;
  final String targetId;
  final InteractionType type;
  final DateTime timestamp;
  final bool shouldCleanup;
  
  const TestInteraction({
    required this.id,
    required this.userId,
    required this.targetId,
    required this.type,
    required this.timestamp,
    this.shouldCleanup = true,
  });
  
  /// Create a test interaction
  factory TestInteraction.create({
    required String userId,
    required String targetId,
    required InteractionType type,
    bool shouldCleanup = true,
  }) {
    final random = Random();
    final interactionId = 'test_interaction_${random.nextInt(999999).toString().padLeft(6, '0')}';
    
    return TestInteraction(
      id: interactionId,
      userId: userId,
      targetId: targetId,
      type: type,
      timestamp: DateTime.now(),
      shouldCleanup: shouldCleanup,
    );
  }
  
  @override
  String toString() => 'TestInteraction(id: $id, type: $type, user: $userId, target: $targetId)';
}

/// Types of user interactions
enum InteractionType {
  like,
  save,
  comment,
  share,
}

/// Test data generator utility
class TestDataGenerator {
  static final Random _random = Random();
  
  /// Generate multiple test users
  static List<TestUser> generateUsers(int count, {SubscriptionStatus? status}) {
    return List.generate(count, (index) => TestUser.random(
      subscriptionStatus: status,
    ));
  }
  
  /// Generate multiple test recipes
  static List<TestRecipe> generateRecipes(int count, {required String authorId}) {
    return List.generate(count, (index) => TestRecipe.random(
      authorId: authorId,
    ));
  }
  
  /// Generate multiple test community posts
  static List<TestCommunityPost> generateCommunityPosts(int count, {required String authorId}) {
    return List.generate(count, (index) => TestCommunityPost.random(
      authorId: authorId,
    ));
  }
  
  /// Generate test interactions
  static List<TestInteraction> generateInteractions(
    int count, {
    required String userId,
    required List<String> targetIds,
  }) {
    final interactions = <TestInteraction>[];
    final interactionTypes = InteractionType.values;
    
    for (int i = 0; i < count; i++) {
      final targetId = targetIds[_random.nextInt(targetIds.length)];
      final type = interactionTypes[_random.nextInt(interactionTypes.length)];
      
      interactions.add(TestInteraction.create(
        userId: userId,
        targetId: targetId,
        type: type,
      ));
    }
    
    return interactions;
  }
  
  /// Generate a complete test scenario with users, recipes, and interactions
  static TestScenario generateCompleteScenario({
    int userCount = 3,
    int recipesPerUser = 2,
    int postsPerUser = 1,
    int interactionsPerUser = 5,
  }) {
    final users = generateUsers(userCount);
    final recipes = <TestRecipe>[];
    final posts = <TestCommunityPost>[];
    final interactions = <TestInteraction>[];
    
    for (final user in users) {
      // Generate recipes for each user
      final userRecipes = generateRecipes(recipesPerUser, authorId: user.id);
      recipes.addAll(userRecipes);
      
      // Generate posts for each user
      final userPosts = generateCommunityPosts(postsPerUser, authorId: user.id);
      posts.addAll(userPosts);
      
      // Generate interactions for each user
      final allTargetIds = [...recipes.map((r) => r.id), ...posts.map((p) => p.id)];
      if (allTargetIds.isNotEmpty) {
        final userInteractions = generateInteractions(
          interactionsPerUser,
          userId: user.id,
          targetIds: allTargetIds,
        );
        interactions.addAll(userInteractions);
      }
    }
    
    return TestScenario(
      users: users,
      recipes: recipes,
      posts: posts,
      interactions: interactions,
    );
  }
}

/// Complete test scenario with all data types
class TestScenario {
  final List<TestUser> users;
  final List<TestRecipe> recipes;
  final List<TestCommunityPost> posts;
  final List<TestInteraction> interactions;
  
  const TestScenario({
    required this.users,
    required this.recipes,
    required this.posts,
    required this.interactions,
  });
  
  @override
  String toString() {
    return 'TestScenario(users: ${users.length}, recipes: ${recipes.length}, '
           'posts: ${posts.length}, interactions: ${interactions.length})';
  }
}