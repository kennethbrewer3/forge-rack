import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

/// On-demand 3D preview viewer. Only one instance should be active at a time.
class ModelPreviewViewer extends StatelessWidget {
  const ModelPreviewViewer({super.key, required this.modelUrl});

  final String modelUrl;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.linux) {
      return const _Fallback(
        message: '3D preview is not supported on this platform.',
      );
    }

    return ModelViewer(
      key: ValueKey(modelUrl),
      src: modelUrl,
      alt: '3D model preview',
      ar: false,
      autoRotate: true,
      cameraControls: true,
      loading: Loading.eager,
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.view_in_ar_outlined, size: 64),
          const SizedBox(height: 12),
          Text(message),
        ],
      ),
    );
  }
}
