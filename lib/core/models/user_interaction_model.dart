import 'package:equatable/equatable.dart';

class UserInteraction extends Equatable {
  final String id;
  final String userId;
  final String targetId; // recipe id or post id
  final InteractionType type;
  final DateTime createdAt;
  final Map<String, dynamic>? metadata;

  const UserInteraction({
    required this.id,
    required this.userId,
    required this.targetId,
    required this.type,
    required this.createdAt,
    this.metadata,
  });

  UserInteraction copyWith({
    String? id,
    String? userId,
    String? targetId,
    InteractionType? type,
    DateTime? createdAt,
    Map<String, dynamic>? metadata,
  }) {
    return UserInteraction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      targetId: targetId ?? this.targetId,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'targetId': targetId,
      'type': type.name,
      'createdAt': createdAt.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory UserInteraction.fromJson(Map<String, dynamic> json) {
    return UserInteraction(
      id: json['id'],
      userId: json['userId'],
      targetId: json['targetId'],
      type: InteractionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => InteractionType.like,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      metadata: json['metadata'],
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        targetId,
        type,
        createdAt,
        metadata,
      ];
}

enum InteractionType {
  like,
  save,
  share,
  comment,
  view,
  cook, // when user marks recipe as cooked
  rate,
}

class UserInteractionSummary extends Equatable {
  final String targetId;
  final int likes;
  final int saves;
  final int shares;
  final int comments;
  final int views;
  final int cooks;
  final double averageRating;
  final bool isLikedByUser;
  final bool isSavedByUser;
  final bool isCookedByUser;
  final double? userRating;

  const UserInteractionSummary({
    required this.targetId,
    this.likes = 0,
    this.saves = 0,
    this.shares = 0,
    this.comments = 0,
    this.views = 0,
    this.cooks = 0,
    this.averageRating = 0.0,
    this.isLikedByUser = false,
    this.isSavedByUser = false,
    this.isCookedByUser = false,
    this.userRating,
  });

  UserInteractionSummary copyWith({
    String? targetId,
    int? likes,
    int? saves,
    int? shares,
    int? comments,
    int? views,
    int? cooks,
    double? averageRating,
    bool? isLikedByUser,
    bool? isSavedByUser,
    bool? isCookedByUser,
    double? userRating,
  }) {
    return UserInteractionSummary(
      targetId: targetId ?? this.targetId,
      likes: likes ?? this.likes,
      saves: saves ?? this.saves,
      shares: shares ?? this.shares,
      comments: comments ?? this.comments,
      views: views ?? this.views,
      cooks: cooks ?? this.cooks,
      averageRating: averageRating ?? this.averageRating,
      isLikedByUser: isLikedByUser ?? this.isLikedByUser,
      isSavedByUser: isSavedByUser ?? this.isSavedByUser,
      isCookedByUser: isCookedByUser ?? this.isCookedByUser,
      userRating: userRating ?? this.userRating,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'targetId': targetId,
      'likes': likes,
      'saves': saves,
      'shares': shares,
      'comments': comments,
      'views': views,
      'cooks': cooks,
      'averageRating': averageRating,
      'isLikedByUser': isLikedByUser,
      'isSavedByUser': isSavedByUser,
      'isCookedByUser': isCookedByUser,
      'userRating': userRating,
    };
  }

  factory UserInteractionSummary.fromJson(Map<String, dynamic> json) {
    return UserInteractionSummary(
      targetId: json['targetId'],
      likes: json['likes'] ?? 0,
      saves: json['saves'] ?? 0,
      shares: json['shares'] ?? 0,
      comments: json['comments'] ?? 0,
      views: json['views'] ?? 0,
      cooks: json['cooks'] ?? 0,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      isLikedByUser: json['isLikedByUser'] ?? false,
      isSavedByUser: json['isSavedByUser'] ?? false,
      isCookedByUser: json['isCookedByUser'] ?? false,
      userRating: (json['userRating'] as num?)?.toDouble(),
    );
  }

  @override
  List<Object?> get props => [
        targetId,
        likes,
        saves,
        shares,
        comments,
        views,
        cooks,
        averageRating,
        isLikedByUser,
        isSavedByUser,
        isCookedByUser,
        userRating,
      ];
}