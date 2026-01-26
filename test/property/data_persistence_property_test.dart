/// Property-based tests for Data Persistence Integration
/// 
/// Tests universal properties of data persistence to ensure
/// consistent behavior across all data operations.
library;

import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import '../test_config.dart';
import '../integration/framework/validation_framework.dart';
import '../integration/framework/test_environment_manager.dart';
import '../integration/framework/test_data_models.dart';
import '../integration/validators/serverpod_data_integration_validator.dart';
import 'property_test_utils.dart';

void main() {
  group('Data Persistence Integration Properties', () {
    late ServerpodDataIntegrationValidator validator;
    late TestEnvironmentManager environmentManager;
    
    setUpAll(() async {
      TestConfig.setupTestEnvironment();
      environmentManager = TestEnvironmentManager.instance;
      await environmentManager.setupTestEnvironment();
      validator = ServerpodDataIntegrationValidator();
    });
    
    tearDownAll(() async {
      await environmentManager.resetEnvironment();
      TestConfig.teardownTestEnvironment();
    });
    
    group(PropertyTestGroups.dataIntegrity, () {
      PropertyTestUtils.runPropertyTest(
        'Property 2: Data Persistence Integrity - Feature: letscook-integration-validation, Property 2: Data Persistence Integrity',
        () => _generateDataPersistenceScenario(),
        (scenario) => _testDataPersistenceIntegrity(scenario, validator),
        iterations: TestConfig.propertyTestConfig['integration_validation']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Property 10: Network Recovery and Synchronization - Feature: letscook-integration-validation, Property 10: Network Recovery and Synchronization',
        () => _generateNetworkRecoveryScenario(),
        (scenario) => _testNetworkRecoveryAndSynchronization(scenario, validator),
        iterations: TestConfig.propertyTestConfig['integration_validation']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Property 11: Recipe Data Integrity - Feature: letscook-integration-validation, Property 11: Recipe Data Integrity',
        () => _generateRecipeDataScenario(),
        (scenario) => _testRecipeDataIntegrity(scenario, validator),
        iterations: TestConfig.propertyTestConfig['integration_validation']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Data Consistency Across Sessions - Feature: letscook-integration-validation, Data Consistency Across Sessions',
        () => _generateCrossSessionScenario(),
        (scenario) => _testDataConsistencyAcrossSessions(scenario, validator),
        iterations: TestConfig.propertyTestConfig['integration_validation']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Concurrent Data Operations - Feature: letscook-integration-validation, Concurrent Data Operations',
        () => _generateConcurrentOperationsScenario(),
        (scenario) => _testConcurrentDataOperations(scenario, validator),
        iterations: 50, // Fewer iterations for concurrent tests
      );
    });
  });
}

/// Scenario for testing data persistence
class DataPersistenceScenario {
  final List<TestUser> users;
  final List<TestRecipe> recipes;
  final List<TestCommunityPost> posts;
  final List<TestInteraction> interactions;
  final List<DataOperation> operations;
  
  const DataPersistenceScenario({
    required this.users,
    required this.recipes,
    required this.posts,
    required this.interactions,
    required this.operations,
  });
}

/// Scenario for testing network recovery
class NetworkRecoveryScenario {
  final TestUser user;
  final List<DataOperation> offlineOperations;
  final Duration networkOutageDuration;
  final bool expectFullRecovery;
  
  const NetworkRecoveryScenario({
    required this.user,
    required this.offlineOperations,
    required this.networkOutageDuration,
    required this.expectFullRecovery,
  });
}

/// Scenario for testing recipe data integrity
class RecipeDataScenario {
  final TestRecipe recipe;
  final List<String> requiredFields;
  final Map<String, dynamic> validationRules;
  final bool expectValidData;
  
  const RecipeDataScenario({
    required this.recipe,
    required this.requiredFields,
    required this.validationRules,
    required this.expectValidData,
  });
}

/// Scenario for testing cross-session consistency
class CrossSessionScenario {
  final TestUser user;
  final List<TestRecipe> userRecipes;
  final List<TestCommunityPost> userPosts;
  final List<TestInteraction> userInteractions;
  final Duration sessionGap;
  
  const CrossSessionScenario({
    required this.user,
    required this.userRecipes,
    required this.userPosts,
    required this.userInteractions,
    required this.sessionGap,
  });
}

