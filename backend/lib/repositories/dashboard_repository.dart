import 'package:sqlite3/sqlite3.dart';

class DashboardRepository {
  DashboardRepository(this._db);

  final Database _db;

  // KPIs principales del dashboard.
  Map<String, dynamic> getStats() {
    final today = DateTime.now().toUtc().toIso8601String().substring(0, 10);

    final kgToday = _db.select(
      'SELECT COALESCE(SUM(CAST(weight_kg AS REAL)), 0) as kg '
      'FROM deliveries WHERE substr(captured_at, 1, 10) = ?',
      [today],
    ).first['kg'] as num;

    final activeProducers = _db.select(
      "SELECT COUNT(*) as n FROM producers WHERE status = 'activo'",
    ).first['n'] as int;

    final pendingLiquidations = _db.select(
      "SELECT COUNT(*) as n FROM liquidations WHERE status IN ('draft','issued')",
    ).first['n'] as int;

    final missingDpi = _db.select(
      'SELECT COUNT(*) as n FROM producers WHERE requires_kyc = 1',
    ).first['n'] as int;

    return {
      'kgToday': kgToday.toDouble(),
      'activeProducers': activeProducers,
      'pendingLiquidations': pendingLiquidations,
      'missingDpi': missingDpi,
    };
  }

  // Suma de kilos por día en los últimos 7 días (para el chart).
  List<Map<String, dynamic>> getLast7DaysHarvest() {
    final rows = _db.select(
      'SELECT substr(captured_at, 1, 10) as date, '
      'COALESCE(SUM(CAST(weight_kg AS REAL)), 0) as kg '
      "FROM deliveries WHERE captured_at >= datetime('now', '-7 days') "
      'GROUP BY substr(captured_at, 1, 10) '
      'ORDER BY date ASC',
    );
    return rows.map((r) => {'date': r['date'], 'kg': (r['kg'] as num).toDouble()}).toList();
  }
}
