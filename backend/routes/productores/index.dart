import 'dart:io';

import 'package:backend/repositories/producer_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) return _list(context);
  if (context.request.method == HttpMethod.post) return _create(context);
  return Response(statusCode: HttpStatus.methodNotAllowed);
}

Response _list(RequestContext context) {
  final repo = context.read<ProducerRepository>();
  final status = context.request.uri.queryParameters['status'];
  final producers = repo.findAll(status: status);
  return Response.json(body: producers);
}

Future<Response> _create(RequestContext context) async {
  final repo = context.read<ProducerRepository>();
  final body = await context.request.json() as Map<String, dynamic>;

  if (body['fullName'] == null || (body['fullName'] as String).trim().isEmpty) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'El nombre completo es requerido'},
    );
  }

  final created = repo.create(body);
  return Response.json(statusCode: HttpStatus.created, body: created);
}
