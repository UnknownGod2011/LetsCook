import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/repositories/implementations/serverpod_authentication_repository.dart';
import 'package:letscook/core/repositories/implementations/serverpod_recipe_repository.dart';
import 'package:letscook/core/repositories/implementations/serverpod_user_interaction_repository.dart';
import 'package:letscook/core/services/serverpod_client_service.dart';
import 'package:letscook/core/services/storage_service.dart';
import 'package:letscook/core/models/recipe_model.dart';
import 'package:letscook/core/models/user_interaction_model.dart';
import 'property_test_utils.dart';

// Mock Serverpod client service for testing
class MockServerpodClientService extends ServerpodClientService {
  bool _isInitialized = false;
  String? _authToken;
  
  MockServerpodClientService() : super._internal();
  
  static MockServerpodClientService? _mockInstance;
  static MockServerpodClientService get mockInstance => _mockInstance ??= MockServerpodClientService();
  
  MockServerpodClientService._internal() : super._();
  
  @override
  bool get isInitialized => _isInitialized;
  
  @override
  bool get isConnected => _isInitialized;
  
  @override
  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _isInitialized = true;
  }
  
  @override
  Future<void> dispose() async {
    _isInitialized = false;
    _authToken = null;
  }
  
  @override
  Future<void> setAuthToken(String token) async {
    _authToken = token;
  }
  
  @override
  Future<void> clearAuthToken() async {
    _authToken = null;
  }
  
  @override
  Future<String?> getAuthToken() async {
    return _authToken;
  }
  
  @override
  Future<void> reconnect() async {
    await dispose();
    await init();
  }
}

// Mock storage service for testing
class MockStorageService implements StorageService {
  final Map<String, String> _storage = {};

  @override
  Future<void> init() async {}

  @override
  Future<void> saveAuthToken(String token) async => _storage['auth_token'] = token;
  @override
  Future<String?> getAuthToken() async => _storage['auth_token'];
  @override
  Future<void> clearAuthToken() async => _storage.remove('auth_token');

  @override
  Future<void> saveUserId(String userId) async => _storage['user_id'] = userId;
  @override
  Future<String?> getUserId() async => _storage['user_id'];
  @override
  Future<void> clearUserId() async => _storage.remove('user_id');

  @override
  Future<void> saveUserPreferences(Map<String, dynamic> preferences) async =>
      _storage['user_preferences'] = preferences.toString();
  @override
  Future<Map<String, dynamic>?> getUserPreferences() async {
    final prefs = _storage['user_preferences'];
    return prefs != null ? {'data': prefs} : null;
  }
  @override
  Future<void> clearUserPreferences() async => _storage.remove('user_preferences');

  @override
  Future<void> cacheData(String key, Map<String, dynamic> data) async =>
      _storage['cache_$key'] = data.toString();
  @override
  Future<Map<String, dynamic>?> getCachedData(String key) async {
    final data = _storage['cache_$key'];
    return data != null ? {'data': data} : null;
  }
  @override
  Future<void> clearCache() async =>
      _storage.removeWhere((key, value) => key.startsWith('cache_'));

  @override
  Future<void> saveSetting(String key, dynamic value) async =>
      _storage['setting_$key'] = value.toString();
  @override
  Future<T?> getSetting<T>(String key) async {
    final value = _storage['setting_$key'];
    if (value != null && T == String) return value as T;
    return null;
  }
  @override
  Future<void> clearSettings() async =>
      _storage.removeWhere((key, value) => key.startsWith('setting_'));

  @override
  Future<void> clearAll() async => _storage.clear();
}

