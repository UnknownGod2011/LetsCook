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

abstract class CommunityPost
    implements _i1.TableRow, _i1.ProtocolSerialization {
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
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      updatedAt:
          DateTime.parse(jsonSerialization['updatedAt']),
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
  _i1.Table get table => t;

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
      if (id != null) 'id': id,
      'authorId': authorId,
      if (recipeId != null) 'recipeId': recipeId,
      'title': title,
      if (content != null) 'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'authorId': authorId,
      if (recipeId != null) 'recipeId': recipeId,
      'title': title,
      if (content != null) 'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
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
    WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommunityPostTable>? orderByList,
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
    return toString();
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

class CommunityPostTable extends _i1.Table {
  CommunityPostTable({super.tableRelation})
      : super(tableName: 'community_posts') {
    authorId = ColumnInt(
      'authorId',
      this,
    );
    recipeId = ColumnInt(
      'recipeId',
      this,
    );
    title = ColumnString(
      'title',
      this,
    );
    content = ColumnString(
      'content',
      this,
    );
    imageUrl = ColumnString(
      'imageUrl',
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
    isActive = ColumnBool(
      'isActive',
      this,
    );
    likesCount = ColumnInt(
      'likesCount',
      this,
    );
    commentsCount = ColumnInt(
      'commentsCount',
      this,
    );
    sharesCount = ColumnInt(
      'sharesCount',
      this,
    );
  }

  late final ColumnInt authorId;

  late final ColumnInt recipeId;

  late final ColumnString title;

  late final ColumnString content;

  late final ColumnString imageUrl;

  late final ColumnDateTime createdAt;

  late final ColumnDateTime updatedAt;

  late final ColumnBool isActive;

  late final ColumnInt likesCount;

  late final ColumnInt commentsCount;

  late final ColumnInt sharesCount;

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
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => CommunityPost.t;
}

class CommunityPostIncludeList extends _i1.IncludeList {
  CommunityPostIncludeList._({
    WhereExpressionBuilder<CommunityPostTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(CommunityPost.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => CommunityPost.t;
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
    Session session, {
    WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommunityPostTable>? orderByList,
    Transaction? transaction,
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
    Session session, {
    WhereExpressionBuilder<CommunityPostTable>? where,
    int? offset,
    OrderByBuilder<CommunityPostTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommunityPostTable>? orderByList,
    Transaction? transaction,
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
    Session session,
    int id, {
    Transaction? transaction,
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
    Session session,
    List<CommunityPost> rows, {
    Transaction? transaction,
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
    Session session,
    CommunityPost row, {
    Transaction? transaction,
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
    Session session,
    List<CommunityPost> rows, {
    ColumnSelections<CommunityPostTable>? columns,
    Transaction? transaction,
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
    Session session,
    CommunityPost row, {
    ColumnSelections<CommunityPostTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<CommunityPost>(
      row,
      columns: columns?.call(CommunityPost.t),
      transaction: transaction,
    );
  }

  /// Deletes all [CommunityPost]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CommunityPost>> delete(
    Session session,
    List<CommunityPost> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<CommunityPost>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CommunityPost].
  Future<CommunityPost> deleteRow(
    Session session,
    CommunityPost row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommunityPost>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CommunityPost>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<CommunityPostTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CommunityPost>(
      where: where(CommunityPost.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<CommunityPostTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<CommunityPost>(
      where: where?.call(CommunityPost.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
