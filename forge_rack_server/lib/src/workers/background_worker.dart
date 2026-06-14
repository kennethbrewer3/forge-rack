import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../services/app_services.dart';

/// Periodically processes queued background jobs.
class BackgroundWorker {
  BackgroundWorker(this._pod);

  final Serverpod _pod;
  Timer? _timer;

  void start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) async {
      await _processJobs();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _processJobs() async {
    final session = await _pod.createSession();
    try {
      await AppServices.instance.backgroundJobService.processAllQueued(
        session,
        maxJobs: 3,
      );
    } catch (e, stackTrace) {
      session.log('Background worker error: $e\n$stackTrace');
    } finally {
      await session.close();
    }
  }
}
