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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class AssetPreview implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
