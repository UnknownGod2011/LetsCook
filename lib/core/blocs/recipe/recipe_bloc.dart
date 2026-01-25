import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/recipe_repository.dart';
import '../../models/recipe_model.dart';
import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final RecipeRepository _recipeRepository;
  static const int _recipesPerPage = 20;

  RecipeBloc({
    required RecipeRepository recipeRepository,
  })  : _recipeRepository = recipeRepository,
        super(const RecipeInitial()) {
    
    on<RecipeLoadRequested>(_onRecipeLoadRequested);
    on<RecipeSearchRequested>(_onRecipeSearchRequested);
    on<RecipeDetailRequested>(_onRecipeDetailRequested);
    on<RecipeFilterChanged>(_onRecipeFilterChanged);
    on<RecipeSortChanged>(_onRecipeSortChanged);
    on<RecipeCreated>(_onRecipeCreated);
    on<RecipeUpdated>(_onRecipeUpdated);
    on<RecipeDeleted>(_onRecipeDeleted);
    on<RecipeInteractionUpdated>(_onRecipeInteractionUpdated);
  }

  Future<void> _onRecipeLoadRequested(
    RecipeLoadRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      if (state is! RecipeLoaded || event.refresh) {
        emit(const RecipeLoading());
      }

      final recipes = await _recipeRepository.getRecipes(
        limit: _recipesPerPage,
        offset: event.refresh ? 0 : _getCurrentRecipeCount(),
      );

      if (state is RecipeLoaded && !event.refresh) {
        final currentState = state as RecipeLoaded;
        final updatedRecipes = List<Recipe>.from(currentState.recipes)
          ..addAll(recipes);
        
        final filteredRecipes = _applyFiltersAndSort(
          updatedRecipes,
          currentState.filter,
          currentState.sortType,
          currentState.searchQuery,
        );

        emit(currentState.copyWith(
          recipes: updatedRecipes,
          filteredRecipes: filteredRecipes,
          hasReachedMax: recipes.length < _recipesPerPage,
        ));
      } else {
        final filteredRecipes = _applyFiltersAndSort(
          recipes,
          const RecipeFilter(),
          RecipeSortType.newest,
          null,
        );

        emit(RecipeLoaded(
          recipes: recipes,
          filteredRecipes: filteredRecipes,
          hasReachedMax: recipes.length < _recipesPerPage,
        ));
      }
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeSearchRequested(
    RecipeSearchRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      emit(RecipeSearchLoading(query: event.query));

      final results = await _recipeRepository.searchRecipes(
        query: event.query,
        filters: event.filters,
        limit: _recipesPerPage,
      );

      emit(RecipeSearchLoaded(
        results: results,
        query: event.query,
        hasReachedMax: results.length < _recipesPerPage,
      ));
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeDetailRequested(
    RecipeDetailRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      emit(const RecipeDetailLoading());

      final recipe = await _recipeRepository.getRecipeById(event.recipeId);
      final interactions = await _recipeRepository.getRecipeInteractions(event.recipeId);

      emit(RecipeDetailLoaded(
        recipe: recipe,
        interactions: interactions,
      ));
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeFilterChanged(
    RecipeFilterChanged event,
    Emitter<RecipeState> emit,
  ) async {
    if (state is RecipeLoaded) {
      final currentState = state as RecipeLoaded;
      
      final filteredRecipes = _applyFiltersAndSort(
        currentState.recipes,
        event.filter,
        currentState.sortType,
        currentState.searchQuery,
      );

      emit(currentState.copyWith(
        filter: event.filter,
        filteredRecipes: filteredRecipes,
      ));
    }
  }

  Future<void> _onRecipeSortChanged(
    RecipeSortChanged event,
    Emitter<RecipeState> emit,
  ) async {
    if (state is RecipeLoaded) {
      final currentState = state as RecipeLoaded;
      
      final filteredRecipes = _applyFiltersAndSort(
        currentState.recipes,
        currentState.filter,
        event.sortType,
        currentState.searchQuery,
      );

      emit(currentState.copyWith(
        sortType: event.sortType,
        filteredRecipes: filteredRecipes,
      ));
    }
  }

  Future<void> _onRecipeCreated(
    RecipeCreated event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      final createdRecipe = await _recipeRepository.createRecipe(event.recipe);
      
      if (state is RecipeLoaded) {
        final currentState = state as RecipeLoaded;
        final updatedRecipes = [createdRecipe, ...currentState.recipes];
        
        final filteredRecipes = _applyFiltersAndSort(
          updatedRecipes,
          currentState.filter,
          currentState.sortType,
          currentState.searchQuery,
        );

        emit(currentState.copyWith(
          recipes: updatedRecipes,
          filteredRecipes: filteredRecipes,
        ));
      }

      emit(RecipeOperationSuccess(
        message: 'Recipe created successfully',
        recipe: createdRecipe,
      ));
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeUpdated(
    RecipeUpdated event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      final updatedRecipe = await _recipeRepository.updateRecipe(event.recipe);
      
      if (state is RecipeLoaded) {
        final currentState = state as RecipeLoaded;
        final updatedRecipes = currentState.recipes
            .map((recipe) => recipe.id == updatedRecipe.id ? updatedRecipe : recipe)
            .toList();
        
        final filteredRecipes = _applyFiltersAndSort(
          updatedRecipes,
          currentState.filter,
          currentState.sortType,
          currentState.searchQuery,
        );

        emit(currentState.copyWith(
          recipes: updatedRecipes,
          filteredRecipes: filteredRecipes,
        ));
      }

      emit(RecipeOperationSuccess(
        message: 'Recipe updated successfully',
        recipe: updatedRecipe,
      ));
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeDeleted(
    RecipeDeleted event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      await _recipeRepository.deleteRecipe(event.recipeId);
      
      if (state is RecipeLoaded) {
        final currentState = state as RecipeLoaded;
        final updatedRecipes = currentState.recipes
            .where((recipe) => recipe.id != event.recipeId)
            .toList();
        
        final filteredRecipes = _applyFiltersAndSort(
          updatedRecipes,
          currentState.filter,
          currentState.sortType,
          currentState.searchQuery,
        );

        emit(currentState.copyWith(
          recipes: updatedRecipes,
          filteredRecipes: filteredRecipes,
        ));
      }

      emit(const RecipeOperationSuccess(message: 'Recipe deleted successfully'));
    } catch (e) {
      emit(RecipeError(message: e.toString()));
    }
  }

  Future<void> _onRecipeInteractionUpdated(
    RecipeInteractionUpdated event,
    Emitter<RecipeState> emit,
  ) async {
    if (state is RecipeDetailLoaded) {
      final currentState = state as RecipeDetailLoaded;
      
      if (currentState.recipe.id == event.recipeId) {
        emit(currentState.copyWith(interactions: event.interactions));
      }
    }
  }

  List<Recipe> _applyFiltersAndSort(
    List<Recipe> recipes,
    RecipeFilter filter,
    RecipeSortType sortType,
    String? searchQuery,
  ) {
    var filteredRecipes = List<Recipe>.from(recipes);

    // Apply search query
    if (searchQuery != null && searchQuery.isNotEmpty) {
      filteredRecipes = filteredRecipes.where((recipe) {
        final query = searchQuery.toLowerCase();
        return recipe.name.toLowerCase().contains(query) ||
               recipe.description.toLowerCase().contains(query) ||
               recipe.cuisine.toLowerCase().contains(query) ||
               recipe.tags.any((tag) => tag.toLowerCase().contains(query));
      }).toList();
    }

    // Apply filters
    if (!filter.isEmpty) {
      filteredRecipes = filteredRecipes.where((recipe) {
        if (filter.cuisines.isNotEmpty && !filter.cuisines.contains(recipe.cuisine)) {
          return false;
        }
        
        if (filter.maxDuration != null && recipe.durationMinutes > filter.maxDuration!) {
          return false;
        }
        
        if (filter.maxCalories != null && recipe.nutritionalInfo.calories > filter.maxCalories!) {
          return false;
        }
        
        if (filter.difficulty != null && recipe.difficulty.name != filter.difficulty) {
          return false;
        }
        
        if (filter.minRating != null && recipe.rating < filter.minRating!) {
          return false;
        }
        
        if (filter.dietaryRestrictions.isNotEmpty) {
          final hasAllRestrictions = filter.dietaryRestrictions.every(
            (restriction) => recipe.tags.contains(restriction),
          );
          if (!hasAllRestrictions) return false;
        }
        
        return true;
      }).toList();
    }

    // Apply sorting
    switch (sortType) {
      case RecipeSortType.newest:
        filteredRecipes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case RecipeSortType.oldest:
        filteredRecipes.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case RecipeSortType.rating:
        filteredRecipes.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case RecipeSortType.duration:
        filteredRecipes.sort((a, b) => a.durationMinutes.compareTo(b.durationMinutes));
        break;
      case RecipeSortType.popularity:
        // For now, use rating as popularity metric
        filteredRecipes.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return filteredRecipes;
  }

  int _getCurrentRecipeCount() {
    if (state is RecipeLoaded) {
      return (state as RecipeLoaded).recipes.length;
    }
    return 0;
  }
}