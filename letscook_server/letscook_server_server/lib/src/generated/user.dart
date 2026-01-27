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
import 'user_preferences.dart' as _i2;
import 'subscription_status.dart' as _i3;

abstract class User implements _i1.TableRow, _i1.ProtocolSerialization {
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
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      updatedAt:
          DateTime.parse(jsonSerialization['updatedAt']),
      isActive: jsonSerialization['isActive'] as bool,
      preferences: jsonSerialization['preferences'] == null
          ? null
          : _i2.UserPreferences.fromJson(
              (jsonSerialization['preferences'] as Map<String, dynamic>)),
      subscriptionStatus: _i3.SubscriptionStatus.fromJson(
          (jsonSerialization['subscriptionStatus'] as int)),
    );
  }

  static final t = UserTable();

  static const db = UserRepository._();

  @override
  int? id;

  String email;

  String name;

  String? profileImageUrl;

  DateTime createdAt;

  DateTime updatedAt;

  bool isActive;

  _i2.UserPreferences? preferences;

  _i3.SubscriptionStatus subscriptionStatus;

  @override
  _i1.Table get table => t;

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
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      if (preferences != null) 'preferences': preferences?.toJson(),
      'subscriptionStatus': subscriptionStatus.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'email': email,
      'name': name,
      if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      if (preferences != null) 'preferences': preferences?.toJsonForProtocol(),
      'subscriptionStatus': subscriptionStatus.toJson(),
    };
  }

  static UserInclude include() {
    return UserInclude._();
  }

  static UserIncludeList includeList({
    WhereExpressionBuilder<UserTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserTable>? orderByList,
    UserInclude? include,
  }) {
    return UserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User.t),
      include: include,
    );
  }

  @override
  String toString() {
    return toString();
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
      profileImageUrl:
          profileImageUrl is String? ? profileImageUrl : this.profileImageUrl,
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

class UserTable extends _i1.Table {
  UserTable({super.tableRelation}) : super(tableName: 'users') {
    email = ColumnString(
      'email',
      this,
    );
    name = ColumnString(
      'name',
      this,
    );
    profileImageUrl = ColumnString(
      'profileImageUrl',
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
    preferences = ColumnSerializable(
      'preferences',
      this,
    );
    subscriptionStatus = ColumnEnum(
      'subscriptionStatus',
      this,
      EnumSerialization.byIndex,
    );
  }

  late final ColumnString email;

  late final ColumnString name;

  late final ColumnString profileImageUrl;

  late final ColumnDateTime createdAt;

  late final ColumnDateTime updatedAt;

  late final ColumnBool isActive;

  late final ColumnSerializable preferences;

  late final ColumnEnum<_i3.SubscriptionStatus> subscriptionStatus;

  @override
  List<_i1.Column> get columns => [
        id,
        email,
        name,
        profileImageUrl,
        createdAt,
        updatedAt,
        isActive,
        preferences,
        subscriptionStatus,
      ];
}

class UserInclude extends _i1.IncludeObject {
  UserInclude._();

  @override
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => User.t;
}

class UserIncludeList extends _i1.IncludeList {
  UserIncludeList._({
    WhereExpressionBuilder<UserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(User.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => User.t;
}

class UserRepository {
  const UserRepository._();

  /// Returns a list of [User]s matching the given query parameters.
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
  Future<List<User>> find(
    Session session, {
    WhereExpressionBuilder<UserTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.find<User>(
      where: where?.call(User.t),
      orderBy: orderBy?.call(User.t),
      orderByList: orderByList?.call(User.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [User] matching the given query parameters.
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
  Future<User?> findFirstRow(
    Session session, {
    WhereExpressionBuilder<UserTable>? where,
    int? offset,
    OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.findFirstRow<User>(
      where: where?.call(User.t),
      orderBy: orderBy?.call(User.t),
      orderByList: orderByList?.call(User.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [User] by its [id] or null if no such row exists.
  Future<User?> findById(
    Session session,
    int id, {
    Transaction? transaction,
  }) async {
    return session.db.findById<User>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [User]s in the list and returns the inserted rows.
  ///
  /// The returned [User]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<User>> insert(
    Session session,
    List<User> rows, {
    Transaction? transaction,
  }) async {
    return session.db.insert<User>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [User] and returns the inserted row.
  ///
  /// The returned [User] will have its `id` field set.
  Future<User> insertRow(
    Session session,
    User row, {
    Transaction? transaction,
  }) async {
    return session.db.insertRow<User>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User>> update(
    Session session,
    List<User> rows, {
    ColumnSelections<UserTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.update<User>(
      rows,
      columns: columns?.call(User.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User> updateRow(
    Session session,
    User row, {
    ColumnSelections<UserTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<User>(
      row,
      columns: columns?.call(User.t),
      transaction: transaction,
    );
  }

  /// Deletes all [User]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User>> delete(
    Session session,
    List<User> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<User>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User].
  Future<User> deleteRow(
    Session session,
    User row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<User>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<UserTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User>(
      where: where(User.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<UserTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<User>(
      where: where?.call(User.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
