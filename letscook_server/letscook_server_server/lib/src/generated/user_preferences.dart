/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class UserPreferences
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UserPreferences._({
    this.dietaryRestrictions,
    this.favoritesCuisines,
    required this.cookingSkillLevel,
    this.allergies,
    this.preferredMealTypes,
  });

  factory UserPreferences({
    List<String>? dietaryRestrictions,
    List<String>? favoritesCuisines,
    required String cookingSkillLevel,
    List<String>? allergies,
    List<String>? preferredMealTypes,
  }) = _UserPreferencesImpl;

  factory UserPreferences.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPreferences(
      dietaryRestrictions: (jsonSerialization['dietaryRestrictions'] as List?)
          ?.map((e) => e as String)
          .toList(),
      favoritesCuisines: (jsonSerialization['favoritesCuisines'] as List?)
          ?.map((e) => e as String)
          .toList(),
      cookingSkillLevel: jsonSerialization['cookingSkillLevel'] as String,
      allergies: (jsonSerialization['allergies'] as List?)
          ?.map((e) => e as String)
          .toList(),
      preferredMealTypes: (jsonSerialization['preferredMealTypes'] as List?)
          ?.map((e) => e as String)
          .toList(),
    );
  }

  List<String>? dietaryRestrictions;

  List<String>? favoritesCuisines;

  String cookingSkillLevel;

  List<String>? allergies;

  List<String>? preferredMealTypes;

  /// Returns a shallow copy of this [UserPreferences]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserPreferences copyWith({
    List<String>? dietaryRestrictions,
    List<String>? favoritesCuisines,
    String? cookingSkillLevel,
    List<String>? allergies,
    List<String>? preferredMealTypes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions,
      if (favoritesCuisines != null)
        'favoritesCuisines': favoritesCuisines,
      'cookingSkillLevel': cookingSkillLevel,
      if (allergies != null) 'allergies': allergies,
      if (preferredMealTypes != null)
        'preferredMealTypes': preferredMealTypes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions,
      if (favoritesCuisines != null)
        'favoritesCuisines': favoritesCuisines,
      'cookingSkillLevel': cookingSkillLevel,
      if (allergies != null) 'allergies': allergies,
      if (preferredMealTypes != null)
        'preferredMealTypes': preferredMealTypes,
    };
  }

  @override
  String toString() {
    return toString();
  }
}

class _Undefined {}

class _UserPreferencesImpl extends UserPreferences {
  _UserPreferencesImpl({
    List<String>? dietaryRestrictions,
    List<String>? favoritesCuisines,
    required String cookingSkillLevel,
    List<String>? allergies,
    List<String>? preferredMealTypes,
  }) : super._(
          dietaryRestrictions: dietaryRestrictions,
          favoritesCuisines: favoritesCuisines,
          cookingSkillLevel: cookingSkillLevel,
          allergies: allergies,
          preferredMealTypes: preferredMealTypes,
        );

  /// Returns a shallow copy of this [UserPreferences]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserPreferences copyWith({
    Object? dietaryRestrictions = _Undefined,
    Object? favoritesCuisines = _Undefined,
    String? cookingSkillLevel,
    Object? allergies = _Undefined,
    Object? preferredMealTypes = _Undefined,
  }) {
    return UserPreferences(
      dietaryRestrictions: dietaryRestrictions is List<String>?
          ? dietaryRestrictions
          : this.dietaryRestrictions?.map((e0) => e0).toList(),
      favoritesCuisines: favoritesCuisines is List<String>?
          ? favoritesCuisines
          : this.favoritesCuisines?.map((e0) => e0).toList(),
      cookingSkillLevel: cookingSkillLevel ?? this.cookingSkillLevel,
      allergies: allergies is List<String>?
          ? allergies
          : this.allergies?.map((e0) => e0).toList(),
      preferredMealTypes: preferredMealTypes is List<String>?
          ? preferredMealTypes
          : this.preferredMealTypes?.map((e0) => e0).toList(),
    );
  }
}
