import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(body: {
    'app': 'CosechaPro API',
    'version': '0.2.0',
    'status': 'ok',
    'endpoints': [
      'GET /productores',
      'POST /productores',
      'GET /productores/:id',
      'PUT /productores/:id',
      'DELETE /productores/:id',
      'GET /productores/:id/entregas',
      'GET /productores/:id/anticipos',
      'GET /entregas',
      'POST /entregas',
      'GET /liquidaciones',
      'POST /liquidaciones',
      'GET /dashboard/stats',
      'POST /auth/login',
    ],
  });
}
