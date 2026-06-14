import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:go_router/go_router.dart';

import '../../app/dependency_registration.dart';
import '../../shared/utils/format_utils.dart';
import '../preview/model_preview_viewer.dart';
import '../upload/file_pick_zone.dart';
import '../upload/upload_service.dart';

class AssetDetailScreen extends StatefulWidget {
  const AssetDetailScreen({super.key, required this.assetId});

  final int assetId;

  @override
  State<AssetDetailScreen> createState() => _AssetDetailScreenState();
}

class _AssetDetailScreenState extends State<AssetDetailScreen>
    with SingleTickerProviderStateMixin {
  AssetDetail? _detail;
  bool _loading = true;
  String? _error;
  late TabController _tabController;
  bool _showPreview = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index == 0 && !_showPreview) {
        setState(() => _showPreview = true);
      } else if (_tabController.index != 0 && _showPreview) {
        setState(() => _showPreview = false);
      }
    });
    _load();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await appDeps.client.asset.getAsset(widget.assetId);
      if (mounted) {
        setState(() {
          _detail = detail;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _compress() async {
    await appDeps.client.compression.compressAsset(widget.assetId);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Archive queued')),
      );
      _load();
    }
  }

  Future<void> _restore() async {
    await appDeps.client.compression.restoreAsset(widget.assetId);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Restore queued')),
      );
      _load();
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete asset?'),
        content: const Text('This will permanently delete the asset and all files.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;
    await appDeps.client.asset.deleteAsset(widget.assetId);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.home_outlined),
          tooltip: 'Dashboard',
          onPressed: () => context.go('/'),
        ),
        title: Text(_detail?.name ?? 'Asset'),
        actions: [
          TextButton.icon(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.dashboard_outlined),
            label: const Text('Dashboard'),
          ),
          if (_detail?.archiveStatus == 'compressed')
            TextButton.icon(
              onPressed: _restore,
              icon: const Icon(Icons.unarchive_outlined),
              label: const Text('Restore'),
            )
          else if (_detail != null)
            TextButton.icon(
              onPressed: _compress,
              icon: const Icon(Icons.archive_outlined),
              label: const Text('Archive'),
            ),
          IconButton(onPressed: _delete, icon: const Icon(Icons.delete_outline)),
        ],
        bottom: _detail == null
            ? null
            : TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Preview', icon: Icon(Icons.view_in_ar_outlined)),
                  Tab(text: 'Files', icon: Icon(Icons.folder_outlined)),
                  Tab(text: 'Metadata', icon: Icon(Icons.info_outline)),
                ],
              ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text(_error!));
    final detail = _detail!;

    return TabBarView(
      controller: _tabController,
      children: [
        _PreviewTab(
          detail: detail,
          showPreview: _showPreview,
          onShowPreview: () => setState(() => _showPreview = true),
        ),
        _FilesTab(
          assetId: widget.assetId,
          files: detail.files,
          archiveStatus: detail.archiveStatus,
          primaryFileId: detail.primaryFileId,
          onChanged: _load,
        ),
        _MetadataTab(detail: detail),
      ],
    );
  }
}

class _PreviewTab extends StatelessWidget {
  const _PreviewTab({
    required this.detail,
    required this.showPreview,
    required this.onShowPreview,
  });

  final AssetDetail detail;
  final bool showPreview;
  final VoidCallback onShowPreview;

  @override
  Widget build(BuildContext context) {
    if (detail.archiveStatus == 'compressed') {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.archive_outlined, size: 64),
            const SizedBox(height: 16),
            const Text('This asset is archived'),
            const SizedBox(height: 8),
            Text('Restore to access files and preview'),
          ],
        ),
      );
    }

    final previewFile = detail.files.where((f) => f.fileRole == 'preview').firstOrNull;
    final previewUrl = previewFile != null
        ? appDeps.resolveMediaUrl('/media/assets/${detail.id}/files/${previewFile.id}')
        : null;

    final thumbFile = detail.preview?.mediumThumbnailFileId;
    final thumbUrl = thumbFile != null
        ? appDeps.resolveMediaUrl('/media/assets/${detail.id}/files/$thumbFile')
        : null;

    if (!showPreview) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (thumbUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(thumbUrl, height: 240, fit: BoxFit.cover),
              )
            else
              const Icon(Icons.view_in_ar_outlined, size: 80),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: previewUrl != null ? onShowPreview : null,
              icon: const Icon(Icons.play_arrow),
              label: Text(
                previewUrl != null ? 'Load 3D Preview' : 'Preview unavailable',
              ),
            ),
            const SizedBox(height: 8),
            Text(previewStatusLabel(detail.previewStatus)),
          ],
        ),
      );
    }

    if (previewUrl == null) {
      return Center(child: Text(previewStatusLabel(detail.previewStatus)));
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        ModelPreviewViewer(modelUrl: previewUrl),
        Positioned(
          top: 8,
          left: 8,
          child: _DashboardHomeButton(compact: true),
        ),
      ],
    );
  }
}

class _DashboardHomeButton extends StatelessWidget {
  const _DashboardHomeButton({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final onPressed = () => context.go('/');

    if (compact) {
      return Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: IconButton(
          icon: const Icon(Icons.home_outlined),
          tooltip: 'Dashboard',
          onPressed: onPressed,
        ),
      );
    }

    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: const Icon(Icons.home_outlined),
      label: const Text('Dashboard'),
    );
  }
}

class _FilesTab extends StatefulWidget {
  const _FilesTab({
    required this.assetId,
    required this.files,
    required this.archiveStatus,
    required this.primaryFileId,
    required this.onChanged,
  });

