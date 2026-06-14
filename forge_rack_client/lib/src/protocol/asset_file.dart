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

abstract class AssetFile implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
