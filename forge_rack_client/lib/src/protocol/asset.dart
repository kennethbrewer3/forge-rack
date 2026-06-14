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

abstract class Asset implements _i1.SerializableModel {
  Asset._({
    this.id,
    required this.name,
    this.description,
    this.categoryId,
    this.primaryFileId,
    required this.previewStatus,
    required this.archiveStatus,
    required this.totalSizeBytes,
    required this.viewCount,
    this.lastAccessedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Asset({
    int? id,
    required String name,
    String? description,
    int? categoryId,
    int? primaryFileId,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    DateTime? lastAccessedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AssetImpl;

  factory Asset.fromJson(Map<String, dynamic> jsonSerialization) {
    return Asset(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      categoryId: jsonSerialization['categoryId'] as int?,
      primaryFileId: jsonSerialization['primaryFileId'] as int?,
      previewStatus: jsonSerialization['previewStatus'] as String,
      archiveStatus: jsonSerialization['archiveStatus'] as String,
      totalSizeBytes: jsonSerialization['totalSizeBytes'] as int,
      viewCount: jsonSerialization['viewCount'] as int,
      lastAccessedAt: jsonSerialization['lastAccessedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAccessedAt'],
            ),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String? description;

  int? categoryId;

  int? primaryFileId;

  String previewStatus;

  String archiveStatus;

  int totalSizeBytes;

  int viewCount;

  DateTime? lastAccessedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Asset]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Asset copyWith({
    int? id,
    String? name,
    String? description,
    int? categoryId,
    int? primaryFileId,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    DateTime? lastAccessedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Asset',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (primaryFileId != null) 'primaryFileId': primaryFileId,
      'previewStatus': previewStatus,
      'archiveStatus': archiveStatus,
      'totalSizeBytes': totalSizeBytes,
      'viewCount': viewCount,
      if (lastAccessedAt != null) 'lastAccessedAt': lastAccessedAt?.toJson(),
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

class _AssetImpl extends Asset {
  _AssetImpl({
    int? id,
    required String name,
    String? description,
    int? categoryId,
    int? primaryFileId,
    required String previewStatus,
    required String archiveStatus,
    required int totalSizeBytes,
    required int viewCount,
    DateTime? lastAccessedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         name: name,
         description: description,
         categoryId: categoryId,
         primaryFileId: primaryFileId,
         previewStatus: previewStatus,
         archiveStatus: archiveStatus,
         totalSizeBytes: totalSizeBytes,
         viewCount: viewCount,
         lastAccessedAt: lastAccessedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Asset]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Asset copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    Object? categoryId = _Undefined,
    Object? primaryFileId = _Undefined,
    String? previewStatus,
    String? archiveStatus,
    int? totalSizeBytes,
    int? viewCount,
    Object? lastAccessedAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Asset(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      primaryFileId: primaryFileId is int? ? primaryFileId : this.primaryFileId,
      previewStatus: previewStatus ?? this.previewStatus,
      archiveStatus: archiveStatus ?? this.archiveStatus,
      totalSizeBytes: totalSizeBytes ?? this.totalSizeBytes,
      viewCount: viewCount ?? this.viewCount,
      lastAccessedAt: lastAccessedAt is DateTime?
          ? lastAccessedAt
          : this.lastAccessedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
