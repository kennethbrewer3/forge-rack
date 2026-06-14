import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_services.dart';
import '../utils/constants.dart';

class FileEndpoint extends Endpoint {
  static const chunkSize = 1024 * 1024;

  Future<UploadSession> startUpload(
    Session session,
    int assetId,
    String fileName,
    int totalSizeBytes,
  ) async {
    final asset = await Asset.db.findById(session, assetId);
    if (asset == null) {
      throw Exception('Asset not found');
    }

    final safeName = AppServices.instance.storage.sanitizeFileName(fileName);
    final extension = safeName.split('.').last.toLowerCase();
    if (!SupportedExtensions.isAllowed(extension)) {
      throw Exception('Unsupported file extension: $extension');
    }

    final maxUploadMb =
        int.tryParse(Platform.environment['MAX_UPLOAD_SIZE_MB'] ?? '512') ?? 512;
    if (totalSizeBytes > maxUploadMb * 1024 * 1024) {
      throw Exception('File exceeds maximum upload size of ${maxUploadMb}MB');
    }

    final uploadSession = await UploadSession.db.insertRow(
      session,
      UploadSession(
        assetId: assetId,
        fileName: safeName,
        totalSizeBytes: totalSizeBytes,
        uploadedBytes: 0,
        tempPath: '',
        status: UploadStatus.active,
        createdAt: DateTime.now(),
      ),
    );

    final tempPath = await AppServices.instance.storage.createTempUploadPath(
      uploadSession.id!,
      safeName,
    );

    return UploadSession.db.updateRow(
      session,
      uploadSession.copyWith(tempPath: tempPath),
    );
  }

  Future<bool> uploadChunk(
    Session session,
    int uploadSessionId,
    int chunkIndex,
    ByteData chunk,
  ) async {
    final uploadSession =
        await UploadSession.db.findById(session, uploadSessionId);
    if (uploadSession == null) {
      throw Exception('Upload session not found');
    }
    if (uploadSession.status != UploadStatus.active) {
      throw Exception('Upload session is not active');
    }

    final file = File(uploadSession.tempPath);
    if (!await file.parent.exists()) {
      await file.parent.create(recursive: true);
    }
    if (!await file.exists()) {
      await file.create(recursive: true);
    }

    final raf = await file.open(mode: FileMode.writeOnlyAppend);
    try {
      final bytes = chunk.buffer.asUint8List(
        chunk.offsetInBytes,
        chunk.lengthInBytes,
      );
      await raf.writeFrom(bytes);
    } finally {
      await raf.close();
    }

    final uploadedBytes = await file.length();
    await UploadSession.db.updateRow(
      session,
      uploadSession.copyWith(uploadedBytes: uploadedBytes),
    );

    return uploadedBytes >= uploadSession.totalSizeBytes;
  }

  Future<AssetFile> completeUpload(
    Session session,
    int uploadSessionId,
  ) async {
    final uploadSession =
        await UploadSession.db.findById(session, uploadSessionId);
    if (uploadSession == null) {
      throw Exception('Upload session not found');
    }

    final tempFile = File(uploadSession.tempPath);
    if (!await tempFile.exists()) {
      throw Exception('Upload file not found');
    }

    final bytes = await tempFile.readAsBytes();
    if (bytes.length != uploadSession.totalSizeBytes) {
      throw Exception('Upload incomplete');
    }

    final assetId = uploadSession.assetId;
    final extension = uploadSession.fileName.split('.').last.toLowerCase();
    final relativePath = AppServices.instance.storage.relativeOriginalPath(
      uploadSession.fileName,
    );

    await AppServices.instance.storage.writeFile(assetId, relativePath, bytes);
    await tempFile.delete();

    final checksum = AppServices.instance.storage.computeSha256(bytes);
    final assetFile = await AssetFile.db.insertRow(
      session,
      AssetFile(
        assetId: assetId,
        fileName: uploadSession.fileName,
        originalFileName: uploadSession.fileName,
        relativePath: relativePath,
        fileExtension: extension,
        mimeType: _mimeTypeForExtension(extension),
        fileSizeBytes: bytes.length,
        checksumSha256: checksum,
        fileRole: SupportedExtensions.roleForExtension(extension),
        createdAt: DateTime.now(),
      ),
    );

    final asset = await Asset.db.findById(session, assetId);
    final isModelFile = assetFile.fileRole == FileRole.model;
    if (asset != null && asset.primaryFileId == null && isModelFile) {
      await Asset.db.updateRow(
        session,
        asset.copyWith(
          primaryFileId: assetFile.id,
          previewStatus: PreviewStatus.queued,
          updatedAt: DateTime.now(),
        ),
      );
    } else if (asset != null && isModelFile && asset.previewStatus == PreviewStatus.none) {
      await Asset.db.updateRow(
        session,
        asset.copyWith(
          previewStatus: PreviewStatus.queued,
          updatedAt: DateTime.now(),
        ),
      );
    }

    await AppServices.instance.assetService.recalculateTotalSize(
      session,
      assetId,
    );

    await UploadSession.db.updateRow(
      session,
      uploadSession.copyWith(
        status: UploadStatus.completed,
        completedAt: DateTime.now(),
      ),
    );

    if (isModelFile) {
      await AppServices.instance.backgroundJobService.enqueue(
        session,
        jobType: JobType.generatePreview,
        assetId: assetId,
        priority: 5,
      );
    }

    return assetFile;
  }

  Future<Asset> setPrimaryFile(
    Session session,
    int assetId,
    int fileId,
  ) async {
    return AppServices.instance.assetService.setPrimaryFile(
      session,
      assetId: assetId,
      fileId: fileId,
    );
  }

  Future<List<AssetFile>> listFiles(Session session, int assetId) async {
    return AssetFile.db.find(
      session,
      where: (t) => t.assetId.equals(assetId),
      orderBy: (t) => t.createdAt,
    );
  }

  String? _mimeTypeForExtension(String extension) {
    switch (extension.toLowerCase()) {
      case 'stl':
        return 'model/stl';
      case '3mf':
        return 'model/3mf';
      case 'glb':
        return 'model/gltf-binary';
      case 'gltf':
        return 'model/gltf+json';
      case 'obj':
        return 'model/obj';
      case 'f3d':
        return 'application/vnd.autodesk.fusion360';
      case 'fcstd':
        return 'application/x-freecad';
      case 'blend':
        return 'application/x-blender';
      case 'scad':
        return 'application/x-openscad';
      case 'pdf':
        return 'application/pdf';
      case 'png':
        return 'image/png';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'webp':
        return 'image/webp';
      case 'zip':
        return 'application/zip';
      case 'txt':
      case 'log':
        return 'text/plain';
      case 'md':
        return 'text/markdown';
      case 'csv':
        return 'text/csv';
      case 'rtf':
        return 'application/rtf';
      default:
        return 'application/octet-stream';
    }
  }
}
