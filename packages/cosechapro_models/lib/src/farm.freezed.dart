// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farm.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Farm _$FarmFromJson(Map<String, dynamic> json) {
  return _Farm.fromJson(json);
}

/// @nodoc
mixin _$Farm {
  int get id => throw _privateConstructorUsedError;
  int get producerId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get hectares => throw _privateConstructorUsedError;
  int? get altitudeMeters => throw _privateConstructorUsedError;
  List<CoffeeVariety> get varieties => throw _privateConstructorUsedError;
  Region get region => throw _privateConstructorUsedError;

  /// Serializes this Farm to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Farm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FarmCopyWith<Farm> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FarmCopyWith<$Res> {
  factory $FarmCopyWith(Farm value, $Res Function(Farm) then) =
      _$FarmCopyWithImpl<$Res, Farm>;
  @useResult
  $Res call({
    int id,
    int producerId,
    String name,
    double latitude,
    double longitude,
    double hectares,
    int? altitudeMeters,
    List<CoffeeVariety> varieties,
    Region region,
  });
}

/// @nodoc
class _$FarmCopyWithImpl<$Res, $Val extends Farm>
    implements $FarmCopyWith<$Res> {
  _$FarmCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Farm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? hectares = null,
    Object? altitudeMeters = freezed,
    Object? varieties = null,
    Object? region = null,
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
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            hectares: null == hectares
                ? _value.hectares
                : hectares // ignore: cast_nullable_to_non_nullable
                      as double,
            altitudeMeters: freezed == altitudeMeters
                ? _value.altitudeMeters
                : altitudeMeters // ignore: cast_nullable_to_non_nullable
                      as int?,
            varieties: null == varieties
                ? _value.varieties
                : varieties // ignore: cast_nullable_to_non_nullable
                      as List<CoffeeVariety>,
            region: null == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                      as Region,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FarmImplCopyWith<$Res> implements $FarmCopyWith<$Res> {
  factory _$$FarmImplCopyWith(
    _$FarmImpl value,
    $Res Function(_$FarmImpl) then,
  ) = __$$FarmImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int producerId,
    String name,
    double latitude,
    double longitude,
    double hectares,
    int? altitudeMeters,
    List<CoffeeVariety> varieties,
    Region region,
  });
}

/// @nodoc
class __$$FarmImplCopyWithImpl<$Res>
    extends _$FarmCopyWithImpl<$Res, _$FarmImpl>
    implements _$$FarmImplCopyWith<$Res> {
  __$$FarmImplCopyWithImpl(_$FarmImpl _value, $Res Function(_$FarmImpl) _then)
    : super(_value, _then);

  /// Create a copy of Farm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? producerId = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? hectares = null,
    Object? altitudeMeters = freezed,
    Object? varieties = null,
    Object? region = null,
  }) {
    return _then(
      _$FarmImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        producerId: null == producerId
            ? _value.producerId
            : producerId // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        hectares: null == hectares
            ? _value.hectares
            : hectares // ignore: cast_nullable_to_non_nullable
                  as double,
        altitudeMeters: freezed == altitudeMeters
            ? _value.altitudeMeters
            : altitudeMeters // ignore: cast_nullable_to_non_nullable
                  as int?,
        varieties: null == varieties
            ? _value._varieties
            : varieties // ignore: cast_nullable_to_non_nullable
                  as List<CoffeeVariety>,
        region: null == region
            ? _value.region
            : region // ignore: cast_nullable_to_non_nullable
                  as Region,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FarmImpl implements _Farm {
  const _$FarmImpl({
    required this.id,
    required this.producerId,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.hectares,
    this.altitudeMeters,
    final List<CoffeeVariety> varieties = const [],
    required this.region,
  }) : _varieties = varieties;

  factory _$FarmImpl.fromJson(Map<String, dynamic> json) =>
      _$$FarmImplFromJson(json);

  @override
  final int id;
  @override
  final int producerId;
  @override
  final String name;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double hectares;
  @override
  final int? altitudeMeters;
  final List<CoffeeVariety> _varieties;
  @override
  @JsonKey()
  List<CoffeeVariety> get varieties {
    if (_varieties is EqualUnmodifiableListView) return _varieties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_varieties);
  }

  @override
  final Region region;

  @override
  String toString() {
    return 'Farm(id: $id, producerId: $producerId, name: $name, latitude: $latitude, longitude: $longitude, hectares: $hectares, altitudeMeters: $altitudeMeters, varieties: $varieties, region: $region)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FarmImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.producerId, producerId) ||
                other.producerId == producerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.hectares, hectares) ||
                other.hectares == hectares) &&
            (identical(other.altitudeMeters, altitudeMeters) ||
                other.altitudeMeters == altitudeMeters) &&
            const DeepCollectionEquality().equals(
              other._varieties,
              _varieties,
            ) &&
            (identical(other.region, region) || other.region == region));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    producerId,
    name,
    latitude,
    longitude,
    hectares,
    altitudeMeters,
    const DeepCollectionEquality().hash(_varieties),
    region,
  );

  /// Create a copy of Farm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FarmImplCopyWith<_$FarmImpl> get copyWith =>
      __$$FarmImplCopyWithImpl<_$FarmImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FarmImplToJson(this);
  }
}

abstract class _Farm implements Farm {
  const factory _Farm({
    required final int id,
    required final int producerId,
    required final String name,
    required final double latitude,
    required final double longitude,
    required final double hectares,
    final int? altitudeMeters,
    final List<CoffeeVariety> varieties,
    required final Region region,
  }) = _$FarmImpl;

  factory _Farm.fromJson(Map<String, dynamic> json) = _$FarmImpl.fromJson;

  @override
  int get id;
  @override
  int get producerId;
  @override
  String get name;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get hectares;
  @override
  int? get altitudeMeters;
  @override
  List<CoffeeVariety> get varieties;
  @override
  Region get region;

  /// Create a copy of Farm
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FarmImplCopyWith<_$FarmImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
