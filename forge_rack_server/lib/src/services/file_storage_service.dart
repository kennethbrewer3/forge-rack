import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
/// Manages filesystem storage for assets.
class FileStorageService {
  FileStorageService({required String rootPath}) : _rootPath = rootPath;

  final String _rootPath;

  String get rootPath => _rootPath;

  String assetDirectoryName(int assetId) => 'asset_${assetId.toString().padLeft(6, '0')}';

  String assetPath(int assetId) => p.join(_rootPath, assetDirectoryName(assetId));

  String originalsPath(int assetId) => p.join(assetPath(assetId), 'originals');

  String previewsPath(int assetId) => p.join(assetPath(assetId), 'previews');

  String thumbnailsPath(int assetId) => p.join(assetPath(assetId), 'thumbnails');

  String archivesPath(int assetId) => p.join(assetPath(assetId), 'archives');

  String metadataPath(int assetId) => p.join(assetPath(assetId), 'metadata.json');

  String tempUploadsPath() => p.join(_rootPath, '_uploads');

  Future<void> ensureAssetDirectories(int assetId) async {
    for (final dir in [
      originalsPath(assetId),
      previewsPath(assetId),
      thumbnailsPath(assetId),
      archivesPath(assetId),
    ]) {
      await Directory(dir).create(recursive: true);
    }
  }

  Future<void> deleteAssetDirectory(int assetId) async {
    final dir = Directory(assetPath(assetId));
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }

  String sanitizeFileName(String fileName) {
    final baseName = p.basename(fileName);
    if (baseName.contains('..') ||
        baseName.contains('/') ||
        baseName.contains('\\') ||
        baseName.contains('\x00')) {
      throw ArgumentError('Invalid file name: $fileName');
    }
    return baseName;
  }

  String relativeOriginalPath(String fileName) =>
      p.join('originals', sanitizeFileName(fileName));

  String relativePreviewPath(String fileName) =>
      p.join('previews', sanitizeFileName(fileName));

  String relativeThumbnailPath(String fileName) =>
      p.join('thumbnails', sanitizeFileName(fileName));

  String absolutePath(int assetId, String relativePath) {
    final normalized = p.normalize(relativePath);
    if (normalized.startsWith('..') || p.isAbsolute(normalized)) {
      throw ArgumentError('Invalid relative path: $relativePath');
    }
    return p.join(assetPath(assetId), normalized);
  }

  Future<String> writeFile(
    int assetId,
    String relativePath,
    Uint8List bytes,
  ) async {
    final path = absolutePath(assetId, relativePath);
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
    return relativePath;
  }

  Future<Uint8List?> readFile(int assetId, String relativePath) async {
    final path = absolutePath(assetId, relativePath);
    final file = File(path);
    if (!await file.exists()) return null;
    return file.readAsBytes();
  }

  Future<bool> fileExists(int assetId, String relativePath) async {
    return File(absolutePath(assetId, relativePath)).exists();
  }

  Future<int> fileSize(int assetId, String relativePath) async {
    return File(absolutePath(assetId, relativePath)).length();
  }

  String computeSha256(Uint8List bytes) {
    return sha256.convert(bytes).toString();
  }

  Future<Map<String, dynamic>> readMetadata(int assetId) async {
    final file = File(metadataPath(assetId));
    if (!await file.exists()) return {};
    final content = await file.readAsString();
    return jsonDecode(content) as Map<String, dynamic>;
  }

  Future<void> writeMetadata(int assetId, Map<String, dynamic> metadata) async {
    await ensureAssetDirectories(assetId);
    final file = File(metadataPath(assetId));
    await file.writeAsString(jsonEncode(metadata));
  }

  String archiveFileName(int assetId) =>
      '${assetDirectoryName(assetId)}.zip';

  Future<String> createTempUploadPath(int sessionId, String fileName) async {
    final dir = Directory(tempUploadsPath());
    await dir.create(recursive: true);
    return p.join(tempUploadsPath(), '${sessionId}_$fileName.part');
  }
}
