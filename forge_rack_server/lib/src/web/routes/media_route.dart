import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../services/app_services.dart';

/// Serves asset files (thumbnails, previews, originals) over HTTP.
class MediaRoute extends Route {
  MediaRoute() : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final path = request.url.path;
    final match = RegExp(r'^/media/assets/(\d+)/files/(\d+)$').firstMatch(path);
    if (match == null) {
      return Response.notFound();
    }

    final assetId = int.parse(match.group(1)!);
    final fileId = int.parse(match.group(2)!);

    final assetFile = await AssetFile.db.findById(session, fileId);
    if (assetFile == null || assetFile.assetId != assetId) {
      return Response.notFound();
    }

    final bytes = await AppServices.instance.storage.readFile(
      assetId,
      assetFile.relativePath,
    );
    if (bytes == null) {
      return Response.notFound();
    }

    return Response.ok(
      body: Body.fromData(
        bytes,
        mimeType: _mimeTypeForFile(assetFile),
      ),
      headers: Headers.fromMap({
        'Cache-Control': ['public, max-age=3600'],
      }),
    );
  }

  MimeType _mimeTypeForFile(AssetFile file) {
    if (file.mimeType != null) {
      return MimeType.parse(file.mimeType!);
    }
    switch (file.fileExtension.toLowerCase()) {
      case 'webp':
        return const MimeType('image', 'webp');
      case 'png':
        return const MimeType('image', 'png');
      case 'jpg':
      case 'jpeg':
        return const MimeType('image', 'jpeg');
      case 'glb':
        return const MimeType('model', 'gltf-binary');
      case 'pdf':
        return MimeType.pdf;
      default:
        return MimeType.octetStream;
    }
  }
}
