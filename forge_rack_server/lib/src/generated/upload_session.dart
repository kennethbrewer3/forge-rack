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

abstract class UploadSession
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  UploadSession._({
    this.id,
    required this.assetId,
    required this.fileName,
    required this.totalSizeBytes,
    required this.uploadedBytes,
    required this.tempPath,
    required this.status,
    required this.createdAt,
    this.completedAt,
  });

  factory UploadSession({
    int? id,
    required int assetId,
    required String fileName,
    required int totalSizeBytes,
    required int uploadedBytes,
    required String tempPath,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) = _UploadSessionImpl;

  factory UploadSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadSession(
      id: jsonSerialization['id'] as int?,
      assetId: jsonSerialization['assetId'] as int,
      fileName: jsonSerialization['fileName'] as String,
      totalSizeBytes: jsonSerialization['totalSizeBytes'] as int,
      uploadedBytes: jsonSerialization['uploadedBytes'] as int,
      tempPath: jsonSerialization['tempPath'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = UploadSessionTable();

  static const db = UploadSessionRepository._();

  @override
  int? id;

  int assetId;

  String fileName;

  int totalSizeBytes;

  int uploadedBytes;

  String tempPath;

  String status;

  DateTime createdAt;

  DateTime? completedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [UploadSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UploadSession copyWith({
    int? id,
    int? assetId,
    String? fileName,
    int? totalSizeBytes,
    int? uploadedBytes,
    String? tempPath,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadSession',
      if (id != null) 'id': id,
      'assetId': assetId,
      'fileName': fileName,
      'totalSizeBytes': totalSizeBytes,
      'uploadedBytes': uploadedBytes,
      'tempPath': tempPath,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadSession',
      if (id != null) 'id': id,
      'assetId': assetId,
      'fileName': fileName,
      'totalSizeBytes': totalSizeBytes,
      'uploadedBytes': uploadedBytes,
      'tempPath': tempPath,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  static UploadSessionInclude include() {
    return UploadSessionInclude._();
  }

  static UploadSessionIncludeList includeList({
    _i1.WhereExpressionBuilder<UploadSessionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UploadSessionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UploadSessionTable>? orderByList,
    UploadSessionInclude? include,
  }) {
    return UploadSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UploadSession.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(UploadSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UploadSessionImpl extends UploadSession {
  _UploadSessionImpl({
    int? id,
    required int assetId,
    required String fileName,
    required int totalSizeBytes,
    required int uploadedBytes,
    required String tempPath,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         assetId: assetId,
         fileName: fileName,
         totalSizeBytes: totalSizeBytes,
         uploadedBytes: uploadedBytes,
         tempPath: tempPath,
         status: status,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [UploadSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UploadSession copyWith({
    Object? id = _Undefined,
    int? assetId,
    String? fileName,
    int? totalSizeBytes,
    int? uploadedBytes,
    String? tempPath,
    String? status,
    DateTime? createdAt,
    Object? completedAt = _Undefined,
  }) {
    return UploadSession(
      id: id is int? ? id : this.id,
      assetId: assetId ?? this.assetId,
      fileName: fileName ?? this.fileName,
      totalSizeBytes: totalSizeBytes ?? this.totalSizeBytes,
      uploadedBytes: uploadedBytes ?? this.uploadedBytes,
      tempPath: tempPath ?? this.tempPath,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}

class UploadSessionUpdateTable extends _i1.UpdateTable<UploadSessionTable> {
  UploadSessionUpdateTable(super.table);

  _i1.ColumnValue<int, int> assetId(int value) => _i1.ColumnValue(
    table.assetId,
    value,
  );

  _i1.ColumnValue<String, String> fileName(String value) => _i1.ColumnValue(
    table.fileName,
    value,
  );

  _i1.ColumnValue<int, int> totalSizeBytes(int value) => _i1.ColumnValue(
    table.totalSizeBytes,
    value,
  );

  _i1.ColumnValue<int, int> uploadedBytes(int value) => _i1.ColumnValue(
    table.uploadedBytes,
    value,
  );

  _i1.ColumnValue<String, String> tempPath(String value) => _i1.ColumnValue(
    table.tempPath,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.completedAt,
        value,
      );
}

class UploadSessionTable extends _i1.Table<int?> {
  UploadSessionTable({super.tableRelation})
    : super(tableName: 'upload_session') {
    updateTable = UploadSessionUpdateTable(this);
    assetId = _i1.ColumnInt(
      'assetId',
      this,
    );
    fileName = _i1.ColumnString(
      'fileName',
      this,
    );
    totalSizeBytes = _i1.ColumnInt(
      'totalSizeBytes',
      this,
    );
    uploadedBytes = _i1.ColumnInt(
      'uploadedBytes',
      this,
    );
    tempPath = _i1.ColumnString(
      'tempPath',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    completedAt = _i1.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final UploadSessionUpdateTable updateTable;

  late final _i1.ColumnInt assetId;

  late final _i1.ColumnString fileName;

  late final _i1.ColumnInt totalSizeBytes;

  late final _i1.ColumnInt uploadedBytes;

  late final _i1.ColumnString tempPath;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime completedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    assetId,
    fileName,
    totalSizeBytes,
    uploadedBytes,
    tempPath,
    status,
    createdAt,
    completedAt,
  ];
}

class UploadSessionInclude extends _i1.IncludeObject {
  UploadSessionInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => UploadSession.t;
}

class UploadSessionIncludeList extends _i1.IncludeList {
  UploadSessionIncludeList._({
    _i1.WhereExpressionBuilder<UploadSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UploadSession.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => UploadSession.t;
}

class UploadSessionRepository {
  const UploadSessionRepository._();

  /// Returns a list of [UploadSession]s matching the given query parameters.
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
  Future<List<UploadSession>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UploadSessionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UploadSessionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UploadSessionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UploadSession>(
      where: where?.call(UploadSession.t),
      orderBy: orderBy?.call(UploadSession.t),
      orderByList: orderByList?.call(UploadSession.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [UploadSession] matching the given query parameters.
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
  Future<UploadSession?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UploadSessionTable>? where,
    int? offset,
    _i1.OrderByBuilder<UploadSessionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UploadSessionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UploadSession>(
      where: where?.call(UploadSession.t),
      orderBy: orderBy?.call(UploadSession.t),
      orderByList: orderByList?.call(UploadSession.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UploadSession] by its [id] or null if no such row exists.
  Future<UploadSession?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UploadSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UploadSession]s in the list and returns the inserted rows.
  ///
  /// The returned [UploadSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<UploadSession>> insert(
    _i1.DatabaseSession session,
    List<UploadSession> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<UploadSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [UploadSession] and returns the inserted row.
  ///
  /// The returned [UploadSession] will have its `id` field set.
  Future<UploadSession> insertRow(
    _i1.DatabaseSession session,
    UploadSession row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<UploadSession>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [UploadSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<UploadSession>> update(
    _i1.DatabaseSession session,
    List<UploadSession> rows, {
    _i1.ColumnSelections<UploadSessionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<UploadSession>(
      rows,
      columns: columns?.call(UploadSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UploadSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UploadSession> updateRow(
    _i1.DatabaseSession session,
    UploadSession row, {
    _i1.ColumnSelections<UploadSessionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<UploadSession>(
      row,
      columns: columns?.call(UploadSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UploadSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UploadSession?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<UploadSessionUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<UploadSession>(
      id,
      columnValues: columnValues(UploadSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UploadSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<UploadSession>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<UploadSessionUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<UploadSessionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UploadSessionTable>? orderBy,
    _i1.OrderByListBuilder<UploadSessionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<UploadSession>(
      columnValues: columnValues(UploadSession.t.updateTable),
      where: where(UploadSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UploadSession.t),
      orderByList: orderByList?.call(UploadSession.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [UploadSession]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<UploadSession>> delete(
    _i1.DatabaseSession session,
    List<UploadSession> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<UploadSession>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [UploadSession].
  Future<UploadSession> deleteRow(
    _i1.DatabaseSession session,
    UploadSession row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UploadSession>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<UploadSession>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<UploadSessionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<UploadSession>(
      where: where(UploadSession.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UploadSessionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<UploadSession>(
      where: where?.call(UploadSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UploadSession] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<UploadSessionTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UploadSession>(
      where: where(UploadSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
