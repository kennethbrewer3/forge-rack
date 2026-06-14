import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/category_service.dart';
import '../services/file_storage_service.dart';
import '../services/keyword_service.dart';
import '../utils/constants.dart';

class AssetService {
  AssetService({
    required FileStorageService storage,
    required CategoryService categoryService,
    required KeywordService keywordService,
  })  : _storage = storage,
        _categoryService = categoryService,
        _keywordService = keywordService;

  final FileStorageService _storage;
  final CategoryService _categoryService;
  final KeywordService _keywordService;

  Future<Asset> createAsset(
    Session session, {
    required String name,
    String? description,
    int? categoryId,
    List<String> keywords = const [],
  }) async {
    final now = DateTime.now();
    final asset = await Asset.db.insertRow(
      session,
      Asset(
        name: name,
        description: description,
        categoryId: categoryId,
        previewStatus: PreviewStatus.none,
        archiveStatus: ArchiveStatus.none,
        totalSizeBytes: 0,
        viewCount: 0,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await _storage.ensureAssetDirectories(asset.id!);
    await _keywordService.setKeywordsForAsset(session, asset.id!, keywords);
    await AssetPreview.db.insertRow(
      session,
      AssetPreview(assetId: asset.id!),
    );

    return asset;
  }

  Future<Asset> updateAsset(
    Session session, {
    required int assetId,
    required String name,
    String? description,
    int? categoryId,
    List<String> keywords = const [],
  }) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }

    final updated = await Asset.db.updateRow(
      session,
      asset.copyWith(
        name: name,
        description: description,
        categoryId: categoryId,
        updatedAt: DateTime.now(),
      ),
    );

    await _keywordService.setKeywordsForAsset(session, assetId, keywords);
    return updated;
  }

