import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:sqlite3/sqlite3.dart';

// CSV de cosecha del mes en curso. Headers en español, separador coma.
Response onRequest(RequestContext context) {
  if (context.request.method != HttpMethod.get) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  final db = context.read<Database>();

  final from = context.request.uri.queryParameters['from'] ??
      DateTime.now().toUtc().subtract(const Duration(days: 30)).toIso8601String();
  final to = context.request.uri.queryParameters['to'] ??
      DateTime.now().toUtc().toIso8601String();

  final rows = db.select(
    '''
    SELECT
      d.captured_at,
      p.full_name as productor,
      p.dpi,
      f.name as finca,
      f.region,
      d.weight_kg,
      d.humidity_percent,
      d.quality,
      d.variety_declared
    FROM deliveries d
    JOIN producers p ON p.id = d.producer_id
    JOIN farms f ON f.id = d.farm_id
    WHERE d.captured_at BETWEEN ? AND ?
    ORDER BY d.captured_at DESC
    ''',
    [from, to],
  );

  final buffer = StringBuffer()
    ..writeln('Fecha,Productor,DPI,Finca,Región,Peso (kg),Humedad (%),Calidad,Variedad');

  for (final r in rows) {
    final values = [
      r['captured_at'] as String,
      _escape(r['productor'] as String),
      r['dpi'] as String? ?? '',
      _escape(r['finca'] as String),
      r['region'] as String,
      r['weight_kg'] as String,
      r['humidity_percent'] as String,
      r['quality'] as String,
      r['variety_declared'] as String,
    ];
    buffer.writeln(values.join(','));
  }

  return Response(
    body: buffer.toString(),
    headers: {
      'Content-Type': 'text/csv; charset=utf-8',
      'Content-Disposition': 'attachment; filename="cosecha_${DateTime.now().toIso8601String().substring(0, 10)}.csv"',
    },
  );
}

String _escape(String value) {
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}
