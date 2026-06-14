import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:go_router/go_router.dart';

import '../../../app/dependency_registration.dart';
import '../../../shared/utils/format_utils.dart';

class AssetGridCard extends StatelessWidget {
  const AssetGridCard({super.key, required this.asset});

  final AssetSummary asset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final thumbnailUrl = appDeps.resolveMediaUrl(asset.thumbnailUrl);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/assets/${asset.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: thumbnailUrl.isNotEmpty
                  ? Image.network(
                      thumbnailUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (_, _, _) => _placeholder(theme),
                    )
                  : _placeholder(theme),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    asset.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      if (asset.categoryName != null) asset.categoryName,
                      if (asset.primaryFileExtension != null)
                        asset.primaryFileExtension!.toUpperCase(),
                      formatBytes(asset.totalSizeBytes),
                    ].whereType<String>().join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                  if (asset.archiveStatus == 'compressed') ...[
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(archiveStatusLabel(asset.archiveStatus)),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder(ThemeData theme) {
    return Container(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.view_in_ar_outlined,
        size: 48,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
