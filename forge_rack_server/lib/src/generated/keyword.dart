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

abstract class Keyword
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Keyword._({
    this.id,
    required this.value,
    required this.createdAt,
  });

  factory Keyword({
    int? id,
    required String value,
    required DateTime createdAt,
  }) = _KeywordImpl;

  factory Keyword.fromJson(Map<String, dynamic> jsonSerialization) {
    return Keyword(
      id: jsonSerialization['id'] as int?,
      value: jsonSerialization['value'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = KeywordTable();

  static const db = KeywordRepository._();

  @override
  int? id;

  String value;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Keyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Keyword copyWith({
    int? id,
    String? value,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Keyword',
      if (id != null) 'id': id,
      'value': value,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Keyword',
      if (id != null) 'id': id,
      'value': value,
      'createdAt': createdAt.toJson(),
    };
  }

  static KeywordInclude include() {
    return KeywordInclude._();
  }

  static KeywordIncludeList includeList({
    _i1.WhereExpressionBuilder<KeywordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KeywordTable>? orderByList,
    KeywordInclude? include,
  }) {
    return KeywordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Keyword.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Keyword.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KeywordImpl extends Keyword {
  _KeywordImpl({
    int? id,
    required String value,
    required DateTime createdAt,
  }) : super._(
         id: id,
         value: value,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Keyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Keyword copyWith({
    Object? id = _Undefined,
    String? value,
    DateTime? createdAt,
  }) {
    return Keyword(
      id: id is int? ? id : this.id,
      value: value ?? this.value,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class KeywordUpdateTable extends _i1.UpdateTable<KeywordTable> {
  KeywordUpdateTable(super.table);

  _i1.ColumnValue<String, String> value(String value) => _i1.ColumnValue(
    table.value,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class KeywordTable extends _i1.Table<int?> {
  KeywordTable({super.tableRelation}) : super(tableName: 'keyword') {
    updateTable = KeywordUpdateTable(this);
    value = _i1.ColumnString(
      'value',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final KeywordUpdateTable updateTable;

  late final _i1.ColumnString value;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    value,
    createdAt,
  ];
}

class KeywordInclude extends _i1.IncludeObject {
  KeywordInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Keyword.t;
}

class KeywordIncludeList extends _i1.IncludeList {
  KeywordIncludeList._({
    _i1.WhereExpressionBuilder<KeywordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Keyword.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Keyword.t;
}

class KeywordRepository {
  const KeywordRepository._();

  /// Returns a list of [Keyword]s matching the given query parameters.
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
  Future<List<Keyword>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KeywordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KeywordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Keyword>(
      where: where?.call(Keyword.t),
      orderBy: orderBy?.call(Keyword.t),
      orderByList: orderByList?.call(Keyword.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Keyword] matching the given query parameters.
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
  Future<Keyword?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KeywordTable>? where,
    int? offset,
    _i1.OrderByBuilder<KeywordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KeywordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Keyword>(
      where: where?.call(Keyword.t),
      orderBy: orderBy?.call(Keyword.t),
      orderByList: orderByList?.call(Keyword.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Keyword] by its [id] or null if no such row exists.
  Future<Keyword?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Keyword>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Keyword]s in the list and returns the inserted rows.
  ///
  /// The returned [Keyword]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Keyword>> insert(
    _i1.DatabaseSession session,
    List<Keyword> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Keyword>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Keyword] and returns the inserted row.
  ///
  /// The returned [Keyword] will have its `id` field set.
  Future<Keyword> insertRow(
    _i1.DatabaseSession session,
    Keyword row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Keyword>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Keyword]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Keyword>> update(
    _i1.DatabaseSession session,
    List<Keyword> rows, {
    _i1.ColumnSelections<KeywordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Keyword>(
      rows,
      columns: columns?.call(Keyword.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Keyword]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Keyword> updateRow(
    _i1.DatabaseSession session,
    Keyword row, {
    _i1.ColumnSelections<KeywordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Keyword>(
      row,
      columns: columns?.call(Keyword.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Keyword] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Keyword?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<KeywordUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Keyword>(
      id,
      columnValues: columnValues(Keyword.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Keyword]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Keyword>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<KeywordUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<KeywordTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KeywordTable>? orderBy,
    _i1.OrderByListBuilder<KeywordTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Keyword>(
      columnValues: columnValues(Keyword.t.updateTable),
      where: where(Keyword.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Keyword.t),
      orderByList: orderByList?.call(Keyword.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Keyword]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Keyword>> delete(
    _i1.DatabaseSession session,
    List<Keyword> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Keyword>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Keyword].
  Future<Keyword> deleteRow(
    _i1.DatabaseSession session,
    Keyword row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Keyword>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Keyword>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<KeywordTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Keyword>(
      where: where(Keyword.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KeywordTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Keyword>(
      where: where?.call(Keyword.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Keyword] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<KeywordTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Keyword>(
      where: where(Keyword.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
