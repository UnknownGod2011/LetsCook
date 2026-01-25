import 'package:equatable/equatable.dart';
import '../../models/recipe_model.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();

  @override
  List<Object?> get props => [];
}

class RecipeLoadRequested extends RecipeEvent {
  final bool refresh;

  const RecipeLoadRequested({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}

class RecipeSearchRequested extends RecipeEvent {
  final String query;
  final List<String>? filters;

  const RecipeSearchRequested({
    required this.query,
    this.filters,
  });

  @override
  List<Object?> get props => [query, filters];
}

class RecipeDetailRequested extends RecipeEvent {
  final String recipeId;

  const RecipeDetailRequested({required this.recipeId});

  @override
  List<Object?> get props => [recipeId];
}

class RecipeFilterChanged extends RecipeEvent {
  final RecipeFilter filter;

  const RecipeFilterChanged({required this.filter});

  @override
  List<Object?> get props => [filter];
}

class RecipeSortChanged extends RecipeEvent {
  final RecipeSortType sortType;

  const RecipeSortChanged({required this.sortType});

  @override
  List<Object?> get props => [sortType];
}

class RecipeCreated extends RecipeEvent {
  final Recipe recipe;

  const RecipeCreated({required this.recipe});

  @override
  List<Object?> get props => [recipe];
}

class RecipeUpdated extends RecipeEvent {
  final Recipe recipe;

  const RecipeUpdated({required this.recipe});

  @override
  List<Object?> get props => [recipe];
}

class RecipeDeleted extends RecipeEvent {
  final String recipeId;

  const RecipeDeleted({required this.recipeId});

  @override
  List<Object?> get props => [recipeId];
}

class RecipeInteractionUpdated extends RecipeEvent {
  final String recipeId;
  final Map<String, dynamic> interactions;

  const RecipeInteractionUpdated({
    required this.recipeId,
    required this.interactions,
  });

  @override
  List<Object?> get props => [recipeId, interactions];
}

enum RecipeSortType {
  newest,
  oldest,
  rating,
  duration,
  popularity,
}

class RecipeFilter extends Equatable {
  final List<String> cuisines;
  final List<String> dietaryRestrictions;
  final int? maxDuration;
  final int? maxCalories;
  final String? difficulty;
  final double? minRating;

  const RecipeFilter({
    this.cuisines = const [],
    this.dietaryRestrictions = const [],
    this.maxDuration,
    this.maxCalories,
    this.difficulty,
    this.minRating,
  });

  RecipeFilter copyWith({
    List<String>? cuisines,
    List<String>? dietaryRestrictions,
    int? maxDuration,
    int? maxCalories,
    String? difficulty,
    double? minRating,
  }) {
    return RecipeFilter(
      cuisines: cuisines ?? this.cuisines,
      dietaryRestrictions: dietaryRestrictions ?? this.dietaryRestrictions,
      maxDuration: maxDuration ?? this.maxDuration,
      maxCalories: maxCalories ?? this.maxCalories,
      difficulty: difficulty ?? this.difficulty,
      minRating: minRating ?? this.minRating,
    );
  }

  bool get isEmpty =>
      cuisines.isEmpty &&
      dietaryRestrictions.isEmpty &&
      maxDuration == null &&
      maxCalories == null &&
      difficulty == null &&
      minRating == null;

  @override
  List<Object?> get props => [
        cuisines,
        dietaryRestrictions,
        maxDuration,
        maxCalories,
        difficulty,
        minRating,
      ];
}