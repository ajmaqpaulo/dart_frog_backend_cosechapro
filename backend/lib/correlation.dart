import 'dart:math';

import 'package:dart_frog/dart_frog.dart';

/// Llave para que cualquier handler pueda leer el correlation id del request:
///   final id = context.read<RequestId>().value;
class RequestId {
  const RequestId(this.value);
  final String value;
}

const _headerName = 'x-request-id';

/// Middleware que acepta un `X-Request-Id` entrante o emite uno corto si falta.
/// Lo expone en la response y lo inyecta en el contexto via `provider<RequestId>`.
/// El logger estructurado lo escribe en cada línea.
Middleware correlationMiddleware() {
  final rng = Random.secure();
  return (handler) {
    return (context) async {
      final inbound = context.request.headers[_headerName];
      final id = (inbound != null && inbound.isNotEmpty) ? inbound : _mint(rng);

      final next = handler.use(provider<RequestId>((_) => RequestId(id)));
      final response = await next(context);
      return response.copyWith(
        headers: {...response.headers, 'X-Request-Id': id},
      );
    };
  };
}

String _mint(Random rng) {
  // 8 bytes => 16 hex chars. Suficiente para tracing por request.
  final bytes = List<int>.generate(8, (_) => rng.nextInt(256));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}