void main() {
  group('Backend Integration Property Tests', () {
    late MockServerpodClientService serverpodClient;
    late MockStorageService storageService;

    setUp(() {
      serverpodClient = MockServerpodClientService();
      storageService = MockStorageService();
    });

    tearDown(() async {
      await serverpodClient.dispose();
    });

    /// **Property 21: Backend Authentication Management**
    /// *For any* authentication operation, backend should handle it consistently
    /// **Validates: Requirements 8.1, 8.2, 8.3, 8.4**
    test('Feature: letscook-restoration, Property 21: Backend Authentication Management - backend should handle authentication consistently', () async {
      const testIterations = 8;
      
      for (int i = 0; i < testIterations; i++) {
        final authRepository = ServerpodAuthenticationRepository(
          serverpodClient: serverpodClient,
          storageService: storageService,
        );
        
        try {
          // Generate random valid credentials
          final email = 'test${i + 1}@example.com';
          final password = 'password${PropertyTestUtils.generateRandomString(6)}';
          
          // Property: Backend authentication should work consistently
          
          // Test 1: Authentication should initialize backend connection
          expect(serverpodClient.isInitialized, isFalse,
              reason: 'Serverpod client should not be initialized initially (iteration ${i + 1})');
          
          // Test 2: Sign in should initialize and authenticate
          final result = await authRepository.signIn(email: email, password: password);
          
          expect(serverpodClient.isInitialized, isTrue,
              reason: 'Serverpod client should be initialized after sign in (iteration ${i + 1})');
          expect(result.user.email, equals(email),
              reason: 'User email should match sign in email (iteration ${i + 1})');
          expect(result.token, isNotEmpty,
              reason: 'Authentication token should not be empty (iteration ${i + 1})');
          expect(result.token, startsWith('serverpod_jwt_token_'),
              reason: 'Token should have Serverpod format (iteration ${i + 1})');
          
          // Test 3: Backend should store authentication state
          final storedToken = await serverpodClient.getAuthToken();
          expect(storedToken, equals(result.token),
              reason: 'Backend should store authentication token (iteration ${i + 1})');
          
          final persistedToken = await storageService.getAuthToken();
          expect(persistedToken, equals(result.token),
              reason: 'Storage should persist authentication token (iteration ${i + 1})');
          
          // Test 4: Authentication state should be retrievable
          final currentUser = await authRepository.getCurrentUser();
          expect(currentUser, isNotNull,
              reason: 'Current user should be retrievable after authentication (iteration ${i + 1})');
          expect(currentUser!.email, equals(email),
              reason: 'Retrieved user should match authenticated user (iteration ${i + 1})');
          
          // Test 5: Sign out should clear backend state
          await authRepository.signOut();
          
          final clearedToken = await serverpodClient.getAuthToken();
          expect(clearedToken, isNull,
              reason: 'Backend token should be cleared after sign out (iteration ${i + 1})');
          
          final clearedStorageToken = await storageService.getAuthToken();
          expect(clearedStorageToken, isNull,
              reason: 'Storage token should be cleared after sign out (iteration ${i + 1})');
          
          final clearedUser = await authRepository.getCurrentUser();
          expect(clearedUser, isNull,
              reason: 'Current user should be null after sign out (iteration ${i + 1})');
          
        } finally {
          authRepository.dispose();
        }
      }
    });

    /// **Property 22: Backend Data Operations**
    /// *For any* data operation, backend should handle it consistently with proper caching
    /// **Validates: Requirements 8.1, 8.2, 8.3, 8.4**
    test('Feature: letscook-restoration, Property 22: Backend Data Operations - backend should handle data operations consistently', () async {
      const testIterations = 6;
      
      for (int i = 0; i < testIterations; i++) {
        final recipeRepository = ServerpodRecipeRepository(
          serverpodClient: serverpodClient,
        );
        final userInteractionRepository = ServerpodUserInteractionRepository(
          serverpodClient: serverpodClient,
        );
        
        try {
          // Property: Backend data operations should work consistently with caching
          
          // Test 1: Recipe operations should initialize backend
          expect(serverpodClient.isInitialized, isFalse,
              reason: 'Backend should not be initialized initially (iteration ${i + 1})');
          
          final recipes = await recipeRepository.getRecipes(limit: 5);
          
          expect(serverpodClient.isInitialized, isTrue,
              reason: 'Backend should be initialized after data operation (iteration ${i + 1})');
          expect(recipes, isNotEmpty,
              reason: 'Backend should return recipe data (iteration ${i + 1})');
          expect(recipes.length, lessThanOrEqualTo(5),
              reason: 'Backend should respect limit parameter (iteration ${i + 1})');
          
          // Test 2: Recipe creation should work through backend
          final newRecipe = Recipe(
            id: 'temp-id',
            name: 'Backend Test Recipe ${i + 1}',
            description: 'Testing backend recipe creation',
            imageUrl: 'https://example.com/test-recipe.jpg',
            ingredients: ['Test ingredient 1', 'Test ingredient 2'],
            steps: [
              const CookingStep(
                stepNumber: 1,
                instruction: 'Test cooking step',
                cookingTime: Duration(minutes: 10),
              ),
            ],
            nutritionalInfo: const NutritionalInfo(
              calories: 300,
              protein: 15.0,
              carbs: 40.0,
              fat: 10.0,
              fiber: 5.0,
              highlights: ['Test'],
            ),
            cuisine: 'Test Cuisine',
            difficulty: DifficultyLevel.easy,
            durationMinutes: 30,
            servings: 4,
            tags: ['test', 'backend'],
            rating: 0.0,
            createdAt: DateTime.now(),
            source: RecipeSource.community,
            authorName: 'Backend Tester',
          );
          
          final createdRecipe = await recipeRepository.createRecipe(newRecipe);
          
          expect(createdRecipe.id, startsWith('serverpod_recipe_'),
              reason: 'Backend should assign proper ID format (iteration ${i + 1})');
          expect(createdRecipe.name, equals(newRecipe.name),
              reason: 'Backend should preserve recipe data (iteration ${i + 1})');
          
          // Test 3: Recipe retrieval should work with backend ID
          final retrievedRecipe = await recipeRepository.getRecipeById(createdRecipe.id);
          
          expect(retrievedRecipe.id, equals(createdRecipe.id),
              reason: 'Backend should retrieve recipe by ID (iteration ${i + 1})');
          expect(retrievedRecipe.name, equals(createdRecipe.name),
              reason: 'Retrieved recipe should match created recipe (iteration ${i + 1})');
          
          // Test 4: User interactions should work through backend
          final userId = 'backend_test_user_${i + 1}';
          final interaction = UserInteraction(
            id: 'backend_interaction_${i + 1}',
            userId: userId,
            targetId: createdRecipe.id,
            type: InteractionType.like,
            createdAt: DateTime.now(),
            metadata: {'targetType': 'recipe'},
          );
          
          await userInteractionRepository.addInteraction(interaction);
          
          // Test 5: Interaction summary should reflect backend changes
          final summary = await userInteractionRepository.getInteractionSummary(createdRecipe.id);
          
          expect(summary.targetId, equals(createdRecipe.id),
              reason: 'Backend should return correct interaction summary (iteration ${i + 1})');
          expect(summary.likes, greaterThan(0),
              reason: 'Backend should track interaction counts (iteration ${i + 1})');
          
          // Test 6: User interaction history should work through backend
          final userInteractions = await userInteractionRepository.getUserInteractions(
            userId: userId,
            limit: 10,
          );
          
          expect(userInteractions, isNotEmpty,
              reason: 'Backend should return user interaction history (iteration ${i + 1})');
          expect(userInteractions.any((i) => i.targetId == createdRecipe.id), isTrue,
              reason: 'Backend should include recent interactions (iteration ${i + 1})');
          
        } finally {
          // Clean up for next iteration
          await serverpodClient.dispose();
        }
      }
    });

    test('Backend should handle connection failures gracefully', () async {
      const testIterations = 4;
      
      for (int i = 0; i < testIterations; i++) {
        final authRepository = ServerpodAuthenticationRepository(
          serverpodClient: serverpodClient,
          storageService: storageService,
        );
        
        try {
          // Test connection recovery
          expect(serverpodClient.isConnected, isFalse,
              reason: 'Should not be connected initially (iteration ${i + 1})');
          
          // Initialize connection
          await serverpodClient.init();
          expect(serverpodClient.isConnected, isTrue,
              reason: 'Should be connected after init (iteration ${i + 1})');
          
          // Simulate connection loss
          await serverpodClient.dispose();
          expect(serverpodClient.isConnected, isFalse,
              reason: 'Should not be connected after dispose (iteration ${i + 1})');
          
          // Test reconnection
          await serverpodClient.reconnect();
          expect(serverpodClient.isConnected, isTrue,
              reason: 'Should be connected after reconnect (iteration ${i + 1})');
          
          // Verify operations work after reconnection
          final result = await authRepository.signIn(
            email: 'reconnect${i + 1}@example.com',
            password: 'password123',
          );
          
          expect(result.user, isNotNull,
              reason: 'Authentication should work after reconnection (iteration ${i + 1})');
          expect(result.token, isNotEmpty,
              reason: 'Token should be provided after reconnection (iteration ${i + 1})');
          
        } finally {
          authRepository.dispose();
        }
      }
    });

    test('Backend should handle offline scenarios with caching', () async {
      const testIterations = 3;
      
      for (int i = 0; i < testIterations; i++) {
        final recipeRepository = ServerpodRecipeRepository(
          serverpodClient: serverpodClient,
        );
        
        try {
          // Load initial data (this will populate cache)
          await serverpodClient.init();
          final initialRecipes = await recipeRepository.getRecipes(limit: 5);
          
          expect(initialRecipes, isNotEmpty,
              reason: 'Should load initial data (iteration ${i + 1})');
          
          // Simulate offline by disposing connection
          await serverpodClient.dispose();
          
          // Operations should still work with cached data
          final cachedRecipes = await recipeRepository.getRecipes(limit: 3);
          
          expect(cachedRecipes, isNotEmpty,
              reason: 'Should return cached data when offline (iteration ${i + 1})');
          expect(cachedRecipes.length, lessThanOrEqualTo(3),
              reason: 'Should respect limit even with cached data (iteration ${i + 1})');
          
          // Search should work with cached data
          final searchResults = await recipeRepository.searchRecipes(
            query: 'pasta',
            limit: 2,
          );
          
          expect(searchResults, isA<List<Recipe>>(),
              reason: 'Search should work with cached data (iteration ${i + 1})');
          
        } finally {
          await serverpodClient.dispose();
        }
      }
    });

    test('Backend should handle concurrent operations correctly', () async {
      const testIterations = 3;
      
      for (int i = 0; i < testIterations; i++) {
        final userInteractionRepository = ServerpodUserInteractionRepository(
          serverpodClient: serverpodClient,
        );
        
        try {
          await serverpodClient.init();
          
          final userId = 'concurrent_user_${i + 1}';
          final targetIds = List.generate(3, (index) => 'target_${i + 1}_${index}');
          
          // Perform concurrent interactions
          final futures = targetIds.map((targetId) async {
            final interaction = UserInteraction(
              id: 'concurrent_${targetId}_${DateTime.now().millisecondsSinceEpoch}',
              userId: userId,
              targetId: targetId,
              type: InteractionType.like,
              createdAt: DateTime.now(),
              metadata: {'targetType': 'recipe'},
            );
            
            await userInteractionRepository.addInteraction(interaction);
            return userInteractionRepository.getInteractionSummary(targetId);
          }).toList();
          
          final summaries = await Future.wait(futures);
          
          expect(summaries.length, equals(targetIds.length),
              reason: 'All concurrent operations should complete (iteration ${i + 1})');
          
          for (int j = 0; j < summaries.length; j++) {
            expect(summaries[j].targetId, equals(targetIds[j]),
                reason: 'Summary should match target ID (iteration ${i + 1}, summary ${j + 1})');
            expect(summaries[j].likes, greaterThan(0),
                reason: 'Summary should reflect interactions (iteration ${i + 1}, summary ${j + 1})');
          }
          
        } finally {
          await serverpodClient.dispose();
        }
      }
    });
  });
}