  final int assetId;
  final List<AssetFile> files;
  final String archiveStatus;
  final int? primaryFileId;
  final VoidCallback onChanged;

  @override
  State<_FilesTab> createState() => _FilesTabState();
}

class _FilesTabState extends State<_FilesTab> {
  final _uploadService = UploadService();
  bool _uploading = false;
  bool _dragging = false;
  double _progress = 0;
  String? _status;
  String? _pickError;

  Future<void> _uploadFiles(List<PlatformFile> files) async {
    final candidates = filterUploadCandidates(files);
    final validation = validateAdditionalUploadFiles(candidates);
    if (validation != null) {
      setState(() => _pickError = validation);
      return;
    }
    if (candidates.isEmpty) return;

    setState(() {
      _uploading = true;
      _progress = 0;
      _status = 'Uploading...';
      _pickError = null;
    });

    try {
      final primaryName = modelUploadFiles(candidates).firstOrNull?.name;
      await _uploadService.uploadFiles(
        assetId: widget.assetId,
        files: candidates,
        primaryModelFileName: widget.primaryFileId == null ? primaryName : null,
        onProgress: (completed, total, fileName, fileProgress) {
          setState(() {
            _status = 'Uploading $fileName (${completed + 1}/$total)';
            _progress = (completed + fileProgress) / total;
          });
        },
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Added ${candidates.length} file(s)')),
        );
        widget.onChanged();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _pickError = 'Upload failed: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _uploading = false;
          _status = null;
        });
      }
    }
  }

  Future<void> _setPrimary(AssetFile file) async {
    try {
      await appDeps.client.file.setPrimaryFile(widget.assetId, file.id!);
      widget.onChanged();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not set primary file: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.archiveStatus == 'compressed') {
      return const Center(child: Text('Restore this asset to add files'));
    }

    final modelFiles =
        widget.files.where((file) => file.fileRole == 'model').toList();
    final otherFiles =
        widget.files.where((file) => file.fileRole != 'model').toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilePickZone(
          enabled: !_uploading,
          dragging: _dragging,
          fileCount: 0,
          onFilesPicked: _uploadFiles,
          onDragActiveChanged: (active) => setState(() => _dragging = active),
          onPickError: (message) => setState(() => _pickError = message),
        ),
        if (_pickError != null) ...[
          const SizedBox(height: 8),
          Text(
            _pickError!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        if (_uploading) ...[
          const SizedBox(height: 12),
          LinearProgressIndicator(value: _progress > 0 ? _progress : null),
          if (_status != null) ...[
            const SizedBox(height: 8),
            Text(_status!),
          ],
        ],
        if (widget.files.isEmpty) ...[
          const SizedBox(height: 24),
          const Center(child: Text('No files yet')),
        ] else ...[
          const SizedBox(height: 24),
          if (modelFiles.isNotEmpty) ...[
            Text('Model parts', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ...modelFiles.map((file) => _StoredFileTile(
                  file: file,
                  isPrimary: file.id == widget.primaryFileId,
                  onSetPrimary: () => _setPrimary(file),
                )),
          ],
          if (otherFiles.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Support files', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ...otherFiles.map((file) => _StoredFileTile(file: file)),
          ],
        ],
      ],
    );
  }
}

class _StoredFileTile extends StatelessWidget {
  const _StoredFileTile({
    required this.file,
    this.isPrimary = false,
    this.onSetPrimary,
  });

  final AssetFile file;
  final bool isPrimary;
  final VoidCallback? onSetPrimary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final roleLabel = switch (file.fileRole) {
      'model' => 'Model part',
      'pdf' => 'PDF',
      'support' => 'Support file',
      'image' => 'Image',
      _ => file.fileRole,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          file.fileRole == 'model'
              ? Icons.view_in_ar_outlined
              : Icons.description_outlined,
        ),
        title: Text(file.fileName),
        subtitle: Text(
          isPrimary
              ? '$roleLabel · primary preview'
              : '$roleLabel · ${formatBytes(file.fileSizeBytes)}',
        ),
        trailing: onSetPrimary == null
            ? null
            : IconButton(
                tooltip: isPrimary ? 'Primary preview file' : 'Use for preview',
                onPressed: isPrimary ? null : onSetPrimary,
                icon: Icon(
                  isPrimary ? Icons.star : Icons.star_border,
                  color: isPrimary ? theme.colorScheme.primary : null,
                ),
              ),
      ),
    );
  }
}

class _MetadataTab extends StatelessWidget {
  const _MetadataTab({required this.detail});

  final AssetDetail detail;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoRow(label: 'Name', value: detail.name),
        _InfoRow(label: 'Description', value: detail.description ?? '—'),
        _InfoRow(label: 'Category', value: detail.categoryName ?? '—'),
        _InfoRow(label: 'Keywords', value: detail.keywords.join(', ').isEmpty ? '—' : detail.keywords.join(', ')),
        _InfoRow(label: 'Total size', value: formatBytes(detail.totalSizeBytes)),
        _InfoRow(label: 'Views', value: '${detail.viewCount}'),
        _InfoRow(label: 'Preview', value: previewStatusLabel(detail.previewStatus)),
        _InfoRow(label: 'Archive', value: archiveStatusLabel(detail.archiveStatus)),
        _InfoRow(label: 'Created', value: formatDate(detail.createdAt)),
        _InfoRow(label: 'Updated', value: formatDate(detail.updatedAt)),
        if (detail.lastAccessedAt != null)
          _InfoRow(label: 'Last accessed', value: formatDate(detail.lastAccessedAt!)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull {
    final iterator = this.iterator;
    if (iterator.moveNext()) return iterator.current;
    return null;
  }
}
