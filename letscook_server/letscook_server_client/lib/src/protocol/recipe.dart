/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'cooking_step.dart' as _i2;
import 'nutritional_info.dart' as _i3;
import 'difficulty_level.dart' as _i4;
import 'recipe_source.dart' as _i5;
import 'package:letscook_server_client/src/protocol/protocol.dart' as _i6;

abstract class Recipe implements _i1.SerializableModel {
  Recipe._({
    this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    required this.ingredients,
    required this.steps,
    this.nutritionalInfo,
    required this.cuisine,
    required this.difficulty,
    required this.durationMinutes,
    required this.servings,
    required this.tags,
    required this.rating,
    required this.ratingCount,
    required this.createdAt,
    required this.updatedAt,
    required this.source,
    this.authorId,
    this.authorName,
    required this.isPublic,
    required this.isActive,
  });

  factory Recipe({
    int? id,
    required String name,
    required String description,
    String? imageUrl,
    required List<String> ingredients,
    required List<_i2.CookingStep> steps,
    _i3.NutritionalInfo? nutritionalInfo,
    required String cuisine,
    required _i4.DifficultyLevel difficulty,
    required int durationMinutes,
    required int servings,
    required List<String> tags,
    required double rating,
    required int ratingCount,
    required DateTime createdAt,
    required DateTime updatedAt,
    required _i5.RecipeSource source,
    int? authorId,
    String? authorName,
    required bool isPublic,
    required bool isActive,
  }) = _RecipeImpl;

  factory Recipe.fromJson(Map<String, dynamic> jsonSerialization) {
    return Recipe(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      ingredients: _i6.Protocol().deserialize<List<String>>(
        jsonSerialization['ingredients'],
      ),
      steps: _i6.Protocol().deserialize<List<_i2.CookingStep>>(
        jsonSerialization['steps'],
      ),
      nutritionalInfo: jsonSerialization['nutritionalInfo'] == null
          ? null
          : _i6.Protocol().deserialize<_i3.NutritionalInfo>(
              jsonSerialization['nutritionalInfo'],
            ),
      cuisine: jsonSerialization['cuisine'] as String,
      difficulty: _i4.DifficultyLevel.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      servings: jsonSerialization['servings'] as int,
      tags: _i6.Protocol().deserialize<List<String>>(jsonSerialization['tags']),
      rating: (jsonSerialization['rating'] as num).toDouble(),
      ratingCount: jsonSerialization['ratingCount'] as int,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      source: _i5.RecipeSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      authorId: jsonSerialization['authorId'] as int?,
      authorName: jsonSerialization['authorName'] as String?,
      isPublic: jsonSerialization['isPublic'] as bool,
      isActive: jsonSerialization['isActive'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String description;

  String? imageUrl;

  List<String> ingredients;

  List<_i2.CookingStep> steps;

  _i3.NutritionalInfo? nutritionalInfo;

  String cuisine;

  _i4.DifficultyLevel difficulty;

  int durationMinutes;

  int servings;

  List<String> tags;

  double rating;

  int ratingCount;

  DateTime createdAt;

  DateTime updatedAt;

  _i5.RecipeSource source;

  int? authorId;

  String? authorName;

  bool isPublic;

  bool isActive;

  /// Returns a shallow copy of this [Recipe]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Recipe copyWith({
    int? id,
    String? name,
    String? description,
    String? imageUrl,
    List<String>? ingredients,
    List<_i2.CookingStep>? steps,
    _i3.NutritionalInfo? nutritionalInfo,
    String? cuisine,
    _i4.DifficultyLevel? difficulty,
    int? durationMinutes,
    int? servings,
    List<String>? tags,
    double? rating,
    int? ratingCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    _i5.RecipeSource? source,
    int? authorId,
    String? authorName,
    bool? isPublic,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Recipe',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'ingredients': ingredients.toJson(),
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      if (nutritionalInfo != null) 'nutritionalInfo': nutritionalInfo?.toJson(),
      'cuisine': cuisine,
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'servings': servings,
      'tags': tags.toJson(),
      'rating': rating,
      'ratingCount': ratingCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'source': source.toJson(),
      if (authorId != null) 'authorId': authorId,
      if (authorName != null) 'authorName': authorName,
      'isPublic': isPublic,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecipeImpl extends Recipe {
  _RecipeImpl({
    int? id,
    required String name,
    required String description,
    String? imageUrl,
    required List<String> ingredients,
    required List<_i2.CookingStep> steps,
    _i3.NutritionalInfo? nutritionalInfo,
    required String cuisine,
    required _i4.DifficultyLevel difficulty,
    required int durationMinutes,
    required int servings,
    required List<String> tags,
    required double rating,
    required int ratingCount,
    required DateTime createdAt,
    required DateTime updatedAt,
    required _i5.RecipeSource source,
    int? authorId,
    String? authorName,
    required bool isPublic,
    required bool isActive,
  }) : super._(
         id: id,
         name: name,
         description: description,
         imageUrl: imageUrl,
         ingredients: ingredients,
         steps: steps,
         nutritionalInfo: nutritionalInfo,
         cuisine: cuisine,
         difficulty: difficulty,
         durationMinutes: durationMinutes,
         servings: servings,
         tags: tags,
         rating: rating,
         ratingCount: ratingCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
         source: source,
         authorId: authorId,
         authorName: authorName,
         isPublic: isPublic,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [Recipe]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Recipe copyWith({
    Object? id = _Undefined,
    String? name,
    String? description,
    Object? imageUrl = _Undefined,
    List<String>? ingredients,
    List<_i2.CookingStep>? steps,
    Object? nutritionalInfo = _Undefined,
    String? cuisine,
    _i4.DifficultyLevel? difficulty,
    int? durationMinutes,
    int? servings,
    List<String>? tags,
    double? rating,
    int? ratingCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    _i5.RecipeSource? source,
    Object? authorId = _Undefined,
    Object? authorName = _Undefined,
    bool? isPublic,
    bool? isActive,
  }) {
    return Recipe(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      ingredients: ingredients ?? this.ingredients.map((e0) => e0).toList(),
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      nutritionalInfo: nutritionalInfo is _i3.NutritionalInfo?
          ? nutritionalInfo
          : this.nutritionalInfo?.copyWith(),
      cuisine: cuisine ?? this.cuisine,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      servings: servings ?? this.servings,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      source: source ?? this.source,
      authorId: authorId is int? ? authorId : this.authorId,
      authorName: authorName is String? ? authorName : this.authorName,
      isPublic: isPublic ?? this.isPublic,
      isActive: isActive ?? this.isActive,
    );
  }
}
