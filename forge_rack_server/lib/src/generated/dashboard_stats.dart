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
import 'asset_summary.dart' as _i2;
import 'package:forge_rack_server/src/generated/protocol.dart' as _i3;

abstract class DashboardStats
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  DashboardStats._({
    required this.totalAssets,
    required this.totalStorageBytes,
    required this.archivedCount,
    required this.recentlyAdded,
    required this.recentlyViewed,
  });

  factory DashboardStats({
    required int totalAssets,
    required int totalStorageBytes,
    required int archivedCount,
    required List<_i2.AssetSummary> recentlyAdded,
    required List<_i2.AssetSummary> recentlyViewed,
  }) = _DashboardStatsImpl;

  factory DashboardStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardStats(
      totalAssets: jsonSerialization['totalAssets'] as int,
      totalStorageBytes: jsonSerialization['totalStorageBytes'] as int,
      archivedCount: jsonSerialization['archivedCount'] as int,
      recentlyAdded: _i3.Protocol().deserialize<List<_i2.AssetSummary>>(
        jsonSerialization['recentlyAdded'],
      ),
      recentlyViewed: _i3.Protocol().deserialize<List<_i2.AssetSummary>>(
        jsonSerialization['recentlyViewed'],
      ),
    );
  }

  int totalAssets;

  int totalStorageBytes;

  int archivedCount;

  List<_i2.AssetSummary> recentlyAdded;

  List<_i2.AssetSummary> recentlyViewed;

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DashboardStats copyWith({
    int? totalAssets,
    int? totalStorageBytes,
    int? archivedCount,
    List<_i2.AssetSummary>? recentlyAdded,
    List<_i2.AssetSummary>? recentlyViewed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardStats',
      'totalAssets': totalAssets,
      'totalStorageBytes': totalStorageBytes,
      'archivedCount': archivedCount,
      'recentlyAdded': recentlyAdded.toJson(valueToJson: (v) => v.toJson()),
      'recentlyViewed': recentlyViewed.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardStats',
      'totalAssets': totalAssets,
      'totalStorageBytes': totalStorageBytes,
      'archivedCount': archivedCount,
      'recentlyAdded': recentlyAdded.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentlyViewed': recentlyViewed.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _DashboardStatsImpl extends DashboardStats {
  _DashboardStatsImpl({
    required int totalAssets,
    required int totalStorageBytes,
    required int archivedCount,
    required List<_i2.AssetSummary> recentlyAdded,
    required List<_i2.AssetSummary> recentlyViewed,
  }) : super._(
         totalAssets: totalAssets,
         totalStorageBytes: totalStorageBytes,
         archivedCount: archivedCount,
         recentlyAdded: recentlyAdded,
         recentlyViewed: recentlyViewed,
       );

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DashboardStats copyWith({
    int? totalAssets,
    int? totalStorageBytes,
    int? archivedCount,
    List<_i2.AssetSummary>? recentlyAdded,
    List<_i2.AssetSummary>? recentlyViewed,
  }) {
    return DashboardStats(
      totalAssets: totalAssets ?? this.totalAssets,
      totalStorageBytes: totalStorageBytes ?? this.totalStorageBytes,
      archivedCount: archivedCount ?? this.archivedCount,
      recentlyAdded:
          recentlyAdded ??
          this.recentlyAdded.map((e0) => e0.copyWith()).toList(),
      recentlyViewed:
          recentlyViewed ??
          this.recentlyViewed.map((e0) => e0.copyWith()).toList(),
    );
  }
}
