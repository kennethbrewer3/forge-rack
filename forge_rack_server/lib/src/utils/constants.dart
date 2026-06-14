/// Preview generation status values.
abstract final class PreviewStatus {
  static const none = 'none';
  static const queued = 'queued';
  static const processing = 'processing';
  static const ready = 'ready';
  static const failed = 'failed';
  static const unsupported = 'unsupported';
  static const archived = 'archived';
}

/// Archive/compression status values.
abstract final class ArchiveStatus {
  static const none = 'none';
  static const queued = 'queued';
  static const compressing = 'compressing';
  static const compressed = 'compressed';
  static const restoring = 'restoring';
  static const failed = 'failed';
}

/// Background job types.
abstract final class JobType {
  static const generatePreview = 'generatePreview';
  static const generateThumbnail = 'generateThumbnail';
  static const compressAsset = 'compressAsset';
  static const restoreAsset = 'restoreAsset';
  static const extractMetadata = 'extractMetadata';
}

/// Background job status values.
abstract final class JobStatus {
  static const queued = 'queued';
  static const processing = 'processing';
  static const completed = 'completed';
  static const failed = 'failed';
}

/// Upload session status values.
abstract final class UploadStatus {
  static const active = 'active';
  static const completed = 'completed';
  static const failed = 'failed';
}

/// Asset file role values.
abstract final class FileRole {
  static const model = 'model';
  static const support = 'support';
  static const texture = 'texture';
  static const image = 'image';
  static const pdf = 'pdf';
  static const preview = 'preview';
  static const thumbnail = 'thumbnail';
  static const archive = 'archive';
  static const other = 'other';
}

/// Supported file extensions.
abstract final class SupportedExtensions {
  static const modelExtensions = {
    'stl',
    '3mf',
    'obj',
    'fbx',
    'gltf',
    'glb',
    'step',
    'f3d',
    'fcstd',
    'blend',
    'scad',
  };

  static const imageExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  static const supportExtensions = {
    'txt',
    'md',
    'csv',
    'log',
    'rtf',
  };

  static const all = {
    ...modelExtensions,
    ...imageExtensions,
    ...supportExtensions,
    'pdf',
    'zip',
  };

  static bool isAllowed(String extension) {
    return all.contains(extension.toLowerCase());
  }

  static bool isModel(String extension) {
    return modelExtensions.contains(extension.toLowerCase());
  }

  static bool isImage(String extension) {
    return imageExtensions.contains(extension.toLowerCase());
  }

  static bool isSupport(String extension) {
    final ext = extension.toLowerCase();
    return supportExtensions.contains(ext) || ext == 'pdf';
  }

  static String roleForExtension(String extension) {
    final ext = extension.toLowerCase();
    if (isModel(ext)) return FileRole.model;
    if (isImage(ext)) return FileRole.image;
    if (ext == 'pdf') return FileRole.pdf;
    if (isSupport(ext)) return FileRole.support;
    if (ext == 'zip') return FileRole.archive;
    return FileRole.other;
  }
}
