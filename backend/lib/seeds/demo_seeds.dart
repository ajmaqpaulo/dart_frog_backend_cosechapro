import 'package:sqlite3/sqlite3.dart';

// Ejecutar solo si las tablas están vacías.
void seedIfEmpty(Database db) {
  final count = db.select('SELECT COUNT(*) as n FROM producers').first['n'] as int;
  if (count > 0) return;

  _seedUsers(db);
  _seedProducers(db);
  _seedFarms(db);
  _seedDeliveries(db);
  _seedAdvances(db);
}

void _seedUsers(Database db) {
  // Las credenciales (email/password) se validan en routes/auth/login.dart contra
  // un map hardcoded. La tabla users solo se usa para resolver el userId del JWT.
  final stmt = db.prepare('''
    INSERT INTO users (full_name, email, role) VALUES (?, ?, ?)
  ''');
  stmt
    ..execute(['Carlos Mendoza López', 'gerente@cosecha.gt', 'gerente'])
    ..execute(['Pedro Ajú Tziboy', 'basculista@cosecha.gt', 'basculista'])
    ..execute(['María Cux Ixcoy', 'productor@cosecha.gt', 'productor'])
    ..dispose();
}

void _seedProducers(Database db) {
  final now = DateTime.now().toUtc().toIso8601String();
  final stmt = db.prepare('''
    INSERT INTO producers (full_name, dpi, requires_kyc, phone, community, status, joined_at)
    VALUES (?, ?, ?, ?, ?, ?, ?)
  ''');

  // DPIs generados con algoritmo módulo 11 de BUSINESS_RULES §5.
  // Formato: 8 dígitos correlativo + 1 dígito verificador + 2 municipio + 2 departamento.
  // Departamentos: 03=Sacatepéquez (Antigua), 12=San Marcos, 13=Huehuetenango, 16=Alta Verapaz (Cobán).
  final producers = [
    // (fullName, dpi, requiresKyc, phone, community, status)
    ['Don Aurelio Cux Mateo', '2834567870113', 0, '+502 5512 3344', 'Aldea San José, Huehuetenango', 'activo'],
    ['Doña Modesta Tziboy Pérez', null, 1, '+502 4421 8890', 'Aldea Concepción Chiquirichapa, San Marcos', 'activo'],
    ['Manuel Pérez Ixcoy', '1523456710213', 0, '+502 3302 1122', 'Aldea San Sebastián, Huehuetenango', 'activo'],
    ['Rosa Chávez de León', '0812345620303', 0, '+502 4499 0011', 'Finca El Progreso, Antigua Guatemala', 'activo'],
    ['Don Esteban Ajú Xocoy', '3945678970416', 0, null, 'Aldea Xe Aj, Cobán', 'enDeuda'],
    ['Lucía Ajanel Cux', '2234567800512', 0, '+502 5633 7788', 'Aldea San Pablo, San Marcos', 'activo'],
    ['Don Tomás Tzul Ixcoy', null, 1, '+502 4411 5566', 'Comunidad La Unión, Huehuetenango', 'activo'],
    ['Bernarda Quiché Ajú', '1634567980612', 0, '+502 3388 9900', 'Aldea El Mirador, San Marcos', 'inactivo'],
  ];

  for (final p in producers) {
    stmt.execute([p[0], p[1], p[2], p[3], p[4], p[5], now]);
  }
  stmt.dispose();
}

void _seedFarms(Database db) {
  final stmt = db.prepare('''
    INSERT INTO farms (producer_id, name, latitude, longitude, hectares, altitude_meters, varieties, region)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
  ''');

  final farms = [
    // (producerId, name, lat, lon, hectares, altitude, varieties, region)
    [1, 'Finca La Esperanza', 15.3194, -91.4745, 3.5, 1680, '["bourbon","caturra"]', 'huehuetenango'],
    [1, 'Finca El Mirador', 15.2890, -91.5001, 1.8, 1520, '["typica"]', 'huehuetenango'],
    [2, 'Finca San Marcos Alta', 14.9666, -91.7966, 2.2, 1420, '["caturra","catimor"]', 'sanMarcos'],
    [3, 'Parcela Santa Cruz', 15.3100, -91.4600, 4.0, 1750, '["bourbon","pache"]', 'huehuetenango'],
    [4, 'Finca Antigua Premium', 14.5586, -90.7295, 5.5, 1560, '["bourbon","catuai"]', 'antigua'],
    [5, 'Finca Cobán Norte', 15.4697, -90.3778, 2.8, 1380, '["catimor","marsellesa"]', 'coban'],
    [6, 'Parcela El Quetzal', 14.9800, -91.8100, 1.5, 1490, '["caturra"]', 'sanMarcos'],
    [7, 'Finca La Providencia', 15.2700, -91.5200, 3.0, 1600, '["bourbon","typica"]', 'huehuetenango'],
    [8, 'Finca Mirador Acatenango', 14.4900, -90.9300, 4.2, 1820, '["bourbon"]', 'acatenango'],
  ];

  for (final f in farms) {
    stmt.execute(f);
  }
  stmt.dispose();
}

