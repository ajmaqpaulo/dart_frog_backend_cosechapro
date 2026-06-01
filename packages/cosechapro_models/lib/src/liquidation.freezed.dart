// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'liquidation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Liquidation _$LiquidationFromJson(Map<String, dynamic> json) {
  return _Liquidation.fromJson(json);
}

/// @nodoc
mixin _$Liquidation {
  int get id => throw _privateConstructorUsedError;
  int get producerId => throw _privateConstructorUsedError;
  DateTime get periodStart => throw _privateConstructorUsedError;
  DateTime get periodEnd => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get basePriceUsdPerQuintal => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get exchangeRateUsdGtq => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get totalWeightKg => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get qualityFactorAvg => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get humidityFactorAvg => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get grossAmountGtq => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get advancesDeductedGtq => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get netAmountGtq => throw _privateConstructorUsedError;
  LiquidationStatus get status => throw _privateConstructorUsedError;
  DateTime get generatedAt => throw _privateConstructorUsedError;
  int get generatedByUserId => throw _privateConstructorUsedError;
  String? get pdfPath => throw _privateConstructorUsedError;
  List<Delivery> get deliveries => throw _privateConstructorUsedError;
  List<Advance> get advances => throw _privateConstructorUsedError;

  /// Serializes this Liquidation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Liquidation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiquidationCopyWith<Liquidation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiquidationCopyWith<$Res> {
  factory $LiquidationCopyWith(
    Liquidation value,
    $Res Function(Liquidation) then,
  ) = _$LiquidationCopyWithImpl<$Res, Liquidation>;
  @useResult
  $Res call({
    int id,
    int producerId,
    DateTime periodStart,
    DateTime periodEnd,
    @DecimalConverter() Decimal basePriceUsdPerQuintal,
    @DecimalConverter() Decimal exchangeRateUsdGtq,
    @DecimalConverter() Decimal totalWeightKg,
    @DecimalConverter() Decimal qualityFactorAvg,
    @DecimalConverter() Decimal humidityFactorAvg,
    @DecimalConverter() Decimal grossAmountGtq,
    @DecimalConverter() Decimal advancesDeductedGtq,
    @DecimalConverter() Decimal netAmountGtq,
    LiquidationStatus status,
    DateTime generatedAt,
    int generatedByUserId,
    String? pdfPath,
    List<Delivery> deliveries,
    List<Advance> advances,
  });
}

