// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liquidation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LiquidationImpl _$$LiquidationImplFromJson(Map<String, dynamic> json) =>
    _$LiquidationImpl(
      id: (json['id'] as num).toInt(),
      producerId: (json['producerId'] as num).toInt(),
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      basePriceUsdPerQuintal: const DecimalConverter().fromJson(
        json['basePriceUsdPerQuintal'] as String,
      ),
      exchangeRateUsdGtq: const DecimalConverter().fromJson(
        json['exchangeRateUsdGtq'] as String,
      ),
      totalWeightKg: const DecimalConverter().fromJson(
        json['totalWeightKg'] as String,
      ),
      qualityFactorAvg: const DecimalConverter().fromJson(
        json['qualityFactorAvg'] as String,
      ),
      humidityFactorAvg: const DecimalConverter().fromJson(
        json['humidityFactorAvg'] as String,
      ),
      grossAmountGtq: const DecimalConverter().fromJson(
        json['grossAmountGtq'] as String,
      ),
      advancesDeductedGtq: const DecimalConverter().fromJson(
        json['advancesDeductedGtq'] as String,
      ),
      netAmountGtq: const DecimalConverter().fromJson(
        json['netAmountGtq'] as String,
      ),
      status:
          $enumDecodeNullable(_$LiquidationStatusEnumMap, json['status']) ??
          LiquidationStatus.draft,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      generatedByUserId: (json['generatedByUserId'] as num).toInt(),
      pdfPath: json['pdfPath'] as String?,
      deliveries:
          (json['deliveries'] as List<dynamic>?)
              ?.map((e) => Delivery.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      advances:
          (json['advances'] as List<dynamic>?)
              ?.map((e) => Advance.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$LiquidationImplToJson(
  _$LiquidationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'producerId': instance.producerId,
  'periodStart': instance.periodStart.toIso8601String(),
  'periodEnd': instance.periodEnd.toIso8601String(),
  'basePriceUsdPerQuintal': const DecimalConverter().toJson(
    instance.basePriceUsdPerQuintal,
  ),
  'exchangeRateUsdGtq': const DecimalConverter().toJson(
    instance.exchangeRateUsdGtq,
  ),
  'totalWeightKg': const DecimalConverter().toJson(instance.totalWeightKg),
  'qualityFactorAvg': const DecimalConverter().toJson(
    instance.qualityFactorAvg,
  ),
  'humidityFactorAvg': const DecimalConverter().toJson(
    instance.humidityFactorAvg,
  ),
  'grossAmountGtq': const DecimalConverter().toJson(instance.grossAmountGtq),
  'advancesDeductedGtq': const DecimalConverter().toJson(
    instance.advancesDeductedGtq,
  ),
  'netAmountGtq': const DecimalConverter().toJson(instance.netAmountGtq),
  'status': _$LiquidationStatusEnumMap[instance.status]!,
  'generatedAt': instance.generatedAt.toIso8601String(),
  'generatedByUserId': instance.generatedByUserId,
  'pdfPath': instance.pdfPath,
  'deliveries': instance.deliveries,
  'advances': instance.advances,
};

const _$LiquidationStatusEnumMap = {
  LiquidationStatus.draft: 'draft',
  LiquidationStatus.issued: 'issued',
  LiquidationStatus.paid: 'paid',
  LiquidationStatus.voided: 'voided',
};
