// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FarmImpl _$$FarmImplFromJson(Map<String, dynamic> json) => _$FarmImpl(
  id: (json['id'] as num).toInt(),
  producerId: (json['producerId'] as num).toInt(),
  name: json['name'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  hectares: (json['hectares'] as num).toDouble(),
  altitudeMeters: (json['altitudeMeters'] as num?)?.toInt(),
  varieties:
      (json['varieties'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$CoffeeVarietyEnumMap, e))
          .toList() ??
      const [],
  region: $enumDecode(_$RegionEnumMap, json['region']),
);

Map<String, dynamic> _$$FarmImplToJson(_$FarmImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'producerId': instance.producerId,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'hectares': instance.hectares,
      'altitudeMeters': instance.altitudeMeters,
      'varieties': instance.varieties
          .map((e) => _$CoffeeVarietyEnumMap[e]!)
          .toList(),
      'region': _$RegionEnumMap[instance.region]!,
    };

const _$CoffeeVarietyEnumMap = {
  CoffeeVariety.bourbon: 'bourbon',
  CoffeeVariety.caturra: 'caturra',
  CoffeeVariety.catuai: 'catuai',
  CoffeeVariety.typica: 'typica',
  CoffeeVariety.pache: 'pache',
  CoffeeVariety.catimor: 'catimor',
  CoffeeVariety.marsellesa: 'marsellesa',
  CoffeeVariety.other: 'other',
};

const _$RegionEnumMap = {
  Region.huehuetenango: 'huehuetenango',
  Region.antigua: 'antigua',
  Region.atitlan: 'atitlan',
  Region.coban: 'coban',
  Region.sanMarcos: 'sanMarcos',
  Region.fraijanes: 'fraijanes',
  Region.nuevoOriente: 'nuevoOriente',
  Region.acatenango: 'acatenango',
};
