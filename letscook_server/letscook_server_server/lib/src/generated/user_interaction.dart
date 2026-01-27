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
import 'interaction_target_type.dart' as _i2;
import 'interaction_type.dart' as _i3;

abstract class UserInteraction
    implements _i1.TableRow, _i1.ProtocolSerialization {
  UserInteraction._({
    this.id,
    required this.userId,
    required this.targetId,
    required this.targetType,
    required this.type,
    required this.createdAt,
    this.metadata,
  });

  factory UserInteraction({
    int? id,
    required int userId,
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required _i3.InteractionType type,
    required DateTime createdAt,
    Map<String, String>? metadata,
  }) = _UserInteractionImpl;

  factory UserInteraction.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserInteraction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      targetId: jsonSerialization['targetId'] as int,
      targetType: _i2.InteractionTargetType.fromJson(
          (jsonSerialization['targetType'] as int)),
      type: _i3.InteractionType.fromJson((jsonSerialization['type'] as int)),
      createdAt:
          DateTime.parse(jsonSerialization['createdAt']),
      metadata: (jsonSerialization['metadata'] as Map?)?.map((k, v) => MapEntry(
            k as String,
            v as String,
          )),
    );
  }

  static final t = UserInteractionTable();

  static const db = UserInteractionRepository._();

  @override
  int? id;

  int userId;

  int targetId;

  _i2.InteractionTargetType targetType;

  _i3.InteractionType type;

  DateTime createdAt;

  Map<String, String>? metadata;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [UserInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserInteraction copyWith({
    int? id,
    int? userId,
    int? targetId,
    _i2.InteractionTargetType? targetType,
    _i3.InteractionType? type,
    DateTime? createdAt,
    Map<String, String>? metadata,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'type': type.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      if (metadata != null) 'metadata': metadata?.toIso8601String(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'type': type.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      if (metadata != null) 'metadata': metadata?.toIso8601String(),
    };
  }

  static UserInteractionInclude include() {
    return UserInteractionInclude._();
  }

  static UserInteractionIncludeList includeList({
    WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserInteractionTable>? orderByList,
    UserInteractionInclude? include,
  }) {
    return UserInteractionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserInteraction.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(UserInteraction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return toString();
  }
}

class _Undefined {}

class _UserInteractionImpl extends UserInteraction {
  _UserInteractionImpl({
    int? id,
    required int userId,
    required int targetId,
    required _i2.InteractionTargetType targetType,
    required _i3.InteractionType type,
    required DateTime createdAt,
    Map<String, String>? metadata,
  }) : super._(
          id: id,
          userId: userId,
          targetId: targetId,
          targetType: targetType,
          type: type,
          createdAt: createdAt,
          metadata: metadata,
        );

  /// Returns a shallow copy of this [UserInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserInteraction copyWith({
    Object? id = _Undefined,
    int? userId,
    int? targetId,
    _i2.InteractionTargetType? targetType,
    _i3.InteractionType? type,
    DateTime? createdAt,
    Object? metadata = _Undefined,
  }) {
    return UserInteraction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata is Map<String, String>?
          ? metadata
          : this.metadata?.map((
                key0,
                value0,
              ) =>
                  MapEntry(
                    key0,
                    value0,
                  )),
    );
  }
}

class UserInteractionTable extends _i1.Table {
  UserInteractionTable({super.tableRelation})
      : super(tableName: 'user_interactions') {
    userId = ColumnInt(
      'userId',
      this,
    );
    targetId = ColumnInt(
      'targetId',
      this,
    );
    targetType = ColumnEnum(
      'targetType',
      this,
      EnumSerialization.byIndex,
    );
    type = ColumnEnum(
      'type',
      this,
      EnumSerialization.byIndex,
    );
    createdAt = ColumnDateTime(
      'createdAt',
      this,
    );
    metadata = ColumnSerializable(
      'metadata',
      this,
    );
  }

  late final ColumnInt userId;

  late final ColumnInt targetId;

