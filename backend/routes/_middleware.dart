import 'package:backend/banner.dart';
import 'package:backend/correlation.dart';
import 'package:backend/db.dart';
import 'package:backend/domain_error.dart';
import 'package:backend/observability/health.dart';
import 'package:backend/observability/metrics.dart';
import 'package:backend/repositories/advance_repository.dart';
import 'package:backend/repositories/dashboard_repository.dart';
import 'package:backend/repositories/delivery_repository.dart';
import 'package:backend/repositories/farm_repository.dart';
import 'package:backend/repositories/liquidation_repository.dart';
import 'package:backend/repositories/producer_repository.dart';
import 'package:backend/seeds/demo_seeds.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:sqlite3/sqlite3.dart';

/// Boot guard: la inicializacion del backend ocurre una sola vez al arrancar
/// porque las `final` top-level se evaluan al primer acceso. Asi el banner
/// se imprime una vez, los seeds una vez, y los repos no se reconstruyen
/// por cada request.
final Database _db = (() {
  printBanner(
    '11 . cosechapro . Dart Frog . Flutter . Drift . end-to-end Dart',
  );
  final db = database;
  seedIfEmpty(db);
  return db;
}());

final _producerRepo = ProducerRepository(_db);
final _deliveryRepo = DeliveryRepository(_db);
final _liquidationRepo = LiquidationRepository(_db);
final _advanceRepo = AdvanceRepository(_db);
final _dashboardRepo = DashboardRepository(_db);
final _farmRepo = FarmRepository(_db);
final _health = HealthService(_db);

Handler middleware(Handler handler) {
  // El orden importa:
  //  - correlation primero  para que TODO downstream pueda leerlo
  //  - metrics                medir incluso requests que terminan en error
  //  - cors                   manejar OPTIONS antes del catch global
  //  - domainError            terminal: convierte excepciones a JSON estable
  //  - requestLogger          ultimo en la chain == primero en correr
  return handler
      .use(requestLogger())
      .use(domainErrorMiddleware())
      .use(_corsMiddleware())
      .use(metricsMiddleware())
      .use(correlationMiddleware())
      .use(provider<Database>((_) => _db))
      .use(provider<ProducerRepository>((_) => _producerRepo))
      .use(provider<DeliveryRepository>((_) => _deliveryRepo))
      .use(provider<LiquidationRepository>((_) => _liquidationRepo))
      .use(provider<AdvanceRepository>((_) => _advanceRepo))
      .use(provider<DashboardRepository>((_) => _dashboardRepo))
      .use(provider<FarmRepository>((_) => _farmRepo))
      .use(provider<HealthService>((_) => _health));
}

Middleware _corsMiddleware() {
  return (handler) {
    return (context) async {
      if (context.request.method == HttpMethod.options) {
        return Response(headers: _corsHeaders);
      }
      final response = await handler(context);
      return response.copyWith(
        headers: {...response.headers, ..._corsHeaders},
      );
    };
  };
}

const _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'Access-Control-Allow-Headers':
      'Content-Type, Authorization, X-Request-Id',
  'Access-Control-Expose-Headers': 'X-Request-Id',
};
