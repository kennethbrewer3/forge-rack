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
import 'asset_file.dart' as _i2;
import 'asset_preview.dart' as _i3;
import 'package:forge_rack_server/src/generated/protocol.dart' as _i4;

abstract class AssetDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AssetDetail._({
    required this.id,
    required this.name,
    this.description,
    this.categoryId,
    this.categoryName,
    required this.previewStatus,
    required this.archiveStatus,
    required this.totalSizeBytes,
    required this.viewCount,
    this.lastAccessedAt,
    required this.keywords,
    required this.files,
    this.preview,
    this.primaryFileId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AssetDetail({
    required int id,
    required String name,
    String? description,
    int? categoryId,
    String? categoryName,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    DateTime? lastAccessedAt,
    required List<String> keywords,
    required List<_i2.AssetFile> files,
    _i3.AssetPreview? preview,
    int? primaryFileId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AssetDetailImpl;

  factory AssetDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetDetail(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      categoryId: jsonSerialization['categoryId'] as int?,
      categoryName: jsonSerialization['categoryName'] as String?,
      previewStatus: jsonSerialization['previewStatus'] as String,
      archiveStatus: jsonSerialization['archiveStatus'] as String,
      totalSizeBytes: jsonSerialization['totalSizeBytes'] as int,
      viewCount: jsonSerialization['viewCount'] as int,
      lastAccessedAt: jsonSerialization['lastAccessedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAccessedAt'],
            ),
      keywords: _i4.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
      files: _i4.Protocol().deserialize<List<_i2.AssetFile>>(
        jsonSerialization['files'],
      ),
      preview: jsonSerialization['preview'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AssetPreview>(
              jsonSerialization['preview'],
            ),
      primaryFileId: jsonSerialization['primaryFileId'] as int?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int id;

  String name;

  String? description;

  int? categoryId;

  String? categoryName;

  String previewStatus;

  String archiveStatus;

  int totalSizeBytes;

  int viewCount;

  DateTime? lastAccessedAt;

  List<String> keywords;

  List<_i2.AssetFile> files;

  _i3.AssetPreview? preview;

  int? primaryFileId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AssetDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetDetail copyWith({
    int? id,
    String? name,
    String? description,
    int? categoryId,
    String? categoryName,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    DateTime? lastAccessedAt,
    List<String>? keywords,
    List<_i2.AssetFile>? files,
    _i3.AssetPreview? preview,
    int? primaryFileId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetDetail',
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      'previewStatus': previewStatus,
      'archiveStatus': archiveStatus,
      'totalSizeBytes': totalSizeBytes,
      'viewCount': viewCount,
      if (lastAccessedAt != null) 'lastAccessedAt': lastAccessedAt?.toJson(),
      'keywords': keywords.toJson(),
      'files': files.toJson(valueToJson: (v) => v.toJson()),
      if (preview != null) 'preview': preview?.toJson(),
      if (primaryFileId != null) 'primaryFileId': primaryFileId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssetDetail',
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      'previewStatus': previewStatus,
      'archiveStatus': archiveStatus,
      'totalSizeBytes': totalSizeBytes,
      'viewCount': viewCount,
      if (lastAccessedAt != null) 'lastAccessedAt': lastAccessedAt?.toJson(),
      'keywords': keywords.toJson(),
      'files': files.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (preview != null) 'preview': preview?.toJsonForProtocol(),
      if (primaryFileId != null) 'primaryFileId': primaryFileId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetDetailImpl extends AssetDetail {
  _AssetDetailImpl({
    required int id,
    required String name,
    String? description,
    int? categoryId,
    String? categoryName,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    DateTime? lastAccessedAt,
    required List<String> keywords,
    required List<_i2.AssetFile> files,
    _i3.AssetPreview? preview,
    int? primaryFileId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         name: name,
         description: description,
         categoryId: categoryId,
         categoryName: categoryName,
         previewStatus: previewStatus,
         archiveStatus: archiveStatus,
         totalSizeBytes: totalSizeBytes,
         viewCount: viewCount,
         lastAccessedAt: lastAccessedAt,
         keywords: keywords,
         files: files,
         preview: preview,
         primaryFileId: primaryFileId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AssetDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetDetail copyWith({
    int? id,
    String? name,
    Object? description = _Undefined,
    Object? categoryId = _Undefined,
    Object? categoryName = _Undefined,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    Object? lastAccessedAt = _Undefined,
    List<String>? keywords,
    List<_i2.AssetFile>? files,
    Object? preview = _Undefined,
    Object? primaryFileId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AssetDetail(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      categoryName: categoryName is String? ? categoryName : this.categoryName,
      previewStatus: previewStatus ?? this.previewStatus,
      archiveStatus: archiveStatus ?? this.archiveStatus,
      totalSizeBytes: totalSizeBytes ?? this.totalSizeBytes,
      viewCount: viewCount ?? this.viewCount,
      lastAccessedAt: lastAccessedAt is DateTime?
          ? lastAccessedAt
          : this.lastAccessedAt,
      keywords: keywords ?? this.keywords.map((e0) => e0).toList(),
      files: files ?? this.files.map((e0) => e0.copyWith()).toList(),
      preview: preview is _i3.AssetPreview?
          ? preview
          : this.preview?.copyWith(),
      primaryFileId: primaryFileId is int? ? primaryFileId : this.primaryFileId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
