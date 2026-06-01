import 'dart:io';

import 'package:backend/domain_error.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:sqlite3/sqlite3.dart';

/// Lee el secret JWT del entorno. Si falta o es muy corto, usa un fallback
/// con warning visible en stderr — es un demo, no production-ready.
/// En produccion el secret deberia rotar y vivir en un secret manager.
final String _jwtSecret = _resolveJwtSecret();

String _resolveJwtSecret() {
  final fromEnv = Platform.environment['JWT_SECRET'];
  if (fromEnv != null && fromEnv.length >= 32) return fromEnv;

  stderr.writeln(
    '[WARN] JWT_SECRET no esta seteado o tiene menos de 32 chars. '
    'Usando fallback inseguro de DEMO. Configurar en .env / docker-compose.',
  );
  return 'cosechapro_demo_secret_2024_min_32_chars_for_HS256';
}

/// Stub de usuarios hardcoded para demo. Produccion: tabla `users` con bcrypt
/// (`SELECT password_hash FROM users WHERE email = ?` + `verify`).
const _demoUsers = [
  {'email': 'gerente@cosecha.gt', 'password': 'demo123', 'role': 'gerente'},
  {'email': 'basculista@cosecha.gt', 'password': 'demo123', 'role': 'basculista'},
  {'email': 'productor@cosecha.gt', 'password': 'demo123', 'role': 'productor'},
];

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }

  final body = await context.request.json() as Map<String, dynamic>?;
  if (body == null) throw const ValidationFailed('Body JSON requerido.');

  final email = body['email'] as String?;
  final password = body['password'] as String?;
  if (email == null || email.trim().isEmpty) {
    throw const ValidationFailed('Email requerido.');
  }
  if (password == null || password.isEmpty) {
    throw const ValidationFailed('Password requerido.');
  }

  final normalized = email.trim().toLowerCase();
  final user = _demoUsers.where(
    (u) => u['email'] == normalized && u['password'] == password,
  ).firstOrNull;

  if (user == null) {
    throw const InvalidCredentials();
  }

  // Buscar id en DB para incluirlo en el token. Si no esta seedeado caemos
  // a 1 para no romper la demo (los seeds normalmente cubren los 3 demo users).
  final db = context.read<Database>();
  final rows = db.select(
    'SELECT id FROM users WHERE email = ?',
    [normalized],
  );
  final userId = rows.isNotEmpty ? rows.first['id'] as int : 1;

  final jwt = JWT(
    {'userId': userId, 'email': normalized, 'role': user['role']},
    issuer: 'cosechapro',
  );

  final token = jwt.sign(
    SecretKey(_jwtSecret),
    expiresIn: const Duration(hours: 8),
  );

  return Response.json(body: {
    'token': token,
    'user': {'id': userId, 'email': normalized, 'role': user['role']},
  });
}
