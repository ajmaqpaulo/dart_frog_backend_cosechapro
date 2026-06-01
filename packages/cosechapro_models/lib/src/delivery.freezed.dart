// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Delivery _$DeliveryFromJson(Map<String, dynamic> json) {
  return _Delivery.fromJson(json);
}

/// @nodoc
mixin _$Delivery {
  int? get id => throw _privateConstructorUsedError;
  String get localId => throw _privateConstructorUsedError;
  int get producerId => throw _privateConstructorUsedError;
  int get farmId => throw _privateConstructorUsedError;
  int get basculistaId => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get weightKg => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get humidityPercent => throw _privateConstructorUsedError;
  CoffeeQuality get quality => throw _privateConstructorUsedError;
  CoffeeVariety get varietyDeclared => throw _privateConstructorUsedError;
  DateTime get capturedAt => throw _privateConstructorUsedError;
  SyncStatus get syncStatus => throw _privateConstructorUsedError;
  String? get photoLocalPath => throw _privateConstructorUsedError;
  String? get ocrRawText => throw _privateConstructorUsedError;
  int? get liquidationId => throw _privateConstructorUsedError;

  /// Serializes this Delivery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryCopyWith<Delivery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryCopyWith<$Res> {
  factory $DeliveryCopyWith(Delivery value, $Res Function(Delivery) then) =
      _$DeliveryCopyWithImpl<$Res, Delivery>;
  @useResult
  $Res call({
    int? id,
    String localId,
    int producerId,
    int farmId,
    int basculistaId,
    @DecimalConverter() Decimal weightKg,
    @DecimalConverter() Decimal humidityPercent,
    CoffeeQuality quality,
    CoffeeVariety varietyDeclared,
    DateTime capturedAt,
    SyncStatus syncStatus,
    String? photoLocalPath,
    String? ocrRawText,
    int? liquidationId,
  });
}

/// @nodoc
class _$DeliveryCopyWithImpl<$Res, $Val extends Delivery>
    implements $DeliveryCopyWith<$Res> {
  _$DeliveryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? localId = null,
    Object? producerId = null,
    Object? farmId = null,
    Object? basculistaId = null,
    Object? weightKg = null,
    Object? humidityPercent = null,
    Object? quality = null,
    Object? varietyDeclared = null,
    Object? capturedAt = null,
    Object? syncStatus = null,
    Object? photoLocalPath = freezed,
    Object? ocrRawText = freezed,
    Object? liquidationId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            localId: null == localId
                ? _value.localId
                : localId // ignore: cast_nullable_to_non_nullable
                      as String,
            producerId: null == producerId
                ? _value.producerId
                : producerId // ignore: cast_nullable_to_non_nullable
                      as int,
            farmId: null == farmId
                ? _value.farmId
                : farmId // ignore: cast_nullable_to_non_nullable
                      as int,
            basculistaId: null == basculistaId
                ? _value.basculistaId
                : basculistaId // ignore: cast_nullable_to_non_nullable
                      as int,
            weightKg: null == weightKg
                ? _value.weightKg
                : weightKg // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            humidityPercent: null == humidityPercent
                ? _value.humidityPercent
                : humidityPercent // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            quality: null == quality
                ? _value.quality
                : quality // ignore: cast_nullable_to_non_nullable
                      as CoffeeQuality,
            varietyDeclared: null == varietyDeclared
                ? _value.varietyDeclared
                : varietyDeclared // ignore: cast_nullable_to_non_nullable
                      as CoffeeVariety,
            capturedAt: null == capturedAt
                ? _value.capturedAt
                : capturedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as SyncStatus,
            photoLocalPath: freezed == photoLocalPath
                ? _value.photoLocalPath
                : photoLocalPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            ocrRawText: freezed == ocrRawText
                ? _value.ocrRawText
                : ocrRawText // ignore: cast_nullable_to_non_nullable
                      as String?,
            liquidationId: freezed == liquidationId
                ? _value.liquidationId
                : liquidationId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeliveryImplCopyWith<$Res>
    implements $DeliveryCopyWith<$Res> {
  factory _$$DeliveryImplCopyWith(
    _$DeliveryImpl value,
    $Res Function(_$DeliveryImpl) then,
  ) = __$$DeliveryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    String localId,
    int producerId,
    int farmId,
    int basculistaId,
    @DecimalConverter() Decimal weightKg,
    @DecimalConverter() Decimal humidityPercent,
    CoffeeQuality quality,
    CoffeeVariety varietyDeclared,
    DateTime capturedAt,
    SyncStatus syncStatus,
    String? photoLocalPath,
    String? ocrRawText,
    int? liquidationId,
  });
}

