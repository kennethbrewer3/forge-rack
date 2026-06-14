import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

Future<Uint8List> readPlatformFileBytes(PlatformFile file) async {
  if (file.bytes != null) {
    return file.bytes!;
  }
  final path = file.path;
  if (path == null) {
    throw StateError(
      'Could not read "${file.name}". Re-select the file and try again.',
    );
  }
  return File(path).readAsBytes();
}
