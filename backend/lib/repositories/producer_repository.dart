import 'package:sqlite3/sqlite3.dart';

class ProducerRepository {
  ProducerRepository(this._db);

  final Database _db;

  List<Map<String, dynamic>> findAll({String? status}) {
    final query = StringBuffer('SELECT p.*, COUNT(f.id) as farm_count FROM producers p '
        'LEFT JOIN farms f ON f.producer_id = p.id ');

    final args = <Object?>[];
    if (status != null) {
      query.write('WHERE p.status = ? ');
      args.add(status);
    }
    query.write('GROUP BY p.id ORDER BY p.full_name ASC');

    return _db.select(query.toString(), args).map(_rowToMap).toList();
  }

  Map<String, dynamic>? findById(int id) {
    final rows = _db.select(
      'SELECT p.*, COUNT(f.id) as farm_count FROM producers p '
      'LEFT JOIN farms f ON f.producer_id = p.id '
      'WHERE p.id = ? '
      'GROUP BY p.id',
      [id],
    );
    if (rows.isEmpty) return null;
    return _rowToMap(rows.first);
  }

  Map<String, dynamic> create(Map<String, dynamic> data) {
    final stmt = _db.prepare('''
      INSERT INTO producers (full_name, dpi, requires_kyc, phone, community, status, joined_at)
      VALUES (?, ?, ?, ?, ?, ?, datetime('now'))
    ''');
    stmt
      ..execute([
        data['fullName'],
        data['dpi'],
        if (data['requiresKyc'] == true) 1 else 0,
        data['phone'],
        data['community'],
        data['status'] ?? 'activo',
      ])
      ..dispose();

    final id = _db.lastInsertRowId;
    return findById(id)!;
  }

  Map<String, dynamic>? update(int id, Map<String, dynamic> data) {
    if (findById(id) == null) return null;

    _db
        .prepare('''
          UPDATE producers
          SET full_name = ?, dpi = ?, requires_kyc = ?, phone = ?, community = ?, status = ?
          WHERE id = ?
        ''')
      ..execute([
        data['fullName'],
        data['dpi'],
        if (data['requiresKyc'] == true) 1 else 0,
        data['phone'],
        data['community'],
        data['status'],
        id,
      ])
      ..dispose();
    return findById(id);
  }

  bool delete(int id) {
    _db.prepare('DELETE FROM producers WHERE id = ?')
      ..execute([id])
      ..dispose();
    return _db.updatedRows > 0;
  }

  Map<String, dynamic> _rowToMap(Row row) {
    return {
      'id': row['id'],
      'fullName': row['full_name'],
      'dpi': row['dpi'],
      'requiresKyc': row['requires_kyc'] == 1,
      'phone': row['phone'],
      'community': row['community'],
      'status': row['status'],
      'joinedAt': row['joined_at'],
      'farmCount': row['farm_count'] ?? 0,
    };
  }
}
