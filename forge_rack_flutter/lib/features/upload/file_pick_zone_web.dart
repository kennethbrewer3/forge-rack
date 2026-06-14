import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

/// Web file pick zone using a body-level file input and window drag handlers.
///
/// Avoids HtmlElementView (blocked by Flutter's web glass pane) and the
/// file_picker / desktop_drop plugins (unreliable on WASM web).
class FilePickZone extends StatefulWidget {
  const FilePickZone({
    super.key,
    required this.enabled,
    required this.dragging,
    required this.fileCount,
    required this.onFilesPicked,
    required this.onDragActiveChanged,
    required this.onPickError,
  });

  final bool enabled;
  final bool dragging;
  final int fileCount;
  final ValueChanged<List<PlatformFile>> onFilesPicked;
  final ValueChanged<bool> onDragActiveChanged;
  final ValueChanged<String> onPickError;

  @override
  State<FilePickZone> createState() => _FilePickZoneState();
}

class _FilePickZoneState extends State<FilePickZone> {
  static const _inputContainerId = 'forge-rack-file-inputs';

  web.Element? _inputContainer;
  JSFunction? _previousDragOver;
  JSFunction? _previousDrop;
  JSFunction? _previousDragEnd;

  var _dragActive = false;

  @override
  void initState() {
    super.initState();
    _inputContainer = _ensureInputContainer();
    _installWindowDropHandlers();
  }

  @override
  void dispose() {
    _restoreWindowDropHandlers();
    super.dispose();
  }

  web.Element _ensureInputContainer() {
    final existing = web.document.getElementById(_inputContainerId);
    if (existing != null) return existing;

    final container = web.document.createElement('flt-forge-rack-file-inputs')
      ..id = _inputContainerId;
    web.document.body?.append(container);
    return container;
  }

  void _installWindowDropHandlers() {
    _previousDragOver = web.window.ondragover;
    _previousDrop = web.window.ondrop;
    _previousDragEnd = web.window.ondragend;

    web.window.ondragover = ((web.DragEvent event) {
      event.preventDefault();
      event.dataTransfer?.dropEffect = 'copy';
      _setDragActive(widget.enabled);
    }).toJS;

    web.window.ondrop = ((web.DragEvent event) {
      event.preventDefault();
      event.stopPropagation();
      _setDragActive(false);

      if (!widget.enabled) return;
      final files = event.dataTransfer?.files;
      if (files == null || files.length == 0) return;
      unawaited(_filesFromFileList(files));
    }).toJS;

    web.window.ondragend = ((web.DragEvent event) {
      event.preventDefault();
      _setDragActive(false);
    }).toJS;
  }

  void _restoreWindowDropHandlers() {
    web.window.ondragover = _previousDragOver;
    web.window.ondrop = _previousDrop;
    web.window.ondragend = _previousDragEnd;
  }

  void _setDragActive(bool active) {
    if (_dragActive == active) return;
    _dragActive = active;
    widget.onDragActiveChanged(active);
  }

  void _openFilePicker() {
    if (!widget.enabled) return;

    final container = _inputContainer ?? _ensureInputContainer();
    final input = web.HTMLInputElement()
      ..type = 'file'
      ..multiple = true
      ..style.display = 'none';

    void handleChange(web.Event _) {
      final files = input.files;
      if (files != null && files.length > 0) {
        unawaited(_filesFromFileList(files));
      }
      input.remove();
    }

    input.addEventListener('change', handleChange.toJS);
    container.append(input);
    input.click();
  }

  Future<void> _filesFromFileList(web.FileList files) async {
    try {
      final platformFiles = <PlatformFile>[];
      for (var i = 0; i < files.length; i++) {
        final file = files.item(i);
        if (file == null) continue;
        platformFiles.add(await _fileToPlatformFile(file));
      }
      if (platformFiles.isNotEmpty) {
        widget.onFilesPicked(platformFiles);
      }
    } catch (e, stackTrace) {
      debugPrint('Web file pick error: $e\n$stackTrace');
      widget.onPickError('Could not read selected files: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: widget.dragging
          ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
          : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.enabled ? _openFilePicker : null,
            child: _FilePickZoneBody(
              dragging: widget.dragging,
              fileCount: widget.fileCount,
            ),
          ),
          if (widget.enabled)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OutlinedButton.icon(
                onPressed: _openFilePicker,
                icon: const Icon(Icons.folder_open),
                label: const Text('Browse files'),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilePickZoneBody extends StatelessWidget {
  const _FilePickZoneBody({
    required this.dragging,
    required this.fileCount,
  });

  final bool dragging;
  final int fileCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            dragging
                ? Icons.file_download_outlined
                : Icons.cloud_upload_outlined,
            size: 48,
          ),
          const SizedBox(height: 8),
          Text(
            fileCount == 0
                ? 'Tap to browse, or drag files here'
                : '$fileCount file(s) selected',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

Future<PlatformFile> _fileToPlatformFile(web.File file) async {
  final reader = web.FileReader();
  final completer = Completer<Uint8List>();

  reader.onLoadEnd.listen((_) {
    final buffer = (reader.result as JSArrayBuffer?)?.toDart;
    if (buffer == null) {
      completer.completeError(StateError('Could not read "${file.name}".'));
      return;
    }
    completer.complete(buffer.asUint8List());
  });

  reader.addEventListener(
    'error',
    ((web.Event _) {
      completer.completeError(StateError('Could not read "${file.name}".'));
    }).toJS,
  );

  reader.readAsArrayBuffer(file);
  final bytes = await completer.future;

  return PlatformFile(
    name: file.name,
    size: bytes.length,
    bytes: bytes,
  );
}
