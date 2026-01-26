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
import 'ai_recipe_generation.dart' as _i2;
import 'ai_recipe_request.dart' as _i3;
import 'ai_request_status.dart' as _i4;
import 'auth_response.dart' as _i5;
import 'comment.dart' as _i6;
import 'community_post.dart' as _i7;
import 'cooking_step.dart' as _i8;
import 'difficulty_level.dart' as _i9;
import 'greetings/greeting.dart' as _i10;
import 'interaction_summary.dart' as _i11;
import 'interaction_target_type.dart' as _i12;
import 'interaction_type.dart' as _i13;
import 'nutritional_info.dart' as _i14;
import 'recipe.dart' as _i15;
import 'recipe_source.dart' as _i16;
import 'subscription_status.dart' as _i17;
import 'user.dart' as _i18;
import 'user_interaction.dart' as _i19;
import 'user_preferences.dart' as _i20;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i21;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i22;
export 'ai_recipe_generation.dart';
export 'ai_recipe_request.dart';
export 'ai_request_status.dart';
export 'auth_response.dart';
export 'comment.dart';
export 'community_post.dart';
export 'cooking_step.dart';
export 'difficulty_level.dart';
export 'greetings/greeting.dart';
export 'interaction_summary.dart';
export 'interaction_target_type.dart';
export 'interaction_type.dart';
export 'nutritional_info.dart';
export 'recipe.dart';
export 'recipe_source.dart';
export 'subscription_status.dart';
export 'user.dart';
export 'user_interaction.dart';
export 'user_preferences.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AIRecipeGeneration) {
      return _i2.AIRecipeGeneration.fromJson(data) as T;
    }
    if (t == _i3.AIRecipeRequest) {
      return _i3.AIRecipeRequest.fromJson(data) as T;
    }
    if (t == _i4.AIRequestStatus) {
      return _i4.AIRequestStatus.fromJson(data) as T;
    }
    if (t == _i5.AuthResponse) {
      return _i5.AuthResponse.fromJson(data) as T;
    }
    if (t == _i6.Comment) {
      return _i6.Comment.fromJson(data) as T;
    }
    if (t == _i7.CommunityPost) {
      return _i7.CommunityPost.fromJson(data) as T;
    }
    if (t == _i8.CookingStep) {
      return _i8.CookingStep.fromJson(data) as T;
    }
    if (t == _i9.DifficultyLevel) {
      return _i9.DifficultyLevel.fromJson(data) as T;
    }
    if (t == _i10.Greeting) {
      return _i10.Greeting.fromJson(data) as T;
    }
    if (t == _i11.InteractionSummary) {
      return _i11.InteractionSummary.fromJson(data) as T;
    }
    if (t == _i12.InteractionTargetType) {
      return _i12.InteractionTargetType.fromJson(data) as T;
    }
    if (t == _i13.InteractionType) {
      return _i13.InteractionType.fromJson(data) as T;
    }
    if (t == _i14.NutritionalInfo) {
      return _i14.NutritionalInfo.fromJson(data) as T;
    }
    if (t == _i15.Recipe) {
      return _i15.Recipe.fromJson(data) as T;
    }
    if (t == _i16.RecipeSource) {
      return _i16.RecipeSource.fromJson(data) as T;
    }
    if (t == _i17.SubscriptionStatus) {
      return _i17.SubscriptionStatus.fromJson(data) as T;
    }
    if (t == _i18.User) {
      return _i18.User.fromJson(data) as T;
    }
    if (t == _i19.UserInteraction) {
      return _i19.UserInteraction.fromJson(data) as T;
    }
    if (t == _i20.UserPreferences) {
      return _i20.UserPreferences.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AIRecipeGeneration?>()) {
      return (data != null ? _i2.AIRecipeGeneration.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AIRecipeRequest?>()) {
      return (data != null ? _i3.AIRecipeRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AIRequestStatus?>()) {
      return (data != null ? _i4.AIRequestStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AuthResponse?>()) {
      return (data != null ? _i5.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Comment?>()) {
      return (data != null ? _i6.Comment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.CommunityPost?>()) {
      return (data != null ? _i7.CommunityPost.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.CookingStep?>()) {
      return (data != null ? _i8.CookingStep.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.DifficultyLevel?>()) {
      return (data != null ? _i9.DifficultyLevel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Greeting?>()) {
      return (data != null ? _i10.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.InteractionSummary?>()) {
      return (data != null ? _i11.InteractionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i12.InteractionTargetType?>()) {
      return (data != null ? _i12.InteractionTargetType.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i13.InteractionType?>()) {
      return (data != null ? _i13.InteractionType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.NutritionalInfo?>()) {
      return (data != null ? _i14.NutritionalInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Recipe?>()) {
      return (data != null ? _i15.Recipe.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.RecipeSource?>()) {
      return (data != null ? _i16.RecipeSource.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.SubscriptionStatus?>()) {
      return (data != null ? _i17.SubscriptionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i18.User?>()) {
      return (data != null ? _i18.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.UserInteraction?>()) {
      return (data != null ? _i19.UserInteraction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.UserPreferences?>()) {
      return (data != null ? _i20.UserPreferences.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i8.CookingStep>) {
      return (data as List).map((e) => deserialize<_i8.CookingStep>(e)).toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _i1.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    try {
      return _i21.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i22.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AIRecipeGeneration => 'AIRecipeGeneration',
      _i3.AIRecipeRequest => 'AIRecipeRequest',
      _i4.AIRequestStatus => 'AIRequestStatus',
      _i5.AuthResponse => 'AuthResponse',
      _i6.Comment => 'Comment',
      _i7.CommunityPost => 'CommunityPost',
      _i8.CookingStep => 'CookingStep',
      _i9.DifficultyLevel => 'DifficultyLevel',
      _i10.Greeting => 'Greeting',
      _i11.InteractionSummary => 'InteractionSummary',
      _i12.InteractionTargetType => 'InteractionTargetType',
      _i13.InteractionType => 'InteractionType',
      _i14.NutritionalInfo => 'NutritionalInfo',
      _i15.Recipe => 'Recipe',
      _i16.RecipeSource => 'RecipeSource',
      _i17.SubscriptionStatus => 'SubscriptionStatus',
      _i18.User => 'User',
      _i19.UserInteraction => 'UserInteraction',
      _i20.UserPreferences => 'UserPreferences',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'letscook_server.',
        '',
      );
    }

    switch (data) {
      case _i2.AIRecipeGeneration():
        return 'AIRecipeGeneration';
      case _i3.AIRecipeRequest():
        return 'AIRecipeRequest';
      case _i4.AIRequestStatus():
        return 'AIRequestStatus';
      case _i5.AuthResponse():
        return 'AuthResponse';
      case _i6.Comment():
        return 'Comment';
      case _i7.CommunityPost():
        return 'CommunityPost';
      case _i8.CookingStep():
        return 'CookingStep';
      case _i9.DifficultyLevel():
        return 'DifficultyLevel';
      case _i10.Greeting():
        return 'Greeting';
      case _i11.InteractionSummary():
        return 'InteractionSummary';
      case _i12.InteractionTargetType():
        return 'InteractionTargetType';
      case _i13.InteractionType():
        return 'InteractionType';
      case _i14.NutritionalInfo():
        return 'NutritionalInfo';
      case _i15.Recipe():
        return 'Recipe';
      case _i16.RecipeSource():
        return 'RecipeSource';
      case _i17.SubscriptionStatus():
        return 'SubscriptionStatus';
      case _i18.User():
        return 'User';
      case _i19.UserInteraction():
        return 'UserInteraction';
      case _i20.UserPreferences():
        return 'UserPreferences';
    }
    className = _i21.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i22.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AIRecipeGeneration') {
      return deserialize<_i2.AIRecipeGeneration>(data['data']);
    }
    if (dataClassName == 'AIRecipeRequest') {
      return deserialize<_i3.AIRecipeRequest>(data['data']);
    }
    if (dataClassName == 'AIRequestStatus') {
      return deserialize<_i4.AIRequestStatus>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i5.AuthResponse>(data['data']);
    }
    if (dataClassName == 'Comment') {
      return deserialize<_i6.Comment>(data['data']);
    }
    if (dataClassName == 'CommunityPost') {
      return deserialize<_i7.CommunityPost>(data['data']);
    }
    if (dataClassName == 'CookingStep') {
      return deserialize<_i8.CookingStep>(data['data']);
    }
    if (dataClassName == 'DifficultyLevel') {
      return deserialize<_i9.DifficultyLevel>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i10.Greeting>(data['data']);
    }
    if (dataClassName == 'InteractionSummary') {
      return deserialize<_i11.InteractionSummary>(data['data']);
    }
    if (dataClassName == 'InteractionTargetType') {
      return deserialize<_i12.InteractionTargetType>(data['data']);
    }
    if (dataClassName == 'InteractionType') {
      return deserialize<_i13.InteractionType>(data['data']);
    }
    if (dataClassName == 'NutritionalInfo') {
      return deserialize<_i14.NutritionalInfo>(data['data']);
    }
    if (dataClassName == 'Recipe') {
      return deserialize<_i15.Recipe>(data['data']);
    }
    if (dataClassName == 'RecipeSource') {
      return deserialize<_i16.RecipeSource>(data['data']);
    }
    if (dataClassName == 'SubscriptionStatus') {
      return deserialize<_i17.SubscriptionStatus>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i18.User>(data['data']);
    }
    if (dataClassName == 'UserInteraction') {
      return deserialize<_i19.UserInteraction>(data['data']);
    }
    if (dataClassName == 'UserPreferences') {
      return deserialize<_i20.UserPreferences>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i21.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i22.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i21.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i22.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
