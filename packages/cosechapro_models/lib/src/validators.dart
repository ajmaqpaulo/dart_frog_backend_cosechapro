import 'enums.dart';

// Resultado de validación de DPI — evitar excepciones para lógica de negocio.
sealed class DpiValidationResult {}

final class DpiValid extends DpiValidationResult {}

final class DpiInvalid extends DpiValidationResult {
  DpiInvalid(this.reason);
  final String reason;
}

// Resultado de factor de humedad — puede ser factor numérico o rechazo.
sealed class HumidityResult {}

final class HumidityFactor extends HumidityResult {
  HumidityFactor(this.factor);
  final double factor;
}

final class HumidityRejected extends HumidityResult {}

/// Valida un DPI guatemalteco de 13 dígitos con módulo 11.
/// Ver BUSINESS_RULES §5.
DpiValidationResult validateDpi(String? dpi) {
  if (dpi == null || dpi.isEmpty) {
    return DpiInvalid('DPI es requerido');
  }

  // Solo dígitos, sin guiones ni espacios
  final clean = dpi.replaceAll(RegExp(r'[\s-]'), '');

  if (clean.length != 13) {
    return DpiInvalid('El DPI debe tener 13 dígitos (tiene ${clean.length})');
  }

  if (!RegExp(r'^\d+$').hasMatch(clean)) {
    return DpiInvalid('El DPI solo puede contener dígitos');
  }

  // Validar departamento (posiciones 12-13, índices 11-12)
  final deptCode = int.parse(clean.substring(11, 13));
  if (deptCode < 1 || deptCode > 22) {
    return DpiInvalid('Código de departamento inválido ($deptCode). Guatemala tiene 22 departamentos');
  }

  // Calcular dígito verificador (posición 9, índice 8)
  // s = d1*2 + d2*3 + ... + d8*9
  var sum = 0;
  for (var i = 0; i < 8; i++) {
    sum += int.parse(clean[i]) * (i + 2);
  }

  final remainder = sum % 11;

  if (remainder == 10) {
    return DpiInvalid('DPI con combinación inválida (módulo 11 = 10)');
  }

  final checkDigit = int.parse(clean[8]);
  if (remainder != checkDigit) {
    return DpiInvalid('Dígito verificador incorrecto (esperado $remainder, encontrado $checkDigit)');
  }

  return DpiValid();
}

/// Calcula el factor de descuento por humedad según BUSINESS_RULES §2.
/// Retorna [HumidityRejected] si humedad > 18%.
HumidityResult humidityFactor(double humidityPercent) {
  if (humidityPercent > 18.0) return HumidityRejected();
  if (humidityPercent <= 13.0) return HumidityFactor(1.00);
  if (humidityPercent <= 14.0) return HumidityFactor(0.95);
  if (humidityPercent <= 15.0) return HumidityFactor(0.85);
  return HumidityFactor(0.70); // 15.1 – 18.0
}

/// Multiplicador de calidad según BUSINESS_RULES §3.
double qualityMultiplier(CoffeeQuality quality) {
  return switch (quality) {
    CoffeeQuality.shb => 1.10,
    CoffeeQuality.hb => 1.05,
    CoffeeQuality.epw => 1.08,
    CoffeeQuality.pw => 1.00,
    CoffeeQuality.sh => 1.00,
    CoffeeQuality.standard => 0.90,
  };
}

/// Calcula la liquidación neta en GTQ según BUSINESS_RULES §1.
/// Las entregas con humedad > 18% (HumidityRejected) se EXCLUYEN completamente:
/// ni su peso ni sus factores entran al cálculo. Si todas son rechazadas,
/// el neto es simplemente -anticipos.
double calculateLiquidation({
  required List<({double weightKg, CoffeeQuality quality, double humidityPercent})> deliveries,
  required double basePriceUsdPerQuintal,
  required double exchangeRateUsdGtq,
  required double advancesTotalGtq,
}) {
  final accepted = deliveries.where((d) {
    return humidityFactor(d.humidityPercent) is HumidityFactor;
  }).toList();

  if (accepted.isEmpty) return -advancesTotalGtq;

  final totalWeightKg = accepted.fold(0.0, (sum, d) => sum + d.weightKg);

  // Promedios ponderados por peso, solo sobre entregas aceptadas.
  final weightedQuality = accepted.fold(
    0.0,
    (sum, d) => sum + d.weightKg * qualityMultiplier(d.quality),
  ) / totalWeightKg;

  final weightedHumidity = accepted.fold(0.0, (sum, d) {
    final f = (humidityFactor(d.humidityPercent) as HumidityFactor).factor;
    return sum + d.weightKg * f;
  }) / totalWeightKg;

  final priceGtqPerQq = basePriceUsdPerQuintal * exchangeRateUsdGtq;
  final totalQq = totalWeightKg / 46.0; // 1 quintal = 46 kg (estándar GT)

  final grossGtq = totalQq * priceGtqPerQq * weightedQuality * weightedHumidity;

  return grossGtq - advancesTotalGtq;
}
