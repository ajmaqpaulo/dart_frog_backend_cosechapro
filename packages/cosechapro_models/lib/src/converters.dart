import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Decimal no tiene soporte nativo en json_serializable.
// Se serializa como string para preservar precisión arbitraria.
class DecimalConverter implements JsonConverter<Decimal, String> {
  const DecimalConverter();

  @override
  Decimal fromJson(String json) => Decimal.parse(json);

  @override
  String toJson(Decimal object) => object.toString();
}