  Future<AssetDetail> getAssetDetail(Session session, int assetId) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }

    await Asset.db.updateRow(
      session,
      asset.copyWith(
        viewCount: asset.viewCount + 1,
        lastAccessedAt: DateTime.now(),
      ),
    );

    final files = await AssetFile.db.find(
      session,
      where: (t) => t.assetId.equals(assetId),
      orderBy: (t) => t.createdAt,
    );
    final preview = await AssetPreview.db.findFirstRow(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    final keywords = await _keywordService.getKeywordsForAsset(session, assetId);
    final categoryName = await _categoryService.getCategoryName(
      session,
      asset.categoryId,
    );

    return AssetDetail(
      id: asset.id!,
      name: asset.name,
      description: asset.description,
      categoryId: asset.categoryId,
      categoryName: categoryName,
      previewStatus: asset.previewStatus,
      archiveStatus: asset.archiveStatus,
      totalSizeBytes: asset.totalSizeBytes,
      viewCount: asset.viewCount + 1,
      lastAccessedAt: DateTime.now(),
      keywords: keywords,
      files: files,
      preview: preview,
      primaryFileId: asset.primaryFileId,
      createdAt: asset.createdAt,
      updatedAt: asset.updatedAt,
    );
  }

  Future<AssetSummary> toSummary(Session session, Asset asset) async {
    final keywords = await _keywordService.getKeywordsForAsset(
      session,
      asset.id!,
    );
    final categoryName = await _categoryService.getCategoryName(
      session,
      asset.categoryId,
    );

    String? primaryExtension;
    if (asset.primaryFileId != null) {
      final primary = await AssetFile.db.findById(session, asset.primaryFileId!);
      primaryExtension = primary?.fileExtension;
    }

    final preview = await AssetPreview.db.findFirstRow(
      session,
      where: (t) => t.assetId.equals(asset.id),
    );

    String? thumbnailUrl;
    if (preview?.mediumThumbnailFileId != null) {
      thumbnailUrl =
          '/media/assets/${asset.id}/files/${preview!.mediumThumbnailFileId}';
    }

    return AssetSummary(
      id: asset.id!,
      name: asset.name,
      description: asset.description,
      categoryId: asset.categoryId,
      categoryName: categoryName,
      previewStatus: asset.previewStatus,
      archiveStatus: asset.archiveStatus,
      totalSizeBytes: asset.totalSizeBytes,
      viewCount: asset.viewCount,
      primaryFileExtension: primaryExtension,
      thumbnailUrl: thumbnailUrl,
      keywords: keywords,
      createdAt: asset.createdAt,
      updatedAt: asset.updatedAt,
    );
  }

  Future<List<AssetSummary>> toSummaries(
    Session session,
    List<Asset> assets,
  ) async {
    final summaries = <AssetSummary>[];
    for (final asset in assets) {
      summaries.add(await toSummary(session, asset));
    }
    return summaries;
  }

  Future<List<Asset>> listAssets(
    Session session, {
    int? categoryId,
    bool includeSubcategories = true,
    String? sortBy,
    bool descending = true,
  }) async {
    var assets = await Asset.db.find(session);

    if (categoryId != null) {
      final categoryIds = await _categoryService.collectCategoryIds(
        session,
        categoryId,
        includeSubcategories: includeSubcategories,
      );
      assets = assets.where((a) {
        return a.categoryId != null && categoryIds.contains(a.categoryId);
      }).toList();
    }

    assets.sort((a, b) {
      int compare;
      switch (sortBy) {
        case 'name':
          compare = a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case 'size':
          compare = a.totalSizeBytes.compareTo(b.totalSizeBytes);
        case 'views':
          compare = a.viewCount.compareTo(b.viewCount);
        case 'createdAt':
        default:
          compare = a.createdAt.compareTo(b.createdAt);
      }
      return descending ? -compare : compare;
    });

    return assets;
  }

  Future<bool> deleteAsset(Session session, int assetId) async {
    await AssetKeyword.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    await AssetPreview.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    await AssetFile.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    await BackgroundJob.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    await UploadSession.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    await _storage.deleteAssetDirectory(assetId);
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) return false;
    await Asset.db.deleteRow(session, asset);
    return true;
  }

  Future<void> recalculateTotalSize(Session session, int assetId) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) return;

    final files = await AssetFile.db.find(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    final total = files.fold<int>(0, (sum, f) => sum + f.fileSizeBytes);
    await Asset.db.updateRow(
      session,
      asset.copyWith(totalSizeBytes: total, updatedAt: DateTime.now()),
    );
  }

  Future<Asset> setPrimaryFile(
    Session session, {
    required int assetId,
    required int fileId,
  }) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }

    final file = await AssetFile.db.findById(session, fileId);
    if (file == null || file.assetId != assetId) {
      throw Exception('File not found on this asset');
    }
    if (file.fileRole != FileRole.model) {
      throw Exception('Primary file must be a model part');
    }

    return Asset.db.updateRow(
      session,
      asset.copyWith(
        primaryFileId: fileId,
        previewStatus: PreviewStatus.queued,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<DashboardStats> getDashboardStats(Session session) async {
    final assets = await Asset.db.find(session);
    final totalStorage = assets.fold<int>(0, (sum, a) => sum + a.totalSizeBytes);
    final archivedCount =
        assets.where((a) => a.archiveStatus == ArchiveStatus.compressed).length;

    final recentlyAddedAssets = List<Asset>.from(assets)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final recentlyViewedAssets = assets
        .where((a) => a.lastAccessedAt != null)
        .toList()
      ..sort((a, b) => b.lastAccessedAt!.compareTo(a.lastAccessedAt!));

    return DashboardStats(
      totalAssets: assets.length,
      totalStorageBytes: totalStorage,
      archivedCount: archivedCount,
      recentlyAdded: await toSummaries(
        session,
        recentlyAddedAssets.take(8).toList(),
      ),
      recentlyViewed: await toSummaries(
        session,
        recentlyViewedAssets.take(8).toList(),
      ),
    );
  }
}
