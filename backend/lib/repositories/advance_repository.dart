import 'package:sqlite3/sqlite3.dart';

class AdvanceRepository {
  AdvanceRepository(this._db);

  final Database _db;

  List<Map<String, dynamic>> findAll({int? producerId, String? status}) {
    final query = StringBuffer('SELECT * FROM advances ');
    final args = <Object?>[];
    final clauses = <String>[];
    if (producerId != null) {
      clauses.add('producer_id = ?');
      args.add(producerId);
    }
    if (status != null) {
      clauses.add('status = ?');
      args.add(status);
    }
    if (clauses.isNotEmpty) {
      query.write('WHERE ${clauses.join(' AND ')} ');
    }
    query.write('ORDER BY given_at DESC');
    return _db.select(query.toString(), args).map(_rowToMap).toList();
  }

  Map<String, dynamic> _rowToMap(Row row) {
    return {
      'id': row['id'],
      'producerId': row['producer_id'],
      'amountGtq': row['amount_gtq'],
      'givenAt': row['given_at'],
      'reason': row['reason'],
      'liquidationId': row['liquidation_id'],
      'status': row['status'],
    };
  }
}
