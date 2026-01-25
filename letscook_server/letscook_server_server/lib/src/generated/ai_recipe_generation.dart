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
import 'package:serverpod/serverpod.dart' as _i1;
import 'difficulty_level.dart' as _i2;
import 'recipe.dart' as _i3;
import 'ai_request_status.dart' as _i4;
import 'package:letscook_server_server/src/generated/protocol.dart' as _i5;

abstract class AIRecipeGeneration
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AIRecipeGeneration._({
    required this.id,
    required this.userId,
    required this.prompt,
    this.ingredients,
    this.dietaryRestrictions,
    this.cuisine,
    this.difficulty,
    this.maxDuration,
    this.servings,
    this.generatedRecipe,
    required this.status,
    this.errorMessage,
    required this.createdAt,
    this.completedAt,
  });

  factory AIRecipeGeneration({
    required String id,
    required int userId,
    required String prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    _i3.Recipe? generatedRecipe,
    required _i4.AIRequestStatus status,
    String? errorMessage,
    required DateTime createdAt,
    DateTime? completedAt,
  }) = _AIRecipeGenerationImpl;

  factory AIRecipeGeneration.fromJson(Map<String, dynamic> jsonSerialization) {
    return AIRecipeGeneration(
      id: jsonSerialization['id'] as String,
      userId: jsonSerialization['userId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      ingredients: jsonSerialization['ingredients'] == null
          ? null
          : _i5.Protocol().deserialize<List<String>>(
              jsonSerialization['ingredients'],
            ),
      dietaryRestrictions: jsonSerialization['dietaryRestrictions'] == null
          ? null
          : _i5.Protocol().deserialize<List<String>>(
              jsonSerialization['dietaryRestrictions'],
            ),
      cuisine: jsonSerialization['cuisine'] as String?,
      difficulty: jsonSerialization['difficulty'] == null
          ? null
          : _i2.DifficultyLevel.fromJson(
              (jsonSerialization['difficulty'] as String),
            ),
      maxDuration: jsonSerialization['maxDuration'] as int?,
      servings: jsonSerialization['servings'] as int?,
      generatedRecipe: jsonSerialization['generatedRecipe'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Recipe>(
              jsonSerialization['generatedRecipe'],
            ),
      status: _i4.AIRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  String id;

  int userId;

  String prompt;

  List<String>? ingredients;

  List<String>? dietaryRestrictions;

  String? cuisine;

  _i2.DifficultyLevel? difficulty;

  int? maxDuration;

  int? servings;

  _i3.Recipe? generatedRecipe;

  _i4.AIRequestStatus status;

  String? errorMessage;

  DateTime createdAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [AIRecipeGeneration]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AIRecipeGeneration copyWith({
    String? id,
    int? userId,
    String? prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    _i3.Recipe? generatedRecipe,
    _i4.AIRequestStatus? status,
    String? errorMessage,
    DateTime? createdAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AIRecipeGeneration',
      'id': id,
      'userId': userId,
      'prompt': prompt,
      if (ingredients != null) 'ingredients': ingredients?.toJson(),
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions?.toJson(),
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
      if (maxDuration != null) 'maxDuration': maxDuration,
      if (servings != null) 'servings': servings,
      if (generatedRecipe != null) 'generatedRecipe': generatedRecipe?.toJson(),
      'status': status.toJson(),
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AIRecipeGeneration',
      'id': id,
      'userId': userId,
      'prompt': prompt,
      if (ingredients != null) 'ingredients': ingredients?.toJson(),
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions?.toJson(),
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
      if (maxDuration != null) 'maxDuration': maxDuration,
      if (servings != null) 'servings': servings,
      if (generatedRecipe != null)
        'generatedRecipe': generatedRecipe?.toJsonForProtocol(),
      'status': status.toJson(),
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AIRecipeGenerationImpl extends AIRecipeGeneration {
  _AIRecipeGenerationImpl({
    required String id,
    required int userId,
    required String prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    _i3.Recipe? generatedRecipe,
    required _i4.AIRequestStatus status,
    String? errorMessage,
    required DateTime createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         userId: userId,
         prompt: prompt,
         ingredients: ingredients,
         dietaryRestrictions: dietaryRestrictions,
         cuisine: cuisine,
         difficulty: difficulty,
         maxDuration: maxDuration,
         servings: servings,
         generatedRecipe: generatedRecipe,
         status: status,
         errorMessage: errorMessage,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [AIRecipeGeneration]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AIRecipeGeneration copyWith({
    String? id,
    int? userId,
    String? prompt,
    Object? ingredients = _Undefined,
    Object? dietaryRestrictions = _Undefined,
    Object? cuisine = _Undefined,
    Object? difficulty = _Undefined,
    Object? maxDuration = _Undefined,
    Object? servings = _Undefined,
    Object? generatedRecipe = _Undefined,
    _i4.AIRequestStatus? status,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
    Object? completedAt = _Undefined,
  }) {
    return AIRecipeGeneration(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      prompt: prompt ?? this.prompt,
      ingredients: ingredients is List<String>?
          ? ingredients
          : this.ingredients?.map((e0) => e0).toList(),
      dietaryRestrictions: dietaryRestrictions is List<String>?
          ? dietaryRestrictions
          : this.dietaryRestrictions?.map((e0) => e0).toList(),
      cuisine: cuisine is String? ? cuisine : this.cuisine,
      difficulty: difficulty is _i2.DifficultyLevel?
          ? difficulty
          : this.difficulty,
      maxDuration: maxDuration is int? ? maxDuration : this.maxDuration,
      servings: servings is int? ? servings : this.servings,
      generatedRecipe: generatedRecipe is _i3.Recipe?
          ? generatedRecipe
          : this.generatedRecipe?.copyWith(),
      status: status ?? this.status,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}
