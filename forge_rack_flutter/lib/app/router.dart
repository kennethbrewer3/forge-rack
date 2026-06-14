import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/assets/asset_detail_screen.dart';
import '../features/assets/asset_library_screen.dart';
import '../features/categories/category_manager_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/upload/upload_screen.dart';
import '../shared/widgets/app_shell.dart';

GoRouter buildRouter() {
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final shellNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/library',
            builder: (context, state) => const AssetLibraryScreen(),
          ),
          GoRoute(
            path: '/upload',
            builder: (context, state) => const UploadScreen(),
          ),
          GoRoute(
            path: '/categories',
            builder: (context, state) => const CategoryManagerScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/assets/:id',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return AssetDetailScreen(assetId: id);
            },
          ),
        ],
      ),
    ],
  );
}
