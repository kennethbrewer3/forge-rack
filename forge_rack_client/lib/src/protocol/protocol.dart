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
import 'asset.dart' as _i2;
import 'asset_detail.dart' as _i3;
import 'asset_file.dart' as _i4;
import 'asset_keyword.dart' as _i5;
import 'asset_preview.dart' as _i6;
import 'asset_summary.dart' as _i7;
import 'background_job.dart' as _i8;
import 'category.dart' as _i9;
import 'category_tree_node.dart' as _i10;
import 'dashboard_stats.dart' as _i11;
import 'greetings/greeting.dart' as _i12;
import 'keyword.dart' as _i13;
import 'paged_result.dart' as _i14;
import 'upload_session.dart' as _i15;
import 'package:forge_rack_client/src/protocol/category.dart' as _i16;
import 'package:forge_rack_client/src/protocol/category_tree_node.dart' as _i17;
import 'package:forge_rack_client/src/protocol/asset_file.dart' as _i18;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i19;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i20;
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
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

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

    if (t == _i2.Asset) {
      return _i2.Asset.fromJson(data) as T;
    }
    if (t == _i3.AssetDetail) {
      return _i3.AssetDetail.fromJson(data) as T;
    }
    if (t == _i4.AssetFile) {
      return _i4.AssetFile.fromJson(data) as T;
    }
    if (t == _i5.AssetKeyword) {
      return _i5.AssetKeyword.fromJson(data) as T;
    }
    if (t == _i6.AssetPreview) {
      return _i6.AssetPreview.fromJson(data) as T;
    }
    if (t == _i7.AssetSummary) {
      return _i7.AssetSummary.fromJson(data) as T;
    }
    if (t == _i8.BackgroundJob) {
      return _i8.BackgroundJob.fromJson(data) as T;
    }
    if (t == _i9.Category) {
      return _i9.Category.fromJson(data) as T;
    }
    if (t == _i10.CategoryTreeNode) {
      return _i10.CategoryTreeNode.fromJson(data) as T;
    }
    if (t == _i11.DashboardStats) {
      return _i11.DashboardStats.fromJson(data) as T;
    }
    if (t == _i12.Greeting) {
      return _i12.Greeting.fromJson(data) as T;
    }
    if (t == _i13.Keyword) {
      return _i13.Keyword.fromJson(data) as T;
    }
    if (t == _i14.PagedResult) {
      return _i14.PagedResult.fromJson(data) as T;
    }
    if (t == _i15.UploadSession) {
      return _i15.UploadSession.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Asset?>()) {
      return (data != null ? _i2.Asset.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AssetDetail?>()) {
      return (data != null ? _i3.AssetDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AssetFile?>()) {
      return (data != null ? _i4.AssetFile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AssetKeyword?>()) {
      return (data != null ? _i5.AssetKeyword.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AssetPreview?>()) {
      return (data != null ? _i6.AssetPreview.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AssetSummary?>()) {
      return (data != null ? _i7.AssetSummary.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.BackgroundJob?>()) {
      return (data != null ? _i8.BackgroundJob.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Category?>()) {
      return (data != null ? _i9.Category.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.CategoryTreeNode?>()) {
      return (data != null ? _i10.CategoryTreeNode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.DashboardStats?>()) {
      return (data != null ? _i11.DashboardStats.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Greeting?>()) {
      return (data != null ? _i12.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Keyword?>()) {
      return (data != null ? _i13.Keyword.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.PagedResult?>()) {
      return (data != null ? _i14.PagedResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.UploadSession?>()) {
      return (data != null ? _i15.UploadSession.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i4.AssetFile>) {
      return (data as List).map((e) => deserialize<_i4.AssetFile>(e)).toList()
          as T;
    }
    if (t == List<_i10.CategoryTreeNode>) {
      return (data as List)
              .map((e) => deserialize<_i10.CategoryTreeNode>(e))
              .toList()
          as T;
    }
    if (t == List<_i7.AssetSummary>) {
      return (data as List)
              .map((e) => deserialize<_i7.AssetSummary>(e))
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
    if (t == List<_i16.Category>) {
      return (data as List).map((e) => deserialize<_i16.Category>(e)).toList()
          as T;
    }
    if (t == List<_i17.CategoryTreeNode>) {
      return (data as List)
              .map((e) => deserialize<_i17.CategoryTreeNode>(e))
              .toList()
          as T;
    }
    if (t == List<_i18.AssetFile>) {
      return (data as List).map((e) => deserialize<_i18.AssetFile>(e)).toList()
          as T;
    }
    try {
      return _i19.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i20.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Asset => 'Asset',
      _i3.AssetDetail => 'AssetDetail',
      _i4.AssetFile => 'AssetFile',
      _i5.AssetKeyword => 'AssetKeyword',
      _i6.AssetPreview => 'AssetPreview',
      _i7.AssetSummary => 'AssetSummary',
      _i8.BackgroundJob => 'BackgroundJob',
      _i9.Category => 'Category',
      _i10.CategoryTreeNode => 'CategoryTreeNode',
      _i11.DashboardStats => 'DashboardStats',
      _i12.Greeting => 'Greeting',
      _i13.Keyword => 'Keyword',
      _i14.PagedResult => 'PagedResult',
      _i15.UploadSession => 'UploadSession',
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
      case _i2.Asset():
        return 'Asset';
      case _i3.AssetDetail():
        return 'AssetDetail';
      case _i4.AssetFile():
        return 'AssetFile';
      case _i5.AssetKeyword():
        return 'AssetKeyword';
      case _i6.AssetPreview():
        return 'AssetPreview';
      case _i7.AssetSummary():
        return 'AssetSummary';
      case _i8.BackgroundJob():
        return 'BackgroundJob';
      case _i9.Category():
        return 'Category';
      case _i10.CategoryTreeNode():
        return 'CategoryTreeNode';
      case _i11.DashboardStats():
        return 'DashboardStats';
      case _i12.Greeting():
        return 'Greeting';
      case _i13.Keyword():
        return 'Keyword';
      case _i14.PagedResult():
        return 'PagedResult';
      case _i15.UploadSession():
        return 'UploadSession';
    }
    className = _i19.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i20.Protocol().getClassNameForObject(data);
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
      return deserialize<_i2.Asset>(data['data']);
    }
    if (dataClassName == 'AssetDetail') {
      return deserialize<_i3.AssetDetail>(data['data']);
    }
    if (dataClassName == 'AssetFile') {
      return deserialize<_i4.AssetFile>(data['data']);
    }
    if (dataClassName == 'AssetKeyword') {
      return deserialize<_i5.AssetKeyword>(data['data']);
    }
    if (dataClassName == 'AssetPreview') {
      return deserialize<_i6.AssetPreview>(data['data']);
    }
    if (dataClassName == 'AssetSummary') {
      return deserialize<_i7.AssetSummary>(data['data']);
    }
    if (dataClassName == 'BackgroundJob') {
      return deserialize<_i8.BackgroundJob>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_i9.Category>(data['data']);
    }
    if (dataClassName == 'CategoryTreeNode') {
      return deserialize<_i10.CategoryTreeNode>(data['data']);
    }
    if (dataClassName == 'DashboardStats') {
      return deserialize<_i11.DashboardStats>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i12.Greeting>(data['data']);
    }
    if (dataClassName == 'Keyword') {
      return deserialize<_i13.Keyword>(data['data']);
    }
    if (dataClassName == 'PagedResult') {
      return deserialize<_i14.PagedResult>(data['data']);
    }
    if (dataClassName == 'UploadSession') {
      return deserialize<_i15.UploadSession>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i19.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i20.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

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
      return _i19.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i20.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
