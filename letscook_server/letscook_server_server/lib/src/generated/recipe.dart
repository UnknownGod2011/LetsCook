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
import 'package:serverpod/serverpod.dart' show Session, Transaction;
import 'package:serverpod/database.dart';
import 'cooking_step.dart' as _i2;
import 'nutritional_info.dart' as _i3;
import 'difficulty_level.dart' as _i4;
import 'recipe_source.dart' as _i5;

abstract class Recipe implements _i1.TableRow, _i1.ProtocolSerialization {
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
      ingredients: (jsonSerialization['ingredients'] as List)
          .map((e) => e as String)
          .toList(),
      steps: (jsonSerialization['steps'] as List)
          .map((e) => _i2.CookingStep.fromJson((e as Map<String, dynamic>)))
          .toList(),
      nutritionalInfo: jsonSerialization['nutritionalInfo'] == null
          ? null
          : _i3.NutritionalInfo.fromJson(
              (jsonSerialization['nutritionalInfo'] as Map<String, dynamic>)),
      cuisine: jsonSerialization['cuisine'] as String,
      difficulty: _i4.DifficultyLevel.fromJson(
          (jsonSerialization['difficulty'] as int)),
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      servings: jsonSerialization['servings'] as int,
      tags:
          (jsonSerialization['tags'] as List).map((e) => e as String).toList(),
      rating: (jsonSerialization['rating'] as num).toDouble(),
      ratingCount: jsonSerialization['ratingCount'] as int,
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      updatedAt:
          DateTime.parse(jsonSerialization['updatedAt']),
      source: _i5.RecipeSource.fromJson((jsonSerialization['source'] as int)),
      authorId: jsonSerialization['authorId'] as int?,
      authorName: jsonSerialization['authorName'] as String?,
      isPublic: jsonSerialization['isPublic'] as bool,
      isActive: jsonSerialization['isActive'] as bool,
    );
  }

  static final t = RecipeTable();

  static const db = RecipeRepository._();

  @override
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

  @override
  _i1.Table get table => t;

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
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'ingredients': ingredients,
      'steps': steps.toJson(valueToJson: (v) => v.toIso8601String()),
      if (nutritionalInfo != null) 'nutritionalInfo': nutritionalInfo?.toJsonForProtocol(),
      'cuisine': cuisine,
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'servings': servings,
      'tags': tags,
      'rating': rating,
      'ratingCount': ratingCount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'source': source.toJson(),
      if (authorId != null) 'authorId': authorId,
      if (authorName != null) 'authorName': authorName,
      'isPublic': isPublic,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'ingredients': ingredients,
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nutritionalInfo != null)
        'nutritionalInfo': nutritionalInfo?.toJsonForProtocol(),
      'cuisine': cuisine,
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'servings': servings,
      'tags': tags,
      'rating': rating,
      'ratingCount': ratingCount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'source': source.toJson(),
      if (authorId != null) 'authorId': authorId,
      if (authorName != null) 'authorName': authorName,
      'isPublic': isPublic,
      'isActive': isActive,
    };
  }

  static RecipeInclude include() {
    return RecipeInclude._();
  }

  static RecipeIncludeList includeList({
    WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<RecipeTable>? orderByList,
    RecipeInclude? include,
  }) {
    return RecipeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recipe.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Recipe.t),
      include: include,
    );
  }

  @override
  String toString() {
    return toString();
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

class RecipeTable extends _i1.Table {
  RecipeTable({super.tableRelation}) : super(tableName: 'recipes') {
    name = ColumnString(
      'name',
      this,
    );
    description = ColumnString(
      'description',
      this,
    );
    imageUrl = ColumnString(
      'imageUrl',
      this,
    );
    ingredients = ColumnSerializable(
      'ingredients',
      this,
    );
    steps = ColumnSerializable(
      'steps',
      this,
    );
    nutritionalInfo = ColumnSerializable(
      'nutritionalInfo',
      this,
    );
    cuisine = ColumnString(
      'cuisine',
      this,
    );
    difficulty = ColumnEnum(
      'difficulty',
      this,
      EnumSerialization.byIndex,
    );
    durationMinutes = ColumnInt(
      'durationMinutes',
      this,
    );
    servings = ColumnInt(
      'servings',
      this,
    );
    tags = ColumnSerializable(
      'tags',
      this,
    );
    rating = ColumnDouble(
      'rating',
      this,
    );
    ratingCount = ColumnInt(
      'ratingCount',
      this,
    );
    createdAt = ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = ColumnDateTime(
      'updatedAt',
      this,
    );
    source = ColumnEnum(
      'source',
      this,
      EnumSerialization.byIndex,
    );
    authorId = ColumnInt(
      'authorId',
      this,
    );
    authorName = ColumnString(
      'authorName',
      this,
    );
    isPublic = ColumnBool(
      'isPublic',
      this,
    );
    isActive = ColumnBool(
      'isActive',
      this,
    );
  }

  late final ColumnString name;

  late final ColumnString description;

  late final ColumnString imageUrl;

  late final ColumnSerializable ingredients;

  late final ColumnSerializable steps;

  late final ColumnSerializable nutritionalInfo;

  late final ColumnString cuisine;

  late final ColumnEnum<_i4.DifficultyLevel> difficulty;

  late final ColumnInt durationMinutes;

  late final ColumnInt servings;

  late final ColumnSerializable tags;

  late final ColumnDouble rating;

  late final ColumnInt ratingCount;

  late final ColumnDateTime createdAt;

  late final ColumnDateTime updatedAt;

  late final ColumnEnum<_i5.RecipeSource> source;

  late final ColumnInt authorId;

  late final ColumnString authorName;

  late final ColumnBool isPublic;

  late final ColumnBool isActive;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        description,
        imageUrl,
        ingredients,
        steps,
        nutritionalInfo,
        cuisine,
        difficulty,
        durationMinutes,
        servings,
        tags,
        rating,
        ratingCount,
        createdAt,
        updatedAt,
        source,
        authorId,
        authorName,
        isPublic,
        isActive,
      ];
}

