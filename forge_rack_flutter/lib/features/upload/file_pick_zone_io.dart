import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

/// Desktop/mobile file pick zone using [DropTarget] and [FilePicker].
class FilePickZone extends StatelessWidget {
  const FilePickZone({
    super.key,
    required this.enabled,
    required this.dragging,
    required this.fileCount,
    required this.onFilesPicked,
    required this.onDragActiveChanged,
    required this.onPickError,
  });

  final bool enabled;
  final bool dragging;
  final int fileCount;
  final ValueChanged<List<PlatformFile>> onFilesPicked;
  final ValueChanged<bool> onDragActiveChanged;
  final ValueChanged<String> onPickError;

  Future<void> _pickFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        withData: true,
        type: FileType.any,
      );
      if (result != null && result.files.isNotEmpty) {
        onFilesPicked(result.files);
      }
    } catch (e, stackTrace) {
      debugPrint('File picker error: $e\n$stackTrace');
      onPickError('Could not open file picker: $e');
    }
  }

  Future<void> _handleDroppedFiles(List<DropItem> items) async {
    if (!enabled || items.isEmpty) return;
    onDragActiveChanged(false);
    try {
      final platformFiles = <PlatformFile>[];
      for (final item in items) {
        if (item is DropItemDirectory) continue;
        final bytes = await item.readAsBytes();
        platformFiles.add(
          PlatformFile(
            name: item.name,
            size: bytes.length,
            bytes: bytes,
          ),
        );
      }
      if (platformFiles.isNotEmpty) {
        onFilesPicked(platformFiles);
      }
    } catch (e, stackTrace) {
      debugPrint('Drop handling error: $e\n$stackTrace');
      onPickError('Could not read dropped files: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DropTarget(
      enable: enabled,
      onDragEntered: (_) => onDragActiveChanged(true),
      onDragExited: (_) => onDragActiveChanged(false),
      onDragDone: (details) => _handleDroppedFiles(details.files),
      child: Card(
        color: dragging
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
            : null,
        child: InkWell(
          onTap: enabled ? _pickFiles : null,
          child: _FilePickZoneBody(
            dragging: dragging,
            fileCount: fileCount,
          ),
        ),
      ),
    );
  }
}

class _FilePickZoneBody extends StatelessWidget {
  const _FilePickZoneBody({
    required this.dragging,
    required this.fileCount,
  });

  final bool dragging;
  final int fileCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            dragging
                ? Icons.file_download_outlined
                : Icons.cloud_upload_outlined,
            size: 48,
          ),
          const SizedBox(height: 8),
          Text(
            fileCount == 0
                ? 'Tap to browse, or drag files here'
                : '$fileCount file(s) selected',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
