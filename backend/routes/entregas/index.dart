import 'dart:io';

import 'package:backend/repositories/delivery_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) return _list(context);
  if (context.request.method == HttpMethod.post) return _create(context);
  return Response(statusCode: HttpStatus.methodNotAllowed);
}

Response _list(RequestContext context) {
  final repo = context.read<DeliveryRepository>();
  final producerIdStr = context.request.uri.queryParameters['producerId'];
  final producerId = int.tryParse(producerIdStr ?? '');
  final deliveries = repo.findAll(producerId: producerId);
  return Response.json(body: deliveries);
}

Future<Response> _create(RequestContext context) async {
  final repo = context.read<DeliveryRepository>();
  final body = await context.request.json() as Map<String, dynamic>;

  if (body['localId'] == null || body['producerId'] == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'localId y producerId son requeridos'},
    );
  }

  final created = repo.upsertByLocalId(body);
  return Response.json(statusCode: HttpStatus.created, body: created);
}