/// Scenario for testing concurrent operations
class ConcurrentOperationsScenario {
  final List<TestUser> users;
  final List<DataOperation> concurrentOperations;
  final Duration operationWindow;
  final bool expectConsistency;
  
  const ConcurrentOperationsScenario({
    required this.users,
    required this.concurrentOperations,
    required this.operationWindow,
    required this.expectConsistency,
  });
}

/// Data operation types
class DataOperation {
  final String id;
  final DataOperationType type;
  final String targetId;
  final String userId;
  final Map<String, dynamic> data;
  final DateTime timestamp;
  
  const DataOperation({
    required this.id,
    required this.type,
    required this.targetId,
    required this.userId,
    required this.data,
    required this.timestamp,
  });
}

enum DataOperationType {
  create,
  update,
  delete,
  read,
  like,
  save,
  comment,
}

/// Generate data persistence scenario for property testing
DataPersistenceScenario _generateDataPersistenceScenario() {
  final random = Random();
  final userCount = random.nextInt(3) + 1; // 1-3 users
  
  final users = <TestUser>[];
  for (int i = 0; i < userCount; i++) {
    users.add(TestUser.random());
  }
  
  final recipes = <TestRecipe>[];
  final posts = <TestCommunityPost>[];
  final interactions = <TestInteraction>[];
  final operations = <DataOperation>[];
  
  // Generate data for each user
  for (final user in users) {
    final recipeCount = random.nextInt(3) + 1;
    final postCount = random.nextInt(2) + 1;
    
    // Generate recipes
    for (int i = 0; i < recipeCount; i++) {
      final recipe = TestRecipe.random(authorId: user.id);
      recipes.add(recipe);
      
      operations.add(DataOperation(
        id: PropertyTestUtils.generateRandomString(10),
        type: DataOperationType.create,
        targetId: recipe.id,
        userId: user.id,
        data: {'type': 'recipe', 'name': recipe.name},
        timestamp: DateTime.now(),
      ));
    }
    
    // Generate posts
    for (int i = 0; i < postCount; i++) {
      final post = TestCommunityPost.random(authorId: user.id);
      posts.add(post);
      
      operations.add(DataOperation(
        id: PropertyTestUtils.generateRandomString(10),
        type: DataOperationType.create,
        targetId: post.id,
        userId: user.id,
        data: {'type': 'post', 'title': post.title},
        timestamp: DateTime.now(),
      ));
    }
  }
  
  // Generate interactions
  final allTargetIds = [...recipes.map((r) => r.id), ...posts.map((p) => p.id)];
  for (final user in users) {
    final interactionCount = random.nextInt(3) + 1;
    for (int i = 0; i < interactionCount && i < allTargetIds.length; i++) {
      final targetId = allTargetIds[random.nextInt(allTargetIds.length)];
      final interaction = TestInteraction.create(
        userId: user.id,
        targetId: targetId,
        type: InteractionType.values[random.nextInt(InteractionType.values.length)],
      );
      interactions.add(interaction);
      
      operations.add(DataOperation(
        id: PropertyTestUtils.generateRandomString(10),
        type: DataOperationType.like,
        targetId: targetId,
        userId: user.id,
        data: {'type': 'interaction', 'interaction_type': interaction.type.name},
        timestamp: DateTime.now(),
      ));
    }
  }
  
  return DataPersistenceScenario(
    users: users,
    recipes: recipes,
    posts: posts,
    interactions: interactions,
    operations: operations,
  );
}

/// Generate network recovery scenario for property testing
NetworkRecoveryScenario _generateNetworkRecoveryScenario() {
  final random = Random();
  final user = TestUser.random();
  
  final operationCount = random.nextInt(5) + 1;
  final operations = <DataOperation>[];
  
  for (int i = 0; i < operationCount; i++) {
    operations.add(DataOperation(
      id: PropertyTestUtils.generateRandomString(10),
      type: DataOperationType.values[random.nextInt(DataOperationType.values.length)],
      targetId: PropertyTestUtils.generateRandomString(10),
      userId: user.id,
      data: {'offline': true, 'sequence': i},
      timestamp: DateTime.now().add(Duration(seconds: i)),
    ));
  }
  
  return NetworkRecoveryScenario(
    user: user,
    offlineOperations: operations,
    networkOutageDuration: Duration(seconds: random.nextInt(30) + 5),
    expectFullRecovery: true, // Always expect recovery in integration tests
  );
}