/// @nodoc
class _$LiquidationCopyWithImpl<$Res, $Val extends Liquidation>
    implements $LiquidationCopyWith<$Res> {
  _$LiquidationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Liquidation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? basePriceUsdPerQuintal = null,
    Object? exchangeRateUsdGtq = null,
    Object? totalWeightKg = null,
    Object? qualityFactorAvg = null,
    Object? humidityFactorAvg = null,
    Object? grossAmountGtq = null,
    Object? advancesDeductedGtq = null,
    Object? netAmountGtq = null,
    Object? status = null,
    Object? generatedAt = null,
    Object? generatedByUserId = null,
    Object? pdfPath = freezed,
    Object? deliveries = null,
    Object? advances = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            producerId: null == producerId
                ? _value.producerId
                : producerId // ignore: cast_nullable_to_non_nullable
                      as int,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            basePriceUsdPerQuintal: null == basePriceUsdPerQuintal
                ? _value.basePriceUsdPerQuintal
                : basePriceUsdPerQuintal // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            exchangeRateUsdGtq: null == exchangeRateUsdGtq
                ? _value.exchangeRateUsdGtq
                : exchangeRateUsdGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            totalWeightKg: null == totalWeightKg
                ? _value.totalWeightKg
                : totalWeightKg // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            qualityFactorAvg: null == qualityFactorAvg
                ? _value.qualityFactorAvg
                : qualityFactorAvg // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            humidityFactorAvg: null == humidityFactorAvg
                ? _value.humidityFactorAvg
                : humidityFactorAvg // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            grossAmountGtq: null == grossAmountGtq
                ? _value.grossAmountGtq
                : grossAmountGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            advancesDeductedGtq: null == advancesDeductedGtq
                ? _value.advancesDeductedGtq
                : advancesDeductedGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            netAmountGtq: null == netAmountGtq
                ? _value.netAmountGtq
                : netAmountGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as LiquidationStatus,
            generatedAt: null == generatedAt
                ? _value.generatedAt
                : generatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            generatedByUserId: null == generatedByUserId
                ? _value.generatedByUserId
                : generatedByUserId // ignore: cast_nullable_to_non_nullable
                      as int,
            pdfPath: freezed == pdfPath
                ? _value.pdfPath
                : pdfPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            deliveries: null == deliveries
                ? _value.deliveries
                : deliveries // ignore: cast_nullable_to_non_nullable
                      as List<Delivery>,
            advances: null == advances
                ? _value.advances
                : advances // ignore: cast_nullable_to_non_nullable
                      as List<Advance>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LiquidationImplCopyWith<$Res>
    implements $LiquidationCopyWith<$Res> {
  factory _$$LiquidationImplCopyWith(
    _$LiquidationImpl value,
    $Res Function(_$LiquidationImpl) then,
  ) = __$$LiquidationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int producerId,
    DateTime periodStart,
    DateTime periodEnd,
    @DecimalConverter() Decimal basePriceUsdPerQuintal,
    @DecimalConverter() Decimal exchangeRateUsdGtq,
    @DecimalConverter() Decimal totalWeightKg,
    @DecimalConverter() Decimal qualityFactorAvg,
    @DecimalConverter() Decimal humidityFactorAvg,
    @DecimalConverter() Decimal grossAmountGtq,
    @DecimalConverter() Decimal advancesDeductedGtq,
    @DecimalConverter() Decimal netAmountGtq,
    LiquidationStatus status,
    DateTime generatedAt,
    int generatedByUserId,
    String? pdfPath,
    List<Delivery> deliveries,
    List<Advance> advances,
  });
}

