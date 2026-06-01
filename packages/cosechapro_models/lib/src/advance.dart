import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'advance.freezed.dart';
part 'advance.g.dart';

@freezed
class Advance with _$Advance {
  const factory Advance({
    required int id,
    required int producerId,
    @DecimalConverter() required Decimal amountGtq,
    required DateTime givenAt,
    String? reason,
    int? liquidationId,
    @Default(AdvanceStatus.pending) AdvanceStatus status,
  }) = _Advance;

  factory Advance.fromJson(Map<String, dynamic> json) =>
      _$AdvanceFromJson(json);
}
