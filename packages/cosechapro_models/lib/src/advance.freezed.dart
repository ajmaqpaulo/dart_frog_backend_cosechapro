// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'advance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Advance _$AdvanceFromJson(Map<String, dynamic> json) {
  return _Advance.fromJson(json);
}

/// @nodoc
mixin _$Advance {
  int get id => throw _privateConstructorUsedError;
  int get producerId => throw _privateConstructorUsedError;
  @DecimalConverter()
  Decimal get amountGtq => throw _privateConstructorUsedError;
  DateTime get givenAt => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  int? get liquidationId => throw _privateConstructorUsedError;
  AdvanceStatus get status => throw _privateConstructorUsedError;

  /// Serializes this Advance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Advance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdvanceCopyWith<Advance> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdvanceCopyWith<$Res> {
  factory $AdvanceCopyWith(Advance value, $Res Function(Advance) then) =
      _$AdvanceCopyWithImpl<$Res, Advance>;
  @useResult
  $Res call({
    int id,
    int producerId,
    @DecimalConverter() Decimal amountGtq,
    DateTime givenAt,
    String? reason,
    int? liquidationId,
    AdvanceStatus status,
  });
}

/// @nodoc
class _$AdvanceCopyWithImpl<$Res, $Val extends Advance>
    implements $AdvanceCopyWith<$Res> {
  _$AdvanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Advance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? amountGtq = null,
    Object? givenAt = null,
    Object? reason = freezed,
    Object? liquidationId = freezed,
    Object? status = null,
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
            amountGtq: null == amountGtq
                ? _value.amountGtq
                : amountGtq // ignore: cast_nullable_to_non_nullable
                      as Decimal,
            givenAt: null == givenAt
                ? _value.givenAt
                : givenAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            liquidationId: freezed == liquidationId
                ? _value.liquidationId
                : liquidationId // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AdvanceStatus,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdvanceImplCopyWith<$Res> implements $AdvanceCopyWith<$Res> {
  factory _$$AdvanceImplCopyWith(
    _$AdvanceImpl value,
    $Res Function(_$AdvanceImpl) then,
  ) = __$$AdvanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int producerId,
    @DecimalConverter() Decimal amountGtq,
    DateTime givenAt,
    String? reason,
    int? liquidationId,
    AdvanceStatus status,
  });
}

/// @nodoc
class __$$AdvanceImplCopyWithImpl<$Res>
    extends _$AdvanceCopyWithImpl<$Res, _$AdvanceImpl>
    implements _$$AdvanceImplCopyWith<$Res> {
  __$$AdvanceImplCopyWithImpl(
    _$AdvanceImpl _value,
    $Res Function(_$AdvanceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Advance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? amountGtq = null,
    Object? givenAt = null,
    Object? reason = freezed,
    Object? liquidationId = freezed,
    Object? status = null,
  }) {
    return _then(
      _$AdvanceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        producerId: null == producerId
            ? _value.producerId
            : producerId // ignore: cast_nullable_to_non_nullable
                  as int,
        amountGtq: null == amountGtq
            ? _value.amountGtq
            : amountGtq // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        givenAt: null == givenAt
            ? _value.givenAt
            : givenAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        liquidationId: freezed == liquidationId
            ? _value.liquidationId
            : liquidationId // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AdvanceStatus,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdvanceImpl implements _Advance {
  const _$AdvanceImpl({
    required this.id,
    required this.producerId,
    @DecimalConverter() required this.amountGtq,
    required this.givenAt,
    this.reason,
    this.liquidationId,
    this.status = AdvanceStatus.pending,
  });

  factory _$AdvanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdvanceImplFromJson(json);

  @override
  final int id;
  @override
  final int producerId;
  @override
  @DecimalConverter()
  final Decimal amountGtq;
  @override
  final DateTime givenAt;
  @override
  final String? reason;
  @override
  final int? liquidationId;
  @override
  @JsonKey()
  final AdvanceStatus status;

  @override
  String toString() {
    return 'Advance(id: $id, producerId: $producerId, amountGtq: $amountGtq, givenAt: $givenAt, reason: $reason, liquidationId: $liquidationId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdvanceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.producerId, producerId) ||
                other.producerId == producerId) &&
            (identical(other.amountGtq, amountGtq) ||
                other.amountGtq == amountGtq) &&
            (identical(other.givenAt, givenAt) || other.givenAt == givenAt) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.liquidationId, liquidationId) ||
                other.liquidationId == liquidationId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    producerId,
    amountGtq,
    givenAt,
    reason,
    liquidationId,
    status,
  );

  /// Create a copy of Advance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdvanceImplCopyWith<_$AdvanceImpl> get copyWith =>
      __$$AdvanceImplCopyWithImpl<_$AdvanceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdvanceImplToJson(this);
  }
}

abstract class _Advance implements Advance {
  const factory _Advance({
    required final int id,
    required final int producerId,
    @DecimalConverter() required final Decimal amountGtq,
    required final DateTime givenAt,
    final String? reason,
    final int? liquidationId,
    final AdvanceStatus status,
  }) = _$AdvanceImpl;

  factory _Advance.fromJson(Map<String, dynamic> json) = _$AdvanceImpl.fromJson;

  @override
  int get id;
  @override
  int get producerId;
  @override
  @DecimalConverter()
  Decimal get amountGtq;
  @override
  DateTime get givenAt;
  @override
  String? get reason;
  @override
  int? get liquidationId;
  @override
  AdvanceStatus get status;

  /// Create a copy of Advance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdvanceImplCopyWith<_$AdvanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
