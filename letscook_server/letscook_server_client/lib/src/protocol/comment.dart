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

abstract class Comment implements _i1.SerializableModel {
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
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      isActive: jsonSerialization['isActive'] as bool,
      likesCount: jsonSerialization['likesCount'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
      '__className__': 'Comment',
      if (id != null) 'id': id,
      'authorId': authorId,
      if (postId != null) 'postId': postId,
      if (recipeId != null) 'recipeId': recipeId,
      if (parentCommentId != null) 'parentCommentId': parentCommentId,
      'content': content,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'isActive': isActive,
      'likesCount': likesCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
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
      parentCommentId: parentCommentId is int?
          ? parentCommentId
          : this.parentCommentId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      likesCount: likesCount ?? this.likesCount,
    );
  }
}
