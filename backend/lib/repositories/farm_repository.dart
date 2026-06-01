import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

class FarmRepository {
  FarmRepository(this._db);

  final Database _db;

  // Todas las fincas con datos del productor + kg total del ciclo actual.
  // Para el mapa: cada finca es un marcador.
  List<Map<String, dynamic>> findAllWithStats() {
    final rows = _db.select('''
      SELECT
        f.id, f.name, f.latitude, f.longitude, f.hectares, f.altitude_meters,
        f.varieties, f.region, f.producer_id,
        p.full_name as producer_name, p.status as producer_status,
        COALESCE((
          SELECT SUM(CAST(d.weight_kg AS REAL))
          FROM deliveries d
          WHERE d.farm_id = f.id
            AND d.captured_at >= datetime('now', '-90 days')
        ), 0) as kg_last_90_days
      FROM farms f
      JOIN producers p ON p.id = f.producer_id
      ORDER BY f.name
    ''');

    return rows.map((r) {
      final varietiesJson = r['varieties'] as String? ?? '[]';
      return {
        'id': r['id'],
        'name': r['name'],
        'latitude': (r['latitude'] as num).toDouble(),
        'longitude': (r['longitude'] as num).toDouble(),
        'hectares': (r['hectares'] as num).toDouble(),
        'altitudeMeters': r['altitude_meters'],
        'varieties': (jsonDecode(varietiesJson) as List).cast<String>(),
        'region': r['region'],
        'producerId': r['producer_id'],
        'producerName': r['producer_name'],
        'producerStatus': r['producer_status'],
        'kgLast90Days': (r['kg_last_90_days'] as num).toDouble(),
      };
    }).toList();
  }
}