class RecipeInclude extends _i1.IncludeObject {
  RecipeInclude._();

  @override
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => Recipe.t;
}

class RecipeIncludeList extends _i1.IncludeList {
  RecipeIncludeList._({
    WhereExpressionBuilder<RecipeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(Recipe.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => Recipe.t;
}

class RecipeRepository {
  const RecipeRepository._();

  /// Returns a list of [Recipe]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Recipe>> find(
    Session session, {
    WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<RecipeTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.find<Recipe>(
      where: where?.call(Recipe.t),
      orderBy: orderBy?.call(Recipe.t),
      orderByList: orderByList?.call(Recipe.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Recipe] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Recipe?> findFirstRow(
    Session session, {
    WhereExpressionBuilder<RecipeTable>? where,
    int? offset,
    OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<RecipeTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Recipe>(
      where: where?.call(Recipe.t),
      orderBy: orderBy?.call(Recipe.t),
      orderByList: orderByList?.call(Recipe.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Recipe] by its [id] or null if no such row exists.
  Future<Recipe?> findById(
    Session session,
    int id, {
    Transaction? transaction,
  }) async {
    return session.db.findById<Recipe>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Recipe]s in the list and returns the inserted rows.
  ///
  /// The returned [Recipe]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Recipe>> insert(
    Session session,
    List<Recipe> rows, {
    Transaction? transaction,
  }) async {
    return session.db.insert<Recipe>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Recipe] and returns the inserted row.
  ///
  /// The returned [Recipe] will have its `id` field set.
  Future<Recipe> insertRow(
    Session session,
    Recipe row, {
    Transaction? transaction,
  }) async {
    return session.db.insertRow<Recipe>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Recipe]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Recipe>> update(
    Session session,
    List<Recipe> rows, {
    ColumnSelections<RecipeTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.update<Recipe>(
      rows,
      columns: columns?.call(Recipe.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Recipe]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Recipe> updateRow(
    Session session,
    Recipe row, {
    ColumnSelections<RecipeTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<Recipe>(
      row,
      columns: columns?.call(Recipe.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Recipe]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Recipe>> delete(
    Session session,
    List<Recipe> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<Recipe>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Recipe].
  Future<Recipe> deleteRow(
    Session session,
    Recipe row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<Recipe>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Recipe>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<RecipeTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Recipe>(
      where: where(Recipe.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<Recipe>(
      where: where?.call(Recipe.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
