import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/file_storage_service.dart';
import '../utils/constants.dart';

class PreviewGenerationService {
  PreviewGenerationService({required FileStorageService storage})
      : _storage = storage;

  final FileStorageService _storage;

  /// Generates placeholder thumbnails and copies GLB previews when possible.
  Future<void> processAsset(Session session, int assetId) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) return;

    await Asset.db.updateRow(
      session,
      asset.copyWith(previewStatus: PreviewStatus.processing),
    );

    try {
      final files = await AssetFile.db.find(
        session,
        where: (t) => t.assetId.equals(assetId),
      );

      final modelFiles = files.where((f) => f.fileRole == FileRole.model);
      final imageFiles = files.where((f) => f.fileRole == FileRole.image);

      AssetFile? previewSource;
      for (final file in modelFiles) {
        if (file.fileExtension.toLowerCase() == 'glb') {
          previewSource = file;
          break;
        }
      }
      previewSource ??= modelFiles.isNotEmpty ? modelFiles.first : null;

      var preview = await AssetPreview.db.findFirstRow(
        session,
        where: (t) => t.assetId.equals(assetId),
      );
      preview ??= await AssetPreview.db.insertRow(
        session,
        AssetPreview(assetId: assetId),
      );

      if (previewSource != null &&
          previewSource.fileExtension.toLowerCase() == 'glb') {
        final bytes = await _storage.readFile(assetId, previewSource.relativePath);
        if (bytes != null) {
          final previewPath = _storage.relativePreviewPath('preview.glb');
          await _storage.writeFile(assetId, previewPath, bytes);

          var previewFile = await AssetFile.db.findFirstRow(
            session,
            where: (t) =>
                t.assetId.equals(assetId) & t.fileRole.equals(FileRole.preview),
          );
          previewFile ??= await AssetFile.db.insertRow(
            session,
            AssetFile(
              assetId: assetId,
              fileName: 'preview.glb',
              originalFileName: previewSource.originalFileName,
              relativePath: previewPath,
              fileExtension: 'glb',
              mimeType: 'model/gltf-binary',
              fileSizeBytes: bytes.length,
              fileRole: FileRole.preview,
              createdAt: DateTime.now(),
            ),
          );
          preview = preview.copyWith(previewFileId: previewFile.id);
        }
      }

      AssetFile? thumbnailSource = imageFiles.isNotEmpty ? imageFiles.first : null;
      thumbnailSource ??= previewSource;

      if (thumbnailSource != null &&
          SupportedExtensions.isImage(thumbnailSource.fileExtension)) {
        final bytes =
            await _storage.readFile(assetId, thumbnailSource.relativePath);
        if (bytes != null) {
          preview = await _generateImageThumbnails(
            session,
            assetId,
            preview,
            bytes,
            thumbnailSource.fileExtension,
          );
        }
      } else {
        preview = await _generatePlaceholderThumbnails(session, assetId, preview);
      }

      final status = previewSource == null && modelFiles.isEmpty
          ? PreviewStatus.unsupported
          : PreviewStatus.ready;

      await AssetPreview.db.updateRow(
        session,
        preview.copyWith(
          generatedAt: DateTime.now(),
          errorMessage: null,
        ),
      );

      final updatedAsset = await Asset.db.findById(session, assetId);
      if (updatedAsset != null) {
        await Asset.db.updateRow(
          session,
          updatedAsset.copyWith(
            previewStatus: status,
            updatedAt: DateTime.now(),
          ),
        );
      }
    } catch (e, stackTrace) {
      session.log('Preview generation failed for asset $assetId: $e\n$stackTrace');
      final updatedAsset = await Asset.db.findById(session, assetId);
      if (updatedAsset != null) {
        await Asset.db.updateRow(
          session,
          updatedAsset.copyWith(
            previewStatus: PreviewStatus.failed,
            updatedAt: DateTime.now(),
          ),
        );
      }

      var preview = await AssetPreview.db.findFirstRow(
        session,
        where: (t) => t.assetId.equals(assetId),
      );
      if (preview != null) {
        await AssetPreview.db.updateRow(
          session,
          preview.copyWith(errorMessage: e.toString()),
        );
      }
      rethrow;
    }
  }

  Future<AssetPreview> _generateImageThumbnails(
    Session session,
    int assetId,
    AssetPreview preview,
    Uint8List bytes,
    String extension,
  ) async {
    final ext = extension.toLowerCase() == 'jpg' ? 'webp' : extension.toLowerCase();
    final sizes = {
      'thumb_small.webp': 'small',
      'thumb_medium.webp': 'medium',
      'thumb_large.webp': 'large',
    };

    int? smallId;
    int? mediumId;
    int? largeId;

    for (final entry in sizes.entries) {
      final relativePath = _storage.relativeThumbnailPath(entry.key);
      await _storage.writeFile(assetId, relativePath, bytes);

      final thumbFile = await AssetFile.db.insertRow(
        session,
        AssetFile(
          assetId: assetId,
          fileName: entry.key,
          originalFileName: entry.key,
          relativePath: relativePath,
          fileExtension: ext,
          mimeType: 'image/$ext',
          fileSizeBytes: bytes.length,
          fileRole: FileRole.thumbnail,
          createdAt: DateTime.now(),
        ),
      );

      switch (entry.value) {
        case 'small':
          smallId = thumbFile.id;
        case 'medium':
          mediumId = thumbFile.id;
        case 'large':
          largeId = thumbFile.id;
      }
    }

    return preview.copyWith(
      smallThumbnailFileId: smallId,
      mediumThumbnailFileId: mediumId,
      largeThumbnailFileId: largeId,
    );
  }

  Future<AssetPreview> _generatePlaceholderThumbnails(
    Session session,
    int assetId,
    AssetPreview preview,
  ) async {
    // Minimal 1x1 WEBP placeholder (lossy, gray pixel).
    const placeholderBytes = [
      0x52, 0x49, 0x46, 0x46, 0x24, 0x00, 0x00, 0x00, 0x57, 0x45, 0x42, 0x50,
      0x56, 0x50, 0x38, 0x20, 0x18, 0x00, 0x00, 0x00, 0x30, 0x01, 0x00, 0x9d,
      0x01, 0x2a, 0x01, 0x00, 0x01, 0x00, 0x02, 0x00, 0x34, 0x25, 0xa4, 0x00,
      0x03, 0x70, 0x00, 0xfe, 0xfb, 0xfd, 0x50, 0x00,
    ];

    final bytes = Uint8List.fromList(placeholderBytes);
    final sizes = {
      'thumb_small.webp': 'small',
      'thumb_medium.webp': 'medium',
      'thumb_large.webp': 'large',
    };

    int? smallId;
    int? mediumId;
    int? largeId;

    for (final entry in sizes.entries) {
      final relativePath = _storage.relativeThumbnailPath(entry.key);
      await _storage.writeFile(assetId, relativePath, bytes);

      final thumbFile = await AssetFile.db.insertRow(
        session,
        AssetFile(
          assetId: assetId,
          fileName: entry.key,
          originalFileName: entry.key,
          relativePath: relativePath,
          fileExtension: 'webp',
          mimeType: 'image/webp',
          fileSizeBytes: bytes.length,
          fileRole: FileRole.thumbnail,
          createdAt: DateTime.now(),
        ),
      );

      switch (entry.value) {
        case 'small':
          smallId = thumbFile.id;
        case 'medium':
          mediumId = thumbFile.id;
        case 'large':
          largeId = thumbFile.id;
      }
    }

    return preview.copyWith(
      smallThumbnailFileId: smallId,
      mediumThumbnailFileId: mediumId,
      largeThumbnailFileId: largeId,
    );
  }
}
