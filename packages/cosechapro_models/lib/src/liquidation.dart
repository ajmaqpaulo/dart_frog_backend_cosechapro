import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'advance.dart';
import 'converters.dart';
import 'delivery.dart';
import 'enums.dart';

part 'liquidation.freezed.dart';
part 'liquidation.g.dart';

@freezed
class Liquidation with _$Liquidation {
  const factory Liquidation({
    required int id,
    required int producerId,
    required DateTime periodStart,
    required DateTime periodEnd,
    @DecimalConverter() required Decimal basePriceUsdPerQuintal,
    @DecimalConverter() required Decimal exchangeRateUsdGtq,
    @DecimalConverter() required Decimal totalWeightKg,
    @DecimalConverter() required Decimal qualityFactorAvg,
    @DecimalConverter() required Decimal humidityFactorAvg,
    @DecimalConverter() required Decimal grossAmountGtq,
    @DecimalConverter() required Decimal advancesDeductedGtq,
    @DecimalConverter() required Decimal netAmountGtq,
    @Default(LiquidationStatus.draft) LiquidationStatus status,
    required DateTime generatedAt,
    required int generatedByUserId,
    String? pdfPath,
    @Default([]) List<Delivery> deliveries,
    @Default([]) List<Advance> advances,
  }) = _Liquidation;

  factory Liquidation.fromJson(Map<String, dynamic> json) =>
      _$LiquidationFromJson(json);
}
