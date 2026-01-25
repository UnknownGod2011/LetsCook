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
import 'cooking_step.dart' as _i2;
import 'nutritional_info.dart' as _i3;
import 'difficulty_level.dart' as _i4;
import 'recipe_source.dart' as _i5;
import 'package:letscook_server_server/src/generated/protocol.dart' as _i6;

abstract class Recipe implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Recipe',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'ingredients': ingredients.toJson(),
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nutritionalInfo != null)
        'nutritionalInfo': nutritionalInfo?.toJsonForProtocol(),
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

  static RecipeInclude include() {
    return RecipeInclude._();
  }

  static RecipeIncludeList includeList({
    _i1.WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeTable>? orderByList,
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

class RecipeUpdateTable extends _i1.UpdateTable<RecipeTable> {
  RecipeUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> imageUrl(String? value) => _i1.ColumnValue(
    table.imageUrl,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> ingredients(List<String> value) =>
      _i1.ColumnValue(
        table.ingredients,
        value,
      );

  _i1.ColumnValue<List<_i2.CookingStep>, List<_i2.CookingStep>> steps(
    List<_i2.CookingStep> value,
  ) => _i1.ColumnValue(
    table.steps,
    value,
  );

  _i1.ColumnValue<_i3.NutritionalInfo, _i3.NutritionalInfo> nutritionalInfo(
    _i3.NutritionalInfo? value,
  ) => _i1.ColumnValue(
    table.nutritionalInfo,
    value,
  );

  _i1.ColumnValue<String, String> cuisine(String value) => _i1.ColumnValue(
    table.cuisine,
    value,
  );

  _i1.ColumnValue<_i4.DifficultyLevel, _i4.DifficultyLevel> difficulty(
    _i4.DifficultyLevel value,
  ) => _i1.ColumnValue(
    table.difficulty,
    value,
  );

  _i1.ColumnValue<int, int> durationMinutes(int value) => _i1.ColumnValue(
    table.durationMinutes,
    value,
  );

  _i1.ColumnValue<int, int> servings(int value) => _i1.ColumnValue(
    table.servings,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _i1.ColumnValue(
        table.tags,
        value,
      );

  _i1.ColumnValue<double, double> rating(double value) => _i1.ColumnValue(
    table.rating,
    value,
  );

  _i1.ColumnValue<int, int> ratingCount(int value) => _i1.ColumnValue(
    table.ratingCount,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );

  _i1.ColumnValue<_i5.RecipeSource, _i5.RecipeSource> source(
    _i5.RecipeSource value,
  ) => _i1.ColumnValue(
    table.source,
    value,
  );

  _i1.ColumnValue<int, int> authorId(int? value) => _i1.ColumnValue(
    table.authorId,
    value,
  );

  _i1.ColumnValue<String, String> authorName(String? value) => _i1.ColumnValue(
    table.authorName,
    value,
  );

  _i1.ColumnValue<bool, bool> isPublic(bool value) => _i1.ColumnValue(
    table.isPublic,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
    value,
  );
}

class RecipeTable extends _i1.Table<int?> {
  RecipeTable({super.tableRelation}) : super(tableName: 'recipes') {
    updateTable = RecipeUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    imageUrl = _i1.ColumnString(
      'imageUrl',
      this,
    );
    ingredients = _i1.ColumnSerializable<List<String>>(
      'ingredients',
      this,
    );
    steps = _i1.ColumnSerializable<List<_i2.CookingStep>>(
      'steps',
      this,
    );
    nutritionalInfo = _i1.ColumnSerializable<_i3.NutritionalInfo>(
      'nutritionalInfo',
      this,
    );
    cuisine = _i1.ColumnString(
      'cuisine',
      this,
    );
    difficulty = _i1.ColumnEnum(
      'difficulty',
      this,
      _i1.EnumSerialization.byName,
    );
    durationMinutes = _i1.ColumnInt(
      'durationMinutes',
      this,
    );
    servings = _i1.ColumnInt(
      'servings',
      this,
    );
    tags = _i1.ColumnSerializable<List<String>>(
      'tags',
      this,
    );
    rating = _i1.ColumnDouble(
      'rating',
      this,
    );
    ratingCount = _i1.ColumnInt(
      'ratingCount',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
    source = _i1.ColumnEnum(
      'source',
      this,
      _i1.EnumSerialization.byName,
    );
    authorId = _i1.ColumnInt(
      'authorId',
      this,
    );
    authorName = _i1.ColumnString(
      'authorName',
      this,
    );
    isPublic = _i1.ColumnBool(
      'isPublic',
      this,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
    );
  }

  late final RecipeUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnString imageUrl;

  late final _i1.ColumnSerializable<List<String>> ingredients;

  late final _i1.ColumnSerializable<List<_i2.CookingStep>> steps;

  late final _i1.ColumnSerializable<_i3.NutritionalInfo> nutritionalInfo;

  late final _i1.ColumnString cuisine;

  late final _i1.ColumnEnum<_i4.DifficultyLevel> difficulty;

  late final _i1.ColumnInt durationMinutes;

  late final _i1.ColumnInt servings;

  late final _i1.ColumnSerializable<List<String>> tags;

  late final _i1.ColumnDouble rating;

  late final _i1.ColumnInt ratingCount;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnEnum<_i5.RecipeSource> source;

  late final _i1.ColumnInt authorId;

  late final _i1.ColumnString authorName;

  late final _i1.ColumnBool isPublic;

  late final _i1.ColumnBool isActive;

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
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Recipe.t;
}

class RecipeIncludeList extends _i1.IncludeList {
  RecipeIncludeList._({
    _i1.WhereExpressionBuilder<RecipeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Recipe.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Recipe.t;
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RecipeTable>? where,
    int? offset,
    _i1.OrderByBuilder<RecipeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<Recipe> rows, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    Recipe row, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<Recipe> rows, {
    _i1.ColumnSelections<RecipeTable>? columns,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    Recipe row, {
    _i1.ColumnSelections<RecipeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Recipe>(
      row,
      columns: columns?.call(Recipe.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Recipe] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Recipe?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RecipeUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Recipe>(
      id,
      columnValues: columnValues(Recipe.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Recipe]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Recipe>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RecipeUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RecipeTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeTable>? orderBy,
    _i1.OrderByListBuilder<RecipeTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Recipe>(
      columnValues: columnValues(Recipe.t.updateTable),
      where: where(Recipe.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recipe.t),
      orderByList: orderByList?.call(Recipe.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Recipe]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Recipe>> delete(
    _i1.Session session,
    List<Recipe> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Recipe>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Recipe].
  Future<Recipe> deleteRow(
    _i1.Session session,
    Recipe row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Recipe>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Recipe>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RecipeTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Recipe>(
      where: where(Recipe.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RecipeTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Recipe>(
      where: where?.call(Recipe.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
