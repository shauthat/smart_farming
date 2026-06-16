// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Log _$LogFromJson(Map<String, dynamic> json) {
  return _Log.fromJson(json);
}

/// @nodoc
mixin _$Log {
  @StringToIntConverter()
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  int? get nodeId => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get delay => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get jitter => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get sensorReadCount => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get dataSendCount => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get payloadSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'soil_moistures')
  List<SoilMoisture>? get soilMoistures => throw _privateConstructorUsedError;
  Node? get node => throw _privateConstructorUsedError;
  @JsonKey(name: 'air_temperature')
  AirTemperature? get airTemperature => throw _privateConstructorUsedError;
  Humidity? get humidity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LogCopyWith<Log> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogCopyWith<$Res> {
  factory $LogCopyWith(Log value, $Res Function(Log) then) =
      _$LogCopyWithImpl<$Res, Log>;
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() int? nodeId,
      @StringToIntConverter() int? delay,
      @StringToIntConverter() int? jitter,
      @StringToIntConverter() int? sensorReadCount,
      @StringToIntConverter() int? dataSendCount,
      @StringToIntConverter() int? payloadSize,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures,
      Node? node,
      @JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
      Humidity? humidity});

  $NodeCopyWith<$Res>? get node;
  $AirTemperatureCopyWith<$Res>? get airTemperature;
  $HumidityCopyWith<$Res>? get humidity;
}

/// @nodoc
class _$LogCopyWithImpl<$Res, $Val extends Log> implements $LogCopyWith<$Res> {
  _$LogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeId = freezed,
    Object? delay = freezed,
    Object? jitter = freezed,
    Object? sensorReadCount = freezed,
    Object? dataSendCount = freezed,
    Object? payloadSize = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? soilMoistures = freezed,
    Object? node = freezed,
    Object? airTemperature = freezed,
    Object? humidity = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeId: freezed == nodeId
          ? _value.nodeId
          : nodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      delay: freezed == delay
          ? _value.delay
          : delay // ignore: cast_nullable_to_non_nullable
              as int?,
      jitter: freezed == jitter
          ? _value.jitter
          : jitter // ignore: cast_nullable_to_non_nullable
              as int?,
      sensorReadCount: freezed == sensorReadCount
          ? _value.sensorReadCount
          : sensorReadCount // ignore: cast_nullable_to_non_nullable
              as int?,
      dataSendCount: freezed == dataSendCount
          ? _value.dataSendCount
          : dataSendCount // ignore: cast_nullable_to_non_nullable
              as int?,
      payloadSize: freezed == payloadSize
          ? _value.payloadSize
          : payloadSize // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      soilMoistures: freezed == soilMoistures
          ? _value.soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>?,
      node: freezed == node
          ? _value.node
          : node // ignore: cast_nullable_to_non_nullable
              as Node?,
      airTemperature: freezed == airTemperature
          ? _value.airTemperature
          : airTemperature // ignore: cast_nullable_to_non_nullable
              as AirTemperature?,
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as Humidity?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NodeCopyWith<$Res>? get node {
    if (_value.node == null) {
      return null;
    }

    return $NodeCopyWith<$Res>(_value.node!, (value) {
      return _then(_value.copyWith(node: value) as $Val);
    });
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
abstract class _$$LogImplCopyWith<$Res> implements $LogCopyWith<$Res> {
  factory _$$LogImplCopyWith(_$LogImpl value, $Res Function(_$LogImpl) then) =
      __$$LogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() int? nodeId,
      @StringToIntConverter() int? delay,
      @StringToIntConverter() int? jitter,
      @StringToIntConverter() int? sensorReadCount,
      @StringToIntConverter() int? dataSendCount,
      @StringToIntConverter() int? payloadSize,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures,
      Node? node,
      @JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
      Humidity? humidity});

  @override
  $NodeCopyWith<$Res>? get node;
  @override
  $AirTemperatureCopyWith<$Res>? get airTemperature;
  @override
  $HumidityCopyWith<$Res>? get humidity;
}

