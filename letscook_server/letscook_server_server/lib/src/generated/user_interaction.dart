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
import 'package:serverpod/serverpod.dart' as _i1;
import 'interaction_target_type.dart' as _i2;
import 'interaction_type.dart' as _i3;
import 'package:letscook_server_server/src/generated/protocol.dart' as _i4;

abstract class UserInteraction
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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
        (jsonSerialization['targetType'] as String),
      ),
      type: _i3.InteractionType.fromJson((jsonSerialization['type'] as String)),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      metadata: jsonSerialization['metadata'] == null
          ? null
          : _i4.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['metadata'],
            ),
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
  _i1.Table<int?> get table => t;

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
      '__className__': 'UserInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'type': type.toJson(),
      'createdAt': createdAt.toJson(),
      if (metadata != null) 'metadata': metadata?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'targetId': targetId,
      'targetType': targetType.toJson(),
      'type': type.toJson(),
      'createdAt': createdAt.toJson(),
      if (metadata != null) 'metadata': metadata?.toJson(),
    };
  }

  static UserInteractionInclude include() {
    return UserInteractionInclude._();
  }

  static UserInteractionIncludeList includeList({
    _i1.WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserInteractionTable>? orderByList,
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
    return _i1.SerializationManager.encode(this);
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
          : this.metadata?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
    );
  }
}

class UserInteractionUpdateTable extends _i1.UpdateTable<UserInteractionTable> {
  UserInteractionUpdateTable(super.table);

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> targetId(int value) => _i1.ColumnValue(
    table.targetId,
    value,
  );

  _i1.ColumnValue<_i2.InteractionTargetType, _i2.InteractionTargetType>
  targetType(_i2.InteractionTargetType value) => _i1.ColumnValue(
    table.targetType,
    value,
  );

  _i1.ColumnValue<_i3.InteractionType, _i3.InteractionType> type(
    _i3.InteractionType value,
  ) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<Map<String, String>, Map<String, String>> metadata(
    Map<String, String>? value,
  ) => _i1.ColumnValue(
    table.metadata,
    value,
  );
}

class UserInteractionTable extends _i1.Table<int?> {
  UserInteractionTable({super.tableRelation})
    : super(tableName: 'user_interactions') {
    updateTable = UserInteractionUpdateTable(this);
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    targetId = _i1.ColumnInt(
      'targetId',
      this,
    );
    targetType = _i1.ColumnEnum(
      'targetType',
      this,
      _i1.EnumSerialization.byName,
    );
    type = _i1.ColumnEnum(
      'type',
      this,
      _i1.EnumSerialization.byName,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    metadata = _i1.ColumnSerializable<Map<String, String>>(
      'metadata',
      this,
    );
  }

  late final UserInteractionUpdateTable updateTable;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnInt targetId;

  late final _i1.ColumnEnum<_i2.InteractionTargetType> targetType;

  late final _i1.ColumnEnum<_i3.InteractionType> type;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnSerializable<Map<String, String>> metadata;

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
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => UserInteraction.t;
}

class UserInteractionIncludeList extends _i1.IncludeList {
  UserInteractionIncludeList._({
    _i1.WhereExpressionBuilder<UserInteractionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserInteraction.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => UserInteraction.t;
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserInteractionTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserInteractionTable>? where,
    int? offset,
    _i1.OrderByBuilder<UserInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserInteractionTable>? orderByList,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<UserInteraction> rows, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    UserInteraction row, {
    _i1.Transaction? transaction,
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
    _i1.Session session,
    List<UserInteraction> rows, {
    _i1.ColumnSelections<UserInteractionTable>? columns,
    _i1.Transaction? transaction,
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
    _i1.Session session,
    UserInteraction row, {
    _i1.ColumnSelections<UserInteractionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserInteraction>(
      row,
      columns: columns?.call(UserInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserInteraction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserInteraction?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<UserInteractionUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<UserInteraction>(
      id,
      columnValues: columnValues(UserInteraction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserInteraction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<UserInteraction>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<UserInteractionUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<UserInteractionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserInteractionTable>? orderBy,
    _i1.OrderByListBuilder<UserInteractionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<UserInteraction>(
      columnValues: columnValues(UserInteraction.t.updateTable),
      where: where(UserInteraction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserInteraction.t),
      orderByList: orderByList?.call(UserInteraction.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [UserInteraction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<UserInteraction>> delete(
    _i1.Session session,
    List<UserInteraction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<UserInteraction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [UserInteraction].
  Future<UserInteraction> deleteRow(
    _i1.Session session,
    UserInteraction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<UserInteraction>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<UserInteractionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<UserInteraction>(
      where: where(UserInteraction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserInteractionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<UserInteraction>(
      where: where?.call(UserInteraction.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
