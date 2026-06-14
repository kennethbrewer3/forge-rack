import 'package:intl/intl.dart';

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
}

String formatDate(DateTime date) {
  return DateFormat.yMMMd().add_jm().format(date.toLocal());
}

String previewStatusLabel(String status) {
  switch (status) {
    case 'ready':
      return 'Ready';
    case 'processing':
    case 'queued':
      return 'Generating';
    case 'failed':
      return 'Failed';
    case 'archived':
      return 'Archived';
    case 'unsupported':
      return 'Unsupported';
    default:
      return 'None';
  }
}

String archiveStatusLabel(String status) {
  switch (status) {
    case 'compressed':
      return 'Archived';
    case 'compressing':
    case 'queued':
      return 'Archiving';
    case 'restoring':
      return 'Restoring';
    case 'failed':
      return 'Archive failed';
    default:
      return 'Available';
  }
}
