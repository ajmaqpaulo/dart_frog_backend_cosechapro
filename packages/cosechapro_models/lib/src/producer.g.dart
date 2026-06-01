// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProducerImpl _$$ProducerImplFromJson(Map<String, dynamic> json) =>
    _$ProducerImpl(
      id: (json['id'] as num).toInt(),
      fullName: json['fullName'] as String,
      dpi: json['dpi'] as String?,
      requiresKyc: json['requiresKyc'] as bool? ?? false,
      phone: json['phone'] as String?,
      community: json['community'] as String?,
      status:
          $enumDecodeNullable(_$ProducerStatusEnumMap, json['status']) ??
          ProducerStatus.activo,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
      farms:
          (json['farms'] as List<dynamic>?)
              ?.map((e) => Farm.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ProducerImplToJson(_$ProducerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'dpi': instance.dpi,
      'requiresKyc': instance.requiresKyc,
      'phone': instance.phone,
      'community': instance.community,
      'status': _$ProducerStatusEnumMap[instance.status]!,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'farms': instance.farms,
    };

const _$ProducerStatusEnumMap = {
  ProducerStatus.activo: 'activo',
  ProducerStatus.enDeuda: 'enDeuda',
  ProducerStatus.blacklisted: 'blacklisted',
  ProducerStatus.inactivo: 'inactivo',
};
