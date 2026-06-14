import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:go_router/go_router.dart';

import '../../app/dependency_registration.dart';
import 'file_pick_zone.dart';
import 'upload_file_list.dart';
import 'upload_service.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _keywordsController = TextEditingController();
  final _uploadService = UploadService();

  List<PlatformFile> _files = [];
  String? _primaryModelFileName;
  int? _categoryId;
  List<Category> _categories = [];
  bool _uploading = false;
  bool _dragging = false;
  double _progress = 0;
  String? _status;
  String? _pickError;
  String? _pickWarning;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _keywordsController.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await appDeps.client.category.listCategories();
      if (mounted) setState(() => _categories = categories);
    } catch (_) {}
  }

  void _applyPickedFiles(List<PlatformFile> incoming) {
    final result = applyUploadSelection(_files, incoming);
    setState(() {
      _pickError = result.error;
      _pickWarning = result.warning;
      _files = result.files;
      _ensurePrimaryModelSelected();
      if (_nameController.text.trim().isEmpty && _files.isNotEmpty) {
        _nameController.text = _suggestedModelName(_files);
      }
    });
  }

  void _ensurePrimaryModelSelected() {
    final models = modelUploadFiles(_files);
    if (models.isEmpty) {
      _primaryModelFileName = null;
      return;
    }
    if (_primaryModelFileName != null &&
        models.any((file) => file.name == _primaryModelFileName)) {
      return;
    }
    _primaryModelFileName = models.first.name;
  }

  String _suggestedModelName(List<PlatformFile> files) {
    final firstModel = modelUploadFiles(files).firstOrNull ?? files.first;
    return firstModel.name.replaceAll(RegExp(r'\.[^.]+$'), '');
  }

  void _syncPickMessages() {
    _pickError = _files.isEmpty ? null : validateSupportedUploadFiles(_files);
    _pickWarning = _pickError != null || _files.isEmpty
        ? null
        : (modelUploadFiles(_files).isEmpty
            ? 'Add at least one model part (STL, F3D, OBJ, GLB, etc.).'
            : null);
  }

  void _removeFile(PlatformFile file) {
    setState(() {
      _files = List.of(_files)..remove(file);
      if (_primaryModelFileName == file.name) {
        _primaryModelFileName = null;
        _ensurePrimaryModelSelected();
      }
      _syncPickMessages();
    });
  }

  Future<void> _upload() async {
    final fileError = validateUploadFiles(_files);
    if (fileError != null || _nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            fileError ?? 'Enter a model name',
          ),
        ),
      );
      return;
    }

    setState(() {
      _uploading = true;
      _progress = 0;
      _status = 'Creating model...';
      _pickError = null;
    });

    try {
      final keywords = _keywordsController.text
          .split(',')
          .map((k) => k.trim())
          .where((k) => k.isNotEmpty)
          .toList();

      final asset = await appDeps.client.asset.createAsset(
        _nameController.text.trim(),
        _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        _categoryId,
        keywords,
      );

      await _uploadService.uploadFiles(
        assetId: asset.id!,
        files: _files,
        primaryModelFileName: _primaryModelFileName,
        onProgress: (completed, total, fileName, fileProgress) {
          setState(() {
            _status = 'Uploading $fileName (${completed + 1}/$total)';
            _progress = (completed + fileProgress) / total;
          });
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Uploaded ${_files.length} file(s) to ${asset.name}',
            ),
          ),
        );
        context.go('/assets/${asset.id}');
      }
    } catch (e, stackTrace) {
      debugPrint('Upload failed: $e\n$stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Upload failed: $e'),
            duration: const Duration(seconds: 8),
          ),
        );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Model')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Add all parts of a model (e.g. clock face, hands, numbers) plus '
            'support files like PDFs or notes. Everything is stored under one '
            'model name.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            enabled: !_uploading,
            decoration: const InputDecoration(
              labelText: 'Model name *',
              hintText: 'e.g. Clock',
            ),
          ),
          const SizedBox(height: 16),
          FilePickZone(
            enabled: !_uploading,
            dragging: _dragging,
            fileCount: _files.length,
            onFilesPicked: (files) {
              setState(() {
                _pickError = null;
                _pickWarning = null;
              });
              _applyPickedFiles(files);
            },
            onDragActiveChanged: (active) =>
                setState(() => _dragging = active),
            onPickError: (message) => setState(() => _pickError = message),
          ),
          if (_pickError != null) ...[
            const SizedBox(height: 12),
            Text(
              _pickError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (_pickWarning != null) ...[
            const SizedBox(height: 12),
            Text(
              _pickWarning!,
              style: TextStyle(color: Theme.of(context).colorScheme.tertiary),
            ),
          ],
          if (_files.isNotEmpty) ...[
            const SizedBox(height: 16),
            UploadFileList(
              files: _files,
              primaryModelFileName: _primaryModelFileName,
              enabled: !_uploading,
              onPrimaryChanged: (name) =>
                  setState(() => _primaryModelFileName = name),
              onRemove: _removeFile,
            ),
          ],
          const SizedBox(height: 8),
          Text(
            'Model parts: STL, 3MF, OBJ, FBX, GLTF, GLB, STEP, F3D, FCStd, BLEND, SCAD\n'
            'Support files: PDF, TXT, MD, CSV, images, ZIP',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _descriptionController,
            enabled: !_uploading,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 3,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _keywordsController,
            enabled: !_uploading,
            decoration: const InputDecoration(
              labelText: 'Keywords',
              hintText: 'comma, separated, tags',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int?>(
            initialValue: _categoryId,
            decoration: const InputDecoration(labelText: 'Category'),
            items: [
              const DropdownMenuItem(value: null, child: Text('None')),
              for (final cat in _categories)
                DropdownMenuItem(value: cat.id, child: Text(cat.name)),
            ],
            onChanged: _uploading ? null : (v) => setState(() => _categoryId = v),
          ),
          const SizedBox(height: 24),
          if (_uploading) ...[
            LinearProgressIndicator(value: _progress > 0 ? _progress : null),
            if (_status != null) ...[
              const SizedBox(height: 8),
              Text(_status!),
            ],
          ] else
            FilledButton.icon(
              onPressed: _upload,
              icon: const Icon(Icons.upload),
              label: Text(
                _files.isEmpty
                    ? 'Upload model'
                    : 'Upload ${_files.length} file(s)',
              ),
            ),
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
