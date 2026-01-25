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
import 'user_preferences.dart' as _i2;
import 'subscription_status.dart' as _i3;
import 'package:letscook_server_client/src/protocol/protocol.dart' as _i4;

abstract class User implements _i1.SerializableModel {
  User._({
    this.id,
    required this.email,
    required this.name,
    this.profileImageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.preferences,
    required this.subscriptionStatus,
  });

  factory User({
    int? id,
    required String email,
    required String name,
    String? profileImageUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    _i2.UserPreferences? preferences,
    required _i3.SubscriptionStatus subscriptionStatus,
  }) = _UserImpl;

  factory User.fromJson(Map<String, dynamic> jsonSerialization) {
    return User(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      profileImageUrl: jsonSerialization['profileImageUrl'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      isActive: jsonSerialization['isActive'] as bool,
      preferences: jsonSerialization['preferences'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.UserPreferences>(
              jsonSerialization['preferences'],
            ),
      subscriptionStatus: _i3.SubscriptionStatus.fromJson(
        (jsonSerialization['subscriptionStatus'] as String),
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String email;

  String name;

  String? profileImageUrl;

  DateTime createdAt;

  DateTime updatedAt;

  bool isActive;

  _i2.UserPreferences? preferences;

  _i3.SubscriptionStatus subscriptionStatus;

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User copyWith({
    int? id,
    String? email,
    String? name,
    String? profileImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    _i2.UserPreferences? preferences,
    _i3.SubscriptionStatus? subscriptionStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'isActive': isActive,
      if (preferences != null) 'preferences': preferences?.toJson(),
      'subscriptionStatus': subscriptionStatus.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserImpl extends User {
  _UserImpl({
    int? id,
    required String email,
    required String name,
    String? profileImageUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    _i2.UserPreferences? preferences,
    required _i3.SubscriptionStatus subscriptionStatus,
  }) : super._(
         id: id,
         email: email,
         name: name,
         profileImageUrl: profileImageUrl,
         createdAt: createdAt,
         updatedAt: updatedAt,
         isActive: isActive,
         preferences: preferences,
         subscriptionStatus: subscriptionStatus,
       );

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User copyWith({
    Object? id = _Undefined,
    String? email,
    String? name,
    Object? profileImageUrl = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Object? preferences = _Undefined,
    _i3.SubscriptionStatus? subscriptionStatus,
  }) {
    return User(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl is String?
          ? profileImageUrl
          : this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      preferences: preferences is _i2.UserPreferences?
          ? preferences
          : this.preferences?.copyWith(),
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
    );
  }
}
