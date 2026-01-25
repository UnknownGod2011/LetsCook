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

abstract class CookingStep
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CookingStep._({
    required this.stepNumber,
    required this.instruction,
    this.cookingTime,
    this.temperature,
    this.equipment,
  });

  factory CookingStep({
    required int stepNumber,
    required String instruction,
    Duration? cookingTime,
    String? temperature,
    List<String>? equipment,
  }) = _CookingStepImpl;

  factory CookingStep.fromJson(Map<String, dynamic> jsonSerialization) {
    return CookingStep(
      stepNumber: jsonSerialization['stepNumber'] as int,
      instruction: jsonSerialization['instruction'] as String,
      cookingTime: jsonSerialization['cookingTime'] == null
          ? null
          : _i1.DurationJsonExtension.fromJson(
              jsonSerialization['cookingTime'],
            ),
      temperature: jsonSerialization['temperature'] as String?,
      equipment: jsonSerialization['equipment'] == null
          ? null
          : _i2.Protocol().deserialize<List<String>>(
              jsonSerialization['equipment'],
            ),
    );
  }

  int stepNumber;

  String instruction;

  Duration? cookingTime;

  String? temperature;

  List<String>? equipment;

  /// Returns a shallow copy of this [CookingStep]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CookingStep copyWith({
    int? stepNumber,
    String? instruction,
    Duration? cookingTime,
    String? temperature,
    List<String>? equipment,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CookingStep',
      'stepNumber': stepNumber,
      'instruction': instruction,
      if (cookingTime != null) 'cookingTime': cookingTime?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (equipment != null) 'equipment': equipment?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CookingStep',
      'stepNumber': stepNumber,
      'instruction': instruction,
      if (cookingTime != null) 'cookingTime': cookingTime?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (equipment != null) 'equipment': equipment?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CookingStepImpl extends CookingStep {
  _CookingStepImpl({
    required int stepNumber,
    required String instruction,
    Duration? cookingTime,
    String? temperature,
    List<String>? equipment,
  }) : super._(
         stepNumber: stepNumber,
         instruction: instruction,
         cookingTime: cookingTime,
         temperature: temperature,
         equipment: equipment,
       );

  /// Returns a shallow copy of this [CookingStep]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CookingStep copyWith({
    int? stepNumber,
    String? instruction,
    Object? cookingTime = _Undefined,
    Object? temperature = _Undefined,
    Object? equipment = _Undefined,
  }) {
    return CookingStep(
      stepNumber: stepNumber ?? this.stepNumber,
      instruction: instruction ?? this.instruction,
      cookingTime: cookingTime is Duration? ? cookingTime : this.cookingTime,
      temperature: temperature is String? ? temperature : this.temperature,
      equipment: equipment is List<String>?
          ? equipment
          : this.equipment?.map((e0) => e0).toList(),
    );
  }
}
