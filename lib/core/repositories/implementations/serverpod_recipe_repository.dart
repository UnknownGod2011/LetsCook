import '../recipe_repository.dart';
import '../../models/recipe_model.dart';
import '../../services/serverpod_client_service.dart';
import '../../../data/dummy_data.dart';
import 'package:letscook_server_client/letscook_server_client.dart' as server;

class ServerpodRecipeRepository implements RecipeRepository {
  final ServerpodClientService _serverpodClient;
  
  // Local cache for offline support
  final List<Recipe> _cachedRecipes = [];
  bool _cacheInitialized = false;
  
  ServerpodRecipeRepository({
    required ServerpodClientService serverpodClient,
  }) : _serverpodClient = serverpodClient;

  @override
  Future<List<Recipe>> getRecipes({
    int? limit,
    int? offset,
    String? category,
    List<String>? tags,
  }) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache with dummy data if not done
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      // For now, we'll use cached data with filtering
      var filteredRecipes = List<Recipe>.from(_cachedRecipes);
      
      // Apply category filter
      if (category != null) {
        filteredRecipes = filteredRecipes
            .where((recipe) => recipe.cuisine.toLowerCase() == category.toLowerCase())
            .toList();
      }
      
      // Apply tags filter
      if (tags != null && tags.isNotEmpty) {
        filteredRecipes = filteredRecipes.where((recipe) {
          return tags.any((tag) => recipe.tags.contains(tag.toLowerCase()));
        }).toList();
      }
      
      // Apply pagination
      final startIndex = offset ?? 0;
      final endIndex = limit != null ? startIndex + limit : filteredRecipes.length;
      
      if (startIndex >= filteredRecipes.length) {
        return [];
      }
      
