import 'dart:io';

import 'package:backend/repositories/liquidation_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) return _list(context);
  if (context.request.method == HttpMethod.post) return _create(context);
  return Response(statusCode: HttpStatus.methodNotAllowed);
}

Response _list(RequestContext context) {
  final repo = context.read<LiquidationRepository>();
  final producerIdStr = context.request.uri.queryParameters['producerId'];
  final producerId = int.tryParse(producerIdStr ?? '');
  return Response.json(body: repo.findAll(producerId: producerId));
}

Future<Response> _create(RequestContext context) async {
  final repo = context.read<LiquidationRepository>();
  final body = await context.request.json() as Map<String, dynamic>;

  if (body['producerId'] == null || body['netAmountGtq'] == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'producerId y netAmountGtq son requeridos'},
    );
  }

  final created = repo.create(body);
  return Response.json(statusCode: HttpStatus.created, body: created);
}
