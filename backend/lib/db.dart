import 'package:sqlite3/sqlite3.dart';

Database? _instance;

Database get database {
  _instance ??= _openAndInit();
  return _instance!;
}

Database _openAndInit() {
  final db = sqlite3.openInMemory();
  _createSchema(db);
  return db;
}

void _createSchema(Database db) {
  db.execute('''
    PRAGMA foreign_keys = ON;

    CREATE TABLE IF NOT EXISTS users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      full_name TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
      role TEXT NOT NULL DEFAULT 'basculista',
      phone TEXT,
      cooperative_id INTEGER NOT NULL DEFAULT 1,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    -- NOTA: password_hash se omite a propósito en Hito 1. La validación de
    -- credenciales vive en routes/auth/login.dart (stub hardcoded). Cuando se
    -- implemente auth real (Fase 2), agregar columna + bcrypt en la migración.

    CREATE TABLE IF NOT EXISTS producers (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      full_name TEXT NOT NULL,
      dpi TEXT,
      requires_kyc INTEGER NOT NULL DEFAULT 0,
      phone TEXT,
      community TEXT,
      status TEXT NOT NULL DEFAULT 'activo',
      joined_at TEXT NOT NULL DEFAULT (datetime('now')),
      cooperative_id INTEGER NOT NULL DEFAULT 1
    );

    CREATE TABLE IF NOT EXISTS farms (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      producer_id INTEGER NOT NULL REFERENCES producers(id),
      name TEXT NOT NULL,
      latitude REAL NOT NULL,
      longitude REAL NOT NULL,
      hectares REAL NOT NULL,
      altitude_meters INTEGER,
      varieties TEXT NOT NULL DEFAULT '[]',
      region TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS deliveries (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      local_id TEXT NOT NULL UNIQUE,
      producer_id INTEGER NOT NULL REFERENCES producers(id),
      farm_id INTEGER NOT NULL REFERENCES farms(id),
      basculista_id INTEGER NOT NULL REFERENCES users(id),
      weight_kg TEXT NOT NULL,
      humidity_percent TEXT NOT NULL,
      quality TEXT NOT NULL,
      variety_declared TEXT NOT NULL,
      captured_at TEXT NOT NULL,
      photo_local_path TEXT,
      ocr_raw_text TEXT,
      liquidation_id INTEGER REFERENCES liquidations(id),
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );

    CREATE TABLE IF NOT EXISTS liquidations (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      producer_id INTEGER NOT NULL REFERENCES producers(id),
      period_start TEXT NOT NULL,
      period_end TEXT NOT NULL,
      base_price_usd_per_quintal TEXT NOT NULL,
      exchange_rate_usd_gtq TEXT NOT NULL,
      total_weight_kg TEXT NOT NULL,
      quality_factor_avg TEXT NOT NULL,
      humidity_factor_avg TEXT NOT NULL,
      gross_amount_gtq TEXT NOT NULL,
      advances_deducted_gtq TEXT NOT NULL,
      net_amount_gtq TEXT NOT NULL,
      status TEXT NOT NULL DEFAULT 'draft',
      generated_at TEXT NOT NULL DEFAULT (datetime('now')),
      generated_by_user_id INTEGER NOT NULL REFERENCES users(id),
      pdf_path TEXT
    );

    CREATE TABLE IF NOT EXISTS advances (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      producer_id INTEGER NOT NULL REFERENCES producers(id),
      amount_gtq TEXT NOT NULL,
      given_at TEXT NOT NULL,
      reason TEXT,
      liquidation_id INTEGER REFERENCES liquidations(id),
      status TEXT NOT NULL DEFAULT 'pending'
    );
  ''');
}
