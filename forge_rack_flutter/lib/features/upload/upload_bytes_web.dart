import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

Future<Uint8List> readPlatformFileBytes(PlatformFile file) async {
  final bytes = file.bytes;
  if (bytes == null) {
    throw StateError(
      'Could not read "${file.name}" in the browser. '
      'Try a smaller file (under 50 MB) or use Chrome/Firefox.',
    );
  }
  return bytes;
}
