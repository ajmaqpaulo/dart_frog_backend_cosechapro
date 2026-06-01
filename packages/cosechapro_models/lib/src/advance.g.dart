// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdvanceImpl _$$AdvanceImplFromJson(Map<String, dynamic> json) =>
    _$AdvanceImpl(
      id: (json['id'] as num).toInt(),
      producerId: (json['producerId'] as num).toInt(),
      amountGtq: const DecimalConverter().fromJson(json['amountGtq'] as String),
      givenAt: DateTime.parse(json['givenAt'] as String),
      reason: json['reason'] as String?,
      liquidationId: (json['liquidationId'] as num?)?.toInt(),
      status:
          $enumDecodeNullable(_$AdvanceStatusEnumMap, json['status']) ??
          AdvanceStatus.pending,
    );

Map<String, dynamic> _$$AdvanceImplToJson(_$AdvanceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'producerId': instance.producerId,
      'amountGtq': const DecimalConverter().toJson(instance.amountGtq),
      'givenAt': instance.givenAt.toIso8601String(),
      'reason': instance.reason,
      'liquidationId': instance.liquidationId,
      'status': _$AdvanceStatusEnumMap[instance.status]!,
    };

const _$AdvanceStatusEnumMap = {
  AdvanceStatus.pending: 'pending',
  AdvanceStatus.deducted: 'deducted',
  AdvanceStatus.forgiven: 'forgiven',
};
