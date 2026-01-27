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

abstract class Comment implements _i1.TableRow, _i1.ProtocolSerialization {
  Comment._({
    this.id,
    required this.authorId,
    this.postId,
    this.recipeId,
    this.parentCommentId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    required this.likesCount,
  });

  factory Comment({
    int? id,
    required int authorId,
    int? postId,
    int? recipeId,
    int? parentCommentId,
    required String content,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    required int likesCount,
  }) = _CommentImpl;

  factory Comment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Comment(
      id: jsonSerialization['id'] as int?,
      authorId: jsonSerialization['authorId'] as int,
      postId: jsonSerialization['postId'] as int?,
      recipeId: jsonSerialization['recipeId'] as int?,
      parentCommentId: jsonSerialization['parentCommentId'] as int?,
      content: jsonSerialization['content'] as String,
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      updatedAt:
          DateTime.parse(jsonSerialization['updatedAt']),
      isActive: jsonSerialization['isActive'] as bool,
      likesCount: jsonSerialization['likesCount'] as int,
    );
  }

  static final t = CommentTable();

  static const db = CommentRepository._();

  @override
  int? id;

  int authorId;

  int? postId;

  int? recipeId;

  int? parentCommentId;

  String content;

  DateTime createdAt;

  DateTime updatedAt;

  bool isActive;

  int likesCount;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [Comment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Comment copyWith({
    int? id,
    int? authorId,
    int? postId,
    int? recipeId,
    int? parentCommentId,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? likesCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'authorId': authorId,
      if (postId != null) 'postId': postId,
      if (recipeId != null) 'recipeId': recipeId,
      if (parentCommentId != null) 'parentCommentId': parentCommentId,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      'likesCount': likesCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'authorId': authorId,
      if (postId != null) 'postId': postId,
      if (recipeId != null) 'recipeId': recipeId,
      if (parentCommentId != null) 'parentCommentId': parentCommentId,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      'likesCount': likesCount,
    };
  }

  static CommentInclude include() {
    return CommentInclude._();
  }

  static CommentIncludeList includeList({
    WhereExpressionBuilder<CommentTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<CommentTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommentTable>? orderByList,
    CommentInclude? include,
  }) {
    return CommentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Comment.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Comment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return toString();
  }
}

class _Undefined {}

class _CommentImpl extends Comment {
  _CommentImpl({
    int? id,
    required int authorId,
    int? postId,
    int? recipeId,
    int? parentCommentId,
    required String content,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    required int likesCount,
  }) : super._(
          id: id,
          authorId: authorId,
          postId: postId,
          recipeId: recipeId,
          parentCommentId: parentCommentId,
          content: content,
          createdAt: createdAt,
          updatedAt: updatedAt,
          isActive: isActive,
          likesCount: likesCount,
        );

  /// Returns a shallow copy of this [Comment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Comment copyWith({
    Object? id = _Undefined,
    int? authorId,
    Object? postId = _Undefined,
    Object? recipeId = _Undefined,
    Object? parentCommentId = _Undefined,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? likesCount,
  }) {
    return Comment(
      id: id is int? ? id : this.id,
      authorId: authorId ?? this.authorId,
      postId: postId is int? ? postId : this.postId,
      recipeId: recipeId is int? ? recipeId : this.recipeId,
      parentCommentId:
          parentCommentId is int? ? parentCommentId : this.parentCommentId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      likesCount: likesCount ?? this.likesCount,
    );
  }
}

class CommentTable extends _i1.Table {
  CommentTable({super.tableRelation}) : super(tableName: 'comments') {
    authorId = ColumnInt(
      'authorId',
      this,
    );
    postId = ColumnInt(
      'postId',
      this,
    );
    recipeId = ColumnInt(
      'recipeId',
      this,
    );
    parentCommentId = ColumnInt(
      'parentCommentId',
      this,
    );
    content = ColumnString(
      'content',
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
  }

  late final ColumnInt authorId;

  late final ColumnInt postId;

  late final ColumnInt recipeId;

  late final ColumnInt parentCommentId;

  late final ColumnString content;

  late final ColumnDateTime createdAt;

  late final ColumnDateTime updatedAt;

  late final ColumnBool isActive;

  late final ColumnInt likesCount;

  @override
  List<_i1.Column> get columns => [
        id,
        authorId,
        postId,
        recipeId,
        parentCommentId,
        content,
        createdAt,
        updatedAt,
        isActive,
        likesCount,
      ];
}

class CommentInclude extends _i1.IncludeObject {
  CommentInclude._();

  @override
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => Comment.t;
}

class CommentIncludeList extends _i1.IncludeList {
  CommentIncludeList._({
    WhereExpressionBuilder<CommentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(Comment.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => Comment.t;
}

class CommentRepository {
  const CommentRepository._();

  /// Returns a list of [Comment]s matching the given query parameters.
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
  Future<List<Comment>> find(
    Session session, {
    WhereExpressionBuilder<CommentTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<CommentTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommentTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.find<Comment>(
      where: where?.call(Comment.t),
      orderBy: orderBy?.call(Comment.t),
      orderByList: orderByList?.call(Comment.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Comment] matching the given query parameters.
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
  Future<Comment?> findFirstRow(
    Session session, {
    WhereExpressionBuilder<CommentTable>? where,
    int? offset,
    OrderByBuilder<CommentTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<CommentTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Comment>(
      where: where?.call(Comment.t),
      orderBy: orderBy?.call(Comment.t),
      orderByList: orderByList?.call(Comment.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Comment] by its [id] or null if no such row exists.
  Future<Comment?> findById(
    Session session,
    int id, {
    Transaction? transaction,
  }) async {
    return session.db.findById<Comment>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Comment]s in the list and returns the inserted rows.
  ///
  /// The returned [Comment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Comment>> insert(
    Session session,
    List<Comment> rows, {
    Transaction? transaction,
  }) async {
    return session.db.insert<Comment>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Comment] and returns the inserted row.
  ///
  /// The returned [Comment] will have its `id` field set.
  Future<Comment> insertRow(
    Session session,
    Comment row, {
    Transaction? transaction,
  }) async {
    return session.db.insertRow<Comment>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Comment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Comment>> update(
    Session session,
    List<Comment> rows, {
    ColumnSelections<CommentTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.update<Comment>(
      rows,
      columns: columns?.call(Comment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Comment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Comment> updateRow(
    Session session,
    Comment row, {
    ColumnSelections<CommentTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<Comment>(
      row,
      columns: columns?.call(Comment.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Comment]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Comment>> delete(
    Session session,
    List<Comment> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<Comment>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Comment].
  Future<Comment> deleteRow(
    Session session,
    Comment row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<Comment>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Comment>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<CommentTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Comment>(
      where: where(Comment.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<CommentTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<Comment>(
      where: where?.call(Comment.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
