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
import 'difficulty_level.dart' as _i2;
import 'ai_request_status.dart' as _i3;

abstract class AIRecipeRequest
    implements _i1.TableRow, _i1.ProtocolSerialization {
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
      ingredients: (jsonSerialization['ingredients'] as List?)
          ?.map((e) => e as String)
          .toList(),
      dietaryRestrictions: (jsonSerialization['dietaryRestrictions'] as List?)
          ?.map((e) => e as String)
          .toList(),
      cuisine: jsonSerialization['cuisine'] as String?,
      difficulty: jsonSerialization['difficulty'] == null
          ? null
          : _i2.DifficultyLevel.fromJson(
              (jsonSerialization['difficulty'] as int)),
      maxDuration: jsonSerialization['maxDuration'] as int?,
      servings: jsonSerialization['servings'] as int?,
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      status:
          _i3.AIRequestStatus.fromJson((jsonSerialization['status'] as int)),
      generatedRecipeId: jsonSerialization['generatedRecipeId'] as int?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
    );
  }

  static final t = AIRecipeRequestTable();

  static const db = AIRecipeRequestRepository._();

  @override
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

  @override
  _i1.Table get table => t;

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
      if (id != null) 'id': id,
      'userId': userId,
      'prompt': prompt,
      if (ingredients != null) 'ingredients': ingredients,
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions,
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
      if (maxDuration != null) 'maxDuration': maxDuration,
      if (servings != null) 'servings': servings,
      'createdAt': createdAt.toIso8601String(),
      'status': status.toJson(),
      if (generatedRecipeId != null) 'generatedRecipeId': generatedRecipeId,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'prompt': prompt,
      if (ingredients != null) 'ingredients': ingredients,
      if (dietaryRestrictions != null)
        'dietaryRestrictions': dietaryRestrictions,
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
      if (maxDuration != null) 'maxDuration': maxDuration,
      if (servings != null) 'servings': servings,
      'createdAt': createdAt.toIso8601String(),
      'status': status.toJson(),
      if (generatedRecipeId != null) 'generatedRecipeId': generatedRecipeId,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  static AIRecipeRequestInclude include() {
    return AIRecipeRequestInclude._();
  }

  static AIRecipeRequestIncludeList includeList({
    WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    AIRecipeRequestInclude? include,
  }) {
    return AIRecipeRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIRecipeRequest.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AIRecipeRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return toString();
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
      difficulty:
          difficulty is _i2.DifficultyLevel? ? difficulty : this.difficulty,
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

class AIRecipeRequestTable extends _i1.Table {
  AIRecipeRequestTable({super.tableRelation})
      : super(tableName: 'ai_recipe_requests') {
    userId = ColumnInt(
      'userId',
      this,
    );
    prompt = ColumnString(
      'prompt',
      this,
    );
    ingredients = ColumnSerializable(
      'ingredients',
      this,
    );
    dietaryRestrictions = ColumnSerializable(
      'dietaryRestrictions',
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
    maxDuration = ColumnInt(
      'maxDuration',
      this,
    );
    servings = ColumnInt(
      'servings',
      this,
    );
    createdAt = ColumnDateTime(
      'createdAt',
      this,
    );
    status = ColumnEnum(
      'status',
      this,
      EnumSerialization.byIndex,
    );
    generatedRecipeId = ColumnInt(
      'generatedRecipeId',
      this,
    );
    errorMessage = ColumnString(
      'errorMessage',
      this,
    );
  }

  late final ColumnInt userId;

  late final ColumnString prompt;

  late final ColumnSerializable ingredients;

  late final ColumnSerializable dietaryRestrictions;

  late final ColumnString cuisine;

  late final ColumnEnum<_i2.DifficultyLevel> difficulty;

  late final ColumnInt maxDuration;

  late final ColumnInt servings;

  late final ColumnDateTime createdAt;

  late final ColumnEnum<_i3.AIRequestStatus> status;

  late final ColumnInt generatedRecipeId;

  late final ColumnString errorMessage;

  @override
  List<_i1.Column> get columns => [
        id,
        userId,
        prompt,
        ingredients,
        dietaryRestrictions,
        cuisine,
        difficulty,
        maxDuration,
        servings,
        createdAt,
        status,
        generatedRecipeId,
        errorMessage,
      ];
}

class AIRecipeRequestInclude extends _i1.IncludeObject {
  AIRecipeRequestInclude._();

  @override
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => AIRecipeRequest.t;
}

class AIRecipeRequestIncludeList extends _i1.IncludeList {
  AIRecipeRequestIncludeList._({
    WhereExpressionBuilder<AIRecipeRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(AIRecipeRequest.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => AIRecipeRequest.t;
}

class AIRecipeRequestRepository {
  const AIRecipeRequestRepository._();

  /// Returns a list of [AIRecipeRequest]s matching the given query parameters.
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
  Future<List<AIRecipeRequest>> find(
    Session session, {
    WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.find<AIRecipeRequest>(
      where: where?.call(AIRecipeRequest.t),
      orderBy: orderBy?.call(AIRecipeRequest.t),
      orderByList: orderByList?.call(AIRecipeRequest.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [AIRecipeRequest] matching the given query parameters.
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
  Future<AIRecipeRequest?> findFirstRow(
    Session session, {
    WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? offset,
    OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.findFirstRow<AIRecipeRequest>(
      where: where?.call(AIRecipeRequest.t),
      orderBy: orderBy?.call(AIRecipeRequest.t),
      orderByList: orderByList?.call(AIRecipeRequest.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [AIRecipeRequest] by its [id] or null if no such row exists.
  Future<AIRecipeRequest?> findById(
    Session session,
    int id, {
    Transaction? transaction,
  }) async {
    return session.db.findById<AIRecipeRequest>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [AIRecipeRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [AIRecipeRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<AIRecipeRequest>> insert(
    Session session,
    List<AIRecipeRequest> rows, {
    Transaction? transaction,
  }) async {
    return session.db.insert<AIRecipeRequest>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [AIRecipeRequest] and returns the inserted row.
  ///
  /// The returned [AIRecipeRequest] will have its `id` field set.
  Future<AIRecipeRequest> insertRow(
    Session session,
    AIRecipeRequest row, {
    Transaction? transaction,
  }) async {
    return session.db.insertRow<AIRecipeRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AIRecipeRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AIRecipeRequest>> update(
    Session session,
    List<AIRecipeRequest> rows, {
    ColumnSelections<AIRecipeRequestTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.update<AIRecipeRequest>(
      rows,
      columns: columns?.call(AIRecipeRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIRecipeRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AIRecipeRequest> updateRow(
    Session session,
    AIRecipeRequest row, {
    ColumnSelections<AIRecipeRequestTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<AIRecipeRequest>(
      row,
      columns: columns?.call(AIRecipeRequest.t),
      transaction: transaction,
    );
  }

  /// Deletes all [AIRecipeRequest]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AIRecipeRequest>> delete(
    Session session,
    List<AIRecipeRequest> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<AIRecipeRequest>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AIRecipeRequest].
  Future<AIRecipeRequest> deleteRow(
    Session session,
    AIRecipeRequest row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<AIRecipeRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AIRecipeRequest>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<AIRecipeRequestTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AIRecipeRequest>(
      where: where(AIRecipeRequest.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<AIRecipeRequest>(
      where: where?.call(AIRecipeRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
