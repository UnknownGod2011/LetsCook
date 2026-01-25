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
import 'difficulty_level.dart' as _i2;
import 'ai_request_status.dart' as _i3;
import 'package:letscook_server_client/src/protocol/protocol.dart' as _i4;

abstract class AIRecipeRequest implements _i1.SerializableModel {
  AIRecipeRequest._({
    this.id,
    required this.userId,
    required this.prompt,
    this.ingredients,
    this.dietaryRestrictions,
    this.cuisine,
    this.difficulty,
    this.maxDuration,
    this.servings,
    required this.createdAt,
    required this.status,
    this.generatedRecipeId,
    this.errorMessage,
  });

  factory AIRecipeRequest({
    int? id,
    required int userId,
    required String prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    required DateTime createdAt,
    required _i3.AIRequestStatus status,
    int? generatedRecipeId,
    String? errorMessage,
  }) = _AIRecipeRequestImpl;

  factory AIRecipeRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return AIRecipeRequest(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      ingredients: jsonSerialization['ingredients'] == null
          ? null
          : _i4.Protocol().deserialize<List<String>>(
              jsonSerialization['ingredients'],
            ),
      dietaryRestrictions: jsonSerialization['dietaryRestrictions'] == null
          ? null
          : _i4.Protocol().deserialize<List<String>>(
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
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      status: _i3.AIRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      generatedRecipeId: jsonSerialization['generatedRecipeId'] as int?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String prompt;

  List<String>? ingredients;

  List<String>? dietaryRestrictions;

  String? cuisine;

  _i2.DifficultyLevel? difficulty;

  int? maxDuration;

  int? servings;

  DateTime createdAt;

  _i3.AIRequestStatus status;

  int? generatedRecipeId;

  String? errorMessage;

  /// Returns a shallow copy of this [AIRecipeRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AIRecipeRequest copyWith({
    int? id,
    int? userId,
    String? prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    DateTime? createdAt,
    _i3.AIRequestStatus? status,
    int? generatedRecipeId,
    String? errorMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AIRecipeRequest',
      if (id != null) 'id': id,
      'userId': userId,
      'prompt': prompt,
      if (ingredients != null) 'ingredients': ingredients?.toJson(),
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions?.toJson(),
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
      if (maxDuration != null) 'maxDuration': maxDuration,
      if (servings != null) 'servings': servings,
      'createdAt': createdAt.toJson(),
      'status': status.toJson(),
      if (generatedRecipeId != null) 'generatedRecipeId': generatedRecipeId,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AIRecipeRequestImpl extends AIRecipeRequest {
  _AIRecipeRequestImpl({
    int? id,
    required int userId,
    required String prompt,
    List<String>? ingredients,
    List<String>? dietaryRestrictions,
    String? cuisine,
    _i2.DifficultyLevel? difficulty,
    int? maxDuration,
    int? servings,
    required DateTime createdAt,
    required _i3.AIRequestStatus status,
    int? generatedRecipeId,
    String? errorMessage,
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
         createdAt: createdAt,
         status: status,
         generatedRecipeId: generatedRecipeId,
         errorMessage: errorMessage,
       );

  /// Returns a shallow copy of this [AIRecipeRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AIRecipeRequest copyWith({
    Object? id = _Undefined,
    int? userId,
    String? prompt,
    Object? ingredients = _Undefined,
    Object? dietaryRestrictions = _Undefined,
    Object? cuisine = _Undefined,
    Object? difficulty = _Undefined,
    Object? maxDuration = _Undefined,
    Object? servings = _Undefined,
    DateTime? createdAt,
    _i3.AIRequestStatus? status,
    Object? generatedRecipeId = _Undefined,
    Object? errorMessage = _Undefined,
  }) {
    return AIRecipeRequest(
      id: id is int? ? id : this.id,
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
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      generatedRecipeId: generatedRecipeId is int?
          ? generatedRecipeId
          : this.generatedRecipeId,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
    );
  }
}
