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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i3;
import 'greetings/greeting.dart' as _i4;
import 'ai_recipe_generation.dart' as _i5;
import 'ai_recipe_request.dart' as _i6;
import 'ai_request_status.dart' as _i7;
import 'auth_response.dart' as _i8;
import 'comment.dart' as _i9;
import 'community_post.dart' as _i10;
import 'cooking_step.dart' as _i11;
import 'difficulty_level.dart' as _i12;
import 'interaction_summary.dart' as _i13;
import 'interaction_target_type.dart' as _i14;
import 'interaction_type.dart' as _i15;
import 'nutritional_info.dart' as _i16;
import 'recipe.dart' as _i17;
import 'recipe_source.dart' as _i18;
import 'subscription_status.dart' as _i19;
import 'user.dart' as _i20;
import 'user_interaction.dart' as _i21;
import 'user_preferences.dart' as _i22;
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

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'ai_recipe_requests',
      dartName: 'AIRecipeRequest',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'ai_recipe_requests_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'prompt',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'ingredients',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'dietaryRestrictions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _i2.ColumnDefinition(
          name: 'cuisine',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'difficulty',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'protocol:DifficultyLevel?',
        ),
        _i2.ColumnDefinition(
          name: 'maxDuration',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'servings',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:AIRequestStatus',
        ),
        _i2.ColumnDefinition(
          name: 'generatedRecipeId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'errorMessage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'ai_recipe_requests_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'comments',
      dartName: 'Comment',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'comments_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'authorId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'postId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'recipeId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'parentCommentId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'content',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'likesCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'comments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'community_posts',
      dartName: 'CommunityPost',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'community_posts_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'authorId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'recipeId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'content',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'imageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'likesCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'commentsCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'sharesCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'community_posts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'recipes',
      dartName: 'Recipe',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'recipes_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'imageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'ingredients',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _i2.ColumnDefinition(
          name: 'steps',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CookingStep>',
        ),
        _i2.ColumnDefinition(
          name: 'nutritionalInfo',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:NutritionalInfo?',
        ),
        _i2.ColumnDefinition(
          name: 'cuisine',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'difficulty',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:DifficultyLevel',
        ),
        _i2.ColumnDefinition(
          name: 'durationMinutes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'servings',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'tags',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _i2.ColumnDefinition(
          name: 'rating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'ratingCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'source',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:RecipeSource',
        ),
        _i2.ColumnDefinition(
          name: 'authorId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'authorName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isPublic',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'recipes_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_interactions',
      dartName: 'UserInteraction',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user_interactions_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'targetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'targetType',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:InteractionTargetType',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:InteractionType',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'metadata',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,String>?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_interactions_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'users',
      dartName: 'User',
      schema: 'public',
      module: 'letscook_server',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'users_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'profileImageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'preferences',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:UserPreferences?',
        ),
        _i2.ColumnDefinition(
          name: 'subscriptionStatus',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'protocol:SubscriptionStatus',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'users_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i4.Greeting) {
      return _i4.Greeting.fromJson(data) as T;
    }
    if (t == _i5.AIRecipeGeneration) {
      return _i5.AIRecipeGeneration.fromJson(data) as T;
    }
    if (t == _i6.AIRecipeRequest) {
      return _i6.AIRecipeRequest.fromJson(data) as T;
    }
    if (t == _i7.AIRequestStatus) {
      return _i7.AIRequestStatus.fromJson(data) as T;
    }
    if (t == _i8.AuthResponse) {
      return _i8.AuthResponse.fromJson(data) as T;
    }
    if (t == _i9.Comment) {
      return _i9.Comment.fromJson(data) as T;
    }
    if (t == _i10.CommunityPost) {
      return _i10.CommunityPost.fromJson(data) as T;
    }
    if (t == _i11.CookingStep) {
      return _i11.CookingStep.fromJson(data) as T;
    }
    if (t == _i12.DifficultyLevel) {
      return _i12.DifficultyLevel.fromJson(data) as T;
    }
    if (t == _i13.InteractionSummary) {
      return _i13.InteractionSummary.fromJson(data) as T;
    }
    if (t == _i14.InteractionTargetType) {
      return _i14.InteractionTargetType.fromJson(data) as T;
    }
    if (t == _i15.InteractionType) {
      return _i15.InteractionType.fromJson(data) as T;
    }
    if (t == _i16.NutritionalInfo) {
      return _i16.NutritionalInfo.fromJson(data) as T;
    }
    if (t == _i17.Recipe) {
      return _i17.Recipe.fromJson(data) as T;
    }
    if (t == _i18.RecipeSource) {
      return _i18.RecipeSource.fromJson(data) as T;
    }
    if (t == _i19.SubscriptionStatus) {
      return _i19.SubscriptionStatus.fromJson(data) as T;
    }
    if (t == _i20.User) {
      return _i20.User.fromJson(data) as T;
    }
    if (t == _i21.UserInteraction) {
      return _i21.UserInteraction.fromJson(data) as T;
    }
    if (t == _i22.UserPreferences) {
      return _i22.UserPreferences.fromJson(data) as T;
    }
    if (t == _i1.getType<_i4.Greeting?>()) {
      return (data != null ? _i4.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AIRecipeGeneration?>()) {
      return (data != null ? _i5.AIRecipeGeneration.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AIRecipeRequest?>()) {
      return (data != null ? _i6.AIRecipeRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AIRequestStatus?>()) {
      return (data != null ? _i7.AIRequestStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.AuthResponse?>()) {
      return (data != null ? _i8.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Comment?>()) {
      return (data != null ? _i9.Comment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.CommunityPost?>()) {
      return (data != null ? _i10.CommunityPost.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.CookingStep?>()) {
      return (data != null ? _i11.CookingStep.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.DifficultyLevel?>()) {
      return (data != null ? _i12.DifficultyLevel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.InteractionSummary?>()) {
      return (data != null ? _i13.InteractionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i14.InteractionTargetType?>()) {
      return (data != null ? _i14.InteractionTargetType.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i15.InteractionType?>()) {
      return (data != null ? _i15.InteractionType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.NutritionalInfo?>()) {
      return (data != null ? _i16.NutritionalInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Recipe?>()) {
      return (data != null ? _i17.Recipe.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.RecipeSource?>()) {
      return (data != null ? _i18.RecipeSource.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.SubscriptionStatus?>()) {
      return (data != null ? _i19.SubscriptionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i20.User?>()) {
      return (data != null ? _i20.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.UserInteraction?>()) {
      return (data != null ? _i21.UserInteraction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.UserPreferences?>()) {
      return (data != null ? _i22.UserPreferences.fromJson(data) : null) as T;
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
    if (t == List<_i11.CookingStep>) {
      return (data as List)
          .map((e) => deserialize<_i11.CookingStep>(e))
          .toList() as T;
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
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i4.Greeting) {
      return 'Greeting';
    }
    if (data is _i5.AIRecipeGeneration) {
      return 'AIRecipeGeneration';
    }
    if (data is _i6.AIRecipeRequest) {
      return 'AIRecipeRequest';
    }
    if (data is _i7.AIRequestStatus) {
      return 'AIRequestStatus';
    }
    if (data is _i8.AuthResponse) {
      return 'AuthResponse';
    }
    if (data is _i9.Comment) {
      return 'Comment';
    }
    if (data is _i10.CommunityPost) {
      return 'CommunityPost';
    }
    if (data is _i11.CookingStep) {
      return 'CookingStep';
    }
    if (data is _i12.DifficultyLevel) {
      return 'DifficultyLevel';
    }
    if (data is _i13.InteractionSummary) {
      return 'InteractionSummary';
    }
    if (data is _i14.InteractionTargetType) {
      return 'InteractionTargetType';
    }
    if (data is _i15.InteractionType) {
      return 'InteractionType';
    }
    if (data is _i16.NutritionalInfo) {
      return 'NutritionalInfo';
    }
    if (data is _i17.Recipe) {
      return 'Recipe';
    }
    if (data is _i18.RecipeSource) {
      return 'RecipeSource';
    }
    if (data is _i19.SubscriptionStatus) {
      return 'SubscriptionStatus';
    }
    if (data is _i20.User) {
      return 'User';
    }
    if (data is _i21.UserInteraction) {
      return 'UserInteraction';
    }
    if (data is _i22.UserPreferences) {
      return 'UserPreferences';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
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
      return deserialize<_i4.Greeting>(data['data']);
    }
    if (dataClassName == 'AIRecipeGeneration') {
      return deserialize<_i5.AIRecipeGeneration>(data['data']);
    }
    if (dataClassName == 'AIRecipeRequest') {
      return deserialize<_i6.AIRecipeRequest>(data['data']);
    }
    if (dataClassName == 'AIRequestStatus') {
      return deserialize<_i7.AIRequestStatus>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i8.AuthResponse>(data['data']);
    }
    if (dataClassName == 'Comment') {
      return deserialize<_i9.Comment>(data['data']);
    }
    if (dataClassName == 'CommunityPost') {
      return deserialize<_i10.CommunityPost>(data['data']);
    }
    if (dataClassName == 'CookingStep') {
      return deserialize<_i11.CookingStep>(data['data']);
    }
    if (dataClassName == 'DifficultyLevel') {
      return deserialize<_i12.DifficultyLevel>(data['data']);
    }
    if (dataClassName == 'InteractionSummary') {
      return deserialize<_i13.InteractionSummary>(data['data']);
    }
    if (dataClassName == 'InteractionTargetType') {
      return deserialize<_i14.InteractionTargetType>(data['data']);
    }
    if (dataClassName == 'InteractionType') {
      return deserialize<_i15.InteractionType>(data['data']);
    }
    if (dataClassName == 'NutritionalInfo') {
      return deserialize<_i16.NutritionalInfo>(data['data']);
    }
    if (dataClassName == 'Recipe') {
      return deserialize<_i17.Recipe>(data['data']);
    }
    if (dataClassName == 'RecipeSource') {
      return deserialize<_i18.RecipeSource>(data['data']);
    }
    if (dataClassName == 'SubscriptionStatus') {
      return deserialize<_i19.SubscriptionStatus>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i20.User>(data['data']);
    }
    if (dataClassName == 'UserInteraction') {
      return deserialize<_i21.UserInteraction>(data['data']);
    }
    if (dataClassName == 'UserPreferences') {
      return deserialize<_i22.UserPreferences>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i3.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i6.AIRecipeRequest:
        return _i6.AIRecipeRequest.t;
      case _i9.Comment:
        return _i9.Comment.t;
      case _i10.CommunityPost:
        return _i10.CommunityPost.t;
      case _i17.Recipe:
        return _i17.Recipe.t;
      case _i20.User:
        return _i20.User.t;
      case _i21.UserInteraction:
        return _i21.UserInteraction.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'letscook_server';
}
