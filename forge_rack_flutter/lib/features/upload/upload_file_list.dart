import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'upload_service.dart';

class UploadFileList extends StatelessWidget {
  const UploadFileList({
    super.key,
    required this.files,
    required this.primaryModelFileName,
    required this.onPrimaryChanged,
    required this.onRemove,
    this.enabled = true,
  });

  final List<PlatformFile> files;
  final String? primaryModelFileName;
  final ValueChanged<String?> onPrimaryChanged;
  final ValueChanged<PlatformFile> onRemove;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (files.isEmpty) return const SizedBox.shrink();

    final modelFiles = modelUploadFiles(files);
    final supportFiles = supportUploadFiles(files);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (modelFiles.isNotEmpty) ...[
          Text(
            'Model parts (${modelFiles.length})',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          ...modelFiles.map(
            (file) => _UploadFileTile(
              file: file,
              enabled: enabled,
              isPrimary: file.name == primaryModelFileName,
              showPrimaryControl: modelFiles.length > 1,
              onSetPrimary: () => onPrimaryChanged(file.name),
              onRemove: () => onRemove(file),
            ),
          ),
        ],
        if (supportFiles.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Support files (${supportFiles.length})',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          ...supportFiles.map(
            (file) => _UploadFileTile(
              file: file,
              enabled: enabled,
              isPrimary: false,
              showPrimaryControl: false,
              onSetPrimary: null,
              onRemove: () => onRemove(file),
            ),
          ),
        ],
      ],
    );
  }
}

class _UploadFileTile extends StatelessWidget {
  const _UploadFileTile({
    required this.file,
    required this.enabled,
    required this.isPrimary,
    required this.showPrimaryControl,
    required this.onSetPrimary,
    required this.onRemove,
  });

  final PlatformFile file;
  final bool enabled;
  final bool isPrimary;
  final bool showPrimaryControl;
  final VoidCallback? onSetPrimary;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          isModelUploadFile(file.name)
              ? Icons.view_in_ar_outlined
              : Icons.description_outlined,
        ),
        title: Text(file.name),
        subtitle: Text(
          isPrimary
              ? '${uploadFileRoleLabel(file.name)} · primary preview'
              : uploadFileRoleLabel(file.name),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showPrimaryControl && enabled)
              IconButton(
                tooltip: isPrimary ? 'Primary preview file' : 'Use for preview',
                onPressed: onSetPrimary,
                icon: Icon(
                  isPrimary ? Icons.star : Icons.star_border,
                  color: isPrimary ? theme.colorScheme.primary : null,
                ),
              ),
            if (enabled)
              IconButton(
                tooltip: 'Remove',
                onPressed: onRemove,
                icon: const Icon(Icons.close),
              ),
          ],
        ),
      ),
    );
  }
}
