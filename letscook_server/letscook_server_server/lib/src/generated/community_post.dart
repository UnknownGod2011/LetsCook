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

abstract class CommunityPost
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CommunityPost._({
    this.id,
    required this.authorId,
    this.recipeId,
    required this.title,
    this.content,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
  });

  factory CommunityPost({
    int? id,
    required int authorId,
    int? recipeId,
    required String title,
    String? content,
    String? imageUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    required int likesCount,
    required int commentsCount,
    required int sharesCount,
  }) = _CommunityPostImpl;

  factory CommunityPost.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityPost(
      id: jsonSerialization['id'] as int?,
      authorId: jsonSerialization['authorId'] as int,
      recipeId: jsonSerialization['recipeId'] as int?,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      isActive: jsonSerialization['isActive'] as bool,
      likesCount: jsonSerialization['likesCount'] as int,
      commentsCount: jsonSerialization['commentsCount'] as int,
      sharesCount: jsonSerialization['sharesCount'] as int,
    );
  }

  static final t = CommunityPostTable();

  static const db = CommunityPostRepository._();

  @override
  int? id;

  int authorId;

  int? recipeId;

  String title;

  String? content;

  String? imageUrl;

  DateTime createdAt;

  DateTime updatedAt;

  bool isActive;

  int likesCount;

  int commentsCount;

  int sharesCount;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommunityPost]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CommunityPost copyWith({
    int? id,
    int? authorId,
    int? recipeId,
    String? title,
    String? content,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityPost',
      if (id != null) 'id': id,
      'authorId': authorId,
      if (recipeId != null) 'recipeId': recipeId,
      'title': title,
      if (content != null) 'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'isActive': isActive,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityPost',
      if (id != null) 'id': id,
      'authorId': authorId,
      if (recipeId != null) 'recipeId': recipeId,
      'title': title,
      if (content != null) 'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'isActive': isActive,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
    };
  }

  static CommunityPostInclude include() {
    return CommunityPostInclude._();
  }

  static CommunityPostIncludeList includeList({
    _i1.WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CommunityPostTable>? orderByList,
    CommunityPostInclude? include,
  }) {
    return CommunityPostIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityPost.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CommunityPost.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityPostImpl extends CommunityPost {
  _CommunityPostImpl({
    int? id,
    required int authorId,
    int? recipeId,
    required String title,
    String? content,
    String? imageUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    required int likesCount,
    required int commentsCount,
    required int sharesCount,
  }) : super._(
         id: id,
         authorId: authorId,
         recipeId: recipeId,
         title: title,
         content: content,
         imageUrl: imageUrl,
         createdAt: createdAt,
         updatedAt: updatedAt,
         isActive: isActive,
         likesCount: likesCount,
         commentsCount: commentsCount,
         sharesCount: sharesCount,
       );

  /// Returns a shallow copy of this [CommunityPost]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CommunityPost copyWith({
    Object? id = _Undefined,
    int? authorId,
    Object? recipeId = _Undefined,
    String? title,
    Object? content = _Undefined,
    Object? imageUrl = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
  }) {
    return CommunityPost(
      id: id is int? ? id : this.id,
      authorId: authorId ?? this.authorId,
      recipeId: recipeId is int? ? recipeId : this.recipeId,
      title: title ?? this.title,
      content: content is String? ? content : this.content,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
    );
  }
}

class CommunityPostUpdateTable extends _i1.UpdateTable<CommunityPostTable> {
  CommunityPostUpdateTable(super.table);

  _i1.ColumnValue<int, int> authorId(int value) => _i1.ColumnValue(
    table.authorId,
    value,
  );