/// @nodoc
class __$$LiquidationImplCopyWithImpl<$Res>
    extends _$LiquidationCopyWithImpl<$Res, _$LiquidationImpl>
    implements _$$LiquidationImplCopyWith<$Res> {
  __$$LiquidationImplCopyWithImpl(
    _$LiquidationImpl _value,
    $Res Function(_$LiquidationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Liquidation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? basePriceUsdPerQuintal = null,
    Object? exchangeRateUsdGtq = null,
    Object? totalWeightKg = null,
    Object? qualityFactorAvg = null,
    Object? humidityFactorAvg = null,
    Object? grossAmountGtq = null,
    Object? advancesDeductedGtq = null,
    Object? netAmountGtq = null,
    Object? status = null,
    Object? generatedAt = null,
    Object? generatedByUserId = null,
    Object? pdfPath = freezed,
    Object? deliveries = null,
    Object? advances = null,
  }) {
    return _then(
      _$LiquidationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        producerId: null == producerId
            ? _value.producerId
            : producerId // ignore: cast_nullable_to_non_nullable
                  as int,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        basePriceUsdPerQuintal: null == basePriceUsdPerQuintal
            ? _value.basePriceUsdPerQuintal
            : basePriceUsdPerQuintal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        exchangeRateUsdGtq: null == exchangeRateUsdGtq
            ? _value.exchangeRateUsdGtq
            : exchangeRateUsdGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalWeightKg: null == totalWeightKg
            ? _value.totalWeightKg
            : totalWeightKg // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        qualityFactorAvg: null == qualityFactorAvg
            ? _value.qualityFactorAvg
            : qualityFactorAvg // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        humidityFactorAvg: null == humidityFactorAvg
            ? _value.humidityFactorAvg
            : humidityFactorAvg // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grossAmountGtq: null == grossAmountGtq
            ? _value.grossAmountGtq
            : grossAmountGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advancesDeductedGtq: null == advancesDeductedGtq
            ? _value.advancesDeductedGtq
            : advancesDeductedGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmountGtq: null == netAmountGtq
            ? _value.netAmountGtq
            : netAmountGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as LiquidationStatus,
        generatedAt: null == generatedAt
            ? _value.generatedAt
            : generatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        generatedByUserId: null == generatedByUserId
            ? _value.generatedByUserId
            : generatedByUserId // ignore: cast_nullable_to_non_nullable
                  as int,
        pdfPath: freezed == pdfPath
            ? _value.pdfPath
            : pdfPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        deliveries: null == deliveries
            ? _value._deliveries
            : deliveries // ignore: cast_nullable_to_non_nullable
                  as List<Delivery>,
        advances: null == advances
            ? _value._advances
            : advances // ignore: cast_nullable_to_non_nullable
                  as List<Advance>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LiquidationImpl implements _Liquidation {
  const _$LiquidationImpl({
    required this.id,
    required this.producerId,
    required this.periodStart,
    required this.periodEnd,
    @DecimalConverter() required this.basePriceUsdPerQuintal,
    @DecimalConverter() required this.exchangeRateUsdGtq,
    @DecimalConverter() required this.totalWeightKg,
    @DecimalConverter() required this.qualityFactorAvg,
    @DecimalConverter() required this.humidityFactorAvg,
    @DecimalConverter() required this.grossAmountGtq,
    @DecimalConverter() required this.advancesDeductedGtq,
    @DecimalConverter() required this.netAmountGtq,
    this.status = LiquidationStatus.draft,
    required this.generatedAt,
    required this.generatedByUserId,
    this.pdfPath,
    final List<Delivery> deliveries = const [],
    final List<Advance> advances = const [],
  }) : _deliveries = deliveries,
       _advances = advances;

  factory _$LiquidationImpl.fromJson(Map<String, dynamic> json) =>
      _$$LiquidationImplFromJson(json);

  @override
  final int id;
  @override
  final int producerId;
  @override
  final DateTime periodStart;
  @override
  final DateTime periodEnd;
  @override
  @DecimalConverter()
  final Decimal basePriceUsdPerQuintal;
  @override
  @DecimalConverter()
  final Decimal exchangeRateUsdGtq;
  @override
  @DecimalConverter()
  final Decimal totalWeightKg;
  @override
  @DecimalConverter()
  final Decimal qualityFactorAvg;
  @override
  @DecimalConverter()
  final Decimal humidityFactorAvg;
  @override
  @DecimalConverter()
  final Decimal grossAmountGtq;
  @override
  @DecimalConverter()
  final Decimal advancesDeductedGtq;
  @override
  @DecimalConverter()
  final Decimal netAmountGtq;
  @override
  @JsonKey()
  final LiquidationStatus status;
  @override
  final DateTime generatedAt;
  @override
  final int generatedByUserId;
  @override
  final String? pdfPath;
  final List<Delivery> _deliveries;
  @override
  @JsonKey()
  List<Delivery> get deliveries {
    if (_deliveries is EqualUnmodifiableListView) return _deliveries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deliveries);
  }

  final List<Advance> _advances;
  @override
  @JsonKey()
  List<Advance> get advances {
    if (_advances is EqualUnmodifiableListView) return _advances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_advances);
  }

  @override
  String toString() {
    return 'Liquidation(id: $id, producerId: $producerId, periodStart: $periodStart, periodEnd: $periodEnd, basePriceUsdPerQuintal: $basePriceUsdPerQuintal, exchangeRateUsdGtq: $exchangeRateUsdGtq, totalWeightKg: $totalWeightKg, qualityFactorAvg: $qualityFactorAvg, humidityFactorAvg: $humidityFactorAvg, grossAmountGtq: $grossAmountGtq, advancesDeductedGtq: $advancesDeductedGtq, netAmountGtq: $netAmountGtq, status: $status, generatedAt: $generatedAt, generatedByUserId: $generatedByUserId, pdfPath: $pdfPath, deliveries: $deliveries, advances: $advances)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiquidationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.producerId, producerId) ||
                other.producerId == producerId) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.basePriceUsdPerQuintal, basePriceUsdPerQuintal) ||
                other.basePriceUsdPerQuintal == basePriceUsdPerQuintal) &&
            (identical(other.exchangeRateUsdGtq, exchangeRateUsdGtq) ||
                other.exchangeRateUsdGtq == exchangeRateUsdGtq) &&
            (identical(other.totalWeightKg, totalWeightKg) ||
                other.totalWeightKg == totalWeightKg) &&
            (identical(other.qualityFactorAvg, qualityFactorAvg) ||
                other.qualityFactorAvg == qualityFactorAvg) &&
            (identical(other.humidityFactorAvg, humidityFactorAvg) ||
                other.humidityFactorAvg == humidityFactorAvg) &&
            (identical(other.grossAmountGtq, grossAmountGtq) ||
                other.grossAmountGtq == grossAmountGtq) &&
            (identical(other.advancesDeductedGtq, advancesDeductedGtq) ||
                other.advancesDeductedGtq == advancesDeductedGtq) &&
            (identical(other.netAmountGtq, netAmountGtq) ||
                other.netAmountGtq == netAmountGtq) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.generatedByUserId, generatedByUserId) ||
                other.generatedByUserId == generatedByUserId) &&
            (identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath) &&
            const DeepCollectionEquality().equals(
              other._deliveries,
              _deliveries,
            ) &&
            const DeepCollectionEquality().equals(other._advances, _advances));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    producerId,
    periodStart,
    periodEnd,
    basePriceUsdPerQuintal,
    exchangeRateUsdGtq,
    totalWeightKg,
    qualityFactorAvg,
    humidityFactorAvg,
    grossAmountGtq,
    advancesDeductedGtq,
    netAmountGtq,
    status,
    generatedAt,
    generatedByUserId,
    pdfPath,
    const DeepCollectionEquality().hash(_deliveries),
    const DeepCollectionEquality().hash(_advances),
  );

  /// Create a copy of Liquidation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiquidationImplCopyWith<_$LiquidationImpl> get copyWith =>
      __$$LiquidationImplCopyWithImpl<_$LiquidationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LiquidationImplToJson(this);
  }
}

