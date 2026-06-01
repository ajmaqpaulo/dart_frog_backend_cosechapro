import 'dart:io';

import 'package:backend/repositories/producer_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final producerId = int.tryParse(id);
  if (producerId == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'ID inválido'},
    );
  }

  if (context.request.method == HttpMethod.get) return _getOne(context, producerId);
  if (context.request.method == HttpMethod.put) return _update(context, producerId);
  if (context.request.method == HttpMethod.delete) return _delete(context, producerId);
  return Response(statusCode: HttpStatus.methodNotAllowed);
}

Response _getOne(RequestContext context, int id) {
  final repo = context.read<ProducerRepository>();
  final producer = repo.findById(id);
  if (producer == null) {
    return Response.json(
      statusCode: HttpStatus.notFound,
      body: {'error': 'Productor no encontrado'},
    );
  }
  return Response.json(body: producer);
}

Future<Response> _update(RequestContext context, int id) async {
  final repo = context.read<ProducerRepository>();
  final body = await context.request.json() as Map<String, dynamic>;
  final updated = repo.update(id, body);
  if (updated == null) {
    return Response.json(
      statusCode: HttpStatus.notFound,
      body: {'error': 'Productor no encontrado'},
    );
  }
  return Response.json(body: updated);
}

Response _delete(RequestContext context, int id) {
  final repo = context.read<ProducerRepository>();
  final deleted = repo.delete(id);
  if (!deleted) {
    return Response.json(
      statusCode: HttpStatus.notFound,
      body: {'error': 'Productor no encontrado'},
    );
  }
  return Response(statusCode: HttpStatus.noContent);
}
