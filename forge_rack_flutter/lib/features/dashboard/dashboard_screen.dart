import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:go_router/go_router.dart';

import '../../app/dependency_registration.dart';
import '../../shared/utils/format_utils.dart';
import '../assets/widgets/asset_grid_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardStats? _stats;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final stats = await appDeps.client.dashboard.getStats();
      if (mounted) {
        setState(() {
          _stats = stats;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forge Rack'),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _StatsRow(stats: _stats),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text('Recently Added', style: Theme.of(context).textTheme.titleLarge),
                      const Spacer(),
                      TextButton(onPressed: () => context.go('/library'), child: const Text('View all')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _AssetCarousel(assets: _stats?.recentlyAdded ?? []),
                  const SizedBox(height: 24),
                  Text('Recently Viewed', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  _AssetCarousel(assets: _stats?.recentlyViewed ?? []),
                ],
              ),
            ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats});

  final DashboardStats? stats;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _StatCard(
          icon: Icons.inventory_2_outlined,
          label: 'Total assets',
          value: '${stats?.totalAssets ?? 0}',
        ),
        _StatCard(
          icon: Icons.storage_outlined,
          label: 'Storage used',
          value: formatBytes(stats?.totalStorageBytes ?? 0),
        ),
        _StatCard(
          icon: Icons.archive_outlined,
          label: 'Archived',
          value: '${stats?.archivedCount ?? 0}',
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon),
              const SizedBox(height: 8),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              Text(value, style: Theme.of(context).textTheme.headlineSmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _AssetCarousel extends StatelessWidget {
  const _AssetCarousel({required this.assets});

  final List<AssetSummary> assets;

  @override
  Widget build(BuildContext context) {
    if (assets.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: TextButton.icon(
              onPressed: () => context.go('/upload'),
              icon: const Icon(Icons.upload),
              label: const Text('Upload your first asset'),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 260,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: assets.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 180,
            child: AssetGridCard(asset: assets[index]),
          );
        },
      ),
    );
  }
}
