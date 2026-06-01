import 'dart:io';

import 'package:backend/observability/health.dart';
import 'package:dart_frog/dart_frog.dart';

/// Readiness probe: 200 si todas las dependencias responden, 503 si alguna
/// esta degradada. El balanceador debe sacar el pod del rotation en 503.
Response onRequest(RequestContext context) {
  final health = context.read<HealthService>();
  final snapshot = health.probe();
  return Response.json(
    statusCode:
        snapshot.status == 'ready' ? HttpStatus.ok : HttpStatus.serviceUnavailable,
    body: snapshot.toJson(),
  );
}
