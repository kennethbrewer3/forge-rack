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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i4;
import 'asset.dart' as _i5;
import 'asset_detail.dart' as _i6;
import 'asset_file.dart' as _i7;
import 'asset_keyword.dart' as _i8;
import 'asset_preview.dart' as _i9;
import 'asset_summary.dart' as _i10;
import 'background_job.dart' as _i11;
import 'category.dart' as _i12;
import 'category_tree_node.dart' as _i13;
import 'dashboard_stats.dart' as _i14;
import 'greetings/greeting.dart' as _i15;
import 'keyword.dart' as _i16;
import 'paged_result.dart' as _i17;
import 'upload_session.dart' as _i18;
import 'package:forge_rack_server/src/generated/category.dart' as _i19;
import 'package:forge_rack_server/src/generated/category_tree_node.dart'
    as _i20;
import 'package:forge_rack_server/src/generated/asset_file.dart' as _i21;
export 'asset.dart';
export 'asset_detail.dart';
export 'asset_file.dart';
export 'asset_keyword.dart';
export 'asset_preview.dart';
export 'asset_summary.dart';
export 'background_job.dart';
export 'category.dart';
export 'category_tree_node.dart';
export 'dashboard_stats.dart';
export 'greetings/greeting.dart';
export 'keyword.dart';
export 'paged_result.dart';
export 'upload_session.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'asset',
      dartName: 'Asset',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'asset_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'categoryId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'primaryFileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'previewStatus',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'archiveStatus',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'totalSizeBytes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'viewCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'lastAccessedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'asset_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'asset_file',
      dartName: 'AssetFile',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'asset_file_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'assetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'fileName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'originalFileName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'relativePath',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'fileExtension',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'mimeType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'fileSizeBytes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'checksumSha256',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'fileRole',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'asset_file_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'asset_keyword',
      dartName: 'AssetKeyword',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'asset_keyword_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'assetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'keywordId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'asset_keyword_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'asset_preview',
      dartName: 'AssetPreview',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'asset_preview_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'assetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'previewFileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'smallThumbnailFileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'mediumThumbnailFileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'largeThumbnailFileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'triangleCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'vertexCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'dimensionsX',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'dimensionsY',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'dimensionsZ',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'generatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'errorMessage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'asset_preview_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'background_job',
      dartName: 'BackgroundJob',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'background_job_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'jobType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'assetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'priority',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'attempts',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'maxAttempts',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'errorMessage',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'startedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'completedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'background_job_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'category',
      dartName: 'Category',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'category_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'parentId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'category_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'keyword',
      dartName: 'Keyword',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'keyword_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'value',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'keyword_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'upload_session',
      dartName: 'UploadSession',
      schema: 'public',
      module: 'forge_rack',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'upload_session_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'assetId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'fileName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'totalSizeBytes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'uploadedBytes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'tempPath',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'completedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'upload_session_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i5.Asset) {
      return _i5.Asset.fromJson(data) as T;
    }
    if (t == _i6.AssetDetail) {
      return _i6.AssetDetail.fromJson(data) as T;
    }
    if (t == _i7.AssetFile) {
      return _i7.AssetFile.fromJson(data) as T;
    }
    if (t == _i8.AssetKeyword) {
      return _i8.AssetKeyword.fromJson(data) as T;
    }
    if (t == _i9.AssetPreview) {
      return _i9.AssetPreview.fromJson(data) as T;
    }
    if (t == _i10.AssetSummary) {
      return _i10.AssetSummary.fromJson(data) as T;
    }
    if (t == _i11.BackgroundJob) {
      return _i11.BackgroundJob.fromJson(data) as T;
    }
    if (t == _i12.Category) {
      return _i12.Category.fromJson(data) as T;
    }
    if (t == _i13.CategoryTreeNode) {
      return _i13.CategoryTreeNode.fromJson(data) as T;
    }
    if (t == _i14.DashboardStats) {
      return _i14.DashboardStats.fromJson(data) as T;
    }
    if (t == _i15.Greeting) {
      return _i15.Greeting.fromJson(data) as T;
    }
    if (t == _i16.Keyword) {
      return _i16.Keyword.fromJson(data) as T;
    }
    if (t == _i17.PagedResult) {
      return _i17.PagedResult.fromJson(data) as T;
    }
    if (t == _i18.UploadSession) {
      return _i18.UploadSession.fromJson(data) as T;
    }
    if (t == _i1.getType<_i5.Asset?>()) {
      return (data != null ? _i5.Asset.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AssetDetail?>()) {
      return (data != null ? _i6.AssetDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AssetFile?>()) {
      return (data != null ? _i7.AssetFile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.AssetKeyword?>()) {
      return (data != null ? _i8.AssetKeyword.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.AssetPreview?>()) {
      return (data != null ? _i9.AssetPreview.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.AssetSummary?>()) {
      return (data != null ? _i10.AssetSummary.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.BackgroundJob?>()) {
      return (data != null ? _i11.BackgroundJob.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Category?>()) {
      return (data != null ? _i12.Category.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.CategoryTreeNode?>()) {
      return (data != null ? _i13.CategoryTreeNode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.DashboardStats?>()) {
      return (data != null ? _i14.DashboardStats.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Greeting?>()) {
      return (data != null ? _i15.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Keyword?>()) {
      return (data != null ? _i16.Keyword.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.PagedResult?>()) {
      return (data != null ? _i17.PagedResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.UploadSession?>()) {
      return (data != null ? _i18.UploadSession.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i7.AssetFile>) {
      return (data as List).map((e) => deserialize<_i7.AssetFile>(e)).toList()
          as T;
    }
    if (t == List<_i13.CategoryTreeNode>) {
      return (data as List)
              .map((e) => deserialize<_i13.CategoryTreeNode>(e))
              .toList()
          as T;
    }
    if (t == List<_i10.AssetSummary>) {
      return (data as List)
              .map((e) => deserialize<_i10.AssetSummary>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i19.Category>) {
      return (data as List).map((e) => deserialize<_i19.Category>(e)).toList()
          as T;
    }
    if (t == List<_i20.CategoryTreeNode>) {
      return (data as List)
              .map((e) => deserialize<_i20.CategoryTreeNode>(e))
              .toList()
          as T;
    }
    if (t == List<_i21.AssetFile>) {
      return (data as List).map((e) => deserialize<_i21.AssetFile>(e)).toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i5.Asset => 'Asset',
      _i6.AssetDetail => 'AssetDetail',
      _i7.AssetFile => 'AssetFile',
      _i8.AssetKeyword => 'AssetKeyword',
      _i9.AssetPreview => 'AssetPreview',
      _i10.AssetSummary => 'AssetSummary',
      _i11.BackgroundJob => 'BackgroundJob',
      _i12.Category => 'Category',
      _i13.CategoryTreeNode => 'CategoryTreeNode',
      _i14.DashboardStats => 'DashboardStats',
      _i15.Greeting => 'Greeting',
      _i16.Keyword => 'Keyword',
      _i17.PagedResult => 'PagedResult',
      _i18.UploadSession => 'UploadSession',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('forge_rack.', '');
    }

    switch (data) {
      case _i5.Asset():
        return 'Asset';
      case _i6.AssetDetail():
        return 'AssetDetail';
      case _i7.AssetFile():
        return 'AssetFile';
      case _i8.AssetKeyword():
        return 'AssetKeyword';
      case _i9.AssetPreview():
        return 'AssetPreview';
      case _i10.AssetSummary():
        return 'AssetSummary';
      case _i11.BackgroundJob():
        return 'BackgroundJob';
      case _i12.Category():
        return 'Category';
      case _i13.CategoryTreeNode():
        return 'CategoryTreeNode';
      case _i14.DashboardStats():
        return 'DashboardStats';
      case _i15.Greeting():
        return 'Greeting';
      case _i16.Keyword():
        return 'Keyword';
      case _i17.PagedResult():
        return 'PagedResult';
      case _i18.UploadSession():
        return 'UploadSession';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Asset') {
      return deserialize<_i5.Asset>(data['data']);
    }
    if (dataClassName == 'AssetDetail') {
      return deserialize<_i6.AssetDetail>(data['data']);
    }
    if (dataClassName == 'AssetFile') {
      return deserialize<_i7.AssetFile>(data['data']);
    }
    if (dataClassName == 'AssetKeyword') {
      return deserialize<_i8.AssetKeyword>(data['data']);
    }
    if (dataClassName == 'AssetPreview') {
      return deserialize<_i9.AssetPreview>(data['data']);
    }
    if (dataClassName == 'AssetSummary') {
      return deserialize<_i10.AssetSummary>(data['data']);
    }
    if (dataClassName == 'BackgroundJob') {
      return deserialize<_i11.BackgroundJob>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_i12.Category>(data['data']);
    }
    if (dataClassName == 'CategoryTreeNode') {
      return deserialize<_i13.CategoryTreeNode>(data['data']);
    }
    if (dataClassName == 'DashboardStats') {
      return deserialize<_i14.DashboardStats>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i15.Greeting>(data['data']);
    }
    if (dataClassName == 'Keyword') {
      return deserialize<_i16.Keyword>(data['data']);
    }
    if (dataClassName == 'PagedResult') {
      return deserialize<_i17.PagedResult>(data['data']);
    }
    if (dataClassName == 'UploadSession') {
      return deserialize<_i18.UploadSession>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i4.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i5.Asset:
        return _i5.Asset.t;
      case _i7.AssetFile:
        return _i7.AssetFile.t;
      case _i8.AssetKeyword:
        return _i8.AssetKeyword.t;
      case _i9.AssetPreview:
        return _i9.AssetPreview.t;
      case _i11.BackgroundJob:
        return _i11.BackgroundJob.t;
      case _i12.Category:
        return _i12.Category.t;
      case _i16.Keyword:
        return _i16.Keyword.t;
      case _i18.UploadSession:
        return _i18.UploadSession.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'forge_rack';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i4.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
