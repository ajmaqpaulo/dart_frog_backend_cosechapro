import 'package:sqlite3/sqlite3.dart';

/// Resultado de los checks de readiness. `degraded` significa que el proceso
/// vive pero alguna dependencia esta caida -> el orquestador (K8s, Compose)
/// debe sacar el pod del balanceador hasta recuperar.
class ReadinessSnapshot {
  ReadinessSnapshot(this.status, this.checks);
  final String status; // 'ready' | 'degraded'
  final Map<String, String> checks;

  Map<String, Object?> toJson() => {'status': status, 'checks': checks};
}

class HealthService {
  HealthService(this._db);
  final Database _db;

  ReadinessSnapshot probe() {
    final checks = <String, String>{};
    var degraded = false;

    try {
      _db.select('SELECT 1');
      checks['sqlite'] = 'ok';
    } catch (err) {
      checks['sqlite'] = 'down: ${err.runtimeType}';
      degraded = true;
    }

    return ReadinessSnapshot(degraded ? 'degraded' : 'ready', checks);
  }
}
