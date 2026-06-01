import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dart_frog/dart_frog.dart';
import 'package:dart_frog_web_socket/dart_frog_web_socket.dart';

// Precio base ICE Coffee C en USD por quintal (100 lb).
const _basePriceUsdPerQuintal = 220.0;
const _exchangeRateUsdGtq = 7.80;

// Random walk con variación ±0.5% por tick. Estado por conexión.
Future<Response> onRequest(RequestContext context) async {
  final handler = webSocketHandler((channel, _) {
    var price = _basePriceUsdPerQuintal;
    final random = Random();
    Timer? timer;

    void emit() {
      final delta = (random.nextDouble() - 0.5) * 2 * 0.005; // ±0.5%
      price = price * (1 + delta);
      final usdPerPound = price / 100; // 1 qq = 100 lb
      final gtqPerQuintal = price * _exchangeRateUsdGtq;
      channel.sink.add(jsonEncode({
        'timestamp': DateTime.now().toUtc().toIso8601String(),
        'priceUsdPerPound': usdPerPound.toStringAsFixed(4),
        'priceUsdPerQuintal': price.toStringAsFixed(2),
        'priceGtqPerQuintal': gtqPerQuintal.toStringAsFixed(2),
        'exchangeRateUsdGtq': _exchangeRateUsdGtq.toStringAsFixed(4),
        'source': 'MOCK',
      }));
    }

    emit(); // primer tick inmediato
    timer = Timer.periodic(const Duration(seconds: 5), (_) => emit());

    channel.stream.listen(
      (_) {},
      onDone: () => timer?.cancel(),
      onError: (_) => timer?.cancel(),
    );
  });

  return handler(context);
}
