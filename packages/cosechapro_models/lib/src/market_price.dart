import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'market_price.freezed.dart';
part 'market_price.g.dart';

@freezed
class MarketPrice with _$MarketPrice {
  const factory MarketPrice({
    required DateTime timestamp,
    @DecimalConverter() required Decimal priceUsdPerPound,
    @DecimalConverter() required Decimal priceUsdPerQuintal,
    @DecimalConverter() required Decimal priceGtqPerQuintal,
    @DecimalConverter() required Decimal exchangeRateUsdGtq,
    @Default('MOCK') String source,
  }) = _MarketPrice;

  factory MarketPrice.fromJson(Map<String, dynamic> json) =>
      _$MarketPriceFromJson(json);
}
