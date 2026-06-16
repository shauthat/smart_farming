// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Dashboard _$DashboardFromJson(Map<String, dynamic> json) {
  return _Dashboard.fromJson(json);
}

/// @nodoc
mixin _$Dashboard {
  @JsonKey(name: 'air_temperature')
  AirTemperature? get airTemperature => throw _privateConstructorUsedError;
  @JsonKey(name: 'humidity')
  Humidity? get humidity => throw _privateConstructorUsedError;
  @JsonKey(name: 'plants')
  List<Plant>? get plants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DashboardCopyWith<Dashboard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardCopyWith<$Res> {
  factory $DashboardCopyWith(Dashboard value, $Res Function(Dashboard) then) =
      _$DashboardCopyWithImpl<$Res, Dashboard>;
  @useResult
  $Res call(
      {@JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
      @JsonKey(name: 'humidity') Humidity? humidity,
      @JsonKey(name: 'plants') List<Plant>? plants});

  $AirTemperatureCopyWith<$Res>? get airTemperature;
  $HumidityCopyWith<$Res>? get humidity;
}

/// @nodoc
class _$DashboardCopyWithImpl<$Res, $Val extends Dashboard>
    implements $DashboardCopyWith<$Res> {
  _$DashboardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? airTemperature = freezed,
    Object? humidity = freezed,
    Object? plants = freezed,
  }) {
    return _then(_value.copyWith(
      airTemperature: freezed == airTemperature
          ? _value.airTemperature
          : airTemperature // ignore: cast_nullable_to_non_nullable
              as AirTemperature?,
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as Humidity?,
      plants: freezed == plants
          ? _value.plants
          : plants // ignore: cast_nullable_to_non_nullable
              as List<Plant>?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AirTemperatureCopyWith<$Res>? get airTemperature {
    if (_value.airTemperature == null) {
      return null;
    }

    return $AirTemperatureCopyWith<$Res>(_value.airTemperature!, (value) {
      return _then(_value.copyWith(airTemperature: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $HumidityCopyWith<$Res>? get humidity {
    if (_value.humidity == null) {
      return null;
    }

    return $HumidityCopyWith<$Res>(_value.humidity!, (value) {
      return _then(_value.copyWith(humidity: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DashboardImplCopyWith<$Res>
    implements $DashboardCopyWith<$Res> {
  factory _$$DashboardImplCopyWith(
          _$DashboardImpl value, $Res Function(_$DashboardImpl) then) =
      __$$DashboardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
      @JsonKey(name: 'humidity') Humidity? humidity,
      @JsonKey(name: 'plants') List<Plant>? plants});

  @override
  $AirTemperatureCopyWith<$Res>? get airTemperature;
  @override
  $HumidityCopyWith<$Res>? get humidity;
}

/// @nodoc
class __$$DashboardImplCopyWithImpl<$Res>
    extends _$DashboardCopyWithImpl<$Res, _$DashboardImpl>
    implements _$$DashboardImplCopyWith<$Res> {
  __$$DashboardImplCopyWithImpl(
      _$DashboardImpl _value, $Res Function(_$DashboardImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? airTemperature = freezed,
    Object? humidity = freezed,
    Object? plants = freezed,
  }) {
    return _then(_$DashboardImpl(
      airTemperature: freezed == airTemperature
          ? _value.airTemperature
          : airTemperature // ignore: cast_nullable_to_non_nullable
              as AirTemperature?,
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as Humidity?,
      plants: freezed == plants
          ? _value._plants
          : plants // ignore: cast_nullable_to_non_nullable
              as List<Plant>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardImpl with DiagnosticableTreeMixin implements _Dashboard {
  const _$DashboardImpl(
      {@JsonKey(name: 'air_temperature') this.airTemperature,
      @JsonKey(name: 'humidity') this.humidity,
      @JsonKey(name: 'plants') final List<Plant>? plants})
      : _plants = plants;

  factory _$DashboardImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardImplFromJson(json);

  @override
  @JsonKey(name: 'air_temperature')
  final AirTemperature? airTemperature;
  @override
  @JsonKey(name: 'humidity')
  final Humidity? humidity;
  final List<Plant>? _plants;
  @override
  @JsonKey(name: 'plants')
  List<Plant>? get plants {
    final value = _plants;
    if (value == null) return null;
    if (_plants is EqualUnmodifiableListView) return _plants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Dashboard(airTemperature: $airTemperature, humidity: $humidity, plants: $plants)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Dashboard'))
      ..add(DiagnosticsProperty('airTemperature', airTemperature))
      ..add(DiagnosticsProperty('humidity', humidity))
      ..add(DiagnosticsProperty('plants', plants));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardImpl &&
            (identical(other.airTemperature, airTemperature) ||
                other.airTemperature == airTemperature) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity) &&
            const DeepCollectionEquality().equals(other._plants, _plants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, airTemperature, humidity,
      const DeepCollectionEquality().hash(_plants));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardImplCopyWith<_$DashboardImpl> get copyWith =>
      __$$DashboardImplCopyWithImpl<_$DashboardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardImplToJson(
      this,
    );
  }
}

abstract class _Dashboard implements Dashboard {
  const factory _Dashboard(
      {@JsonKey(name: 'air_temperature') final AirTemperature? airTemperature,
      @JsonKey(name: 'humidity') final Humidity? humidity,
      @JsonKey(name: 'plants') final List<Plant>? plants}) = _$DashboardImpl;

  factory _Dashboard.fromJson(Map<String, dynamic> json) =
      _$DashboardImpl.fromJson;

  @override
  @JsonKey(name: 'air_temperature')
  AirTemperature? get airTemperature;
  @override
  @JsonKey(name: 'humidity')
  Humidity? get humidity;
  @override
  @JsonKey(name: 'plants')
  List<Plant>? get plants;
  @override
  @JsonKey(ignore: true)
  _$$DashboardImplCopyWith<_$DashboardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