  _i1.ColumnValue<int, int> recipeId(int? value) => _i1.ColumnValue(
    table.recipeId,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> content(String? value) => _i1.ColumnValue(
    table.content,
    value,
  );

  _i1.ColumnValue<String, String> imageUrl(String? value) => _i1.ColumnValue(
    table.imageUrl,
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

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
    value,
  );

  _i1.ColumnValue<int, int> likesCount(int value) => _i1.ColumnValue(
    table.likesCount,
    value,
  );

  _i1.ColumnValue<int, int> commentsCount(int value) => _i1.ColumnValue(
    table.commentsCount,
    value,
  );

  _i1.ColumnValue<int, int> sharesCount(int value) => _i1.ColumnValue(
    table.sharesCount,
    value,
  );
}

class CommunityPostTable extends _i1.Table<int?> {
  CommunityPostTable({super.tableRelation})
    : super(tableName: 'community_posts') {
    updateTable = CommunityPostUpdateTable(this);
    authorId = _i1.ColumnInt(
      'authorId',
      this,
    );
    recipeId = _i1.ColumnInt(
      'recipeId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    content = _i1.ColumnString(
      'content',
      this,
    );
    imageUrl = _i1.ColumnString(
      'imageUrl',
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
    isActive = _i1.ColumnBool(
      'isActive',
      this,
    );
    likesCount = _i1.ColumnInt(
      'likesCount',
      this,
    );
    commentsCount = _i1.ColumnInt(
      'commentsCount',
      this,
    );
    sharesCount = _i1.ColumnInt(
      'sharesCount',
      this,
    );
  }

  late final CommunityPostUpdateTable updateTable;

  late final _i1.ColumnInt authorId;

  late final _i1.ColumnInt recipeId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString content;

  late final _i1.ColumnString imageUrl;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnInt likesCount;

  late final _i1.ColumnInt commentsCount;

  late final _i1.ColumnInt sharesCount;

  @override
  List<_i1.Column> get columns => [
    id,
    authorId,
    recipeId,
    title,
    content,
    imageUrl,
    createdAt,
    updatedAt,
    isActive,
    likesCount,
    commentsCount,
    sharesCount,
  ];
}

class CommunityPostInclude extends _i1.IncludeObject {
  CommunityPostInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CommunityPost.t;
}

class CommunityPostIncludeList extends _i1.IncludeList {
  CommunityPostIncludeList._({
    _i1.WhereExpressionBuilder<CommunityPostTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommunityPost.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CommunityPost.t;
}

class CommunityPostRepository {
  const CommunityPostRepository._();

  /// Returns a list of [CommunityPost]s matching the given query parameters.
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
  Future<List<CommunityPost>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CommunityPostTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<CommunityPost>(
      where: where?.call(CommunityPost.t),
      orderBy: orderBy?.call(CommunityPost.t),
      orderByList: orderByList?.call(CommunityPost.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [CommunityPost] matching the given query parameters.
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
  Future<CommunityPost?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CommunityPostTable>? where,
    int? offset,
    _i1.OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CommunityPostTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<CommunityPost>(
      where: where?.call(CommunityPost.t),
      orderBy: orderBy?.call(CommunityPost.t),
      orderByList: orderByList?.call(CommunityPost.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [CommunityPost] by its [id] or null if no such row exists.
  Future<CommunityPost?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<CommunityPost>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [CommunityPost]s in the list and returns the inserted rows.
  ///
  /// The returned [CommunityPost]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<CommunityPost>> insert(
    _i1.Session session,
    List<CommunityPost> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<CommunityPost>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [CommunityPost] and returns the inserted row.
  ///
  /// The returned [CommunityPost] will have its `id` field set.
  Future<CommunityPost> insertRow(
    _i1.Session session,
    CommunityPost row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommunityPost>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CommunityPost]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CommunityPost>> update(
    _i1.Session session,
    List<CommunityPost> rows, {
    _i1.ColumnSelections<CommunityPostTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CommunityPost>(
      rows,
      columns: columns?.call(CommunityPost.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommunityPost]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommunityPost> updateRow(
    _i1.Session session,
    CommunityPost row, {
    _i1.ColumnSelections<CommunityPostTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommunityPost>(
      row,
      columns: columns?.call(CommunityPost.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommunityPost] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommunityPost?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<CommunityPostUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CommunityPost>(
      id,
      columnValues: columnValues(CommunityPost.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommunityPost]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CommunityPost>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<CommunityPostUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CommunityPostTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CommunityPostTable>? orderBy,
    _i1.OrderByListBuilder<CommunityPostTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CommunityPost>(
      columnValues: columnValues(CommunityPost.t.updateTable),
      where: where(CommunityPost.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityPost.t),
      orderByList: orderByList?.call(CommunityPost.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CommunityPost]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CommunityPost>> delete(
    _i1.Session session,
    List<CommunityPost> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CommunityPost>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CommunityPost].
  Future<CommunityPost> deleteRow(
    _i1.Session session,
    CommunityPost row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommunityPost>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CommunityPost>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<CommunityPostTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CommunityPost>(
      where: where(CommunityPost.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CommunityPost>(
      where: where?.call(CommunityPost.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
