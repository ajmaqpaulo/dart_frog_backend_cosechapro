import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'delivery.freezed.dart';
part 'delivery.g.dart';

@freezed
class Delivery with _$Delivery {
  const factory Delivery({
    int? id,
    required String localId,
    required int producerId,
    required int farmId,
    required int basculistaId,
    @DecimalConverter() required Decimal weightKg,
    @DecimalConverter() required Decimal humidityPercent,
    required CoffeeQuality quality,
    required CoffeeVariety varietyDeclared,
    required DateTime capturedAt,
    @Default(SyncStatus.pending) SyncStatus syncStatus,
    String? photoLocalPath,
    String? ocrRawText,
    int? liquidationId,
  }) = _Delivery;

  factory Delivery.fromJson(Map<String, dynamic> json) =>
      _$DeliveryFromJson(json);
}