abstract class _Liquidation implements Liquidation {
  const factory _Liquidation({
    required final int id,
    required final int producerId,
    required final DateTime periodStart,
    required final DateTime periodEnd,
    @DecimalConverter() required final Decimal basePriceUsdPerQuintal,
    @DecimalConverter() required final Decimal exchangeRateUsdGtq,
    @DecimalConverter() required final Decimal totalWeightKg,
    @DecimalConverter() required final Decimal qualityFactorAvg,
    @DecimalConverter() required final Decimal humidityFactorAvg,
    @DecimalConverter() required final Decimal grossAmountGtq,
    @DecimalConverter() required final Decimal advancesDeductedGtq,
    @DecimalConverter() required final Decimal netAmountGtq,
    final LiquidationStatus status,
    required final DateTime generatedAt,
    required final int generatedByUserId,
    final String? pdfPath,
    final List<Delivery> deliveries,
    final List<Advance> advances,
  }) = _$LiquidationImpl;

  factory _Liquidation.fromJson(Map<String, dynamic> json) =
      _$LiquidationImpl.fromJson;

  @override
  int get id;
  @override
  int get producerId;
  @override
  DateTime get periodStart;
  @override
  DateTime get periodEnd;
  @override
  @DecimalConverter()
  Decimal get basePriceUsdPerQuintal;
  @override
  @DecimalConverter()
  Decimal get exchangeRateUsdGtq;
  @override
  @DecimalConverter()
  Decimal get totalWeightKg;
  @override
  @DecimalConverter()
  Decimal get qualityFactorAvg;
  @override
  @DecimalConverter()
  Decimal get humidityFactorAvg;
  @override
  @DecimalConverter()
  Decimal get grossAmountGtq;
  @override
  @DecimalConverter()
  Decimal get advancesDeductedGtq;
  @override
  @DecimalConverter()
  Decimal get netAmountGtq;
  @override
  LiquidationStatus get status;
  @override
  DateTime get generatedAt;
  @override
  int get generatedByUserId;
  @override
  String? get pdfPath;
  @override
  List<Delivery> get deliveries;
  @override
  List<Advance> get advances;

  /// Create a copy of Liquidation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiquidationImplCopyWith<_$LiquidationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