void _seedDeliveries(Database db) {
  final stmt = db.prepare('''
    INSERT INTO deliveries (local_id, producer_id, farm_id, basculista_id,
      weight_kg, humidity_percent, quality, variety_declared, captured_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
  ''');

  final now = DateTime.now().toUtc();

  final deliveries = [
    // producerId 1 — Aurelio Cux, finca 1
    ['local-001', 1, 1, 2, '68.50', '11.5', 'shb', 'bourbon', now.subtract(const Duration(days: 5)).toIso8601String()],
    ['local-002', 1, 1, 2, '72.00', '12.0', 'shb', 'bourbon', now.subtract(const Duration(days: 12)).toIso8601String()],
    ['local-003', 1, 2, 2, '45.75', '13.5', 'hb', 'typica', now.subtract(const Duration(days: 18)).toIso8601String()],
    // producerId 3 — Manuel Pérez
    ['local-004', 3, 4, 2, '90.00', '11.0', 'shb', 'bourbon', now.subtract(const Duration(days: 3)).toIso8601String()],
    ['local-005', 3, 4, 2, '55.25', '14.5', 'pw', 'pache', now.subtract(const Duration(days: 10)).toIso8601String()],
    // producerId 4 — Rosa Chávez
    ['local-006', 4, 5, 2, '120.00', '12.5', 'hb', 'bourbon', now.subtract(const Duration(days: 2)).toIso8601String()],
    ['local-007', 4, 5, 2, '88.50', '11.8', 'epw', 'catuai', now.subtract(const Duration(days: 7)).toIso8601String()],
    // producerId 5 — Esteban Ajú (en deuda)
    ['local-008', 5, 6, 2, '45.00', '15.0', 'sh', 'catimor', now.subtract(const Duration(days: 4)).toIso8601String()],
    // producerId 6 — Lucía Ajanel
    ['local-009', 6, 7, 2, '38.75', '12.0', 'hb', 'caturra', now.subtract(const Duration(days: 1)).toIso8601String()],
    ['local-010', 6, 7, 2, '42.50', '13.0', 'pw', 'caturra', now.subtract(const Duration(days: 8)).toIso8601String()],
  ];

  for (final d in deliveries) {
    stmt.execute(d);
  }
  stmt.dispose();
}

void _seedAdvances(Database db) {
  final stmt = db.prepare('''
    INSERT INTO advances (producer_id, amount_gtq, given_at, reason, status)
    VALUES (?, ?, ?, ?, ?)
  ''');

  final now = DateTime.now().toUtc();

  final advances = [
    [1, '500.00', now.subtract(const Duration(days: 30)).toIso8601String(), 'Compra de fertilizante', 'pending'],
    [3, '750.00', now.subtract(const Duration(days: 20)).toIso8601String(), 'Pago de jornaleros', 'pending'],
    [4, '1200.00', now.subtract(const Duration(days: 15)).toIso8601String(), 'Mantenimiento de finca', 'pending'],
    [5, '800.00', now.subtract(const Duration(days: 25)).toIso8601String(), 'Emergencia familiar', 'pending'],
    [5, '600.00', now.subtract(const Duration(days: 10)).toIso8601String(), 'Insumos post-cosecha', 'pending'],
    [6, '300.00', now.subtract(const Duration(days: 5)).toIso8601String(), 'Compra de herramientas', 'pending'],
  ];

  for (final a in advances) {
    stmt.execute(a);
  }
  stmt.dispose();
}
