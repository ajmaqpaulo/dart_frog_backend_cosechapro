// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeliveryImpl _$$DeliveryImplFromJson(Map<String, dynamic> json) =>
    _$DeliveryImpl(
      id: (json['id'] as num?)?.toInt(),
      localId: json['localId'] as String,
      producerId: (json['producerId'] as num).toInt(),
      farmId: (json['farmId'] as num).toInt(),
      basculistaId: (json['basculistaId'] as num).toInt(),
      weightKg: const DecimalConverter().fromJson(json['weightKg'] as String),
      humidityPercent: const DecimalConverter().fromJson(
        json['humidityPercent'] as String,
      ),
      quality: $enumDecode(_$CoffeeQualityEnumMap, json['quality']),
      varietyDeclared: $enumDecode(
        _$CoffeeVarietyEnumMap,
        json['varietyDeclared'],
      ),
      capturedAt: DateTime.parse(json['capturedAt'] as String),
      syncStatus:
          $enumDecodeNullable(_$SyncStatusEnumMap, json['syncStatus']) ??
          SyncStatus.pending,
      photoLocalPath: json['photoLocalPath'] as String?,
      ocrRawText: json['ocrRawText'] as String?,
      liquidationId: (json['liquidationId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DeliveryImplToJson(
  _$DeliveryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'localId': instance.localId,
  'producerId': instance.producerId,
  'farmId': instance.farmId,
  'basculistaId': instance.basculistaId,
  'weightKg': const DecimalConverter().toJson(instance.weightKg),
  'humidityPercent': const DecimalConverter().toJson(instance.humidityPercent),
  'quality': _$CoffeeQualityEnumMap[instance.quality]!,
  'varietyDeclared': _$CoffeeVarietyEnumMap[instance.varietyDeclared]!,
  'capturedAt': instance.capturedAt.toIso8601String(),
  'syncStatus': _$SyncStatusEnumMap[instance.syncStatus]!,
  'photoLocalPath': instance.photoLocalPath,
  'ocrRawText': instance.ocrRawText,
  'liquidationId': instance.liquidationId,
};

const _$CoffeeQualityEnumMap = {
  CoffeeQuality.shb: 'shb',
  CoffeeQuality.hb: 'hb',
  CoffeeQuality.sh: 'sh',
  CoffeeQuality.epw: 'epw',
  CoffeeQuality.pw: 'pw',
  CoffeeQuality.standard: 'standard',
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

const _$SyncStatusEnumMap = {
  SyncStatus.pending: 'pending',
  SyncStatus.syncing: 'syncing',
  SyncStatus.synced: 'synced',
  SyncStatus.failed: 'failed',
};
