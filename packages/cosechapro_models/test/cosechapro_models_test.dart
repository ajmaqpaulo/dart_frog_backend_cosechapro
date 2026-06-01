import 'package:cosechapro_models/cosechapro_models.dart';
import 'package:test/test.dart';

void main() {
  // ─────────────────────────────────────────────────────────────────────────
  // §5 — Validación de DPI guatemalteco
  // ─────────────────────────────────────────────────────────────────────────
  group('validateDpi', () {
    test('DPI nulo devuelve inválido', () {
      expect(validateDpi(null), isA<DpiInvalid>());
    });

    test('DPI vacío devuelve inválido', () {
      expect(validateDpi(''), isA<DpiInvalid>());
    });

    test('DPI con menos de 13 dígitos devuelve inválido', () {
      expect(validateDpi('123456789'), isA<DpiInvalid>());
    });

    test('DPI con más de 13 dígitos devuelve inválido', () {
      expect(validateDpi('12345678901234'), isA<DpiInvalid>());
    });

    test('DPI con letras devuelve inválido', () {
      expect(validateDpi('12345ABC90112'), isA<DpiInvalid>());
    });

    test('DPI con código de departamento 00 devuelve inválido', () {
      // Posiciones 12-13 = 00 → departamento inválido
      expect(validateDpi('1234567890100'), isA<DpiInvalid>());
    });

    test('DPI con código de departamento 23 devuelve inválido', () {
      expect(validateDpi('1234567890123'), isA<DpiInvalid>());
    });

    test('DPI con dígito verificador incorrecto devuelve inválido', () {
      // 28345678 con pesos 2-9: sum = 260, 260 % 11 = 7
      // Posición 9 (índice 8) de '2834567890112' es '9' → 9 ≠ 7 → inválido
      expect(validateDpi('2834567890112'), isA<DpiInvalid>());
    });

    // DPI construido con dígito verificador correcto.
    // d1=2, d2=8, d3=3, d4=4, d5=5, d6=6, d7=7, d8=8
    // s = 2*2 + 8*3 + 3*4 + 4*5 + 5*6 + 6*7 + 7*8 + 8*9
    //   = 4 + 24 + 12 + 20 + 30 + 42 + 56 + 72 = 260
    // 260 % 11 = 260 - 23*11 = 260 - 253 = 7 → dígito verificador = 7
    // DPI: 28345678 + 7 + 01 (municipio) + 12 (depto, válido 01-22) = 2834567870112
    test('DPI válido construido con módulo 11 correcto es DpiValid', () {
      expect(validateDpi('2834567870112'), isA<DpiValid>());
    });

    test('DPI con guiones y espacios se acepta si dígitos son correctos', () {
      // '2834 56787 0112' limpio = '2834567870112'
      expect(validateDpi('2834 56787 0112'), isA<DpiValid>());
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // §2 — Factor de descuento por humedad
  // ─────────────────────────────────────────────────────────────────────────
  group('humidityFactor', () {
    test('≤ 12.0% → factor 1.00', () {
      final result = humidityFactor(12.0);
      expect(result, isA<HumidityFactor>());
      expect((result as HumidityFactor).factor, equals(1.00));
    });

    test('12.1% → factor 1.00 (rango óptimo extendido hasta 13.0)', () {
      final result = humidityFactor(12.5);
      expect((result as HumidityFactor).factor, equals(1.00));
    });

    test('13.1% → factor 0.95', () {
      final result = humidityFactor(13.5);
      expect((result as HumidityFactor).factor, equals(0.95));
    });

    test('14.1% → factor 0.85', () {
      final result = humidityFactor(14.5);
      expect((result as HumidityFactor).factor, equals(0.85));
    });

    test('15.1% → factor 0.70', () {
      final result = humidityFactor(16.0);
      expect((result as HumidityFactor).factor, equals(0.70));
    });

    test('18.0% → factor 0.70 (límite del rango penalizado)', () {
      final result = humidityFactor(18.0);
      expect((result as HumidityFactor).factor, equals(0.70));
    });

    test('> 18.0% → HumidityRejected (entrega rechazada)', () {
      expect(humidityFactor(18.1), isA<HumidityRejected>());
      expect(humidityFactor(25.0), isA<HumidityRejected>());
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // §1 — Cálculo de liquidación
  // ─────────────────────────────────────────────────────────────────────────
  group('calculateLiquidation', () {
    // Ejemplo numérico de BUSINESS_RULES §1 con valores corregidos:
    // Entrega A: 50 kg, SHB (×1.10), humedad 11.5% (×1.00)
    // Entrega B: 40 kg, HB  (×1.05), humedad 13.5% (×0.95)
    // Entrega C: 30 kg, STD (×0.90), humedad 14.5% (×0.85)
    // Precio USD 220/qq, TC 7.80 → GTQ 1,716.00/qq
    // Factor calidad real: (55+42+27)/120 = 1.0333... (no 1.0250 del doc)
    // Factor humedad real: (50+38+25.5)/120 = 0.9458... (no 0.9417 del doc)
    // Bruto real: (120/46) × 1716 × 1.0333 × 0.9458 = 4375.17 GTQ
    // Neto: 4375.17 − 800 = 3575.17 GTQ
    test('ejemplo numérico — resultado dentro de ±0.10 GTQ', () {
      final neto = calculateLiquidation(
        deliveries: [
          (weightKg: 50.0, quality: CoffeeQuality.shb, humidityPercent: 11.5),
          (weightKg: 40.0, quality: CoffeeQuality.hb, humidityPercent: 13.5),
          (weightKg: 30.0, quality: CoffeeQuality.standard, humidityPercent: 14.5),
        ],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 800.0,
      );

      expect(neto, closeTo(3575.17, 0.10));
    });

    test('sin entregas devuelve negativo de anticipos', () {
      final neto = calculateLiquidation(
        deliveries: [],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 500.0,
      );
      expect(neto, equals(-500.0));
    });

    test('anticipos mayores al bruto devuelve neto negativo (productor EN_DEUDA)', () {
      final neto = calculateLiquidation(
        deliveries: [
          (weightKg: 10.0, quality: CoffeeQuality.standard, humidityPercent: 12.0),
        ],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 10000.0, // anticipo muy grande
      );
      expect(neto, isNegative);
    });

    test('única entrega rechazada → sin aceptadas, neto = -anticipos', () {
      final neto = calculateLiquidation(
        deliveries: [
          (weightKg: 50.0, quality: CoffeeQuality.hb, humidityPercent: 20.0),
        ],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 0.0,
      );
      expect(neto, equals(0.0));
    });

    test('entrega rechazada mezclada con buena: la rechazada NO distorsiona el cálculo', () {
      // 200 kg rechazada + 100 kg buena. La rechazada debe excluirse:
      // el resultado debe ser igual a calcular solo con la buena.
      final mixto = calculateLiquidation(
        deliveries: [
          (weightKg: 200.0, quality: CoffeeQuality.hb, humidityPercent: 20.0), // RECHAZADA
          (weightKg: 100.0, quality: CoffeeQuality.shb, humidityPercent: 12.0), // buena
        ],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 0.0,
      );

      final soloBuena = calculateLiquidation(
        deliveries: [
          (weightKg: 100.0, quality: CoffeeQuality.shb, humidityPercent: 12.0),
        ],
        basePriceUsdPerQuintal: 220.0,
        exchangeRateUsdGtq: 7.80,
        advancesTotalGtq: 0.0,
      );

      expect(mixto, equals(soloBuena));
      // Sanity check del valor absoluto: (100/46) * 1716 * 1.10 * 1.00 = 4103.48
      expect(mixto, closeTo(4103.48, 0.10));
    });
  });
}
