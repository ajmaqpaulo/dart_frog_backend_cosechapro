import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'farm.freezed.dart';
part 'farm.g.dart';

@freezed
class Farm with _$Farm {
  const factory Farm({
    required int id,
    required int producerId,
    required String name,
    required double latitude,
    required double longitude,
    required double hectares,
    int? altitudeMeters,
    @Default([]) List<CoffeeVariety> varieties,
    required Region region,
  }) = _Farm;

  factory Farm.fromJson(Map<String, dynamic> json) => _$FarmFromJson(json);
}
