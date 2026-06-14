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

abstract class AssetFile
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AssetFile._({
    this.id,
    required this.assetId,
    required this.fileName,
    required this.originalFileName,
    required this.relativePath,
    required this.fileExtension,
    this.mimeType,
    required this.fileSizeBytes,
    this.checksumSha256,
    required this.fileRole,
    required this.createdAt,
  });

  factory AssetFile({
    int? id,
    required int assetId,
    required String fileName,
    required String originalFileName,
    required String relativePath,
    required String fileExtension,
    String? mimeType,
    required int fileSizeBytes,
    String? checksumSha256,
    required String fileRole,
    required DateTime createdAt,
  }) = _AssetFileImpl;

  factory AssetFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetFile(
      id: jsonSerialization['id'] as int?,
      assetId: jsonSerialization['assetId'] as int,
      fileName: jsonSerialization['fileName'] as String,
      originalFileName: jsonSerialization['originalFileName'] as String,
      relativePath: jsonSerialization['relativePath'] as String,
      fileExtension: jsonSerialization['fileExtension'] as String,
      mimeType: jsonSerialization['mimeType'] as String?,
      fileSizeBytes: jsonSerialization['fileSizeBytes'] as int,
      checksumSha256: jsonSerialization['checksumSha256'] as String?,
      fileRole: jsonSerialization['fileRole'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AssetFileTable();

  static const db = AssetFileRepository._();

  @override
  int? id;

  int assetId;

  String fileName;

  String originalFileName;

  String relativePath;

  String fileExtension;

  String? mimeType;

  int fileSizeBytes;

  String? checksumSha256;

  String fileRole;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AssetFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetFile copyWith({
    int? id,
    int? assetId,
    String? fileName,
    String? originalFileName,
    String? relativePath,
    String? fileExtension,
    String? mimeType,
    int? fileSizeBytes,
    String? checksumSha256,
    String? fileRole,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetFile',
      if (id != null) 'id': id,
      'assetId': assetId,
      'fileName': fileName,
      'originalFileName': originalFileName,
      'relativePath': relativePath,
      'fileExtension': fileExtension,
      if (mimeType != null) 'mimeType': mimeType,
      'fileSizeBytes': fileSizeBytes,
      if (checksumSha256 != null) 'checksumSha256': checksumSha256,
      'fileRole': fileRole,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssetFile',
      if (id != null) 'id': id,
      'assetId': assetId,
      'fileName': fileName,
      'originalFileName': originalFileName,
      'relativePath': relativePath,
      'fileExtension': fileExtension,
      if (mimeType != null) 'mimeType': mimeType,
      'fileSizeBytes': fileSizeBytes,
      if (checksumSha256 != null) 'checksumSha256': checksumSha256,
      'fileRole': fileRole,
      'createdAt': createdAt.toJson(),
    };
  }

  static AssetFileInclude include() {
    return AssetFileInclude._();
  }

  static AssetFileIncludeList includeList({
    _i1.WhereExpressionBuilder<AssetFileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetFileTable>? orderByList,
    AssetFileInclude? include,
  }) {
    return AssetFileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetFile.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AssetFile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetFileImpl extends AssetFile {
  _AssetFileImpl({
    int? id,
    required int assetId,
    required String fileName,
    required String originalFileName,
    required String relativePath,
    required String fileExtension,
    String? mimeType,
    required int fileSizeBytes,
    String? checksumSha256,
    required String fileRole,
    required DateTime createdAt,
  }) : super._(
         id: id,
         assetId: assetId,
         fileName: fileName,
         originalFileName: originalFileName,
         relativePath: relativePath,
         fileExtension: fileExtension,
         mimeType: mimeType,
         fileSizeBytes: fileSizeBytes,
         checksumSha256: checksumSha256,
         fileRole: fileRole,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AssetFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetFile copyWith({
    Object? id = _Undefined,
    int? assetId,
    String? fileName,
    String? originalFileName,
    String? relativePath,
    String? fileExtension,
    Object? mimeType = _Undefined,
    int? fileSizeBytes,
    Object? checksumSha256 = _Undefined,
    String? fileRole,
    DateTime? createdAt,
  }) {
    return AssetFile(
      id: id is int? ? id : this.id,
      assetId: assetId ?? this.assetId,
      fileName: fileName ?? this.fileName,
      originalFileName: originalFileName ?? this.originalFileName,
      relativePath: relativePath ?? this.relativePath,
      fileExtension: fileExtension ?? this.fileExtension,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      checksumSha256: checksumSha256 is String?
          ? checksumSha256
          : this.checksumSha256,
      fileRole: fileRole ?? this.fileRole,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AssetFileUpdateTable extends _i1.UpdateTable<AssetFileTable> {
  AssetFileUpdateTable(super.table);

  _i1.ColumnValue<int, int> assetId(int value) => _i1.ColumnValue(
    table.assetId,
    value,
  );

  _i1.ColumnValue<String, String> fileName(String value) => _i1.ColumnValue(
    table.fileName,
    value,
  );

  _i1.ColumnValue<String, String> originalFileName(String value) =>
      _i1.ColumnValue(
        table.originalFileName,
        value,
      );

  _i1.ColumnValue<String, String> relativePath(String value) => _i1.ColumnValue(
    table.relativePath,
    value,
  );

  _i1.ColumnValue<String, String> fileExtension(String value) =>
      _i1.ColumnValue(
        table.fileExtension,
        value,
      );

  _i1.ColumnValue<String, String> mimeType(String? value) => _i1.ColumnValue(
    table.mimeType,
    value,
  );

  _i1.ColumnValue<int, int> fileSizeBytes(int value) => _i1.ColumnValue(
    table.fileSizeBytes,
    value,
  );

  _i1.ColumnValue<String, String> checksumSha256(String? value) =>
      _i1.ColumnValue(
        table.checksumSha256,
        value,
      );

  _i1.ColumnValue<String, String> fileRole(String value) => _i1.ColumnValue(
    table.fileRole,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class AssetFileTable extends _i1.Table<int?> {
  AssetFileTable({super.tableRelation}) : super(tableName: 'asset_file') {
    updateTable = AssetFileUpdateTable(this);
    assetId = _i1.ColumnInt(
      'assetId',
      this,
    );
    fileName = _i1.ColumnString(
      'fileName',
      this,
    );
    originalFileName = _i1.ColumnString(
      'originalFileName',
      this,
    );
    relativePath = _i1.ColumnString(
      'relativePath',
      this,
    );
    fileExtension = _i1.ColumnString(
      'fileExtension',
      this,
    );
    mimeType = _i1.ColumnString(
      'mimeType',
      this,
    );
    fileSizeBytes = _i1.ColumnInt(
      'fileSizeBytes',
      this,
    );
    checksumSha256 = _i1.ColumnString(
      'checksumSha256',
      this,
    );
    fileRole = _i1.ColumnString(
      'fileRole',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AssetFileUpdateTable updateTable;

  late final _i1.ColumnInt assetId;

  late final _i1.ColumnString fileName;

  late final _i1.ColumnString originalFileName;

  late final _i1.ColumnString relativePath;

  late final _i1.ColumnString fileExtension;

  late final _i1.ColumnString mimeType;

  late final _i1.ColumnInt fileSizeBytes;

  late final _i1.ColumnString checksumSha256;

  late final _i1.ColumnString fileRole;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    assetId,
    fileName,
    originalFileName,
    relativePath,
    fileExtension,
    mimeType,
    fileSizeBytes,
    checksumSha256,
    fileRole,
    createdAt,
  ];
}

class AssetFileInclude extends _i1.IncludeObject {
  AssetFileInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AssetFile.t;
}

class AssetFileIncludeList extends _i1.IncludeList {
  AssetFileIncludeList._({
    _i1.WhereExpressionBuilder<AssetFileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssetFile.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AssetFile.t;
}

class AssetFileRepository {
  const AssetFileRepository._();

  /// Returns a list of [AssetFile]s matching the given query parameters.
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
  Future<List<AssetFile>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetFileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetFileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssetFile>(
      where: where?.call(AssetFile.t),
      orderBy: orderBy?.call(AssetFile.t),
      orderByList: orderByList?.call(AssetFile.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AssetFile] matching the given query parameters.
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
  Future<AssetFile?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetFileTable>? where,
    int? offset,
    _i1.OrderByBuilder<AssetFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetFileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssetFile>(
      where: where?.call(AssetFile.t),
      orderBy: orderBy?.call(AssetFile.t),
      orderByList: orderByList?.call(AssetFile.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssetFile] by its [id] or null if no such row exists.
  Future<AssetFile?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssetFile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssetFile]s in the list and returns the inserted rows.
  ///
  /// The returned [AssetFile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AssetFile>> insert(
    _i1.DatabaseSession session,
    List<AssetFile> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AssetFile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AssetFile] and returns the inserted row.
  ///
  /// The returned [AssetFile] will have its `id` field set.
  Future<AssetFile> insertRow(
    _i1.DatabaseSession session,
    AssetFile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssetFile>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AssetFile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AssetFile>> update(
    _i1.DatabaseSession session,
    List<AssetFile> rows, {
    _i1.ColumnSelections<AssetFileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AssetFile>(
      rows,
      columns: columns?.call(AssetFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetFile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssetFile> updateRow(
    _i1.DatabaseSession session,
    AssetFile row, {
    _i1.ColumnSelections<AssetFileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssetFile>(
      row,
      columns: columns?.call(AssetFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetFile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssetFile?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<AssetFileUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AssetFile>(
      id,
      columnValues: columnValues(AssetFile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssetFile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AssetFile>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AssetFileUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AssetFileTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetFileTable>? orderBy,
    _i1.OrderByListBuilder<AssetFileTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AssetFile>(
      columnValues: columnValues(AssetFile.t.updateTable),
      where: where(AssetFile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetFile.t),
      orderByList: orderByList?.call(AssetFile.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AssetFile]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AssetFile>> delete(
    _i1.DatabaseSession session,
    List<AssetFile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AssetFile>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AssetFile].
  Future<AssetFile> deleteRow(
    _i1.DatabaseSession session,
    AssetFile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssetFile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AssetFile>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetFileTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AssetFile>(
      where: where(AssetFile.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetFileTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AssetFile>(
      where: where?.call(AssetFile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssetFile] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetFileTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssetFile>(
      where: where(AssetFile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
