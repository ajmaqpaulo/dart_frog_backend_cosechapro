import 'package:backend/observability/metrics.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:prometheus_client/format.dart';

/// Endpoint Prometheus. Scrape cada 15s desde Prometheus / Grafana Agent /
/// VictoriaMetrics. La rate-limit y auth queda fuera para no romper la
/// convencion estandar — protegelo via reverse proxy en produccion.
Future<Response> onRequest(RequestContext context) async {
  final body = StringBuffer();
  final samples =
      await MetricsRegistry.instance.registry.collectMetricFamilySamples();
  for (final metric in samples) {
    write004(body, [metric]);
  }
  return Response(
    body: body.toString(),
    headers: {
      'Content-Type': 'text/plain; version=0.0.4; charset=utf-8',
    },
  );
}
