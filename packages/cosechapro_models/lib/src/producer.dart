import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'farm.dart';

part 'producer.freezed.dart';
part 'producer.g.dart';

@freezed
class Producer with _$Producer {
  const factory Producer({
    required int id,
    required String fullName,
    String? dpi,
    @Default(false) bool requiresKyc,
    String? phone,
    String? community,
    @Default(ProducerStatus.activo) ProducerStatus status,
    required DateTime joinedAt,
    @Default([]) List<Farm> farms,
  }) = _Producer;

  factory Producer.fromJson(Map<String, dynamic> json) =>
      _$ProducerFromJson(json);
}
