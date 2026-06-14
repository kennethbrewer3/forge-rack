import 'package:forge_rack_client/forge_rack_client.dart';

/// Global app dependencies.
class AppDependencies {
  AppDependencies({
    required this.client,
    required this.apiUrl,
    required this.webUrl,
  });

  final Client client;
  final String apiUrl;
  final String webUrl;

  String resolveMediaUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    final base = webUrl.endsWith('/') ? webUrl.substring(0, webUrl.length - 1) : webUrl;
    return '$base$path';
  }
}

late AppDependencies appDeps;
