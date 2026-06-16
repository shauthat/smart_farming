// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'air_temperature.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AirTemperature _$AirTemperatureFromJson(Map<String, dynamic> json) {
  return _AirTemperature.fromJson(json);
}

/// @nodoc
mixin _$AirTemperature {
  @StringToIntConverter()
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get temperature => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AirTemperatureCopyWith<AirTemperature> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AirTemperatureCopyWith<$Res> {
  factory $AirTemperatureCopyWith(
          AirTemperature value, $Res Function(AirTemperature) then) =
      _$AirTemperatureCopyWithImpl<$Res, AirTemperature>;
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? temperature,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$AirTemperatureCopyWithImpl<$Res, $Val extends AirTemperature>
    implements $AirTemperatureCopyWith<$Res> {
  _$AirTemperatureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeSendLogId = freezed,
    Object? temperature = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeSendLogId: freezed == nodeSendLogId
          ? _value.nodeSendLogId
          : nodeSendLogId // ignore: cast_nullable_to_non_nullable
              as int?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AirTemperatureImplCopyWith<$Res>
    implements $AirTemperatureCopyWith<$Res> {
  factory _$$AirTemperatureImplCopyWith(_$AirTemperatureImpl value,
          $Res Function(_$AirTemperatureImpl) then) =
      __$$AirTemperatureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? temperature,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$AirTemperatureImplCopyWithImpl<$Res>
    extends _$AirTemperatureCopyWithImpl<$Res, _$AirTemperatureImpl>
    implements _$$AirTemperatureImplCopyWith<$Res> {
  __$$AirTemperatureImplCopyWithImpl(
      _$AirTemperatureImpl _value, $Res Function(_$AirTemperatureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeSendLogId = freezed,
    Object? temperature = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AirTemperatureImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeSendLogId: freezed == nodeSendLogId
          ? _value.nodeSendLogId
          : nodeSendLogId // ignore: cast_nullable_to_non_nullable
              as int?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AirTemperatureImpl
    with DiagnosticableTreeMixin
    implements _AirTemperature {
  const _$AirTemperatureImpl(
      {@StringToIntConverter() this.id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      this.nodeSendLogId,
      @StringToIntConverter() this.temperature,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$AirTemperatureImpl.fromJson(Map<String, dynamic> json) =>
      _$$AirTemperatureImplFromJson(json);

  @override
  @StringToIntConverter()
  final int? id;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  final int? nodeSendLogId;
  @override
  @StringToIntConverter()
  final int? temperature;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AirTemperature(id: $id, nodeSendLogId: $nodeSendLogId, temperature: $temperature, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AirTemperature'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('nodeSendLogId', nodeSendLogId))
      ..add(DiagnosticsProperty('temperature', temperature))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AirTemperatureImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nodeSendLogId, nodeSendLogId) ||
                other.nodeSendLogId == nodeSendLogId) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, nodeSendLogId, temperature, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AirTemperatureImplCopyWith<_$AirTemperatureImpl> get copyWith =>
      __$$AirTemperatureImplCopyWithImpl<_$AirTemperatureImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AirTemperatureImplToJson(
      this,
    );
  }
}

abstract class _AirTemperature implements AirTemperature {
  const factory _AirTemperature(
          {@StringToIntConverter() final int? id,
          @JsonKey(name: 'node_send_log_id')
          @StringToIntConverter()
          final int? nodeSendLogId,
          @StringToIntConverter() final int? temperature,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$AirTemperatureImpl;

  factory _AirTemperature.fromJson(Map<String, dynamic> json) =
      _$AirTemperatureImpl.fromJson;

  @override
  @StringToIntConverter()
  int? get id;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId;
  @override
  @StringToIntConverter()
  int? get temperature;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$AirTemperatureImplCopyWith<_$AirTemperatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
