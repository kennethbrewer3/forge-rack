import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/category_service.dart';
import '../services/keyword_service.dart';

class SearchService {
  SearchService({
    required CategoryService categoryService,
    required KeywordService keywordService,
  })  : _categoryService = categoryService,
        _keywordService = keywordService;

  final CategoryService _categoryService;
  final KeywordService _keywordService;

  Future<List<Asset>> searchAssets(
    Session session, {
    required String query,
    int? categoryId,
    List<String>? fileExtensions,
    int limit = 1000,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();
    var assets = await Asset.db.find(
      session,
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
      limit: limit,
    );

    if (categoryId != null) {
      final categoryIds = await _categoryService.collectCategoryIds(
        session,
        categoryId,
        includeSubcategories: true,
      );
      assets = assets.where((a) {
        return a.categoryId == null || categoryIds.contains(a.categoryId);
      }).toList();
    }

    if (fileExtensions != null && fileExtensions.isNotEmpty) {
      final extensions = fileExtensions.map((e) => e.toLowerCase()).toSet();
      final filtered = <Asset>[];
      for (final asset in assets) {
        final files = await AssetFile.db.find(
          session,
          where: (t) => t.assetId.equals(asset.id),
        );
        if (files.any((f) => extensions.contains(f.fileExtension.toLowerCase()))) {
          filtered.add(asset);
        }
      }
      assets = filtered;
    }

    if (normalizedQuery.isEmpty) {
      return assets;
    }

    final results = <Asset>[];
    for (final asset in assets) {
      if (asset.name.toLowerCase().contains(normalizedQuery)) {
        results.add(asset);
        continue;
      }
      if (asset.description?.toLowerCase().contains(normalizedQuery) ?? false) {
        results.add(asset);
        continue;
      }

      final keywords = await _keywordService.getKeywordsForAsset(
        session,
        asset.id!,
      );
      if (keywords.any((k) => k.contains(normalizedQuery))) {
        results.add(asset);
        continue;
      }

      if (asset.categoryId != null) {
        final categoryName = await _categoryService.getCategoryName(
          session,
          asset.categoryId,
        );
        if (categoryName?.toLowerCase().contains(normalizedQuery) ?? false) {
          results.add(asset);
          continue;
        }
      }

      final files = await AssetFile.db.find(
        session,
        where: (t) => t.assetId.equals(asset.id),
      );
      if (files.any(
        (f) => f.fileName.toLowerCase().contains(normalizedQuery),
      )) {
        results.add(asset);
      }
    }

    return results;
  }

  Future<PagedResult> paginateSummaries({
    required List<AssetSummary> summaries,
    required int page,
    required int pageSize,
  }) async {
    final totalCount = summaries.length;
    final totalPages = pageSize > 0 ? (totalCount / pageSize).ceil() : 0;
    final safePage = page.clamp(0, totalPages > 0 ? totalPages - 1 : 0);
    final start = safePage * pageSize;
    final end = (start + pageSize).clamp(0, totalCount);

    return PagedResult(
      items: summaries.sublist(start, end),
      page: safePage,
      pageSize: pageSize,
      totalCount: totalCount,
      totalPages: totalPages,
    );
  }
}
