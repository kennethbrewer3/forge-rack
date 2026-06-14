import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

class AppConfig {
  const AppConfig({required this.apiUrl, required this.webUrl});

  final String apiUrl;
  final String webUrl;

  static Future<AppConfig> load() async {
    const apiFromEnv = String.fromEnvironment('SERVER_URL');
    const webFromEnv = String.fromEnvironment('WEB_URL');

    if (apiFromEnv.isNotEmpty) {
      return AppConfig(
        apiUrl: apiFromEnv,
        webUrl: webFromEnv.isNotEmpty ? webFromEnv : apiFromEnv.replaceAll(':8080', ':8082'),
      );
    }

    try {
      final data = await rootBundle.loadString('assets/config.json');
      final config = jsonDecode(data) as Map<String, dynamic>;
      return AppConfig(
        apiUrl: config['apiUrl'] as String? ?? 'http://$localhost:8080/',
        webUrl: config['webUrl'] as String? ?? 'http://$localhost:8082/',
      );
    } catch (_) {
      return AppConfig(
        apiUrl: 'http://$localhost:8080/',
        webUrl: 'http://$localhost:8082/',
      );
    }
  }
}