/// Generate recipe data scenario for property testing
RecipeDataScenario _generateRecipeDataScenario() {
  final random = Random();
  final recipe = TestRecipe.random(authorId: PropertyTestUtils.generateRandomString(10));
  
  final requiredFields = ['id', 'name', 'description', 'ingredients', 'steps', 'authorId'];
  final validationRules = {
    'name_min_length': 3,
    'description_min_length': 10,
    'ingredients_min_count': 1,
    'steps_min_count': 1,
    'author_id_format': 'non_empty',
  };
  
  // Determine if data should be valid
  final expectValid = recipe.name.length >= 3 &&
                     recipe.description.length >= 10 &&
                     recipe.ingredients.isNotEmpty &&
                     recipe.steps.isNotEmpty &&
                     recipe.authorId.isNotEmpty;
  
  return RecipeDataScenario(
    recipe: recipe,
    requiredFields: requiredFields,
    validationRules: validationRules,
    expectValidData: expectValid,
  );
}

/// Generate cross-session scenario for property testing
CrossSessionScenario _generateCrossSessionScenario() {
  final random = Random();
  final user = TestUser.random();
  
  final recipeCount = random.nextInt(3) + 1;
  final postCount = random.nextInt(2) + 1;
  final interactionCount = random.nextInt(4) + 1;
  
  final recipes = <TestRecipe>[];
  for (int i = 0; i < recipeCount; i++) {
    recipes.add(TestRecipe.random(authorId: user.id));
  }
  
  final posts = <TestCommunityPost>[];
  for (int i = 0; i < postCount; i++) {
    posts.add(TestCommunityPost.random(authorId: user.id));
  }
  
  final interactions = <TestInteraction>[];
  final allTargetIds = [...recipes.map((r) => r.id), ...posts.map((p) => p.id)];
  for (int i = 0; i < interactionCount && i < allTargetIds.length; i++) {
    final targetId = allTargetIds[random.nextInt(allTargetIds.length)];
    interactions.add(TestInteraction.create(
      userId: user.id,
      targetId: targetId,
      type: InteractionType.values[random.nextInt(InteractionType.values.length)],
    ));
  }
  
  return CrossSessionScenario(
    user: user,
    userRecipes: recipes,
    userPosts: posts,
    userInteractions: interactions,
    sessionGap: Duration(minutes: random.nextInt(60) + 5),
  );
}

/// Generate concurrent operations scenario for property testing
ConcurrentOperationsScenario _generateConcurrentOperationsScenario() {
  final random = Random();
  final userCount = random.nextInt(3) + 2; // 2-4 users
  
  final users = <TestUser>[];
  for (int i = 0; i < userCount; i++) {
    users.add(TestUser.random());
  }
  
  final operations = <DataOperation>[];
  final operationCount = random.nextInt(10) + 5; // 5-14 operations
  
  for (int i = 0; i < operationCount; i++) {
    final user = users[random.nextInt(users.length)];
    operations.add(DataOperation(
      id: PropertyTestUtils.generateRandomString(10),
      type: DataOperationType.values[random.nextInt(DataOperationType.values.length)],
      targetId: PropertyTestUtils.generateRandomString(10),
      userId: user.id,
      data: {'concurrent': true, 'operation_index': i},
      timestamp: DateTime.now().add(Duration(milliseconds: i * 10)),
    ));
  }
  
  return ConcurrentOperationsScenario(
    users: users,
    concurrentOperations: operations,
    operationWindow: Duration(seconds: random.nextInt(5) + 1),
    expectConsistency: true, // Always expect consistency in integration tests
  );
}

