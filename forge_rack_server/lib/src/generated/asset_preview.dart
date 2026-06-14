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

abstract class AssetPreview
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AssetPreview._({
    this.id,
    required this.assetId,
    this.previewFileId,
    this.smallThumbnailFileId,
    this.mediumThumbnailFileId,
    this.largeThumbnailFileId,
    this.triangleCount,
    this.vertexCount,
    this.dimensionsX,
    this.dimensionsY,
    this.dimensionsZ,
    this.generatedAt,
    this.errorMessage,
  });

  factory AssetPreview({
    int? id,
    required int assetId,
    int? previewFileId,
    int? smallThumbnailFileId,
    int? mediumThumbnailFileId,
    int? largeThumbnailFileId,
    int? triangleCount,
    int? vertexCount,
    double? dimensionsX,
    double? dimensionsY,
    double? dimensionsZ,
    DateTime? generatedAt,
    String? errorMessage,
  }) = _AssetPreviewImpl;

  factory AssetPreview.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetPreview(
      id: jsonSerialization['id'] as int?,
      assetId: jsonSerialization['assetId'] as int,
      previewFileId: jsonSerialization['previewFileId'] as int?,
      smallThumbnailFileId: jsonSerialization['smallThumbnailFileId'] as int?,
      mediumThumbnailFileId: jsonSerialization['mediumThumbnailFileId'] as int?,
      largeThumbnailFileId: jsonSerialization['largeThumbnailFileId'] as int?,
      triangleCount: jsonSerialization['triangleCount'] as int?,
      vertexCount: jsonSerialization['vertexCount'] as int?,
      dimensionsX: (jsonSerialization['dimensionsX'] as num?)?.toDouble(),
      dimensionsY: (jsonSerialization['dimensionsY'] as num?)?.toDouble(),
      dimensionsZ: (jsonSerialization['dimensionsZ'] as num?)?.toDouble(),
      generatedAt: jsonSerialization['generatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['generatedAt'],
            ),
      errorMessage: jsonSerialization['errorMessage'] as String?,
    );
  }

  static final t = AssetPreviewTable();

  static const db = AssetPreviewRepository._();

  @override
  int? id;

  int assetId;

  int? previewFileId;

  int? smallThumbnailFileId;

  int? mediumThumbnailFileId;

  int? largeThumbnailFileId;

  int? triangleCount;

  int? vertexCount;

  double? dimensionsX;

  double? dimensionsY;

  double? dimensionsZ;

  DateTime? generatedAt;

  String? errorMessage;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AssetPreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetPreview copyWith({
    int? id,
    int? assetId,
    int? previewFileId,
    int? smallThumbnailFileId,
    int? mediumThumbnailFileId,
    int? largeThumbnailFileId,
    int? triangleCount,
    int? vertexCount,
    double? dimensionsX,
    double? dimensionsY,
    double? dimensionsZ,
    DateTime? generatedAt,
    String? errorMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetPreview',
      if (id != null) 'id': id,
      'assetId': assetId,
      if (previewFileId != null) 'previewFileId': previewFileId,
      if (smallThumbnailFileId != null)
        'smallThumbnailFileId': smallThumbnailFileId,
      if (mediumThumbnailFileId != null)
        'mediumThumbnailFileId': mediumThumbnailFileId,
      if (largeThumbnailFileId != null)
        'largeThumbnailFileId': largeThumbnailFileId,
      if (triangleCount != null) 'triangleCount': triangleCount,
      if (vertexCount != null) 'vertexCount': vertexCount,
      if (dimensionsX != null) 'dimensionsX': dimensionsX,
      if (dimensionsY != null) 'dimensionsY': dimensionsY,
      if (dimensionsZ != null) 'dimensionsZ': dimensionsZ,
      if (generatedAt != null) 'generatedAt': generatedAt?.toJson(),
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssetPreview',
      if (id != null) 'id': id,
      'assetId': assetId,
      if (previewFileId != null) 'previewFileId': previewFileId,
      if (smallThumbnailFileId != null)
        'smallThumbnailFileId': smallThumbnailFileId,
      if (mediumThumbnailFileId != null)
        'mediumThumbnailFileId': mediumThumbnailFileId,
      if (largeThumbnailFileId != null)
        'largeThumbnailFileId': largeThumbnailFileId,
      if (triangleCount != null) 'triangleCount': triangleCount,
      if (vertexCount != null) 'vertexCount': vertexCount,
      if (dimensionsX != null) 'dimensionsX': dimensionsX,
      if (dimensionsY != null) 'dimensionsY': dimensionsY,
      if (dimensionsZ != null) 'dimensionsZ': dimensionsZ,
      if (generatedAt != null) 'generatedAt': generatedAt?.toJson(),
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  static AssetPreviewInclude include() {
    return AssetPreviewInclude._();
  }

  static AssetPreviewIncludeList includeList({
    _i1.WhereExpressionBuilder<AssetPreviewTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetPreviewTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetPreviewTable>? orderByList,
    AssetPreviewInclude? include,
  }) {
    return AssetPreviewIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetPreview.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AssetPreview.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetPreviewImpl extends AssetPreview {
  _AssetPreviewImpl({
    int? id,
    required int assetId,
    int? previewFileId,
    int? smallThumbnailFileId,
    int? mediumThumbnailFileId,
    int? largeThumbnailFileId,
    int? triangleCount,
    int? vertexCount,
    double? dimensionsX,
    double? dimensionsY,
    double? dimensionsZ,
    DateTime? generatedAt,
    String? errorMessage,
  }) : super._(
         id: id,
         assetId: assetId,
         previewFileId: previewFileId,
         smallThumbnailFileId: smallThumbnailFileId,
         mediumThumbnailFileId: mediumThumbnailFileId,
         largeThumbnailFileId: largeThumbnailFileId,
         triangleCount: triangleCount,
         vertexCount: vertexCount,
         dimensionsX: dimensionsX,
         dimensionsY: dimensionsY,
         dimensionsZ: dimensionsZ,
         generatedAt: generatedAt,
         errorMessage: errorMessage,
       );

  /// Returns a shallow copy of this [AssetPreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetPreview copyWith({
    Object? id = _Undefined,
    int? assetId,
    Object? previewFileId = _Undefined,
    Object? smallThumbnailFileId = _Undefined,
    Object? mediumThumbnailFileId = _Undefined,
    Object? largeThumbnailFileId = _Undefined,
    Object? triangleCount = _Undefined,
    Object? vertexCount = _Undefined,
    Object? dimensionsX = _Undefined,
    Object? dimensionsY = _Undefined,
    Object? dimensionsZ = _Undefined,
    Object? generatedAt = _Undefined,
    Object? errorMessage = _Undefined,
  }) {
    return AssetPreview(
      id: id is int? ? id : this.id,
      assetId: assetId ?? this.assetId,
      previewFileId: previewFileId is int? ? previewFileId : this.previewFileId,
      smallThumbnailFileId: smallThumbnailFileId is int?
          ? smallThumbnailFileId
          : this.smallThumbnailFileId,
      mediumThumbnailFileId: mediumThumbnailFileId is int?
          ? mediumThumbnailFileId
          : this.mediumThumbnailFileId,
      largeThumbnailFileId: largeThumbnailFileId is int?
          ? largeThumbnailFileId
          : this.largeThumbnailFileId,
      triangleCount: triangleCount is int? ? triangleCount : this.triangleCount,
      vertexCount: vertexCount is int? ? vertexCount : this.vertexCount,
      dimensionsX: dimensionsX is double? ? dimensionsX : this.dimensionsX,
      dimensionsY: dimensionsY is double? ? dimensionsY : this.dimensionsY,
      dimensionsZ: dimensionsZ is double? ? dimensionsZ : this.dimensionsZ,
      generatedAt: generatedAt is DateTime? ? generatedAt : this.generatedAt,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
    );
  }
}

class AssetPreviewUpdateTable extends _i1.UpdateTable<AssetPreviewTable> {
  AssetPreviewUpdateTable(super.table);

  _i1.ColumnValue<int, int> assetId(int value) => _i1.ColumnValue(
    table.assetId,
    value,
  );

  _i1.ColumnValue<int, int> previewFileId(int? value) => _i1.ColumnValue(
    table.previewFileId,
    value,
  );

  _i1.ColumnValue<int, int> smallThumbnailFileId(int? value) => _i1.ColumnValue(
    table.smallThumbnailFileId,
    value,
  );

  _i1.ColumnValue<int, int> mediumThumbnailFileId(int? value) =>
      _i1.ColumnValue(
        table.mediumThumbnailFileId,
        value,
      );

  _i1.ColumnValue<int, int> largeThumbnailFileId(int? value) => _i1.ColumnValue(
    table.largeThumbnailFileId,
    value,
  );

  _i1.ColumnValue<int, int> triangleCount(int? value) => _i1.ColumnValue(
    table.triangleCount,
    value,
  );

  _i1.ColumnValue<int, int> vertexCount(int? value) => _i1.ColumnValue(
    table.vertexCount,
    value,
  );

  _i1.ColumnValue<double, double> dimensionsX(double? value) => _i1.ColumnValue(
    table.dimensionsX,
    value,
  );

  _i1.ColumnValue<double, double> dimensionsY(double? value) => _i1.ColumnValue(
    table.dimensionsY,
    value,
  );

  _i1.ColumnValue<double, double> dimensionsZ(double? value) => _i1.ColumnValue(
    table.dimensionsZ,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> generatedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.generatedAt,
        value,
      );

  _i1.ColumnValue<String, String> errorMessage(String? value) =>
      _i1.ColumnValue(
        table.errorMessage,
        value,
      );
}

class AssetPreviewTable extends _i1.Table<int?> {
  AssetPreviewTable({super.tableRelation}) : super(tableName: 'asset_preview') {
    updateTable = AssetPreviewUpdateTable(this);
    assetId = _i1.ColumnInt(
      'assetId',
      this,
    );
    previewFileId = _i1.ColumnInt(
      'previewFileId',
      this,
    );
    smallThumbnailFileId = _i1.ColumnInt(
      'smallThumbnailFileId',
      this,
    );
    mediumThumbnailFileId = _i1.ColumnInt(
      'mediumThumbnailFileId',
      this,
    );
    largeThumbnailFileId = _i1.ColumnInt(
      'largeThumbnailFileId',
      this,
    );
    triangleCount = _i1.ColumnInt(
      'triangleCount',
      this,
    );
    vertexCount = _i1.ColumnInt(
      'vertexCount',
      this,
    );
    dimensionsX = _i1.ColumnDouble(
      'dimensionsX',
      this,
    );
    dimensionsY = _i1.ColumnDouble(
      'dimensionsY',
      this,
    );
    dimensionsZ = _i1.ColumnDouble(
      'dimensionsZ',
      this,
    );
    generatedAt = _i1.ColumnDateTime(
      'generatedAt',
      this,
    );
    errorMessage = _i1.ColumnString(
      'errorMessage',
      this,
    );
  }

  late final AssetPreviewUpdateTable updateTable;

  late final _i1.ColumnInt assetId;

  late final _i1.ColumnInt previewFileId;

  late final _i1.ColumnInt smallThumbnailFileId;

  late final _i1.ColumnInt mediumThumbnailFileId;

  late final _i1.ColumnInt largeThumbnailFileId;

  late final _i1.ColumnInt triangleCount;

  late final _i1.ColumnInt vertexCount;

  late final _i1.ColumnDouble dimensionsX;

  late final _i1.ColumnDouble dimensionsY;

  late final _i1.ColumnDouble dimensionsZ;

  late final _i1.ColumnDateTime generatedAt;

  late final _i1.ColumnString errorMessage;

  @override
  List<_i1.Column> get columns => [
    id,
    assetId,
    previewFileId,
    smallThumbnailFileId,
    mediumThumbnailFileId,
    largeThumbnailFileId,
    triangleCount,
    vertexCount,
    dimensionsX,
    dimensionsY,
    dimensionsZ,
    generatedAt,
    errorMessage,
  ];
}

class AssetPreviewInclude extends _i1.IncludeObject {
  AssetPreviewInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AssetPreview.t;
}

class AssetPreviewIncludeList extends _i1.IncludeList {
  AssetPreviewIncludeList._({
    _i1.WhereExpressionBuilder<AssetPreviewTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssetPreview.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AssetPreview.t;
}

class AssetPreviewRepository {
  const AssetPreviewRepository._();

  /// Returns a list of [AssetPreview]s matching the given query parameters.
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
  Future<List<AssetPreview>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetPreviewTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetPreviewTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetPreviewTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssetPreview>(
      where: where?.call(AssetPreview.t),
      orderBy: orderBy?.call(AssetPreview.t),
      orderByList: orderByList?.call(AssetPreview.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AssetPreview] matching the given query parameters.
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
  Future<AssetPreview?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetPreviewTable>? where,
    int? offset,
    _i1.OrderByBuilder<AssetPreviewTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AssetPreviewTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssetPreview>(
      where: where?.call(AssetPreview.t),
      orderBy: orderBy?.call(AssetPreview.t),
      orderByList: orderByList?.call(AssetPreview.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssetPreview] by its [id] or null if no such row exists.
  Future<AssetPreview?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssetPreview>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssetPreview]s in the list and returns the inserted rows.
  ///
  /// The returned [AssetPreview]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AssetPreview>> insert(
    _i1.DatabaseSession session,
    List<AssetPreview> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AssetPreview>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AssetPreview] and returns the inserted row.
  ///
  /// The returned [AssetPreview] will have its `id` field set.
  Future<AssetPreview> insertRow(
    _i1.DatabaseSession session,
    AssetPreview row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssetPreview>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AssetPreview]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AssetPreview>> update(
    _i1.DatabaseSession session,
    List<AssetPreview> rows, {
    _i1.ColumnSelections<AssetPreviewTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AssetPreview>(
      rows,
      columns: columns?.call(AssetPreview.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetPreview]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssetPreview> updateRow(
    _i1.DatabaseSession session,
    AssetPreview row, {
    _i1.ColumnSelections<AssetPreviewTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssetPreview>(
      row,
      columns: columns?.call(AssetPreview.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssetPreview] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssetPreview?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<AssetPreviewUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AssetPreview>(
      id,
      columnValues: columnValues(AssetPreview.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssetPreview]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AssetPreview>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AssetPreviewUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AssetPreviewTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AssetPreviewTable>? orderBy,
    _i1.OrderByListBuilder<AssetPreviewTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AssetPreview>(
      columnValues: columnValues(AssetPreview.t.updateTable),
      where: where(AssetPreview.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssetPreview.t),
      orderByList: orderByList?.call(AssetPreview.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AssetPreview]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AssetPreview>> delete(
    _i1.DatabaseSession session,
    List<AssetPreview> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AssetPreview>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AssetPreview].
  Future<AssetPreview> deleteRow(
    _i1.DatabaseSession session,
    AssetPreview row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssetPreview>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AssetPreview>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetPreviewTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AssetPreview>(
      where: where(AssetPreview.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AssetPreviewTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AssetPreview>(
      where: where?.call(AssetPreview.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssetPreview] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AssetPreviewTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssetPreview>(
      where: where(AssetPreview.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
