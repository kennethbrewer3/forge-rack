import 'package:flutter/material.dart';

import '../../app/dependency_registration.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Connection', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.dns_outlined),
            title: const Text('API server'),
            subtitle: Text(appDeps.apiUrl),
          ),
          ListTile(
            leading: const Icon(Icons.public_outlined),
            title: const Text('Web server (media)'),
            subtitle: Text(appDeps.webUrl),
          ),
          const Divider(height: 32),
          Text('Preview', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.view_in_ar_outlined),
            title: Text('Maximum active previews'),
            subtitle: Text('1 (default)'),
          ),
          const ListTile(
            leading: Icon(Icons.image_outlined),
            title: Text('Thumbnail format'),
            subtitle: Text('WEBP preferred, PNG fallback'),
          ),
          const Divider(height: 32),
          Text('Storage', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.folder_outlined),
            title: Text('Asset storage path'),
            subtitle: Text('/data/assets (server-side)'),
          ),
          const ListTile(
            leading: Icon(Icons.archive_outlined),
            title: Text('Compression'),
            subtitle: Text('Manual ZIP archival supported'),
          ),
        ],
      ),
    );
  }
}
