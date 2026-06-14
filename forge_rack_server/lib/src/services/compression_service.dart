import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/file_storage_service.dart';
import '../utils/constants.dart';

class CompressionService {
  CompressionService({required FileStorageService storage}) : _storage = storage;

  final FileStorageService _storage;

  Future<void> compressAsset(Session session, int assetId) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }
    if (asset.archiveStatus == ArchiveStatus.compressed) {
      return;
    }

    await Asset.db.updateRow(
      session,
      asset.copyWith(archiveStatus: ArchiveStatus.compressing),
    );

    try {
      await _storage.ensureAssetDirectories(assetId);
      final originalsDir = Directory(_storage.originalsPath(assetId));
      if (!await originalsDir.exists()) {
        await originalsDir.create(recursive: true);
      }

      final archiveName = _storage.archiveFileName(assetId);
      final archiveRelativePath = 'archives/$archiveName';
      final archiveAbsolutePath = _storage.absolutePath(assetId, archiveRelativePath);

      final encoder = ZipFileEncoder();
      encoder.create(archiveAbsolutePath);
      await for (final entity in originalsDir.list(recursive: true)) {
        if (entity is File) {
          final relative = entity.path.substring(originalsDir.path.length + 1);
      await encoder.addFile(entity, 'originals/$relative');
        }
      }
      encoder.closeSync();

      final archiveSize = await File(archiveAbsolutePath).length();

      await AssetFile.db.deleteWhere(
        session,
        where: (t) =>
            t.assetId.equals(assetId) &
            t.fileRole.inSet({FileRole.model, FileRole.support, FileRole.texture, FileRole.image, FileRole.pdf, FileRole.other}),
      );

      await AssetFile.db.insertRow(
        session,
        AssetFile(
          assetId: assetId,
          fileName: archiveName,
          originalFileName: archiveName,
          relativePath: archiveRelativePath,
          fileExtension: 'zip',
          mimeType: 'application/zip',
          fileSizeBytes: archiveSize,
          fileRole: FileRole.archive,
          createdAt: DateTime.now(),
        ),
      );

      if (await originalsDir.exists()) {
        await originalsDir.delete(recursive: true);
      }

      final updated = await Asset.db.findById(session, assetId);
      if (updated != null) {
        await Asset.db.updateRow(
          session,
          updated.copyWith(
            archiveStatus: ArchiveStatus.compressed,
            previewStatus: PreviewStatus.archived,
            updatedAt: DateTime.now(),
          ),
        );
      }
    } catch (e) {
      final updated = await Asset.db.findById(session, assetId);
      if (updated != null) {
        await Asset.db.updateRow(
          session,
          updated.copyWith(archiveStatus: ArchiveStatus.failed),
        );
      }
      rethrow;
    }
  }

  Future<void> restoreAsset(Session session, int assetId) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }
    if (asset.archiveStatus != ArchiveStatus.compressed) {
      return;
    }

    await Asset.db.updateRow(
      session,
      asset.copyWith(archiveStatus: ArchiveStatus.restoring),
    );

    try {
      final archiveFile = await AssetFile.db.findFirstRow(
        session,
        where: (t) =>
            t.assetId.equals(assetId) & t.fileRole.equals(FileRole.archive),
      );
      if (archiveFile == null) {
        throw Exception('Archive file not found');
      }

      final archivePath = _storage.absolutePath(assetId, archiveFile.relativePath);
      await _storage.ensureAssetDirectories(assetId);

      final bytes = await File(archivePath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      for (final file in archive) {
        if (file.isFile) {
          final outputPath = _storage.absolutePath(assetId, file.name);
          final outputFile = File(outputPath);
          await outputFile.parent.create(recursive: true);
          await outputFile.writeAsBytes(file.content as List<int>);
        }
      }

      await AssetFile.db.deleteWhere(
        session,
        where: (t) => t.id.equals(archiveFile.id!),
      );

      final originalsDir = Directory(_storage.originalsPath(assetId));
      if (await originalsDir.exists()) {
        await for (final entity in originalsDir.list()) {
          if (entity is File) {
            final fileName = entity.uri.pathSegments.last;
            final relativePath = _storage.relativeOriginalPath(fileName);
            final stat = await entity.stat();
            await AssetFile.db.insertRow(
              session,
              AssetFile(
                assetId: assetId,
                fileName: fileName,
                originalFileName: fileName,
                relativePath: relativePath,
                fileExtension: fileName.split('.').last.toLowerCase(),
                fileSizeBytes: stat.size,
                fileRole: SupportedExtensions.roleForExtension(
                  fileName.split('.').last,
                ),
                createdAt: DateTime.now(),
              ),
            );
          }
        }
      }

      final updated = await Asset.db.findById(session, assetId);
      if (updated != null) {
        await Asset.db.updateRow(
          session,
          updated.copyWith(
            archiveStatus: ArchiveStatus.none,
            previewStatus: PreviewStatus.queued,
            updatedAt: DateTime.now(),
          ),
        );
      }
    } catch (e) {
      final updated = await Asset.db.findById(session, assetId);
      if (updated != null) {
        await Asset.db.updateRow(
          session,
          updated.copyWith(archiveStatus: ArchiveStatus.failed),
        );
      }
      rethrow;
    }
  }
}
