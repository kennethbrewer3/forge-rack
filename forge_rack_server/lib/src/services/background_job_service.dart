import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/compression_service.dart';
import '../services/preview_generation_service.dart';
import '../utils/constants.dart';

class BackgroundJobService {
  BackgroundJobService({
    required PreviewGenerationService previewService,
    required CompressionService compressionService,
  })  : _previewService = previewService,
        _compressionService = compressionService;

  final PreviewGenerationService _previewService;
  final CompressionService _compressionService;

  Future<BackgroundJob> enqueue(
    Session session, {
    required String jobType,
    int? assetId,
    int priority = 0,
  }) async {
    return BackgroundJob.db.insertRow(
      session,
      BackgroundJob(
        jobType: jobType,
        assetId: assetId,
        status: JobStatus.queued,
        priority: priority,
        attempts: 0,
        maxAttempts: 3,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> processNextJob(Session session) async {
    final jobs = await BackgroundJob.db.find(
      session,
      where: (t) => t.status.equals(JobStatus.queued),
      orderBy: (t) => t.priority,
      orderDescending: true,
      limit: 1,
    );
    if (jobs.isEmpty) return;

    final job = jobs.first;
    await BackgroundJob.db.updateRow(
      session,
      job.copyWith(
        status: JobStatus.processing,
        attempts: job.attempts + 1,
        startedAt: DateTime.now(),
      ),
    );

    try {
      switch (job.jobType) {
        case JobType.generatePreview:
        case JobType.generateThumbnail:
        case JobType.extractMetadata:
          if (job.assetId != null) {
            await _previewService.processAsset(session, job.assetId!);
          }
        case JobType.compressAsset:
          if (job.assetId != null) {
            await _compressionService.compressAsset(session, job.assetId!);
          }
        case JobType.restoreAsset:
          if (job.assetId != null) {
            await _compressionService.restoreAsset(session, job.assetId!);
            await enqueue(
              session,
              jobType: JobType.generatePreview,
              assetId: job.assetId,
              priority: 10,
            );
          }
      }

      await BackgroundJob.db.updateRow(
        session,
        job.copyWith(
          status: JobStatus.completed,
          completedAt: DateTime.now(),
          errorMessage: null,
        ),
      );
    } catch (e) {
      final shouldRetry = job.attempts + 1 < job.maxAttempts;
      await BackgroundJob.db.updateRow(
        session,
        job.copyWith(
          status: shouldRetry ? JobStatus.queued : JobStatus.failed,
          errorMessage: e.toString(),
          completedAt: shouldRetry ? null : DateTime.now(),
        ),
      );
    }
  }

  Future<void> processAllQueued(Session session, {int maxJobs = 10}) async {
    for (var i = 0; i < maxJobs; i++) {
      final before = await BackgroundJob.db.find(
        session,
        where: (t) => t.status.equals(JobStatus.queued),
        limit: 1,
      );
      if (before.isEmpty) break;
      await processNextJob(session);
    }
  }
}
