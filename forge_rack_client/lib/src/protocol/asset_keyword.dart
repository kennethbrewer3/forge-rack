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

abstract class AssetKeyword implements _i1.SerializableModel {
  AssetKeyword._({
    this.id,
    required this.assetId,
    required this.keywordId,
  });

  factory AssetKeyword({
    int? id,
    required int assetId,
    required int keywordId,
  }) = _AssetKeywordImpl;

  factory AssetKeyword.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssetKeyword(
      id: jsonSerialization['id'] as int?,
      assetId: jsonSerialization['assetId'] as int,
      keywordId: jsonSerialization['keywordId'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int assetId;

  int keywordId;

  /// Returns a shallow copy of this [AssetKeyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssetKeyword copyWith({
    int? id,
    int? assetId,
    int? keywordId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssetKeyword',
      if (id != null) 'id': id,
      'assetId': assetId,
      'keywordId': keywordId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetKeywordImpl extends AssetKeyword {
  _AssetKeywordImpl({
    int? id,
    required int assetId,
    required int keywordId,
  }) : super._(
         id: id,
         assetId: assetId,
         keywordId: keywordId,
       );

  /// Returns a shallow copy of this [AssetKeyword]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssetKeyword copyWith({
    Object? id = _Undefined,
    int? assetId,
    int? keywordId,
  }) {
    return AssetKeyword(
      id: id is int? ? id : this.id,
      assetId: assetId ?? this.assetId,
      keywordId: keywordId ?? this.keywordId,
    );
  }
}
