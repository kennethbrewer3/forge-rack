import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'app/app_config.dart';
import 'app/dependency_registration.dart';
import 'app/router.dart';
import 'app/theme.dart';
import 'app/web_plugin_init_stub.dart'
    if (dart.library.html) 'app/web_plugin_init_web.dart'
    if (dart.library.js_interop) 'app/web_plugin_init_web.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerForgeRackWebPlugins();

  final config = await AppConfig.load();

  final client = Client(config.apiUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor();

  appDeps = AppDependencies(
    client: client,
    apiUrl: config.apiUrl,
    webUrl: config.webUrl,
  );

  runApp(const ForgeRackApp());
}

class ForgeRackApp extends StatelessWidget {
  const ForgeRackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Forge Rack',
      theme: buildAppTheme(),
      darkTheme: buildDarkAppTheme(),
      routerConfig: buildRouter(),
    );
  }
}
