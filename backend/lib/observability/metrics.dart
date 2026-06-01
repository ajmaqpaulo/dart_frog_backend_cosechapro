import 'package:dart_frog/dart_frog.dart';
import 'package:prometheus_client/prometheus_client.dart';
import 'package:prometheus_client/runtime_metrics.dart' as runtime_metrics;

/// Registro singleton de Prometheus. Se expone via `/metrics` y los
/// instrumentos individuales se mutan desde el middleware HTTP.
class MetricsRegistry {
  MetricsRegistry._() {
    runtime_metrics.register(registry);
  }

  static final MetricsRegistry instance = MetricsRegistry._();

  final CollectorRegistry registry = CollectorRegistry();

  late final Counter httpRequests = Counter(
    name: 'cosechapro_http_requests_total',
    help: 'HTTP requests procesadas',
    labelNames: const ['method', 'route', 'status'],
  )..register(registry);

  late final Histogram httpDuration = Histogram(
    name: 'cosechapro_http_request_seconds',
    help: 'Duracion de request HTTP',
    labelNames: const ['method', 'route'],
    buckets: const [0.005, 0.01, 0.025, 0.05, 0.1, 0.25, 0.5, 1, 2, 5],
  )..register(registry);

  late final Counter wsConnections = Counter(
    name: 'cosechapro_ws_connections_total',
    help: 'Conexiones WebSocket abiertas (acumulado).',
  )..register(registry);

  late final Counter syncBatches = Counter(
    name: 'cosechapro_sync_batches_total',
    help: 'Batches de sync recibidos desde el basculista.',
  )..register(registry);
}

/// Middleware HTTP: incrementa el counter por (method, route, status) y
/// observa la duracion en el histograma. La ruta se simplifica para que la
/// cardinalidad no explote (e.g. `/productores/123` -> `/productores/:id`).
Middleware metricsMiddleware() {
  final metrics = MetricsRegistry.instance;
  return (handler) {
    return (context) async {
      final stopwatch = Stopwatch()..start();
      final method = context.request.method.value;
      final route = _normalizeRoute(context.request.uri.path);

      final response = await handler(context);

      stopwatch.stop();
      final seconds = stopwatch.elapsedMicroseconds / 1000000.0;
      metrics.httpRequests
          .labels([method, route, response.statusCode.toString()])
          .inc();
      metrics.httpDuration.labels([method, route]).observe(seconds);

      return response;
    };
  };
}

/// Sustituye numeros y UUIDs por placeholders para mantener cardinalidad baja.
String _normalizeRoute(String path) {
  if (path.isEmpty) return '/';
  final segments = path.split('/').map((segment) {
    if (segment.isEmpty) return segment;
    if (int.tryParse(segment) != null) return ':id';
    if (RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}').hasMatch(segment.toLowerCase())) {
      return ':uuid';
    }
    return segment;
  }).join('/');
  return segments;
}
