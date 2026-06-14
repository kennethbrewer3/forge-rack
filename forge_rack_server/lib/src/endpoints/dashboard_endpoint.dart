import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_services.dart';

class DashboardEndpoint extends Endpoint {
  Future<DashboardStats> getStats(Session session) async {
    return AppServices.instance.assetService.getDashboardStats(session);
  }
}
