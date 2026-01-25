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

abstract class CommunityPost implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
