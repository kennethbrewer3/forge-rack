import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_services.dart';

class AssetEndpoint extends Endpoint {
  Future<Asset> createAsset(
    Session session,
    String name,
    String? description,
    int? categoryId,
    List<String> keywords,
  ) async {
    return AppServices.instance.assetService.createAsset(
      session,
      name: name,
      description: description,
      categoryId: categoryId,
      keywords: keywords,
    );
  }

  Future<Asset> updateAsset(
    Session session,
    int assetId,
    String name,
    String? description,
    int? categoryId,
    List<String> keywords,
  ) async {
    return AppServices.instance.assetService.updateAsset(
      session,
      assetId: assetId,
      name: name,
      description: description,
      categoryId: categoryId,
      keywords: keywords,
    );
  }

  Future<AssetDetail> getAsset(Session session, int assetId) async {
    return AppServices.instance.assetService.getAssetDetail(session, assetId);
  }

  Future<PagedResult> listAssets(
    Session session,
    int page,
    int pageSize,
    int? categoryId,
    String? sortBy,
    bool includeSubcategories,
  ) async {
    final assets = await AppServices.instance.assetService.listAssets(
      session,
      categoryId: categoryId,
      includeSubcategories: includeSubcategories,
      sortBy: sortBy,
    );
    final summaries =
        await AppServices.instance.assetService.toSummaries(session, assets);
    return AppServices.instance.searchService.paginateSummaries(
      summaries: summaries,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<PagedResult> searchAssets(
    Session session,
    String query,
    int page,
    int pageSize,
    int? categoryId,
    List<String>? fileExtensions,
  ) async {
    final assets = await AppServices.instance.searchService.searchAssets(
      session,
      query: query,
      categoryId: categoryId,
      fileExtensions: fileExtensions,
    );
    final summaries =
        await AppServices.instance.assetService.toSummaries(session, assets);
    return AppServices.instance.searchService.paginateSummaries(
      summaries: summaries,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<bool> deleteAsset(Session session, int assetId) async {
    return AppServices.instance.assetService.deleteAsset(session, assetId);
  }
}
