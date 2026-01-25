import 'package:equatable/equatable.dart';

enum RecipeSource {
  letscook,
  community,
  ai,
}

enum DifficultyLevel {
  easy,
  medium,
  hard,
}

class Recipe extends Equatable {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<String> ingredients;
  final List<CookingStep> steps;
  final NutritionalInfo nutritionalInfo;
  final RecipeSource source;
  final DateTime createdAt;
  final String? authorId;
  final String authorName;
  final double rating;
  final int durationMinutes;
  final int servings;
  final List<String> tags;
  final String cuisine;
  final DifficultyLevel difficulty;
  final bool isCommunity;

  const Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.nutritionalInfo,
    required this.source,
    required this.createdAt,
    this.authorId,
    required this.authorName,
    this.rating = 0.0,
    required this.durationMinutes,
    required this.servings,
    this.tags = const [],
    required this.cuisine,
    this.difficulty = DifficultyLevel.medium,
    this.isCommunity = false,
  });

  Recipe copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    List<String>? ingredients,
    List<CookingStep>? steps,
    NutritionalInfo? nutritionalInfo,
    RecipeSource? source,
    DateTime? createdAt,
    String? authorId,
    String? authorName,
    double? rating,
    int? durationMinutes,
    int? servings,
    List<String>? tags,
    String? cuisine,
    DifficultyLevel? difficulty,
    bool? isCommunity,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      nutritionalInfo: nutritionalInfo ?? this.nutritionalInfo,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      rating: rating ?? this.rating,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      servings: servings ?? this.servings,
      tags: tags ?? this.tags,
      cuisine: cuisine ?? this.cuisine,
      difficulty: difficulty ?? this.difficulty,
      isCommunity: isCommunity ?? this.isCommunity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'ingredients': ingredients,
      'steps': steps.map((step) => step.toJson()).toList(),
      'nutritionalInfo': nutritionalInfo.toJson(),
      'source': source.name,
      'createdAt': createdAt.toIso8601String(),
      'authorId': authorId,
      'authorName': authorName,
      'rating': rating,
      'durationMinutes': durationMinutes,
      'servings': servings,
      'tags': tags,
      'cuisine': cuisine,
      'difficulty': difficulty.name,
      'isCommunity': isCommunity,
    };
  }

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      ingredients: List<String>.from(json['ingredients']),
      steps: (json['steps'] as List)
          .map((step) => CookingStep.fromJson(step))
          .toList(),
      nutritionalInfo: NutritionalInfo.fromJson(json['nutritionalInfo']),
      source: RecipeSource.values.firstWhere(
        (e) => e.name == json['source'],
        orElse: () => RecipeSource.letscook,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      authorId: json['authorId'],
      authorName: json['authorName'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      durationMinutes: json['durationMinutes'],
      servings: json['servings'],
      tags: List<String>.from(json['tags'] ?? []),
      cuisine: json['cuisine'],
      difficulty: DifficultyLevel.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => DifficultyLevel.medium,
      ),
      isCommunity: json['isCommunity'] ?? false,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        ingredients,
        steps,
        nutritionalInfo,
        source,
        createdAt,
        authorId,
        authorName,
        rating,
        durationMinutes,
        servings,
        tags,
        cuisine,
        difficulty,
        isCommunity,
      ];
}

class CookingStep extends Equatable {
  final int stepNumber;
  final String instruction;
  final Duration cookingTime;
  final String? imageUrl;
  final List<String> requiredIngredients;

  const CookingStep({
    required this.stepNumber,
    required this.instruction,
    required this.cookingTime,
    this.imageUrl,
    this.requiredIngredients = const [],
  });

  CookingStep copyWith({
    int? stepNumber,
    String? instruction,
    Duration? cookingTime,
    String? imageUrl,
    List<String>? requiredIngredients,
  }) {
    return CookingStep(
      stepNumber: stepNumber ?? this.stepNumber,
      instruction: instruction ?? this.instruction,
      cookingTime: cookingTime ?? this.cookingTime,
      imageUrl: imageUrl ?? this.imageUrl,
      requiredIngredients: requiredIngredients ?? this.requiredIngredients,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stepNumber': stepNumber,
      'instruction': instruction,
      'cookingTimeMinutes': cookingTime.inMinutes,
      'imageUrl': imageUrl,
      'requiredIngredients': requiredIngredients,
    };
  }

  factory CookingStep.fromJson(Map<String, dynamic> json) {
    return CookingStep(
      stepNumber: json['stepNumber'],
      instruction: json['instruction'],
      cookingTime: Duration(minutes: json['cookingTimeMinutes'] ?? 0),
      imageUrl: json['imageUrl'],
      requiredIngredients: List<String>.from(json['requiredIngredients'] ?? []),
    );
  }

  @override
  List<Object?> get props => [
        stepNumber,
        instruction,
        cookingTime,
        imageUrl,
        requiredIngredients,
      ];
}

class NutritionalInfo extends Equatable {
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final List<String> highlights;
  final double? sugar;
  final double? sodium;

  const NutritionalInfo({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.highlights,
    this.sugar,
    this.sodium,
  });

  NutritionalInfo copyWith({
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? fiber,
    List<String>? highlights,
    double? sugar,
    double? sodium,
  }) {
    return NutritionalInfo(
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      highlights: highlights ?? this.highlights,
      sugar: sugar ?? this.sugar,
      sodium: sodium ?? this.sodium,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'fiber': fiber,
      'highlights': highlights,
      'sugar': sugar,
      'sodium': sodium,
    };
  }

  factory NutritionalInfo.fromJson(Map<String, dynamic> json) {
    return NutritionalInfo(
      calories: json['calories'],
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      fiber: (json['fiber'] as num).toDouble(),
      highlights: List<String>.from(json['highlights'] ?? []),
      sugar: (json['sugar'] as num?)?.toDouble(),
      sodium: (json['sodium'] as num?)?.toDouble(),
    );
  }

  @override
  List<Object?> get props => [
        calories,
        protein,
        carbs,
        fat,
        fiber,
        highlights,
        sugar,
        sodium,
      ];
}