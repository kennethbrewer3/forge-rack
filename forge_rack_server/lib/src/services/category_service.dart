import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class CategoryService {
  Future<List<Category>> listAll(Session session) async {
    return Category.db.find(
      session,
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<Category?> getById(Session session, int categoryId) async {
    return Category.db.findById(session, categoryId);
  }

  Future<String?> getCategoryName(Session session, int? categoryId) async {
    if (categoryId == null) return null;
    final category = await Category.db.findById(session, categoryId);
    return category?.name;
  }

  Future<Category> create(
    Session session, {
    required String name,
    int? parentId,
  }) async {
    final siblings = await Category.db.find(
      session,
      where: (t) => t.parentId.equals(parentId),
    );
    final now = DateTime.now();
    return Category.db.insertRow(
      session,
      Category(
        name: name,
        parentId: parentId,
        sortOrder: siblings.length,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Category> rename(Session session, int categoryId, String name) async {
    final category = await Category.db.findById(session, categoryId);
    if (category == null) {
      throw Exception('Category not found');
    }
    return Category.db.updateRow(
      session,
      category.copyWith(name: name, updatedAt: DateTime.now()),
    );
  }

  Future<Category> move(
    Session session,
    int categoryId,
    int? newParentId,
  ) async {
    if (categoryId == newParentId) {
      throw Exception('Category cannot be its own parent');
    }
    final category = await Category.db.findById(session, categoryId);
    if (category == null) {
      throw Exception('Category not found');
    }
    if (newParentId != null) {
      final descendants = await _collectDescendantIds(session, categoryId);
      if (descendants.contains(newParentId)) {
        throw Exception('Cannot move category into its own descendant');
      }
    }
    return Category.db.updateRow(
      session,
      category.copyWith(parentId: newParentId, updatedAt: DateTime.now()),
    );
  }

  Future<bool> delete(Session session, int categoryId) async {
    final children = await Category.db.find(
      session,
      where: (t) => t.parentId.equals(categoryId),
    );
    if (children.isNotEmpty) {
      throw Exception('Cannot delete category with subcategories');
    }
    final assets = await Asset.db.find(
      session,
      where: (t) => t.categoryId.equals(categoryId),
      limit: 1,
    );
    if (assets.isNotEmpty) {
      throw Exception('Cannot delete category with assigned assets');
    }
    final category = await Category.db.findById(session, categoryId);
    if (category == null) return false;
    await Category.db.deleteRow(session, category);
    return true;
  }

  Future<List<CategoryTreeNode>> buildTree(Session session) async {
    final categories = await listAll(session);
    final assetCounts = <int, int>{};
    final allAssets = await Asset.db.find(session);
    for (final asset in allAssets) {
      if (asset.categoryId != null) {
        assetCounts[asset.categoryId!] = (assetCounts[asset.categoryId!] ?? 0) + 1;
      }
    }

    CategoryTreeNode buildNode(Category category) {
      final children = categories
          .where((c) => c.parentId == category.id)
          .map(buildNode)
          .toList();
      return CategoryTreeNode(
        category: category,
        children: children,
        assetCount: assetCounts[category.id] ?? 0,
      );
    }

    return categories
        .where((c) => c.parentId == null)
        .map(buildNode)
        .toList();
  }

  Future<Set<int>> collectCategoryIds(
    Session session,
    int categoryId, {
    required bool includeSubcategories,
  }) async {
    final ids = {categoryId};
    if (!includeSubcategories) return ids;

    final all = await listAll(session);
    void addChildren(int parentId) {
      for (final cat in all.where((c) => c.parentId == parentId)) {
        ids.add(cat.id!);
        addChildren(cat.id!);
      }
    }

    addChildren(categoryId);
    return ids;
  }

  Future<Set<int>> _collectDescendantIds(Session session, int categoryId) async {
    final ids = await collectCategoryIds(
      session,
      categoryId,
      includeSubcategories: true,
    );
    ids.remove(categoryId);
    return ids;
  }
}
