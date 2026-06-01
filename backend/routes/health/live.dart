import 'package:dart_frog/dart_frog.dart';

/// Liveness probe: contesta 200 si el proceso responde. NO toca dependencias
/// — un proceso "vivo pero no listo" debe seguir respondiendo aqui para que
/// K8s no lo reinicie mientras la DB se recupera.
Response onRequest(RequestContext context) {
  return Response.json(body: {'status': 'ok'});
}