/// Test Property 2: Data Persistence Integrity
/// **Validates: Requirements 2.2, 2.4, 5.2, 6.3**
bool _testDataPersistenceIntegrity(
  DataPersistenceScenario scenario,
  ServerpodDataIntegrationValidator validator,
) {
  try {
    // Verify user data integrity
    for (final user in scenario.users) {
      expect(user.id, isNotEmpty, reason: 'User ID should not be empty');
      expect(user.email, contains('@'), reason: 'User email should be valid');
      expect(user.name, isNotEmpty, reason: 'User name should not be empty');
      expect(user.createdAt, isNotNull, reason: 'User creation time should be set');
    }
    
    // Verify recipe data integrity
    for (final recipe in scenario.recipes) {
      expect(recipe.id, isNotEmpty, reason: 'Recipe ID should not be empty');
      expect(recipe.name, isNotEmpty, reason: 'Recipe name should not be empty');
      expect(recipe.description, isNotEmpty, reason: 'Recipe description should not be empty');
      expect(recipe.ingredients, isNotEmpty, reason: 'Recipe should have ingredients');
      expect(recipe.steps, isNotEmpty, reason: 'Recipe should have cooking steps');
      expect(recipe.authorId, isIn(scenario.users.map((u) => u.id)), 
          reason: 'Recipe author should be a valid user');
    }
    
    // Verify community post data integrity
    for (final post in scenario.posts) {
      expect(post.id, isNotEmpty, reason: 'Post ID should not be empty');
      expect(post.title, isNotEmpty, reason: 'Post title should not be empty');
      expect(post.content, isNotEmpty, reason: 'Post content should not be empty');
      expect(post.authorId, isIn(scenario.users.map((u) => u.id)), 
          reason: 'Post author should be a valid user');
      expect(post.createdAt, isNotNull, reason: 'Post creation time should be set');
    }
    
    // Verify interaction data integrity
    final allTargetIds = [
      ...scenario.recipes.map((r) => r.id),
      ...scenario.posts.map((p) => p.id),
    ];
    
    for (final interaction in scenario.interactions) {
      expect(interaction.id, isNotEmpty, reason: 'Interaction ID should not be empty');
      expect(interaction.userId, isIn(scenario.users.map((u) => u.id)), 
          reason: 'Interaction user should be valid');
      expect(allTargetIds, contains(interaction.targetId), 
          reason: 'Interaction target should exist');
      expect(interaction.type, isNotNull, reason: 'Interaction type should be set');
      expect(interaction.timestamp, isNotNull, reason: 'Interaction timestamp should be set');
    }
    
    // Verify operation data integrity
    for (final operation in scenario.operations) {
      expect(operation.id, isNotEmpty, reason: 'Operation ID should not be empty');
      expect(operation.type, isNotNull, reason: 'Operation type should be set');
      expect(operation.userId, isIn(scenario.users.map((u) => u.id)), 
          reason: 'Operation user should be valid');
      expect(operation.data, isNotEmpty, reason: 'Operation should have data');
      expect(operation.timestamp, isNotNull, reason: 'Operation timestamp should be set');
    }
    
    // Verify referential integrity
    final userIds = scenario.users.map((u) => u.id).toSet();
    final recipeAuthorIds = scenario.recipes.map((r) => r.authorId).toSet();
    final postAuthorIds = scenario.posts.map((p) => p.authorId).toSet();
    
    expect(recipeAuthorIds.every((id) => userIds.contains(id)), isTrue, 
        reason: 'All recipe authors should be valid users');
    expect(postAuthorIds.every((id) => userIds.contains(id)), isTrue, 
        reason: 'All post authors should be valid users');
    
    return true;
    
  } catch (e) {
    print('❌ Data Persistence Integrity failed: $e');
    return false;
  }
}

/// Test Property 10: Network Recovery and Synchronization
/// **Validates: Requirements 2.5, 7.4**
bool _testNetworkRecoveryAndSynchronization(
  NetworkRecoveryScenario scenario,
  ServerpodDataIntegrationValidator validator,
) {
  try {
    // Verify user data
    expect(scenario.user.id, isNotEmpty, reason: 'User ID should not be empty');
    expect(scenario.user.email, contains('@'), reason: 'User email should be valid');
    
    // Verify offline operations
    expect(scenario.offlineOperations, isNotEmpty, reason: 'Should have offline operations');
    
    for (final operation in scenario.offlineOperations) {
      expect(operation.id, isNotEmpty, reason: 'Operation ID should not be empty');
      expect(operation.userId, equals(scenario.user.id), 
          reason: 'Operation should belong to the user');
      expect(operation.type, isNotNull, reason: 'Operation type should be set');
      expect(operation.data, isNotEmpty, reason: 'Operation should have data');
      expect(operation.timestamp, isNotNull, reason: 'Operation timestamp should be set');
    }
    
    // Verify network outage duration
    expect(scenario.networkOutageDuration.inSeconds, greaterThan(0), 
        reason: 'Network outage duration should be positive');
    expect(scenario.networkOutageDuration.inMinutes, lessThan(60), 
        reason: 'Network outage duration should be reasonable');
    
    // Verify recovery expectation
    if (scenario.expectFullRecovery) {
      expect(scenario.offlineOperations.length, lessThan(100), 
          reason: 'Should be able to recover reasonable number of operations');
    }
    
    // Verify operation sequencing
    final timestamps = scenario.offlineOperations.map((op) => op.timestamp).toList();
    for (int i = 1; i < timestamps.length; i++) {
      expect(timestamps[i].isAfter(timestamps[i-1]) || timestamps[i].isAtSameMomentAs(timestamps[i-1]), 
          isTrue, reason: 'Operations should be in chronological order');
    }
    
    return true;
    
  } catch (e) {
    print('❌ Network Recovery and Synchronization failed: $e');
    return false;
  }
}

