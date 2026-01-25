import 'package:equatable/equatable.dart';
import '../../models/recipe_model.dart';
import 'recipe_event.dart';

abstract class RecipeState extends Equatable {
  const RecipeState();

  @override
  List<Object?> get props => [];
}

class RecipeInitial extends RecipeState {
  const RecipeInitial();
}

class RecipeLoading extends RecipeState {
  const RecipeLoading();
}

class RecipeLoaded extends RecipeState {
  final List<Recipe> recipes;
  final List<Recipe> filteredRecipes;
  final String? searchQuery;
  final RecipeFilter filter;
  final RecipeSortType sortType;
  final bool hasReachedMax;

  const RecipeLoaded({
    required this.recipes,
    required this.filteredRecipes,
    this.searchQuery,
    this.filter = const RecipeFilter(),
    this.sortType = RecipeSortType.newest,
    this.hasReachedMax = false,
  });

  RecipeLoaded copyWith({
    List<Recipe>? recipes,
    List<Recipe>? filteredRecipes,
    String? searchQuery,
    RecipeFilter? filter,
    RecipeSortType? sortType,
    bool? hasReachedMax,
  }) {
    return RecipeLoaded(
      recipes: recipes ?? this.recipes,
      filteredRecipes: filteredRecipes ?? this.filteredRecipes,
      searchQuery: searchQuery ?? this.searchQuery,
      filter: filter ?? this.filter,
      sortType: sortType ?? this.sortType,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [
        recipes,
        filteredRecipes,
        searchQuery,
        filter,
        sortType,
        hasReachedMax,
      ];
}

class RecipeDetailLoading extends RecipeState {
  const RecipeDetailLoading();
}

class RecipeDetailLoaded extends RecipeState {
  final Recipe recipe;
  final Map<String, dynamic> interactions;

  const RecipeDetailLoaded({
    required this.recipe,
    this.interactions = const {},
  });

  RecipeDetailLoaded copyWith({
    Recipe? recipe,
    Map<String, dynamic>? interactions,
  }) {
    return RecipeDetailLoaded(
      recipe: recipe ?? this.recipe,
      interactions: interactions ?? this.interactions,
    );
  }

  @override
  List<Object?> get props => [recipe, interactions];
}

class RecipeError extends RecipeState {
  final String message;
  final String? errorCode;

  const RecipeError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

class RecipeSearchLoading extends RecipeState {
  final String query;

  const RecipeSearchLoading({required this.query});

  @override
  List<Object?> get props => [query];
}

class RecipeSearchLoaded extends RecipeState {
  final List<Recipe> results;
  final String query;
  final bool hasReachedMax;

  const RecipeSearchLoaded({
    required this.results,
    required this.query,
    this.hasReachedMax = false,
  });

  RecipeSearchLoaded copyWith({
    List<Recipe>? results,
    String? query,
    bool? hasReachedMax,
  }) {
    return RecipeSearchLoaded(
      results: results ?? this.results,
      query: query ?? this.query,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [results, query, hasReachedMax];
}

class RecipeOperationSuccess extends RecipeState {
  final String message;
  final Recipe? recipe;

  const RecipeOperationSuccess({
    required this.message,
    this.recipe,
  });

  @override
  List<Object?> get props => [message, recipe];
}