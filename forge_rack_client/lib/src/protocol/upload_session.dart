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

abstract class UploadSession implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int assetId;

  String fileName;

  int totalSizeBytes;

  int uploadedBytes;

  String tempPath;

  String status;

  DateTime createdAt;

  DateTime? completedAt;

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
