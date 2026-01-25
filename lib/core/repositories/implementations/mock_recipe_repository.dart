import '../recipe_repository.dart';
import '../../models/recipe_model.dart';
import '../../../data/dummy_data.dart';

class MockRecipeRepository implements RecipeRepository {
  final List<Recipe> _recipes = List.from(DummyData.recipes);

  @override
  Future<List<Recipe>> getRecipes({
    int? limit,
    int? offset,
    String? category,
    List<String>? tags,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filteredRecipes = List<Recipe>.from(_recipes);
    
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
  }

  @override
  Future<Recipe> getRecipeById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    try {
      return _recipes.firstWhere((recipe) => recipe.id == id);
    } catch (e) {
      throw const RecipeException(
        message: 'Recipe not found',
        code: 'recipe_not_found',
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
    await Future.delayed(const Duration(milliseconds: 400));
    
    final lowerQuery = query.toLowerCase();
    var results = _recipes.where((recipe) {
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
  }

  @override
  Future<Recipe> createRecipe(Recipe recipe) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newRecipe = recipe.copyWith(
      id: 'recipe_${DateTime.now().millisecondsSinceEpoch}',
      createdAt: DateTime.now(),
    );
    
    _recipes.insert(0, newRecipe);
    return newRecipe;
  }

  @override
  Future<Recipe> updateRecipe(Recipe recipe) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    final index = _recipes.indexWhere((r) => r.id == recipe.id);
    if (index == -1) {
      throw const RecipeException(
        message: 'Recipe not found',
        code: 'recipe_not_found',
      );
    }
    
    _recipes[index] = recipe;
    return recipe;
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final index = _recipes.indexWhere((recipe) => recipe.id == id);
    if (index == -1) {
      throw const RecipeException(
        message: 'Recipe not found',
        code: 'recipe_not_found',
      );
    }
    
    _recipes.removeAt(index);
  }

  @override
  Future<List<Recipe>> getFeaturedRecipes() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Return top-rated recipes
    final featured = List<Recipe>.from(_recipes);
    featured.sort((a, b) => b.rating.compareTo(a.rating));
    return featured.take(5).toList();
  }

  @override
  Future<List<Recipe>> getRecipesByAuthor(String authorId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    return _recipes.where((recipe) => recipe.authorId == authorId).toList();
  }

  @override
  Future<List<Recipe>> getRecipesByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _recipes
        .where((recipe) => recipe.cuisine.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<List<Recipe>> getRecipesByTags(List<String> tags) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _recipes.where((recipe) {
      return tags.any((tag) => recipe.tags.contains(tag.toLowerCase()));
    }).toList();
  }

  @override
  Future<Map<String, dynamic>> getRecipeInteractions(String recipeId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Mock interaction data
    return {
      'likes': 42,
      'saves': 18,
      'comments': 7,
      'views': 156,
      'cooks': 23,
      'averageRating': 4.6,
      'isLikedByUser': false,
      'isSavedByUser': false,
      'isCookedByUser': false,
      'userRating': null,
    };
  }

  @override
  Future<List<Recipe>> getRecommendedRecipes(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Mock recommendation logic - return random recipes
    final shuffled = List<Recipe>.from(_recipes);
    shuffled.shuffle();
    return shuffled.take(3).toList();
  }

  @override
  Future<void> incrementRecipeViews(String recipeId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    // Mock implementation - in real app, this would increment view count
  }
}