import 'package:equatable/equatable.dart';

enum SubscriptionStatus {
  free,
  premium,
  trial,
  expired,
}

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? profileImageUrl;
  final bool isPremium;
  final DateTime createdAt;
  final UserPreferences preferences;
  final SubscriptionStatus subscriptionStatus;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.profileImageUrl,
    this.isPremium = false,
    required this.createdAt,
    required this.preferences,
    this.subscriptionStatus = SubscriptionStatus.free,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? profileImageUrl,
    bool? isPremium,
    DateTime? createdAt,
    UserPreferences? preferences,
    SubscriptionStatus? subscriptionStatus,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      preferences: preferences ?? this.preferences,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'isPremium': isPremium,
      'createdAt': createdAt.toIso8601String(),
      'preferences': preferences.toJson(),
      'subscriptionStatus': subscriptionStatus.name,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      profileImageUrl: json['profileImageUrl'],
      isPremium: json['isPremium'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      preferences: UserPreferences.fromJson(json['preferences']),
      subscriptionStatus: SubscriptionStatus.values.firstWhere(
        (e) => e.name == json['subscriptionStatus'],
        orElse: () => SubscriptionStatus.free,
      ),
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        profileImageUrl,
        isPremium,
        createdAt,
        preferences,
        subscriptionStatus,
      ];
}

class UserPreferences extends Equatable {
  final List<String> dietaryRestrictions;
  final List<String> favoritesCuisines;
  final bool notificationsEnabled;
  final String preferredUnits; // 'metric' or 'imperial'

  const UserPreferences({
    this.dietaryRestrictions = const [],
    this.favoritesCuisines = const [],
    this.notificationsEnabled = true,
    this.preferredUnits = 'metric',
  });

  UserPreferences copyWith({
    List<String>? dietaryRestrictions,
    List<String>? favoritesCuisines,
    bool? notificationsEnabled,
    String? preferredUnits,
  }) {
    return UserPreferences(
      dietaryRestrictions: dietaryRestrictions ?? this.dietaryRestrictions,
      favoritesCuisines: favoritesCuisines ?? this.favoritesCuisines,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      preferredUnits: preferredUnits ?? this.preferredUnits,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dietaryRestrictions': dietaryRestrictions,
      'favoritesCuisines': favoritesCuisines,
      'notificationsEnabled': notificationsEnabled,
      'preferredUnits': preferredUnits,
    };
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      dietaryRestrictions: List<String>.from(json['dietaryRestrictions'] ?? []),
      favoritesCuisines: List<String>.from(json['favoritesCuisines'] ?? []),
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      preferredUnits: json['preferredUnits'] ?? 'metric',
    );
  }

  @override
  List<Object?> get props => [
        dietaryRestrictions,
        favoritesCuisines,
        notificationsEnabled,
        preferredUnits,
      ];
}