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
import 'category.dart' as _i2;
import 'category_tree_node.dart' as _i3;
import 'package:forge_rack_server/src/generated/protocol.dart' as _i4;

abstract class CategoryTreeNode
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CategoryTreeNode._({
    required this.category,
    required this.children,
    required this.assetCount,
  });

  factory CategoryTreeNode({
    required _i2.Category category,
    required List<_i3.CategoryTreeNode> children,
    required int assetCount,
  }) = _CategoryTreeNodeImpl;

  factory CategoryTreeNode.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryTreeNode(
      category: _i4.Protocol().deserialize<_i2.Category>(
        jsonSerialization['category'],
      ),
      children: _i4.Protocol().deserialize<List<_i3.CategoryTreeNode>>(
        jsonSerialization['children'],
      ),
      assetCount: jsonSerialization['assetCount'] as int,
    );
  }

  _i2.Category category;

  List<_i3.CategoryTreeNode> children;

  int assetCount;

  /// Returns a shallow copy of this [CategoryTreeNode]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CategoryTreeNode copyWith({
    _i2.Category? category,
    List<_i3.CategoryTreeNode>? children,
    int? assetCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryTreeNode',
      'category': category.toJson(),
      'children': children.toJson(valueToJson: (v) => v.toJson()),
      'assetCount': assetCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryTreeNode',
      'category': category.toJsonForProtocol(),
      'children': children.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'assetCount': assetCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _CategoryTreeNodeImpl extends CategoryTreeNode {
  _CategoryTreeNodeImpl({
    required _i2.Category category,
    required List<_i3.CategoryTreeNode> children,
    required int assetCount,
  }) : super._(
         category: category,
         children: children,
         assetCount: assetCount,
       );

  /// Returns a shallow copy of this [CategoryTreeNode]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CategoryTreeNode copyWith({
    _i2.Category? category,
    List<_i3.CategoryTreeNode>? children,
    int? assetCount,
  }) {
    return CategoryTreeNode(
      category: category ?? this.category.copyWith(),
      children: children ?? this.children.map((e0) => e0.copyWith()).toList(),
      assetCount: assetCount ?? this.assetCount,
    );
  }
}