/// @nodoc
class __$$LogImplCopyWithImpl<$Res> extends _$LogCopyWithImpl<$Res, _$LogImpl>
    implements _$$LogImplCopyWith<$Res> {
  __$$LogImplCopyWithImpl(_$LogImpl _value, $Res Function(_$LogImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeId = freezed,
    Object? delay = freezed,
    Object? jitter = freezed,
    Object? sensorReadCount = freezed,
    Object? dataSendCount = freezed,
    Object? payloadSize = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? soilMoistures = freezed,
    Object? node = freezed,
    Object? airTemperature = freezed,
    Object? humidity = freezed,
  }) {
    return _then(_$LogImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeId: freezed == nodeId
          ? _value.nodeId
          : nodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      delay: freezed == delay
          ? _value.delay
          : delay // ignore: cast_nullable_to_non_nullable
              as int?,
      jitter: freezed == jitter
          ? _value.jitter
          : jitter // ignore: cast_nullable_to_non_nullable
              as int?,
      sensorReadCount: freezed == sensorReadCount
          ? _value.sensorReadCount
          : sensorReadCount // ignore: cast_nullable_to_non_nullable
              as int?,
      dataSendCount: freezed == dataSendCount
          ? _value.dataSendCount
          : dataSendCount // ignore: cast_nullable_to_non_nullable
              as int?,
      payloadSize: freezed == payloadSize
          ? _value.payloadSize
          : payloadSize // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      soilMoistures: freezed == soilMoistures
          ? _value._soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>?,
      node: freezed == node
          ? _value.node
          : node // ignore: cast_nullable_to_non_nullable
              as Node?,
      airTemperature: freezed == airTemperature
          ? _value.airTemperature
          : airTemperature // ignore: cast_nullable_to_non_nullable
              as AirTemperature?,
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as Humidity?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LogImpl with DiagnosticableTreeMixin implements _Log {
  const _$LogImpl(
      {@StringToIntConverter() this.id,
      @JsonKey(name: 'node_id') @StringToIntConverter() this.nodeId,
      @StringToIntConverter() this.delay,
      @StringToIntConverter() this.jitter,
      @StringToIntConverter() this.sensorReadCount,
      @StringToIntConverter() this.dataSendCount,
      @StringToIntConverter() this.payloadSize,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'soil_moistures') final List<SoilMoisture>? soilMoistures,
      this.node,
      @JsonKey(name: 'air_temperature') this.airTemperature,
      this.humidity})
      : _soilMoistures = soilMoistures;

  factory _$LogImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogImplFromJson(json);

  @override
  @StringToIntConverter()
  final int? id;
  @override
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  final int? nodeId;
  @override
  @StringToIntConverter()
  final int? delay;
  @override
  @StringToIntConverter()
  final int? jitter;
  @override
  @StringToIntConverter()
  final int? sensorReadCount;
  @override
  @StringToIntConverter()
  final int? dataSendCount;
  @override
  @StringToIntConverter()
  final int? payloadSize;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final List<SoilMoisture>? _soilMoistures;
  @override
  @JsonKey(name: 'soil_moistures')
  List<SoilMoisture>? get soilMoistures {
    final value = _soilMoistures;
    if (value == null) return null;
    if (_soilMoistures is EqualUnmodifiableListView) return _soilMoistures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Node? node;
  @override
  @JsonKey(name: 'air_temperature')
  final AirTemperature? airTemperature;
  @override
  final Humidity? humidity;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Log(id: $id, nodeId: $nodeId, delay: $delay, jitter: $jitter, sensorReadCount: $sensorReadCount, dataSendCount: $dataSendCount, payloadSize: $payloadSize, createdAt: $createdAt, updatedAt: $updatedAt, soilMoistures: $soilMoistures, node: $node, airTemperature: $airTemperature, humidity: $humidity)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Log'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('nodeId', nodeId))
      ..add(DiagnosticsProperty('delay', delay))
      ..add(DiagnosticsProperty('jitter', jitter))
      ..add(DiagnosticsProperty('sensorReadCount', sensorReadCount))
      ..add(DiagnosticsProperty('dataSendCount', dataSendCount))
      ..add(DiagnosticsProperty('payloadSize', payloadSize))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('soilMoistures', soilMoistures))
      ..add(DiagnosticsProperty('node', node))
      ..add(DiagnosticsProperty('airTemperature', airTemperature))
      ..add(DiagnosticsProperty('humidity', humidity));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nodeId, nodeId) || other.nodeId == nodeId) &&
            (identical(other.delay, delay) || other.delay == delay) &&
            (identical(other.jitter, jitter) || other.jitter == jitter) &&
            (identical(other.sensorReadCount, sensorReadCount) ||
                other.sensorReadCount == sensorReadCount) &&
            (identical(other.dataSendCount, dataSendCount) ||
                other.dataSendCount == dataSendCount) &&
            (identical(other.payloadSize, payloadSize) ||
                other.payloadSize == payloadSize) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality()
                .equals(other._soilMoistures, _soilMoistures) &&
            (identical(other.node, node) || other.node == node) &&
            (identical(other.airTemperature, airTemperature) ||
                other.airTemperature == airTemperature) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      nodeId,
      delay,
      jitter,
      sensorReadCount,
      dataSendCount,
      payloadSize,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_soilMoistures),
      node,
      airTemperature,
      humidity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LogImplCopyWith<_$LogImpl> get copyWith =>
      __$$LogImplCopyWithImpl<_$LogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogImplToJson(
      this,
    );
  }
}

abstract class _Log implements Log {
  const factory _Log(
      {@StringToIntConverter() final int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() final int? nodeId,
      @StringToIntConverter() final int? delay,
      @StringToIntConverter() final int? jitter,
      @StringToIntConverter() final int? sensorReadCount,
      @StringToIntConverter() final int? dataSendCount,
      @StringToIntConverter() final int? payloadSize,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      @JsonKey(name: 'soil_moistures') final List<SoilMoisture>? soilMoistures,
      final Node? node,
      @JsonKey(name: 'air_temperature') final AirTemperature? airTemperature,
      final Humidity? humidity}) = _$LogImpl;

  factory _Log.fromJson(Map<String, dynamic> json) = _$LogImpl.fromJson;

  @override
  @StringToIntConverter()
  int? get id;
  @override
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  int? get nodeId;
  @override
  @StringToIntConverter()
  int? get delay;
  @override
  @StringToIntConverter()
  int? get jitter;
  @override
  @StringToIntConverter()
  int? get sensorReadCount;
  @override
  @StringToIntConverter()
  int? get dataSendCount;
  @override
  @StringToIntConverter()
  int? get payloadSize;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: 'soil_moistures')
  List<SoilMoisture>? get soilMoistures;
  @override
  Node? get node;
  @override
  @JsonKey(name: 'air_temperature')
  AirTemperature? get airTemperature;
  @override
  Humidity? get humidity;
  @override
  @JsonKey(ignore: true)
  _$$LogImplCopyWith<_$LogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