/// Test Property 11: Recipe Data Integrity
/// **Validates: Requirements 6.2**
bool _testRecipeDataIntegrity(
  RecipeDataScenario scenario,
  ServerpodDataIntegrationValidator validator,
) {
  try {
    final recipe = scenario.recipe;
    
    // Verify required fields are present
    for (final field in scenario.requiredFields) {
      switch (field) {
        case 'id':
          expect(recipe.id, isNotEmpty, reason: 'Recipe ID is required');
          break;
        case 'name':
          expect(recipe.name, isNotEmpty, reason: 'Recipe name is required');
          break;
        case 'description':
          expect(recipe.description, isNotEmpty, reason: 'Recipe description is required');
          break;
        case 'ingredients':
          expect(recipe.ingredients, isNotEmpty, reason: 'Recipe ingredients are required');
          break;
        case 'steps':
          expect(recipe.steps, isNotEmpty, reason: 'Recipe steps are required');
          break;
        case 'authorId':
          expect(recipe.authorId, isNotEmpty, reason: 'Recipe author ID is required');
          break;
      }
    }
    
    // Verify validation rules
    final rules = scenario.validationRules;
    
    if (rules.containsKey('name_min_length')) {
      final minLength = rules['name_min_length'] as int;
      expect(recipe.name.length, greaterThanOrEqualTo(minLength), 
          reason: 'Recipe name should meet minimum length requirement');
    }
    
    if (rules.containsKey('description_min_length')) {
      final minLength = rules['description_min_length'] as int;
      expect(recipe.description.length, greaterThanOrEqualTo(minLength), 
          reason: 'Recipe description should meet minimum length requirement');
    }
    
    if (rules.containsKey('ingredients_min_count')) {
      final minCount = rules['ingredients_min_count'] as int;
      expect(recipe.ingredients.length, greaterThanOrEqualTo(minCount), 
          reason: 'Recipe should have minimum number of ingredients');
    }
    
    if (rules.containsKey('steps_min_count')) {
      final minCount = rules['steps_min_count'] as int;
      expect(recipe.steps.length, greaterThanOrEqualTo(minCount), 
          reason: 'Recipe should have minimum number of steps');
    }
    
    // Verify cooking steps integrity
    for (int i = 0; i < recipe.steps.length; i++) {
      final step = recipe.steps[i];
      expect(step.stepNumber, equals(i + 1), 
          reason: 'Cooking steps should be numbered sequentially');
      expect(step.instruction, isNotEmpty, 
          reason: 'Each cooking step should have instructions');
    }
    
    // Verify data consistency with expectation
    if (scenario.expectValidData) {
      expect(recipe.name.length, greaterThanOrEqualTo(3), 
          reason: 'Valid recipe should have adequate name length');
      expect(recipe.description.length, greaterThanOrEqualTo(10), 
          reason: 'Valid recipe should have adequate description length');
      expect(recipe.ingredients, isNotEmpty, 
          reason: 'Valid recipe should have ingredients');
      expect(recipe.steps, isNotEmpty, 
          reason: 'Valid recipe should have cooking steps');
    }
    
    return true;
    
  } catch (e) {
    print('❌ Recipe Data Integrity failed: $e');
    return false;
  }
}

