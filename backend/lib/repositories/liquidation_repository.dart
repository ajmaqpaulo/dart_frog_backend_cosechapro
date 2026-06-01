import 'package:sqlite3/sqlite3.dart';

class LiquidationRepository {
  LiquidationRepository(this._db);

  final Database _db;

  List<Map<String, dynamic>> findAll({int? producerId}) {
    final query = StringBuffer('SELECT * FROM liquidations ');
    final args = <Object?>[];
    if (producerId != null) {
      query.write('WHERE producer_id = ? ');
      args.add(producerId);
    }
    query.write('ORDER BY generated_at DESC');
    return _db.select(query.toString(), args).map(_rowToMap).toList();
  }

  Map<String, dynamic>? findById(int id) {
    final rows = _db.select('SELECT * FROM liquidations WHERE id = ?', [id]);
    if (rows.isEmpty) return null;
    return _rowToMap(rows.first);
  }

  // Crea liquidación y marca las entregas y anticipos consumidos.
  Map<String, dynamic> create(Map<String, dynamic> data) {
    final tx = _db;
    tx.execute('BEGIN TRANSACTION');
    try {
      tx.prepare('''
        INSERT INTO liquidations (
          producer_id, period_start, period_end,
          base_price_usd_per_quintal, exchange_rate_usd_gtq,
          total_weight_kg, quality_factor_avg, humidity_factor_avg,
          gross_amount_gtq, advances_deducted_gtq, net_amount_gtq,
          status, generated_by_user_id, pdf_path
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''')
        ..execute([
          data['producerId'],
          data['periodStart'],
          data['periodEnd'],
          data['basePriceUsdPerQuintal'].toString(),
          data['exchangeRateUsdGtq'].toString(),
          data['totalWeightKg'].toString(),
          data['qualityFactorAvg'].toString(),
          data['humidityFactorAvg'].toString(),
          data['grossAmountGtq'].toString(),
          data['advancesDeductedGtq'].toString(),
          data['netAmountGtq'].toString(),
          data['status'] ?? 'issued',
          data['generatedByUserId'] ?? 1,
          data['pdfPath'],
        ])
        ..dispose();

      final id = tx.lastInsertRowId;

      // Marcar entregas como liquidadas
      final deliveryIds = (data['deliveryIds'] as List?)?.cast<int>() ?? const <int>[];
      if (deliveryIds.isNotEmpty) {
        final placeholders = List.filled(deliveryIds.length, '?').join(',');
        tx.execute(
          'UPDATE deliveries SET liquidation_id = ? WHERE id IN ($placeholders)',
          [id, ...deliveryIds],
        );
      }

      // Marcar anticipos como descontados
      final advanceIds = (data['advanceIds'] as List?)?.cast<int>() ?? const <int>[];
      if (advanceIds.isNotEmpty) {
        final placeholders = List.filled(advanceIds.length, '?').join(',');
        tx.execute(
          "UPDATE advances SET liquidation_id = ?, status = 'deducted' WHERE id IN ($placeholders)",
          [id, ...advanceIds],
        );
      }

      tx.execute('COMMIT');
      return findById(id)!;
    } catch (_) {
      tx.execute('ROLLBACK');
      rethrow;
    }
  }

  Map<String, dynamic> _rowToMap(Row row) {
    return {
      'id': row['id'],
      'producerId': row['producer_id'],
      'periodStart': row['period_start'],
      'periodEnd': row['period_end'],
      'basePriceUsdPerQuintal': row['base_price_usd_per_quintal'],
      'exchangeRateUsdGtq': row['exchange_rate_usd_gtq'],
      'totalWeightKg': row['total_weight_kg'],
      'qualityFactorAvg': row['quality_factor_avg'],
      'humidityFactorAvg': row['humidity_factor_avg'],
      'grossAmountGtq': row['gross_amount_gtq'],
      'advancesDeductedGtq': row['advances_deducted_gtq'],
      'netAmountGtq': row['net_amount_gtq'],
      'status': row['status'],
      'generatedAt': row['generated_at'],
      'generatedByUserId': row['generated_by_user_id'],
      'pdfPath': row['pdf_path'],
    };
  }
}
