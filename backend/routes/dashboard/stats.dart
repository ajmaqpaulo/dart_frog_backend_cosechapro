import 'dart:io';

import 'package:backend/repositories/dashboard_repository.dart';
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  if (context.request.method != HttpMethod.get) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  final repo = context.read<DashboardRepository>();
  return Response.json(body: {
    'stats': repo.getStats(),
    'last7Days': repo.getLast7DaysHarvest(),
  });
}