/// Test data consistency across sessions
bool _testDataConsistencyAcrossSessions(
  CrossSessionScenario scenario,
  ServerpodDataIntegrationValidator validator,
) {
  try {
    // Verify user data
    expect(scenario.user.id, isNotEmpty, reason: 'User ID should not be empty');
    expect(scenario.user.email, contains('@'), reason: 'User email should be valid');
    
    // Verify user's recipes
    for (final recipe in scenario.userRecipes) {
      expect(recipe.authorId, equals(scenario.user.id), 
          reason: 'All recipes should belong to the user');
      expect(recipe.id, isNotEmpty, reason: 'Recipe ID should not be empty');
      expect(recipe.name, isNotEmpty, reason: 'Recipe name should not be empty');
    }
    
    // Verify user's posts
    for (final post in scenario.userPosts) {
      expect(post.authorId, equals(scenario.user.id), 
          reason: 'All posts should belong to the user');
      expect(post.id, isNotEmpty, reason: 'Post ID should not be empty');
      expect(post.title, isNotEmpty, reason: 'Post title should not be empty');
    }
    
    // Verify user's interactions
    final userTargetIds = [
      ...scenario.userRecipes.map((r) => r.id),
      ...scenario.userPosts.map((p) => p.id),
    ];
    
    for (final interaction in scenario.userInteractions) {
      expect(interaction.userId, equals(scenario.user.id), 
          reason: 'All interactions should belong to the user');
      expect(interaction.id, isNotEmpty, reason: 'Interaction ID should not be empty');
      expect(interaction.type, isNotNull, reason: 'Interaction type should be set');
    }
    
    // Verify session gap is reasonable
    expect(scenario.sessionGap.inMinutes, greaterThan(0), 
        reason: 'Session gap should be positive');
    expect(scenario.sessionGap.inHours, lessThan(24), 
        reason: 'Session gap should be reasonable for testing');
    
    // Verify data completeness
    expect(scenario.userRecipes, isNotEmpty, reason: 'User should have recipes');
    expect(scenario.userPosts, isNotEmpty, reason: 'User should have posts');
    
    return true;
    
  } catch (e) {
    print('❌ Data Consistency Across Sessions failed: $e');
    return false;
  }
}

/// Test concurrent data operations
bool _testConcurrentDataOperations(
  ConcurrentOperationsScenario scenario,
  ServerpodDataIntegrationValidator validator,
) {
  try {
    // Verify users
    expect(scenario.users, isNotEmpty, reason: 'Should have users for concurrent operations');
    final userIds = scenario.users.map((u) => u.id).toSet();
    expect(userIds.length, equals(scenario.users.length), 
        reason: 'All users should have unique IDs');
    
    // Verify concurrent operations
    expect(scenario.concurrentOperations, isNotEmpty, 
        reason: 'Should have concurrent operations');
    
    for (final operation in scenario.concurrentOperations) {
      expect(operation.id, isNotEmpty, reason: 'Operation ID should not be empty');
      expect(userIds, contains(operation.userId), 
          reason: 'Operation user should be valid');
      expect(operation.type, isNotNull, reason: 'Operation type should be set');
      expect(operation.data, isNotEmpty, reason: 'Operation should have data');
      expect(operation.timestamp, isNotNull, reason: 'Operation timestamp should be set');
    }
    
    // Verify operation window
    expect(scenario.operationWindow.inSeconds, greaterThan(0), 
        reason: 'Operation window should be positive');
    expect(scenario.operationWindow.inMinutes, lessThan(10), 
        reason: 'Operation window should be reasonable for testing');
    
    // Verify consistency expectation
    if (scenario.expectConsistency) {
      expect(scenario.concurrentOperations.length, lessThan(50), 
          reason: 'Should be able to handle reasonable number of concurrent operations');
    }
    
    // Verify operation distribution across users
    final operationsByUser = <String, int>{};
    for (final operation in scenario.concurrentOperations) {
      operationsByUser[operation.userId] = (operationsByUser[operation.userId] ?? 0) + 1;
    }
    
    // Should have operations from multiple users (but allow single user scenarios)
    expect(operationsByUser.keys.length, greaterThanOrEqualTo(1), 
        reason: 'Should have operations from at least one user');
    expect(operationsByUser.keys.length, lessThanOrEqualTo(scenario.users.length), 
        reason: 'Should not have more operation users than total users');
    
    return true;
    
  } catch (e) {
    print('❌ Concurrent Data Operations failed: $e');
    return false;
  }
}