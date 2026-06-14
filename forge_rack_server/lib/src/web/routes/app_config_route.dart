import 'package:serverpod/serverpod.dart';

class AppConfigWidget extends JsonWidget {
  final String apiUrl;
  final String webUrl;

  AppConfigWidget({
    required this.apiUrl,
    required this.webUrl,
  }) : super(object: {
          'apiUrl': apiUrl,
          'webUrl': webUrl,
        });
}

class AppConfigRoute extends WidgetRoute {
  AppConfigWidget widget;

  AppConfigRoute({
    required final ServerConfig apiConfig,
    required final ServerConfig webConfig,
  }) : widget = AppConfigWidget(
          apiUrl: apiConfig.publicUri.toString(),
          webUrl: webConfig.publicUri.toString(),
        );

  @override
  Future<WebWidget> build(Session session, Request request) async {
    return widget;
  }
}

extension on ServerConfig {
  Uri get publicUri => Uri(
        scheme: publicScheme,
        host: publicHost,
        port: publicPort,
      );
}
