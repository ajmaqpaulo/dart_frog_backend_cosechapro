import 'package:sqlite3/sqlite3.dart';

class DeliveryRepository {
  DeliveryRepository(this._db);

  final Database _db;

  List<Map<String, dynamic>> findAll({int? producerId, int? limit}) {
    final query = StringBuffer('SELECT * FROM deliveries ');
    final args = <Object?>[];

    if (producerId != null) {
      query.write('WHERE producer_id = ? ');
      args.add(producerId);
    }
    query.write('ORDER BY captured_at DESC ');
    if (limit != null) {
      query.write('LIMIT ?');
      args.add(limit);
    }

    return _db.select(query.toString(), args).map(_rowToMap).toList();
  }

  Map<String, dynamic>? findById(int id) {
    final rows = _db.select('SELECT * FROM deliveries WHERE id = ?', [id]);
    if (rows.isEmpty) return null;
    return _rowToMap(rows.first);
  }

  // Idempotente por localId — si ya existe, devuelve el existente.
  Map<String, dynamic> upsertByLocalId(Map<String, dynamic> data) {
    final existing = _db.select(
      'SELECT id FROM deliveries WHERE local_id = ?',
      [data['localId']],
    );
    if (existing.isNotEmpty) {
      return findById(existing.first['id'] as int)!;
    }

    final stmt = _db.prepare('''
      INSERT INTO deliveries (local_id, producer_id, farm_id, basculista_id,
        weight_kg, humidity_percent, quality, variety_declared, captured_at,
        photo_local_path, ocr_raw_text)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ''');
    stmt
      ..execute([
        data['localId'],
        data['producerId'],
        data['farmId'],
        data['basculistaId'],
        data['weightKg'].toString(),
        data['humidityPercent'].toString(),
        data['quality'],
        data['varietyDeclared'],
        data['capturedAt'],
        data['photoLocalPath'],
        data['ocrRawText'],
      ])
      ..dispose();

    return findById(_db.lastInsertRowId)!;
  }

  Map<String, dynamic> _rowToMap(Row row) {
    return {
      'id': row['id'],
      'localId': row['local_id'],
      'producerId': row['producer_id'],
      'farmId': row['farm_id'],
      'basculistaId': row['basculista_id'],
      'weightKg': row['weight_kg'],
      'humidityPercent': row['humidity_percent'],
      'quality': row['quality'],
      'varietyDeclared': row['variety_declared'],
      'capturedAt': row['captured_at'],
      'photoLocalPath': row['photo_local_path'],
      'ocrRawText': row['ocr_raw_text'],
      'liquidationId': row['liquidation_id'],
      'createdAt': row['created_at'],
    };
  }
}
