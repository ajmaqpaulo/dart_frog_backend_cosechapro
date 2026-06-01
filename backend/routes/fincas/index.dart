import 'dart:io';

import 'package:backend/repositories/farm_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  if (context.request.method != HttpMethod.get) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  final repo = context.read<FarmRepository>();
  return Response.json(body: repo.findAllWithStats());
}
