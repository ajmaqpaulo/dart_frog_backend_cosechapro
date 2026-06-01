import 'dart:io';

import 'package:backend/repositories/advance_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context, String id) {
  if (context.request.method != HttpMethod.get) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  final producerId = int.tryParse(id);
  if (producerId == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'ID inválido'},
    );
  }
  final repo = context.read<AdvanceRepository>();
  final status = context.request.uri.queryParameters['status'];
  return Response.json(body: repo.findAll(producerId: producerId, status: status));
}
