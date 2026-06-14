import 'dart:io';
import 'dart:typed_data';

import 'package:forge_rack_client/forge_rack_client.dart';

/// End-to-end upload smoke test against a running local server.
Future<void> main() async {
  const apiUrl = 'http://localhost:8080/';
  const chunkSize = 1024 * 1024;

  final client = Client(apiUrl);
  print('Connected to $apiUrl');

  final category = await client.category.createCategory('Test Models', null);
  print('Created category: ${category.name} (id=${category.id})');

  final asset = await client.asset.createAsset(
    'Test Cube',
    'Upload smoke test asset',
    category.id,
    ['test', 'cube', 'smoke'],
  );
  print('Created asset: ${asset.name} (id=${asset.id})');

  final stlPath = 'test_data/cube.stl';
  final bytes = await File(stlPath).readAsBytes();
  print('Uploading $stlPath (${bytes.length} bytes)...');

  final session = await client.file.startUpload(
    asset.id!,
    'cube.stl',
    bytes.length,
  );

  var offset = 0;
  var chunkIndex = 0;
  while (offset < bytes.length) {
    final end = (offset + chunkSize).clamp(0, bytes.length);
    final chunk = ByteData.sublistView(Uint8List.sublistView(bytes, offset, end));
    await client.file.uploadChunk(session.id!, chunkIndex, chunk);
    offset = end;
    chunkIndex++;
  }

  final file = await client.file.completeUpload(session.id!);
  print('Upload complete: ${file.fileName} (${file.fileSizeBytes} bytes)');

  print('Waiting for preview/thumbnail background jobs...');
  await Future<void>.delayed(const Duration(seconds: 8));

  final detail = await client.asset.getAsset(asset.id!);
  print('Asset detail:');
  print('  previewStatus: ${detail.previewStatus}');
  print('  archiveStatus: ${detail.archiveStatus}');
  print('  files: ${detail.files.length}');
  for (final f in detail.files) {
    print('    - ${f.fileName} (${f.fileRole}, ${f.fileSizeBytes} B)');
  }

  final search = await client.asset.searchAssets('cube', 0, 10, null, null);
  print('Search "cube": ${search.totalCount} result(s)');
  for (final item in search.items) {
    print('  - ${item.name} [${item.previewStatus}]');
  }

  final stats = await client.dashboard.getStats();
  print('Dashboard: ${stats.totalAssets} assets, ${stats.totalStorageBytes} bytes stored');

  print('');
  print('Success! Open the app:');
  print('  Flutter:  cd forge_rack_flutter && flutter run -d chrome');
  print('  Web app:  http://localhost:8082/app/');
  print('  Asset:    http://localhost:8082/app/#/assets/${asset.id}');
}