      return filteredRecipes.sublist(
        startIndex,
        endIndex > filteredRecipes.length ? filteredRecipes.length : endIndex,
      );
    } catch (e) {
      // Fallback to cached data on error
      if (_cacheInitialized) {
        return _cachedRecipes.take(limit ?? _cachedRecipes.length).toList();
      }
      throw RecipeException(
        message: 'Failed to fetch recipes: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<Recipe> getRecipeById(String id) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache if needed
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod endpoint
      // For now, search in cache
      try {
        return _cachedRecipes.firstWhere((recipe) => recipe.id == id);
      } catch (e) {
        throw const RecipeException(
          message: 'Recipe not found',
          code: 'recipe_not_found',
        );
      }
    } catch (e) {
      if (e is RecipeException) {
        rethrow;
      }
      throw RecipeException(
        message: 'Failed to fetch recipe: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<List<Recipe>> searchRecipes({
    required String query,
    List<String>? filters,
    int? limit,
    int? offset,
  }) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache if needed
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod search endpoint
      final lowerQuery = query.toLowerCase();
      var results = _cachedRecipes.where((recipe) {
        return recipe.name.toLowerCase().contains(lowerQuery) ||
               recipe.description.toLowerCase().contains(lowerQuery) ||
               recipe.cuisine.toLowerCase().contains(lowerQuery) ||
               recipe.tags.any((tag) => tag.toLowerCase().contains(lowerQuery)) ||
               recipe.ingredients.any((ingredient) => 
                   ingredient.toLowerCase().contains(lowerQuery));
      }).toList();
      
      // Apply filters
      if (filters != null && filters.isNotEmpty) {
        results = results.where((recipe) {
          return filters.any((filter) => 
              recipe.tags.contains(filter.toLowerCase()) ||
              recipe.cuisine.toLowerCase() == filter.toLowerCase());
        }).toList();
      }
      
      // Apply pagination
      final startIndex = offset ?? 0;
      final endIndex = limit != null ? startIndex + limit : results.length;
      
      if (startIndex >= results.length) {
        return [];
      }
      
      return results.sublist(
        startIndex,
        endIndex > results.length ? results.length : endIndex,
      );
    } catch (e) {
      throw RecipeException(
        message: 'Search failed: ${e.toString()}',
        code: 'search_error',
      );
    }
  }

  @override
  Future<Recipe> createRecipe(Recipe recipe) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod create endpoint
      final newRecipe = recipe.copyWith(
        id: 'serverpod_recipe_${DateTime.now().millisecondsSinceEpoch}',
        createdAt: DateTime.now(),
      );
      
      // Add to cache
      _cachedRecipes.insert(0, newRecipe);
      
      return newRecipe;
    } catch (e) {
      throw RecipeException(
        message: 'Failed to create recipe: ${e.toString()}',
        code: 'create_error',
      );
    }
  }

  @override
  Future<Recipe> updateRecipe(Recipe recipe) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod update endpoint
      final index = _cachedRecipes.indexWhere((r) => r.id == recipe.id);
      if (index == -1) {
        throw const RecipeException(
          message: 'Recipe not found',
          code: 'recipe_not_found',
        );
      }
      
      _cachedRecipes[index] = recipe;
      return recipe;
    } catch (e) {
      if (e is RecipeException) {
        rethrow;
      }
      throw RecipeException(
        message: 'Failed to update recipe: ${e.toString()}',
        code: 'update_error',
      );
    }
  }

  @override
  Future<void> deleteRecipe(String id) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod delete endpoint
      final index = _cachedRecipes.indexWhere((recipe) => recipe.id == id);
      if (index == -1) {
        throw const RecipeException(
          message: 'Recipe not found',
          code: 'recipe_not_found',
        );
      }
      
      _cachedRecipes.removeAt(index);
    } catch (e) {
      if (e is RecipeException) {
        rethrow;
      }
      throw RecipeException(
        message: 'Failed to delete recipe: ${e.toString()}',
        code: 'delete_error',
      );
    }
  }

  @override
  Future<List<Recipe>> getFeaturedRecipes() async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache if needed
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod featured endpoint
      final featured = List<Recipe>.from(_cachedRecipes);
      featured.sort((a, b) => b.rating.compareTo(a.rating));
      return featured.take(5).toList();
    } catch (e) {
      throw RecipeException(
        message: 'Failed to fetch featured recipes: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<List<Recipe>> getRecipesByAuthor(String authorId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache if needed
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod author endpoint
      return _cachedRecipes.where((recipe) => recipe.authorId == authorId).toList();
    } catch (e) {
      throw RecipeException(
        message: 'Failed to fetch recipes by author: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<List<Recipe>> getRecipesByCategory(String category) async {
    return getRecipes(category: category);
  }

  @override
  Future<List<Recipe>> getRecipesByTags(List<String> tags) async {
    return getRecipes(tags: tags);
  }

  @override
  Future<Map<String, dynamic>> getRecipeInteractions(String recipeId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod interactions endpoint
      return {
        'likes': 42 + (recipeId.hashCode % 100),
        'saves': 18 + (recipeId.hashCode % 50),
        'comments': 7 + (recipeId.hashCode % 20),
        'views': 156 + (recipeId.hashCode % 500),
        'cooks': 23 + (recipeId.hashCode % 100),
        'averageRating': 4.0 + ((recipeId.hashCode % 10) / 10.0),
        'isLikedByUser': false,
        'isSavedByUser': false,
        'isCookedByUser': false,
        'userRating': null,
      };
    } catch (e) {
      throw RecipeException(
        message: 'Failed to fetch recipe interactions: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<List<Recipe>> getRecommendedRecipes(String userId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Initialize cache if needed
      if (!_cacheInitialized) {
        _cachedRecipes.addAll(DummyData.recipes);
        _cacheInitialized = true;
      }
      
      // In a real implementation, this would call the Serverpod recommendations endpoint
      final shuffled = List<Recipe>.from(_cachedRecipes);
      shuffled.shuffle();
      return shuffled.take(3).toList();
    } catch (e) {
      throw RecipeException(
        message: 'Failed to fetch recommended recipes: ${e.toString()}',
        code: 'fetch_error',
      );
    }
  }

  @override
  Future<void> incrementRecipeViews(String recipeId) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod increment views endpoint
      // For now, this is a no-op since we don't track views in the cache
    } catch (e) {
      // Silently fail for view increments
    }
  }
  
  // Cache management
  Future<void> clearCache() async {
    _cachedRecipes.clear();
    _cacheInitialized = false;
  }
  
  Future<void> refreshCache() async {
    await clearCache();
    await getRecipes(); // This will reinitialize the cache
  }
}