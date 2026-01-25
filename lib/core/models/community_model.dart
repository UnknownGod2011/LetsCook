import 'package:equatable/equatable.dart';
import 'recipe_model.dart';

class CommunityPost extends Equatable {
  final String id;
  final String authorId;
  final String authorName;
  final String? authorImageUrl;
  final Recipe recipe;
  final String? caption;
  final List<String> imageUrls;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final bool isSaved;
  final DateTime createdAt;
  final List<Comment> commentsList;

  const CommunityPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    this.authorImageUrl,
    required this.recipe,
    this.caption,
    this.imageUrls = const [],
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.isLiked = false,
    this.isSaved = false,
    required this.createdAt,
    this.commentsList = const [],
  });

  CommunityPost copyWith({
    String? id,
    String? authorId,
    String? authorName,
    String? authorImageUrl,
    Recipe? recipe,
    String? caption,
    List<String>? imageUrls,
    int? likes,
    int? comments,
    int? shares,
    bool? isLiked,
    bool? isSaved,
    DateTime? createdAt,
    List<Comment>? commentsList,
  }) {
    return CommunityPost(
      id: id ?? this.id,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorImageUrl: authorImageUrl ?? this.authorImageUrl,
      recipe: recipe ?? this.recipe,
      caption: caption ?? this.caption,
      imageUrls: imageUrls ?? this.imageUrls,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      shares: shares ?? this.shares,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      createdAt: createdAt ?? this.createdAt,
      commentsList: commentsList ?? this.commentsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'authorName': authorName,
      'authorImageUrl': authorImageUrl,
      'recipe': recipe.toJson(),
      'caption': caption,
      'imageUrls': imageUrls,
      'likes': likes,
      'comments': comments,
      'shares': shares,
      'isLiked': isLiked,
      'isSaved': isSaved,
      'createdAt': createdAt.toIso8601String(),
      'commentsList': commentsList.map((comment) => comment.toJson()).toList(),
    };
  }

  factory CommunityPost.fromJson(Map<String, dynamic> json) {
    return CommunityPost(
      id: json['id'],
      authorId: json['authorId'],
      authorName: json['authorName'],
      authorImageUrl: json['authorImageUrl'],
      recipe: Recipe.fromJson(json['recipe']),
      caption: json['caption'],
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      shares: json['shares'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      isSaved: json['isSaved'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      commentsList: (json['commentsList'] as List? ?? [])
          .map((comment) => Comment.fromJson(comment))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        authorId,
        authorName,
        authorImageUrl,
        recipe,
        caption,
        imageUrls,
        likes,
        comments,
        shares,
        isLiked,
        isSaved,
        createdAt,
        commentsList,
      ];
}

class Comment extends Equatable {
  final String id;
  final String postId;
  final String authorId;
  final String authorName;
  final String? authorImageUrl;
  final String content;
  final DateTime createdAt;
  final int likes;
  final bool isLiked;
  final List<Comment> replies;

  const Comment({
    required this.id,
    required this.postId,
    required this.authorId,
    required this.authorName,
    this.authorImageUrl,
    required this.content,
    required this.createdAt,
    this.likes = 0,
    this.isLiked = false,
    this.replies = const [],
  });

  Comment copyWith({
    String? id,
    String? postId,
    String? authorId,
    String? authorName,
    String? authorImageUrl,
    String? content,
    DateTime? createdAt,
    int? likes,
    bool? isLiked,
    List<Comment>? replies,
  }) {
    return Comment(
      id: id ?? this.id,
      postId: postId ?? this.postId,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorImageUrl: authorImageUrl ?? this.authorImageUrl,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      likes: likes ?? this.likes,
      isLiked: isLiked ?? this.isLiked,
      replies: replies ?? this.replies,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'authorId': authorId,
      'authorName': authorName,
      'authorImageUrl': authorImageUrl,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'likes': likes,
      'isLiked': isLiked,
      'replies': replies.map((reply) => reply.toJson()).toList(),
    };
  }

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      postId: json['postId'],
      authorId: json['authorId'],
      authorName: json['authorName'],
      authorImageUrl: json['authorImageUrl'],
      content: json['content'],
      createdAt: DateTime.parse(json['createdAt']),
      likes: json['likes'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      replies: (json['replies'] as List? ?? [])
          .map((reply) => Comment.fromJson(reply))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        postId,
        authorId,
        authorName,
        authorImageUrl,
        content,
        createdAt,
        likes,
        isLiked,
        replies,
      ];
}