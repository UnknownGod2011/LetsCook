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
import 'difficulty_level.dart' as _i2;
import 'ai_request_status.dart' as _i3;
import 'package:letscook_server_server/src/generated/protocol.dart' as _i4;

abstract class AIRecipeRequest
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static AIRecipeRequestInclude include() {
    return AIRecipeRequestInclude._();
  }

  static AIRecipeRequestIncludeList includeList({
    _i1.WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIRecipeRequestTable>? orderByList,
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

class AIRecipeRequestUpdateTable extends _i1.UpdateTable<AIRecipeRequestTable> {
  AIRecipeRequestUpdateTable(super.table);

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<String, String> prompt(String value) => _i1.ColumnValue(
    table.prompt,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> ingredients(
    List<String>? value,
  ) => _i1.ColumnValue(
    table.ingredients,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> dietaryRestrictions(
    List<String>? value,
  ) => _i1.ColumnValue(
    table.dietaryRestrictions,
    value,
  );

  _i1.ColumnValue<String, String> cuisine(String? value) => _i1.ColumnValue(
    table.cuisine,
    value,
  );

  _i1.ColumnValue<_i2.DifficultyLevel, _i2.DifficultyLevel> difficulty(
    _i2.DifficultyLevel? value,
  ) => _i1.ColumnValue(
    table.difficulty,
    value,
  );

  _i1.ColumnValue<int, int> maxDuration(int? value) => _i1.ColumnValue(
    table.maxDuration,
    value,
  );

  _i1.ColumnValue<int, int> servings(int? value) => _i1.ColumnValue(
    table.servings,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<_i3.AIRequestStatus, _i3.AIRequestStatus> status(
    _i3.AIRequestStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<int, int> generatedRecipeId(int? value) => _i1.ColumnValue(
    table.generatedRecipeId,
    value,
  );

  _i1.ColumnValue<String, String> errorMessage(String? value) =>
      _i1.ColumnValue(
        table.errorMessage,
        value,
      );
}

class AIRecipeRequestTable extends _i1.Table<int?> {
  AIRecipeRequestTable({super.tableRelation})
    : super(tableName: 'ai_recipe_requests') {
    updateTable = AIRecipeRequestUpdateTable(this);
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    prompt = _i1.ColumnString(
      'prompt',
      this,
    );
    ingredients = _i1.ColumnSerializable<List<String>>(
      'ingredients',
      this,
    );
    dietaryRestrictions = _i1.ColumnSerializable<List<String>>(
      'dietaryRestrictions',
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
    maxDuration = _i1.ColumnInt(
      'maxDuration',
      this,
    );
    servings = _i1.ColumnInt(
      'servings',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    generatedRecipeId = _i1.ColumnInt(
      'generatedRecipeId',
      this,
    );
    errorMessage = _i1.ColumnString(
      'errorMessage',
      this,
    );
  }

  late final AIRecipeRequestUpdateTable updateTable;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnString prompt;

  late final _i1.ColumnSerializable<List<String>> ingredients;

  late final _i1.ColumnSerializable<List<String>> dietaryRestrictions;

  late final _i1.ColumnString cuisine;

  late final _i1.ColumnEnum<_i2.DifficultyLevel> difficulty;

  late final _i1.ColumnInt maxDuration;

  late final _i1.ColumnInt servings;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnEnum<_i3.AIRequestStatus> status;

  late final _i1.ColumnInt generatedRecipeId;

  late final _i1.ColumnString errorMessage;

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
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AIRecipeRequest.t;
}

class AIRecipeRequestIncludeList extends _i1.IncludeList {
  AIRecipeRequestIncludeList._({
    _i1.WhereExpressionBuilder<AIRecipeRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AIRecipeRequest.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AIRecipeRequest.t;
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? offset,
    _i1.OrderByBuilder<AIRecipeRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<AIRecipeRequest> rows, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    AIRecipeRequest row, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<AIRecipeRequest> rows, {
    _i1.ColumnSelections<AIRecipeRequestTable>? columns,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    AIRecipeRequest row, {
    _i1.ColumnSelections<AIRecipeRequestTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AIRecipeRequest>(
      row,
      columns: columns?.call(AIRecipeRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIRecipeRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AIRecipeRequest?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AIRecipeRequestUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AIRecipeRequest>(
      id,
      columnValues: columnValues(AIRecipeRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AIRecipeRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AIRecipeRequest>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AIRecipeRequestUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<AIRecipeRequestTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIRecipeRequestTable>? orderBy,
    _i1.OrderByListBuilder<AIRecipeRequestTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AIRecipeRequest>(
      columnValues: columnValues(AIRecipeRequest.t.updateTable),
      where: where(AIRecipeRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIRecipeRequest.t),
      orderByList: orderByList?.call(AIRecipeRequest.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AIRecipeRequest]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AIRecipeRequest>> delete(
    _i1.Session session,
    List<AIRecipeRequest> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AIRecipeRequest>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AIRecipeRequest].
  Future<AIRecipeRequest> deleteRow(
    _i1.Session session,
    AIRecipeRequest row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AIRecipeRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AIRecipeRequest>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AIRecipeRequestTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AIRecipeRequest>(
      where: where(AIRecipeRequest.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIRecipeRequestTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AIRecipeRequest>(
      where: where?.call(AIRecipeRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
