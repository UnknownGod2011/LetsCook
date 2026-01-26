import 'package:equatable/equatable.dart';
import 'recipe_model.dart';

class AIRecipeRequest extends Equatable {
  final String id;
  final String userId;
  final AIRequestType type;
  final String? textPrompt;
  final String? imageUrl;
  final String? youtubeUrl;
  final Map<String, dynamic>? preferences;
  final DateTime createdAt;

  const AIRecipeRequest({
    required this.id,
    required this.userId,
    required this.type,
    this.textPrompt,
    this.imageUrl,
    this.youtubeUrl,
    this.preferences,
    required this.createdAt,
  });

  AIRecipeRequest copyWith({
    String? id,
    String? userId,
    AIRequestType? type,
    String? textPrompt,
    String? imageUrl,
    String? youtubeUrl,
    Map<String, dynamic>? preferences,
    DateTime? createdAt,
  }) {
    return AIRecipeRequest(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      textPrompt: textPrompt ?? this.textPrompt,
      imageUrl: imageUrl ?? this.imageUrl,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      preferences: preferences ?? this.preferences,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type.name,
      'textPrompt': textPrompt,
      'imageUrl': imageUrl,
      'youtubeUrl': youtubeUrl,
      'preferences': preferences,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AIRecipeRequest.fromJson(Map<String, dynamic> json) {
    return AIRecipeRequest(
      id: json['id'],
      userId: json['userId'],
      type: AIRequestType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => AIRequestType.text,
      ),
      textPrompt: json['textPrompt'],
      imageUrl: json['imageUrl'],
      youtubeUrl: json['youtubeUrl'],
      preferences: json['preferences'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        type,
        textPrompt,
        imageUrl,
        youtubeUrl,
        preferences,
        createdAt,
      ];
}

enum AIRequestType {
  text,
  image,
  youtube,
}

class AIRecipeResponse extends Equatable {
  final String id;
  final String requestId;
  final Recipe? recipe;
  final List<String>? groceryList;
  final AIResponseStatus status;
  final String? errorMessage;
  final DateTime createdAt;
  final Map<String, dynamic>? metadata;

  const AIRecipeResponse({
    required this.id,
    required this.requestId,
    this.recipe,
    this.groceryList,
    required this.status,
    this.errorMessage,
    required this.createdAt,
    this.metadata,
  });

  AIRecipeResponse copyWith({
    String? id,
    String? requestId,
    Recipe? recipe,
    List<String>? groceryList,
    AIResponseStatus? status,
    String? errorMessage,
    DateTime? createdAt,
    Map<String, dynamic>? metadata,
  }) {
    return AIRecipeResponse(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      recipe: recipe ?? this.recipe,
      groceryList: groceryList ?? this.groceryList,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'requestId': requestId,
      'recipe': recipe?.toJson(),
      'groceryList': groceryList,
      'status': status.name,
      'errorMessage': errorMessage,
      'createdAt': createdAt.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory AIRecipeResponse.fromJson(Map<String, dynamic> json) {
    return AIRecipeResponse(
      id: json['id'],
      requestId: json['requestId'],
      recipe: json['recipe'] != null ? Recipe.fromJson(json['recipe']) : null,
      groceryList: json['groceryList'] != null 
          ? List<String>.from(json['groceryList'])
          : null,
      status: AIResponseStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => AIResponseStatus.pending,
      ),
      errorMessage: json['errorMessage'],
      createdAt: DateTime.parse(json['createdAt']),
      metadata: json['metadata'],
    );
  }

  @override
  List<Object?> get props => [
        id,
        requestId,
        recipe,
        groceryList,
        status,
        errorMessage,
        createdAt,
        metadata,
      ];
}

enum AIResponseStatus {
  pending,
  processing,
  completed,
  failed,
}

class AIUsageLimit extends Equatable {
  final String userId;
  final int dailyLimit;
  final int dailyUsed;
  final int monthlyLimit;
  final int monthlyUsed;
  final DateTime lastReset;
  final bool isPremium;

  const AIUsageLimit({
    required this.userId,
    required this.dailyLimit,
    required this.dailyUsed,
    required this.monthlyLimit,
    required this.monthlyUsed,
    required this.lastReset,
    this.isPremium = false,
  });

  bool get canMakeRequest => 
      (isPremium) || (dailyUsed < dailyLimit && monthlyUsed < monthlyLimit);

  int get remainingDaily => isPremium ? -1 : (dailyLimit - dailyUsed);
  int get remainingMonthly => isPremium ? -1 : (monthlyLimit - monthlyUsed);

  AIUsageLimit copyWith({
    String? userId,
    int? dailyLimit,
    int? dailyUsed,
    int? monthlyLimit,
    int? monthlyUsed,
    DateTime? lastReset,
    bool? isPremium,
  }) {
    return AIUsageLimit(
      userId: userId ?? this.userId,
      dailyLimit: dailyLimit ?? this.dailyLimit,
      dailyUsed: dailyUsed ?? this.dailyUsed,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      monthlyUsed: monthlyUsed ?? this.monthlyUsed,
      lastReset: lastReset ?? this.lastReset,
      isPremium: isPremium ?? this.isPremium,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'dailyLimit': dailyLimit,
      'dailyUsed': dailyUsed,
      'monthlyLimit': monthlyLimit,
      'monthlyUsed': monthlyUsed,
      'lastReset': lastReset.toIso8601String(),
      'isPremium': isPremium,
    };
  }

  factory AIUsageLimit.fromJson(Map<String, dynamic> json) {
    return AIUsageLimit(
      userId: json['userId'],
      dailyLimit: json['dailyLimit'],
      dailyUsed: json['dailyUsed'],
      monthlyLimit: json['monthlyLimit'],
      monthlyUsed: json['monthlyUsed'],
      lastReset: DateTime.parse(json['lastReset']),
      isPremium: json['isPremium'] ?? false,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        dailyLimit,
        dailyUsed,
        monthlyLimit,
        monthlyUsed,
        lastReset,
        isPremium,
      ];
}