import 'dart:io';

import 'package:portfolio_api/portfolio_api.dart';
import 'package:shelf/shelf_io.dart';

Future<void> main() async {
  final ip = InternetAddress.anyIPv4;
  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = await serve(createHandler(), ip, port);
  print('Server listening on port ${server.port}');
}
