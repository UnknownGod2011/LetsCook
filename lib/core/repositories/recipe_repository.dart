import '../models/recipe_model.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getRecipes({
    int? limit,
    int? offset,
    String? category,
    List<String>? tags,
  });
  
  Future<Recipe> getRecipeById(String id);
  
  Future<List<Recipe>> searchRecipes({
    required String query,
    List<String>? filters,
    int? limit,
    int? offset,
  });
  
  Future<Recipe> createRecipe(Recipe recipe);
  
  Future<Recipe> updateRecipe(Recipe recipe);
  
  Future<void> deleteRecipe(String id);
  
  Future<List<Recipe>> getFeaturedRecipes();
  
  Future<List<Recipe>> getRecipesByAuthor(String authorId);
  
  Future<List<Recipe>> getRecipesByCategory(String category);
  
  Future<List<Recipe>> getRecipesByTags(List<String> tags);
  
  Future<Map<String, dynamic>> getRecipeInteractions(String recipeId);
  
  Future<List<Recipe>> getRecommendedRecipes(String userId);
  
  Future<void> incrementRecipeViews(String recipeId);
}

class RecipeException implements Exception {
  final String message;
  final String? code;
  
  const RecipeException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'RecipeException: $message';
}