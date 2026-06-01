import 'dart:async';
import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

import 'correlation.dart';

/// Base para errores de negocio. El handler global los convierte a
/// `{code, message, requestId}` y nunca filtra el stack al cliente.
sealed class DomainError implements Exception {
  const DomainError(this.code, this.status, this.message);
  final String code;
  final int status;
  final String message;

  @override
  String toString() => '[$code] $message';
}

class InvalidCredentials extends DomainError {
  const InvalidCredentials()
      : super('INVALID_CREDENTIALS', HttpStatus.unauthorized, 'Credenciales incorrectas.');
}

class ValidationFailed extends DomainError {
  const ValidationFailed(String detail)
      : super('VALIDATION_FAILED', HttpStatus.badRequest, detail);
}

class ProducerNotFound extends DomainError {
  const ProducerNotFound(int id)
      : super('PRODUCER_NOT_FOUND', HttpStatus.notFound, 'Productor $id no existe.');
}

class DeliveryNotFound extends DomainError {
  const DeliveryNotFound(int id)
      : super('DELIVERY_NOT_FOUND', HttpStatus.notFound, 'Entrega $id no existe.');
}

class ConflictError extends DomainError {
  const ConflictError(String detail)
      : super('CONFLICT', HttpStatus.conflict, detail);
}

class ServiceUnavailable extends DomainError {
  const ServiceUnavailable(String detail)
      : super('SERVICE_UNAVAILABLE', HttpStatus.serviceUnavailable, detail);
}

/// Middleware terminal: envuelve toda la cadena en try/catch y traduce
/// `DomainError` a JSON estable. Cualquier otra excepción se loguea y
/// devuelve 500 sanitizado.
Middleware domainErrorMiddleware() {
  return (handler) {
    return (context) async {
      try {
        return await handler(context);
      } on DomainError catch (err) {
        return Response.json(
          statusCode: err.status,
          body: {
            'code': err.code,
            'message': err.message,
            'requestId': _requestId(context),
          },
        );
      } catch (err, stack) {
        // Stack solo a logs, NUNCA al cliente.
        stderr.writeln('[UNHANDLED] ${err.runtimeType}: $err\n$stack');
        return Response.json(
          statusCode: HttpStatus.internalServerError,
          body: {
            'code': 'INTERNAL',
            'message': 'Ocurrio un error inesperado.',
            'requestId': _requestId(context),
          },
        );
      }
    };
  };
}

String? _requestId(RequestContext context) {
  try {
    return context.read<RequestId>().value;
  } catch (_) {
    return null;
  }
}
