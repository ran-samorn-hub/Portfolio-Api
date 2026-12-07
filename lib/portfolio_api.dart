import 'package:shelf/shelf.dart';

import 'src/routes.dart';
import 'src/store.dart';

export 'src/routes.dart' show portfolioToJson;
export 'src/store.dart';

const _corsHeaders = {
  'access-control-allow-origin': '*',
  'access-control-allow-methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'access-control-allow-headers': 'content-type',
};

Handler createHandler({PortfolioStore? store}) {
  return const Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(_cors)
      .addHandler(buildRouter(store ?? PortfolioStore()).call);
}

Middleware _cors = (Handler inner) {
  return (Request request) async {
    if (request.method == 'OPTIONS') {
      return Response.ok('', headers: _corsHeaders);
    }
    return (await inner(request)).change(headers: _corsHeaders);
  };
};
