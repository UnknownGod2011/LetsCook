/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'greetings/greeting.dart' as _i2;
import 'ai_recipe_generation.dart' as _i3;
import 'ai_recipe_request.dart' as _i4;
import 'ai_request_status.dart' as _i5;
import 'auth_response.dart' as _i6;
import 'comment.dart' as _i7;
import 'community_post.dart' as _i8;
import 'cooking_step.dart' as _i9;
import 'difficulty_level.dart' as _i10;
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
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i21;
export 'greetings/greeting.dart';
export 'ai_recipe_generation.dart';
export 'ai_recipe_request.dart';
export 'ai_request_status.dart';
export 'auth_response.dart';
export 'comment.dart';
export 'community_post.dart';
export 'cooking_step.dart';
export 'difficulty_level.dart';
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

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.AIRecipeGeneration) {
      return _i3.AIRecipeGeneration.fromJson(data) as T;
    }
    if (t == _i4.AIRecipeRequest) {
      return _i4.AIRecipeRequest.fromJson(data) as T;
    }
    if (t == _i5.AIRequestStatus) {
      return _i5.AIRequestStatus.fromJson(data) as T;
    }
    if (t == _i6.AuthResponse) {
      return _i6.AuthResponse.fromJson(data) as T;
    }
    if (t == _i7.Comment) {
      return _i7.Comment.fromJson(data) as T;
    }
    if (t == _i8.CommunityPost) {
      return _i8.CommunityPost.fromJson(data) as T;
    }
    if (t == _i9.CookingStep) {
      return _i9.CookingStep.fromJson(data) as T;
    }
    if (t == _i10.DifficultyLevel) {
      return _i10.DifficultyLevel.fromJson(data) as T;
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
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AIRecipeGeneration?>()) {
      return (data != null ? _i3.AIRecipeGeneration.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AIRecipeRequest?>()) {
      return (data != null ? _i4.AIRecipeRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AIRequestStatus?>()) {
      return (data != null ? _i5.AIRequestStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AuthResponse?>()) {
      return (data != null ? _i6.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Comment?>()) {
      return (data != null ? _i7.Comment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.CommunityPost?>()) {
      return (data != null ? _i8.CommunityPost.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.CookingStep?>()) {
      return (data != null ? _i9.CookingStep.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.DifficultyLevel?>()) {
      return (data != null ? _i10.DifficultyLevel.fromJson(data) : null) as T;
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
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i9.CookingStep>) {
      return (data as List).map((e) => deserialize<_i9.CookingStep>(e)).toList()
          as T;
    }
    if (t == _i1.getType<Map<String, String>?>()) {
      return (data != null
          ? (data as Map).map((k, v) =>
              MapEntry(deserialize<String>(k), deserialize<String>(v)))
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as T;
    }
    try {
      return _i21.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Greeting) {
      return 'Greeting';
    }
    if (data is _i3.AIRecipeGeneration) {
      return 'AIRecipeGeneration';
    }
    if (data is _i4.AIRecipeRequest) {
      return 'AIRecipeRequest';
    }
    if (data is _i5.AIRequestStatus) {
      return 'AIRequestStatus';
    }
    if (data is _i6.AuthResponse) {
      return 'AuthResponse';
    }
    if (data is _i7.Comment) {
      return 'Comment';
    }
    if (data is _i8.CommunityPost) {
      return 'CommunityPost';
    }
    if (data is _i9.CookingStep) {
      return 'CookingStep';
    }
    if (data is _i10.DifficultyLevel) {
      return 'DifficultyLevel';
    }
    if (data is _i11.InteractionSummary) {
      return 'InteractionSummary';
    }
    if (data is _i12.InteractionTargetType) {
      return 'InteractionTargetType';
    }
    if (data is _i13.InteractionType) {
      return 'InteractionType';
    }
    if (data is _i14.NutritionalInfo) {
      return 'NutritionalInfo';
    }
    if (data is _i15.Recipe) {
      return 'Recipe';
    }
    if (data is _i16.RecipeSource) {
      return 'RecipeSource';
    }
    if (data is _i17.SubscriptionStatus) {
      return 'SubscriptionStatus';
    }
    if (data is _i18.User) {
      return 'User';
    }
    if (data is _i19.UserInteraction) {
      return 'UserInteraction';
    }
    if (data is _i20.UserPreferences) {
      return 'UserPreferences';
    }
    className = _i21.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'AIRecipeGeneration') {
      return deserialize<_i3.AIRecipeGeneration>(data['data']);
    }
    if (dataClassName == 'AIRecipeRequest') {
      return deserialize<_i4.AIRecipeRequest>(data['data']);
    }
    if (dataClassName == 'AIRequestStatus') {
      return deserialize<_i5.AIRequestStatus>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i6.AuthResponse>(data['data']);
    }
    if (dataClassName == 'Comment') {
      return deserialize<_i7.Comment>(data['data']);
    }
    if (dataClassName == 'CommunityPost') {
      return deserialize<_i8.CommunityPost>(data['data']);
    }
    if (dataClassName == 'CookingStep') {
      return deserialize<_i9.CookingStep>(data['data']);
    }
    if (dataClassName == 'DifficultyLevel') {
      return deserialize<_i10.DifficultyLevel>(data['data']);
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
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i21.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
