// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'market_price.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MarketPrice _$MarketPriceFromJson(Map<String, dynamic> json) {
  return _MarketPrice.fromJson(json);
}

/// @nodoc
mixin _$MarketPrice {
  DateTime get timestamp => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get priceUsdPerPound => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get priceUsdPerQuintal => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get priceGtqPerQuintal => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get exchangeRateUsdGtq => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;

  /// Serializes this MarketPrice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MarketPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MarketPriceCopyWith<MarketPrice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketPriceCopyWith<$Res> {
  factory $MarketPriceCopyWith(
    MarketPrice value,
    $Res Function(MarketPrice) then,
  ) = _$MarketPriceCopyWithImpl<$Res, MarketPrice>;
  @useResult
  $Res call({
    DateTime timestamp,
    @DecimalConverter() Decimal priceUsdPerPound,
    @DecimalConverter() Decimal priceUsdPerQuintal,
    @DecimalConverter() Decimal priceGtqPerQuintal,
    @DecimalConverter() Decimal exchangeRateUsdGtq,
    String source,
  });
}

/// @nodoc
class _$MarketPriceCopyWithImpl<$Res, $Val extends MarketPrice>
    implements $MarketPriceCopyWith<$Res> {
  _$MarketPriceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MarketPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? priceUsdPerPound = null,
    Object? priceUsdPerQuintal = null,
    Object? priceGtqPerQuintal = null,
    Object? exchangeRateUsdGtq = null,
    Object? source = null,
  }) {
    return _then(
      _value.copyWith(
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            priceUsdPerPound: null == priceUsdPerPound
                ? _value.priceUsdPerPound
                : priceUsdPerPound // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            priceUsdPerQuintal: null == priceUsdPerQuintal
                ? _value.priceUsdPerQuintal
                : priceUsdPerQuintal // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            priceGtqPerQuintal: null == priceGtqPerQuintal
                ? _value.priceGtqPerQuintal
                : priceGtqPerQuintal // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            exchangeRateUsdGtq: null == exchangeRateUsdGtq
                ? _value.exchangeRateUsdGtq
                : exchangeRateUsdGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MarketPriceImplCopyWith<$Res>
    implements $MarketPriceCopyWith<$Res> {
  factory _$$MarketPriceImplCopyWith(
    _$MarketPriceImpl value,
    $Res Function(_$MarketPriceImpl) then,
  ) = __$$MarketPriceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DateTime timestamp,
    @DecimalConverter() Decimal priceUsdPerPound,
    @DecimalConverter() Decimal priceUsdPerQuintal,
    @DecimalConverter() Decimal priceGtqPerQuintal,
    @DecimalConverter() Decimal exchangeRateUsdGtq,
    String source,
  });
}

/// @nodoc
class __$$MarketPriceImplCopyWithImpl<$Res>
    extends _$MarketPriceCopyWithImpl<$Res, _$MarketPriceImpl>
    implements _$$MarketPriceImplCopyWith<$Res> {
  __$$MarketPriceImplCopyWithImpl(
    _$MarketPriceImpl _value,
    $Res Function(_$MarketPriceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MarketPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? priceUsdPerPound = null,
    Object? priceUsdPerQuintal = null,
    Object? priceGtqPerQuintal = null,
    Object? exchangeRateUsdGtq = null,
    Object? source = null,
  }) {
    return _then(
      _$MarketPriceImpl(
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        priceUsdPerPound: null == priceUsdPerPound
            ? _value.priceUsdPerPound
            : priceUsdPerPound // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priceUsdPerQuintal: null == priceUsdPerQuintal
            ? _value.priceUsdPerQuintal
            : priceUsdPerQuintal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priceGtqPerQuintal: null == priceGtqPerQuintal
            ? _value.priceGtqPerQuintal
            : priceGtqPerQuintal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        exchangeRateUsdGtq: null == exchangeRateUsdGtq
            ? _value.exchangeRateUsdGtq
            : exchangeRateUsdGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketPriceImpl implements _MarketPrice {
  const _$MarketPriceImpl({
    required this.timestamp,
    @DecimalConverter() required this.priceUsdPerPound,
    @DecimalConverter() required this.priceUsdPerQuintal,
    @DecimalConverter() required this.priceGtqPerQuintal,
    @DecimalConverter() required this.exchangeRateUsdGtq,
    this.source = 'MOCK',
  });

  factory _$MarketPriceImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketPriceImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  @DecimalConverter()
  final Decimal priceUsdPerPound;
  @override
  @DecimalConverter()
  final Decimal priceUsdPerQuintal;
  @override
  @DecimalConverter()
  final Decimal priceGtqPerQuintal;
  @override
  @DecimalConverter()
  final Decimal exchangeRateUsdGtq;
  @override
  @JsonKey()
  final String source;

  @override
  String toString() {
    return 'MarketPrice(timestamp: $timestamp, priceUsdPerPound: $priceUsdPerPound, priceUsdPerQuintal: $priceUsdPerQuintal, priceGtqPerQuintal: $priceGtqPerQuintal, exchangeRateUsdGtq: $exchangeRateUsdGtq, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketPriceImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.priceUsdPerPound, priceUsdPerPound) ||
                other.priceUsdPerPound == priceUsdPerPound) &&
            (identical(other.priceUsdPerQuintal, priceUsdPerQuintal) ||
                other.priceUsdPerQuintal == priceUsdPerQuintal) &&
            (identical(other.priceGtqPerQuintal, priceGtqPerQuintal) ||
                other.priceGtqPerQuintal == priceGtqPerQuintal) &&
            (identical(other.exchangeRateUsdGtq, exchangeRateUsdGtq) ||
                other.exchangeRateUsdGtq == exchangeRateUsdGtq) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    timestamp,
    priceUsdPerPound,
    priceUsdPerQuintal,
    priceGtqPerQuintal,
    exchangeRateUsdGtq,
    source,
  );

  /// Create a copy of MarketPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketPriceImplCopyWith<_$MarketPriceImpl> get copyWith =>
      __$$MarketPriceImplCopyWithImpl<_$MarketPriceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketPriceImplToJson(this);
  }
}

abstract class _MarketPrice implements MarketPrice {
  const factory _MarketPrice({
    required final DateTime timestamp,
    @DecimalConverter() required final Decimal priceUsdPerPound,
    @DecimalConverter() required final Decimal priceUsdPerQuintal,
    @DecimalConverter() required final Decimal priceGtqPerQuintal,
    @DecimalConverter() required final Decimal exchangeRateUsdGtq,
    final String source,
  }) = _$MarketPriceImpl;

  factory _MarketPrice.fromJson(Map<String, dynamic> json) =
      _$MarketPriceImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  @DecimalConverter()
  Decimal get priceUsdPerPound;
  @override
  @DecimalConverter()
  Decimal get priceUsdPerQuintal;
  @override
  @DecimalConverter()
  Decimal get priceGtqPerQuintal;
  @override
  @DecimalConverter()
  Decimal get exchangeRateUsdGtq;
  @override
  String get source;

  /// Create a copy of MarketPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MarketPriceImplCopyWith<_$MarketPriceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