/// @nodoc
class __$$DeliveryImplCopyWithImpl<$Res>
    extends _$DeliveryCopyWithImpl<$Res, _$DeliveryImpl>
    implements _$$DeliveryImplCopyWith<$Res> {
  __$$DeliveryImplCopyWithImpl(
    _$DeliveryImpl _value,
    $Res Function(_$DeliveryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? localId = null,
    Object? producerId = null,
    Object? farmId = null,
    Object? basculistaId = null,
    Object? weightKg = null,
    Object? humidityPercent = null,
    Object? quality = null,
    Object? varietyDeclared = null,
    Object? capturedAt = null,
    Object? syncStatus = null,
    Object? photoLocalPath = freezed,
    Object? ocrRawText = freezed,
    Object? liquidationId = freezed,
  }) {
    return _then(
      _$DeliveryImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        localId: null == localId
            ? _value.localId
            : localId // ignore: cast_nullable_to_non_nullable
                  as String,
        producerId: null == producerId
            ? _value.producerId
            : producerId // ignore: cast_nullable_to_non_nullable
                  as int,
        farmId: null == farmId
            ? _value.farmId
            : farmId // ignore: cast_nullable_to_non_nullable
                  as int,
        basculistaId: null == basculistaId
            ? _value.basculistaId
            : basculistaId // ignore: cast_nullable_to_non_nullable
                  as int,
        weightKg: null == weightKg
            ? _value.weightKg
            : weightKg // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        humidityPercent: null == humidityPercent
            ? _value.humidityPercent
            : humidityPercent // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        quality: null == quality
            ? _value.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as CoffeeQuality,
        varietyDeclared: null == varietyDeclared
            ? _value.varietyDeclared
            : varietyDeclared // ignore: cast_nullable_to_non_nullable
                  as CoffeeVariety,
        capturedAt: null == capturedAt
            ? _value.capturedAt
            : capturedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as SyncStatus,
        photoLocalPath: freezed == photoLocalPath
            ? _value.photoLocalPath
            : photoLocalPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        ocrRawText: freezed == ocrRawText
            ? _value.ocrRawText
            : ocrRawText // ignore: cast_nullable_to_non_nullable
                  as String?,
        liquidationId: freezed == liquidationId
            ? _value.liquidationId
            : liquidationId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryImpl implements _Delivery {
  const _$DeliveryImpl({
    this.id,
    required this.localId,
    required this.producerId,
    required this.farmId,
    required this.basculistaId,
    @DecimalConverter() required this.weightKg,
    @DecimalConverter() required this.humidityPercent,
    required this.quality,
    required this.varietyDeclared,
    required this.capturedAt,
    this.syncStatus = SyncStatus.pending,
    this.photoLocalPath,
    this.ocrRawText,
    this.liquidationId,
  });

  factory _$DeliveryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryImplFromJson(json);

  @override
  final int? id;
  @override
  final String localId;
  @override
  final int producerId;
  @override
  final int farmId;
  @override
  final int basculistaId;
  @override
  @DecimalConverter()
  final Decimal weightKg;
  @override
  @DecimalConverter()
  final Decimal humidityPercent;
  @override
  final CoffeeQuality quality;
  @override
  final CoffeeVariety varietyDeclared;
  @override
  final DateTime capturedAt;
  @override
  @JsonKey()
  final SyncStatus syncStatus;
  @override
  final String? photoLocalPath;
  @override
  final String? ocrRawText;
  @override
  final int? liquidationId;

  @override
  String toString() {
    return 'Delivery(id: $id, localId: $localId, producerId: $producerId, farmId: $farmId, basculistaId: $basculistaId, weightKg: $weightKg, humidityPercent: $humidityPercent, quality: $quality, varietyDeclared: $varietyDeclared, capturedAt: $capturedAt, syncStatus: $syncStatus, photoLocalPath: $photoLocalPath, ocrRawText: $ocrRawText, liquidationId: $liquidationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.localId, localId) || other.localId == localId) &&
            (identical(other.producerId, producerId) ||
                other.producerId == producerId) &&
            (identical(other.farmId, farmId) || other.farmId == farmId) &&
            (identical(other.basculistaId, basculistaId) ||
                other.basculistaId == basculistaId) &&
            (identical(other.weightKg, weightKg) ||
                other.weightKg == weightKg) &&
            (identical(other.humidityPercent, humidityPercent) ||
                other.humidityPercent == humidityPercent) &&
            (identical(other.quality, quality) || other.quality == quality) &&
            (identical(other.varietyDeclared, varietyDeclared) ||
                other.varietyDeclared == varietyDeclared) &&
            (identical(other.capturedAt, capturedAt) ||
                other.capturedAt == capturedAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus) &&
            (identical(other.photoLocalPath, photoLocalPath) ||
                other.photoLocalPath == photoLocalPath) &&
            (identical(other.ocrRawText, ocrRawText) ||
                other.ocrRawText == ocrRawText) &&
            (identical(other.liquidationId, liquidationId) ||
                other.liquidationId == liquidationId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    localId,
    producerId,
    farmId,
    basculistaId,
    weightKg,
    humidityPercent,
    quality,
    varietyDeclared,
    capturedAt,
    syncStatus,
    photoLocalPath,
    ocrRawText,
    liquidationId,
  );

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      __$$DeliveryImplCopyWithImpl<_$DeliveryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryImplToJson(this);
  }
}

abstract class _Delivery implements Delivery {
  const factory _Delivery({
    final int? id,
    required final String localId,
    required final int producerId,
    required final int farmId,
    required final int basculistaId,
    @DecimalConverter() required final Decimal weightKg,
    @DecimalConverter() required final Decimal humidityPercent,
    required final CoffeeQuality quality,
    required final CoffeeVariety varietyDeclared,
    required final DateTime capturedAt,
    final SyncStatus syncStatus,
    final String? photoLocalPath,
    final String? ocrRawText,
    final int? liquidationId,
  }) = _$DeliveryImpl;

  factory _Delivery.fromJson(Map<String, dynamic> json) =
      _$DeliveryImpl.fromJson;

  @override
  int? get id;
  @override
  String get localId;
  @override
  int get producerId;
  @override
  int get farmId;
  @override
  int get basculistaId;
  @override
  @DecimalConverter()
  Decimal get weightKg;
  @override
  @DecimalConverter()
  Decimal get humidityPercent;
  @override
  CoffeeQuality get quality;
  @override
  CoffeeVariety get varietyDeclared;
  @override
  DateTime get capturedAt;
  @override
  SyncStatus get syncStatus;
  @override
  String? get photoLocalPath;
  @override
  String? get ocrRawText;
  @override
  int? get liquidationId;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
