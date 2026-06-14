import 'package:desktop_drop/desktop_drop_web.dart';
import 'package:file_picker/_internal/file_picker_web.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

/// Ensures web plugins are initialized before use.
///
/// WASM web builds may not invoke the generated plugin registrant before the app
/// uses plugins, which causes [LateInitializationError] errors.
void registerForgeRackWebPlugins() {
  FilePickerWeb.registerWith(webPluginRegistrar);
  DesktopDropWeb.registerWith(webPluginRegistrar);
  webPluginRegistrar.registerMessageHandler();
}
