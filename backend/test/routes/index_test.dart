import 'package:dart_frog/dart_frog.dart';
import 'package:test/test.dart';

void main() {
  group('GET /', () {
    test('method enum is available', () {
      // Prueba de humo — integración real del endpoint en Hito 2.
      expect(HttpMethod.get, isNotNull);
    });
  });
}
