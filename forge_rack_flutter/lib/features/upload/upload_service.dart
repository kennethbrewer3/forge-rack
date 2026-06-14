import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:forge_rack_client/forge_rack_client.dart';

import '../../app/dependency_registration.dart';
import 'upload_bytes_io.dart'
    if (dart.library.html) 'upload_bytes_web.dart'
    if (dart.library.js_interop) 'upload_bytes_web.dart';

class UploadService {
  static const chunkSize = 1024 * 1024;

  Future<AssetFile> uploadFile({
    required int assetId,
    required PlatformFile file,
    void Function(double progress)? onProgress,
  }) async {
    final client = appDeps.client;
    final bytes = await readPlatformFileBytes(file);
    final totalSize = bytes.length;

    final session = await client.file.startUpload(
      assetId,
      file.name,
      totalSize,
    );

    var offset = 0;
    var chunkIndex = 0;

    while (offset < bytes.length) {
      final end = (offset + chunkSize).clamp(0, bytes.length);
      final chunkBytes = Uint8List.sublistView(bytes, offset, end);
      final chunk = ByteData.sublistView(chunkBytes);
      await client.file.uploadChunk(session.id!, chunkIndex, chunk);
      offset = end;
      chunkIndex++;
      onProgress?.call(offset / bytes.length);
    }

    return client.file.completeUpload(session.id!);
  }

  Future<void> uploadFiles({
    required int assetId,
    required List<PlatformFile> files,
    String? primaryModelFileName,
    void Function(int completed, int total, String fileName, double fileProgress)?
        onProgress,
  }) async {
    final ordered = sortUploadFilesForUpload(files, primaryModelFileName);
    int? uploadedPrimaryId;

    for (var i = 0; i < ordered.length; i++) {
      final file = ordered[i];
      final result = await uploadFile(
        assetId: assetId,
        file: file,
        onProgress: (progress) =>
            onProgress?.call(i, ordered.length, file.name, progress),
      );
      if (file.name == primaryModelFileName) {
        uploadedPrimaryId = result.id;
      }
    }

    if (uploadedPrimaryId != null) {
      await appDeps.client.file.setPrimaryFile(assetId, uploadedPrimaryId);
    }
  }
}

const modelUploadExtensions = {
  'stl', '3mf', 'obj', 'fbx', 'gltf', 'glb', 'step',
  'f3d', 'fcstd', 'blend', 'scad',
};

const supportUploadExtensions = {
  'pdf', 'txt', 'md', 'csv', 'log', 'rtf', 'jpg', 'jpeg', 'png', 'webp', 'zip',
};

const supportedUploadExtensions = {
  ...modelUploadExtensions,
  ...supportUploadExtensions,
};

String fileBaseName(String fileName) {
  final normalized = fileName.replaceAll('\\', '/');
  return normalized.split('/').last;
}

String? fileExtension(String fileName) {
  final baseName = fileBaseName(fileName);
  final dot = baseName.lastIndexOf('.');
  if (dot <= 0 || dot == baseName.length - 1) return null;
  return baseName.substring(dot + 1).toLowerCase();
}

bool isIgnoredUploadFile(String fileName) {
  final baseName = fileBaseName(fileName);
  if (baseName == '.DS_Store' || baseName == 'Thumbs.db') return true;
  if (baseName.startsWith('._')) return true;
  return false;
}

List<PlatformFile> filterUploadCandidates(List<PlatformFile> files) {
  return files.where((file) => !isIgnoredUploadFile(file.name)).toList();
}

bool isModelUploadFile(String fileName) {
  final ext = fileExtension(fileName);
  return ext != null && modelUploadExtensions.contains(ext);
}

bool isSupportUploadFile(String fileName) {
  final ext = fileExtension(fileName);
  return ext != null && supportUploadExtensions.contains(ext);
}

bool isSupportedUploadFile(String fileName) {
  final ext = fileExtension(fileName);
  return ext != null && supportedUploadExtensions.contains(ext);
}

List<PlatformFile> mergeUploadFiles(
  List<PlatformFile> existing,
  List<PlatformFile> incoming,
) {
  final names = existing.map((f) => f.name).toSet();
  return [
    ...existing,
    ...incoming.where((file) => !names.contains(file.name)),
  ];
}

List<PlatformFile> modelUploadFiles(List<PlatformFile> files) {
  return files.where((file) => isModelUploadFile(file.name)).toList();
}

List<PlatformFile> supportUploadFiles(List<PlatformFile> files) {
  return files.where((file) => !isModelUploadFile(file.name)).toList();
}

List<PlatformFile> sortUploadFilesForUpload(
  List<PlatformFile> files,
  String? primaryModelFileName,
) {
  if (primaryModelFileName == null) return files;
  final primary =
      files.where((file) => file.name == primaryModelFileName).toList();
  final rest =
      files.where((file) => file.name != primaryModelFileName).toList();
  return [...primary, ...rest];
}

class UploadSelectionResult {
  const UploadSelectionResult({
    required this.files,
    this.error,
    this.warning,
  });

  final List<PlatformFile> files;
  final String? error;
  final String? warning;
}

UploadSelectionResult applyUploadSelection(
  List<PlatformFile> existing,
  List<PlatformFile> incoming,
) {
  final candidates = filterUploadCandidates(incoming);
  if (candidates.isEmpty) {
    return UploadSelectionResult(
      files: existing,
      error: incoming.isEmpty ? null : 'No supported files selected.',
    );
  }

  final accepted = <PlatformFile>[];
  final rejected = <String>[];
  for (final file in candidates) {
    if (isSupportedUploadFile(file.name)) {
      accepted.add(file);
    } else {
      rejected.add(file.name);
    }
  }

  if (accepted.isEmpty) {
    return UploadSelectionResult(
      files: existing,
      error: rejected.length == 1
          ? 'Unsupported file type: ${rejected.first}'
          : 'Unsupported file types: ${rejected.join(', ')}',
    );
  }

  final merged = mergeUploadFiles(existing, accepted);
  final skipped = rejected.isEmpty
      ? null
      : 'Skipped unsupported file(s): ${rejected.join(', ')}';
  if (!merged.any((file) => isModelUploadFile(file.name))) {
    return UploadSelectionResult(
      files: merged,
      warning: skipped == null
          ? 'Add at least one model part (STL, F3D, OBJ, GLB, etc.).'
          : '$skipped Add at least one model part to upload.',
    );
  }

  return UploadSelectionResult(
    files: merged,
    warning: skipped,
  );
}

String? validateUploadFiles(List<PlatformFile> files) {
  if (files.isEmpty) return 'Select at least one file.';
  if (!files.any((file) => isModelUploadFile(file.name))) {
    return 'Include at least one model part (STL, F3D, OBJ, GLB, etc.).';
  }
  return validateSupportedUploadFiles(files);
}

String? validateAdditionalUploadFiles(List<PlatformFile> files) {
  if (files.isEmpty) return 'Select at least one file.';
  return validateSupportedUploadFiles(files);
}

String? validateSupportedUploadFiles(List<PlatformFile> files) {
  for (final file in files) {
    if (!isSupportedUploadFile(file.name)) {
      return 'Unsupported file type: ${file.name}';
    }
  }
  return null;
}

String uploadFileRoleLabel(String fileName) {
  if (isModelUploadFile(fileName)) return 'Model part';
  return 'Support file';
}
