// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_price.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketPriceImpl _$$MarketPriceImplFromJson(Map<String, dynamic> json) =>
    _$MarketPriceImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      priceUsdPerPound: const DecimalConverter().fromJson(
        json['priceUsdPerPound'] as String,
      ),
      priceUsdPerQuintal: const DecimalConverter().fromJson(
        json['priceUsdPerQuintal'] as String,
      ),
      priceGtqPerQuintal: const DecimalConverter().fromJson(
        json['priceGtqPerQuintal'] as String,
      ),
      exchangeRateUsdGtq: const DecimalConverter().fromJson(
        json['exchangeRateUsdGtq'] as String,
      ),
      source: json['source'] as String? ?? 'MOCK',
    );

Map<String, dynamic> _$$MarketPriceImplToJson(_$MarketPriceImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'priceUsdPerPound': const DecimalConverter().toJson(
        instance.priceUsdPerPound,
      ),
      'priceUsdPerQuintal': const DecimalConverter().toJson(
        instance.priceUsdPerQuintal,
      ),
      'priceGtqPerQuintal': const DecimalConverter().toJson(
        instance.priceGtqPerQuintal,
      ),
      'exchangeRateUsdGtq': const DecimalConverter().toJson(
        instance.exchangeRateUsdGtq,
      ),
      'source': instance.source,
    };
