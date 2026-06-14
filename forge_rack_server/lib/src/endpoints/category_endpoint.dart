import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_services.dart';

class CategoryEndpoint extends Endpoint {
  Future<List<Category>> listCategories(Session session) async {
    return AppServices.instance.categoryService.listAll(session);
  }

  Future<List<CategoryTreeNode>> getCategoryTree(Session session) async {
    return AppServices.instance.categoryService.buildTree(session);
  }

  Future<Category> createCategory(
    Session session,
    String name,
    int? parentId,
  ) async {
    return AppServices.instance.categoryService.create(
      session,
      name: name,
      parentId: parentId,
    );
  }

  Future<Category> renameCategory(
    Session session,
    int categoryId,
    String name,
  ) async {
    return AppServices.instance.categoryService.rename(
      session,
      categoryId,
      name,
    );
  }

  Future<Category> moveCategory(
    Session session,
    int categoryId,
    int? newParentId,
  ) async {
    return AppServices.instance.categoryService.move(
      session,
      categoryId,
      newParentId,
    );
  }

  Future<bool> deleteCategory(Session session, int categoryId) async {
    return AppServices.instance.categoryService.delete(session, categoryId);
  }
}
