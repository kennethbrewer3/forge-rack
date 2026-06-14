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

abstract class AssetKeyword
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AssetKeyword._({
    this.id,
    required this.assetId,
    required this.keywordId,
  });

  factory AssetKeyword({
    int? id,
    required int assetId,
    required int keywordId,
  }) = _AssetKeywordImpl;

  factory AssetKeyword.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetKeyword(
      id: jsonSerialization['id'] as int?,
      assetId: jsonSerialization['assetId'] as int,
      keywordId: jsonSerialization['keywordId'] as int,
    );
  }

  static final t = AssetKeywordTable();

  static const db = AssetKeywordRepository._();

  @override
  int? id;

  int assetId;

  int keywordId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AssetKeyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetKeyword copyWith({
    int? id,
    int? assetId,
    int? keywordId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetKeyword',
      if (id != null) 'id': id,
      'assetId': assetId,
      'keywordId': keywordId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssetKeyword',
      if (id != null) 'id': id,
      'assetId': assetId,
      'keywordId': keywordId,
    };
  }

  static AssetKeywordInclude include() {
    return AssetKeywordInclude._();
  }

  static AssetKeywordIncludeList includeList({
    _i1.WhereExpressionBuilder<AssetKeywordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetKeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetKeywordTable>? orderByList,
    AssetKeywordInclude? include,
  }) {
    return AssetKeywordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetKeyword.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AssetKeyword.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetKeywordImpl extends AssetKeyword {
  _AssetKeywordImpl({
    int? id,
    required int assetId,
    required int keywordId,
  }) : super._(
         id: id,
         assetId: assetId,
         keywordId: keywordId,
       );

  /// Returns a shallow copy of this [AssetKeyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetKeyword copyWith({
    Object? id = _Undefined,
    int? assetId,
    int? keywordId,
  }) {
    return AssetKeyword(
      id: id is int? ? id : this.id,
      assetId: assetId ?? this.assetId,
      keywordId: keywordId ?? this.keywordId,
    );
  }
}

class AssetKeywordUpdateTable extends _i1.UpdateTable<AssetKeywordTable> {
  AssetKeywordUpdateTable(super.table);

  _i1.ColumnValue<int, int> assetId(int value) => _i1.ColumnValue(
    table.assetId,
    value,
  );

  _i1.ColumnValue<int, int> keywordId(int value) => _i1.ColumnValue(
    table.keywordId,
    value,
  );
}

class AssetKeywordTable extends _i1.Table<int?> {
  AssetKeywordTable({super.tableRelation}) : super(tableName: 'asset_keyword') {
    updateTable = AssetKeywordUpdateTable(this);
    assetId = _i1.ColumnInt(
      'assetId',
      this,
    );
    keywordId = _i1.ColumnInt(
      'keywordId',
      this,
    );
  }

  late final AssetKeywordUpdateTable updateTable;

  late final _i1.ColumnInt assetId;

  late final _i1.ColumnInt keywordId;

  @override
  List<_i1.Column> get columns => [
    id,
    assetId,
    keywordId,
  ];
}

class AssetKeywordInclude extends _i1.IncludeObject {
  AssetKeywordInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AssetKeyword.t;
}

class AssetKeywordIncludeList extends _i1.IncludeList {
  AssetKeywordIncludeList._({
    _i1.WhereExpressionBuilder<AssetKeywordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssetKeyword.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AssetKeyword.t;
}

class AssetKeywordRepository {
  const AssetKeywordRepository._();

  /// Returns a list of [AssetKeyword]s matching the given query parameters.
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
  Future<List<AssetKeyword>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetKeywordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetKeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetKeywordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssetKeyword>(
      where: where?.call(AssetKeyword.t),
      orderBy: orderBy?.call(AssetKeyword.t),
      orderByList: orderByList?.call(AssetKeyword.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AssetKeyword] matching the given query parameters.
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
  Future<AssetKeyword?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetKeywordTable>? where,
    int? offset,
    _i1.OrderByBuilder<AssetKeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetKeywordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssetKeyword>(
      where: where?.call(AssetKeyword.t),
      orderBy: orderBy?.call(AssetKeyword.t),
      orderByList: orderByList?.call(AssetKeyword.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssetKeyword] by its [id] or null if no such row exists.
  Future<AssetKeyword?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssetKeyword>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssetKeyword]s in the list and returns the inserted rows.
  ///
  /// The returned [AssetKeyword]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AssetKeyword>> insert(
    _i1.DatabaseSession session,
    List<AssetKeyword> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AssetKeyword>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AssetKeyword] and returns the inserted row.
  ///
  /// The returned [AssetKeyword] will have its `id` field set.
  Future<AssetKeyword> insertRow(
    _i1.DatabaseSession session,
    AssetKeyword row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssetKeyword>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AssetKeyword]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AssetKeyword>> update(
    _i1.DatabaseSession session,
    List<AssetKeyword> rows, {
    _i1.ColumnSelections<AssetKeywordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AssetKeyword>(
      rows,
      columns: columns?.call(AssetKeyword.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetKeyword]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssetKeyword> updateRow(
    _i1.DatabaseSession session,
    AssetKeyword row, {
    _i1.ColumnSelections<AssetKeywordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssetKeyword>(
      row,
      columns: columns?.call(AssetKeyword.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetKeyword] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssetKeyword?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<AssetKeywordUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AssetKeyword>(
      id,
      columnValues: columnValues(AssetKeyword.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssetKeyword]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AssetKeyword>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AssetKeywordUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AssetKeywordTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetKeywordTable>? orderBy,
    _i1.OrderByListBuilder<AssetKeywordTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AssetKeyword>(
      columnValues: columnValues(AssetKeyword.t.updateTable),
      where: where(AssetKeyword.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetKeyword.t),
      orderByList: orderByList?.call(AssetKeyword.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AssetKeyword]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AssetKeyword>> delete(
    _i1.DatabaseSession session,
    List<AssetKeyword> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AssetKeyword>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AssetKeyword].
  Future<AssetKeyword> deleteRow(
    _i1.DatabaseSession session,
    AssetKeyword row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssetKeyword>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AssetKeyword>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetKeywordTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AssetKeyword>(
      where: where(AssetKeyword.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetKeywordTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AssetKeyword>(
      where: where?.call(AssetKeyword.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssetKeyword] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetKeywordTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssetKeyword>(
      where: where(AssetKeyword.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
