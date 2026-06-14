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
import 'package:forge_rack_server/src/generated/protocol.dart' as _i2;

abstract class AssetSummary
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AssetSummary._({
    required this.id,
    required this.name,
    this.description,
    this.categoryId,
    this.categoryName,
    required this.previewStatus,
    required this.archiveStatus,
    required this.totalSizeBytes,
    required this.viewCount,
    this.primaryFileExtension,
    this.thumbnailUrl,
    required this.keywords,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AssetSummary({
    required int id,
    required String name,
    String? description,
    int? categoryId,
    String? categoryName,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    String? primaryFileExtension,
    String? thumbnailUrl,
    required List<String> keywords,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AssetSummaryImpl;

  factory AssetSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetSummary(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      categoryId: jsonSerialization['categoryId'] as int?,
      categoryName: jsonSerialization['categoryName'] as String?,
      previewStatus: jsonSerialization['previewStatus'] as String,
      archiveStatus: jsonSerialization['archiveStatus'] as String,
      totalSizeBytes: jsonSerialization['totalSizeBytes'] as int,
      viewCount: jsonSerialization['viewCount'] as int,
      primaryFileExtension:
          jsonSerialization['primaryFileExtension'] as String?,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String?,
      keywords: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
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

  String? primaryFileExtension;

  String? thumbnailUrl;

  List<String> keywords;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AssetSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetSummary copyWith({
    int? id,
    String? name,
    String? description,
    int? categoryId,
    String? categoryName,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    String? primaryFileExtension,
    String? thumbnailUrl,
    List<String>? keywords,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetSummary',
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      'previewStatus': previewStatus,
      'archiveStatus': archiveStatus,
      'totalSizeBytes': totalSizeBytes,
      'viewCount': viewCount,
      if (primaryFileExtension != null)
        'primaryFileExtension': primaryFileExtension,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'keywords': keywords.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssetSummary',
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      'previewStatus': previewStatus,
      'archiveStatus': archiveStatus,
      'totalSizeBytes': totalSizeBytes,
      'viewCount': viewCount,
      if (primaryFileExtension != null)
        'primaryFileExtension': primaryFileExtension,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'keywords': keywords.toJson(),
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

class _AssetSummaryImpl extends AssetSummary {
  _AssetSummaryImpl({
    required int id,
    required String name,
    String? description,
    int? categoryId,
    String? categoryName,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    String? primaryFileExtension,
    String? thumbnailUrl,
    required List<String> keywords,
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
         primaryFileExtension: primaryFileExtension,
         thumbnailUrl: thumbnailUrl,
         keywords: keywords,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AssetSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetSummary copyWith({
    int? id,
    String? name,
    Object? description = _Undefined,
    Object? categoryId = _Undefined,
    Object? categoryName = _Undefined,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    Object? primaryFileExtension = _Undefined,
    Object? thumbnailUrl = _Undefined,
    List<String>? keywords,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AssetSummary(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      categoryName: categoryName is String? ? categoryName : this.categoryName,
      previewStatus: previewStatus ?? this.previewStatus,
      archiveStatus: archiveStatus ?? this.archiveStatus,
      totalSizeBytes: totalSizeBytes ?? this.totalSizeBytes,
      viewCount: viewCount ?? this.viewCount,
      primaryFileExtension: primaryFileExtension is String?
          ? primaryFileExtension
          : this.primaryFileExtension,
      thumbnailUrl: thumbnailUrl is String? ? thumbnailUrl : this.thumbnailUrl,
      keywords: keywords ?? this.keywords.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
