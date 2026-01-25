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
import 'package:letscook_server_server/src/generated/protocol.dart' as _i2;

abstract class NutritionalInfo
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  NutritionalInfo._({
    this.calories,
    this.protein,
    this.carbs,
    this.fat,
    this.fiber,
    this.sugar,
    this.sodium,
    this.highlights,
  });

  factory NutritionalInfo({
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? fiber,
    double? sugar,
    double? sodium,
    List<String>? highlights,
  }) = _NutritionalInfoImpl;

  factory NutritionalInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return NutritionalInfo(
      calories: jsonSerialization['calories'] as int?,
      protein: (jsonSerialization['protein'] as num?)?.toDouble(),
      carbs: (jsonSerialization['carbs'] as num?)?.toDouble(),
      fat: (jsonSerialization['fat'] as num?)?.toDouble(),
      fiber: (jsonSerialization['fiber'] as num?)?.toDouble(),
      sugar: (jsonSerialization['sugar'] as num?)?.toDouble(),
      sodium: (jsonSerialization['sodium'] as num?)?.toDouble(),
      highlights: jsonSerialization['highlights'] == null
          ? null
          : _i2.Protocol().deserialize<List<String>>(
              jsonSerialization['highlights'],
            ),
    );
  }

  int? calories;

  double? protein;

  double? carbs;

  double? fat;

  double? fiber;

  double? sugar;

  double? sodium;

  List<String>? highlights;

  /// Returns a shallow copy of this [NutritionalInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  NutritionalInfo copyWith({
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? fiber,
    double? sugar,
    double? sodium,
    List<String>? highlights,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NutritionalInfo',
      if (calories != null) 'calories': calories,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (fat != null) 'fat': fat,
      if (fiber != null) 'fiber': fiber,
      if (sugar != null) 'sugar': sugar,
      if (sodium != null) 'sodium': sodium,
      if (highlights != null) 'highlights': highlights?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NutritionalInfo',
      if (calories != null) 'calories': calories,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (fat != null) 'fat': fat,
      if (fiber != null) 'fiber': fiber,
      if (sugar != null) 'sugar': sugar,
      if (sodium != null) 'sodium': sodium,
      if (highlights != null) 'highlights': highlights?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NutritionalInfoImpl extends NutritionalInfo {
  _NutritionalInfoImpl({
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? fiber,
    double? sugar,
    double? sodium,
    List<String>? highlights,
  }) : super._(
         calories: calories,
         protein: protein,
         carbs: carbs,
         fat: fat,
         fiber: fiber,
         sugar: sugar,
         sodium: sodium,
         highlights: highlights,
       );

  /// Returns a shallow copy of this [NutritionalInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  NutritionalInfo copyWith({
    Object? calories = _Undefined,
    Object? protein = _Undefined,
    Object? carbs = _Undefined,
    Object? fat = _Undefined,
    Object? fiber = _Undefined,
    Object? sugar = _Undefined,
    Object? sodium = _Undefined,
    Object? highlights = _Undefined,
  }) {
    return NutritionalInfo(
      calories: calories is int? ? calories : this.calories,
      protein: protein is double? ? protein : this.protein,
      carbs: carbs is double? ? carbs : this.carbs,
      fat: fat is double? ? fat : this.fat,
      fiber: fiber is double? ? fiber : this.fiber,
      sugar: sugar is double? ? sugar : this.sugar,
      sodium: sodium is double? ? sodium : this.sodium,
      highlights: highlights is List<String>?
          ? highlights
          : this.highlights?.map((e0) => e0).toList(),
    );
  }
}
