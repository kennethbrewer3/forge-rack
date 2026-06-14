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

abstract class BackgroundJob implements _i1.SerializableModel {
  BackgroundJob._({
    this.id,
    required this.jobType,
    this.assetId,
    required this.status,
    required this.priority,
    required this.attempts,
    required this.maxAttempts,
    this.errorMessage,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
  });

  factory BackgroundJob({
    int? id,
    required String jobType,
    int? assetId,
    required String status,
    required int priority,
    required int attempts,
    required int maxAttempts,
    String? errorMessage,
    required DateTime createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _BackgroundJobImpl;

  factory BackgroundJob.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackgroundJob(
      id: jsonSerialization['id'] as int?,
      jobType: jsonSerialization['jobType'] as String,
      assetId: jsonSerialization['assetId'] as int?,
      status: jsonSerialization['status'] as String,
      priority: jsonSerialization['priority'] as int,
      attempts: jsonSerialization['attempts'] as int,
      maxAttempts: jsonSerialization['maxAttempts'] as int,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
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

  String jobType;

  int? assetId;

  String status;

  int priority;

  int attempts;

  int maxAttempts;

  String? errorMessage;

  DateTime createdAt;

  DateTime? startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [BackgroundJob]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  BackgroundJob copyWith({
    int? id,
    String? jobType,
    int? assetId,
    String? status,
    int? priority,
    int? attempts,
    int? maxAttempts,
    String? errorMessage,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackgroundJob',
      if (id != null) 'id': id,
      'jobType': jobType,
      if (assetId != null) 'assetId': assetId,
      'status': status,
      'priority': priority,
      'attempts': attempts,
      'maxAttempts': maxAttempts,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackgroundJobImpl extends BackgroundJob {
  _BackgroundJobImpl({
    int? id,
    required String jobType,
    int? assetId,
    required String status,
    required int priority,
    required int attempts,
    required int maxAttempts,
    String? errorMessage,
    required DateTime createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         jobType: jobType,
         assetId: assetId,
         status: status,
         priority: priority,
         attempts: attempts,
         maxAttempts: maxAttempts,
         errorMessage: errorMessage,
         createdAt: createdAt,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [BackgroundJob]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  BackgroundJob copyWith({
    Object? id = _Undefined,
    String? jobType,
    Object? assetId = _Undefined,
    String? status,
    int? priority,
    int? attempts,
    int? maxAttempts,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
    Object? startedAt = _Undefined,
    Object? completedAt = _Undefined,
  }) {
    return BackgroundJob(
      id: id is int? ? id : this.id,
      jobType: jobType ?? this.jobType,
      assetId: assetId is int? ? assetId : this.assetId,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      attempts: attempts ?? this.attempts,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt is DateTime? ? startedAt : this.startedAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}