  late final ColumnEnum<_i2.InteractionTargetType> targetType;

  late final ColumnEnum<_i3.InteractionType> type;

  late final ColumnDateTime createdAt;

  late final ColumnSerializable metadata;

  @override
  List<_i1.Column> get columns => [
        id,
        userId,
        targetId,
        targetType,
        type,
        createdAt,
        metadata,
      ];
}

class UserInteractionInclude extends _i1.IncludeObject {
  UserInteractionInclude._();

  @override
  Map<String, Include?> get includes => {};

  @override
  _i1.Table get table => UserInteraction.t;
}

class UserInteractionIncludeList extends _i1.IncludeList {
  UserInteractionIncludeList._({
    WhereExpressionBuilder<UserInteractionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    // super.where = where?.call(UserInteraction.t);
  }

  @override
  Map<String, Include?> get includes => {} ?? {};

  @override
  _i1.Table get table => UserInteraction.t;
}

class UserInteractionRepository {
  const UserInteractionRepository._();

  /// Returns a list of [UserInteraction]s matching the given query parameters.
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
  Future<List<UserInteraction>> find(
    Session session, {
    WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    int? offset,
    OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserInteractionTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.find<UserInteraction>(
      where: where?.call(UserInteraction.t),
      orderBy: orderBy?.call(UserInteraction.t),
      orderByList: orderByList?.call(UserInteraction.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [UserInteraction] matching the given query parameters.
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
  Future<UserInteraction?> findFirstRow(
    Session session, {
    WhereExpressionBuilder<UserInteractionTable>? where,
    int? offset,
    OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    OrderByListBuilder<UserInteractionTable>? orderByList,
    Transaction? transaction,
  }) async {
    return session.db.findFirstRow<UserInteraction>(
      where: where?.call(UserInteraction.t),
      orderBy: orderBy?.call(UserInteraction.t),
      orderByList: orderByList?.call(UserInteraction.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [UserInteraction] by its [id] or null if no such row exists.
  Future<UserInteraction?> findById(
    Session session,
    int id, {
    Transaction? transaction,
  }) async {
    return session.db.findById<UserInteraction>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [UserInteraction]s in the list and returns the inserted rows.
  ///
  /// The returned [UserInteraction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<UserInteraction>> insert(
    Session session,
    List<UserInteraction> rows, {
    Transaction? transaction,
  }) async {
    return session.db.insert<UserInteraction>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [UserInteraction] and returns the inserted row.
  ///
  /// The returned [UserInteraction] will have its `id` field set.
  Future<UserInteraction> insertRow(
    Session session,
    UserInteraction row, {
    Transaction? transaction,
  }) async {
    return session.db.insertRow<UserInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [UserInteraction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<UserInteraction>> update(
    Session session,
    List<UserInteraction> rows, {
    ColumnSelections<UserInteractionTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.update<UserInteraction>(
      rows,
      columns: columns?.call(UserInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserInteraction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserInteraction> updateRow(
    Session session,
    UserInteraction row, {
    ColumnSelections<UserInteractionTable>? columns,
    Transaction? transaction,
  }) async {
    return session.db.updateRow<UserInteraction>(
      row,
      columns: columns?.call(UserInteraction.t),
      transaction: transaction,
    );
  }

  /// Deletes all [UserInteraction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<UserInteraction>> delete(
    Session session,
    List<UserInteraction> rows, {
    Transaction? transaction,
  }) async {
    return session.db.delete<UserInteraction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [UserInteraction].
  Future<UserInteraction> deleteRow(
    Session session,
    UserInteraction row, {
    Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<UserInteraction>> deleteWhere(
    Session session, {
    required WhereExpressionBuilder<UserInteractionTable> where,
    Transaction? transaction,
  }) async {
    return session.db.deleteWhere<UserInteraction>(
      where: where(UserInteraction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    Session session, {
    WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    Transaction? transaction,
  }) async {
    return session.db.count<UserInteraction>(
      where: where?.call(UserInteraction.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
