import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_services.dart';
import '../utils/constants.dart';

class CompressionEndpoint extends Endpoint {
  Future<bool> compressAsset(Session session, int assetId) async {
    await AppServices.instance.backgroundJobService.enqueue(
      session,
      jobType: JobType.compressAsset,
      assetId: assetId,
      priority: 8,
    );
    final asset = await Asset.db.findById(session, assetId);
    if (asset != null) {
      await Asset.db.updateRow(
        session,
        asset.copyWith(archiveStatus: ArchiveStatus.queued),
      );
    }
    return true;
  }

  Future<bool> restoreAsset(Session session, int assetId) async {
    await AppServices.instance.backgroundJobService.enqueue(
      session,
      jobType: JobType.restoreAsset,
      assetId: assetId,
      priority: 10,
    );
    return true;
  }
}
