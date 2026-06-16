// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'humidity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Humidity _$HumidityFromJson(Map<String, dynamic> json) {
  return _Humidity.fromJson(json);
}

/// @nodoc
mixin _$Humidity {
  @StringToIntConverter()
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get humidity => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HumidityCopyWith<Humidity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HumidityCopyWith<$Res> {
  factory $HumidityCopyWith(Humidity value, $Res Function(Humidity) then) =
      _$HumidityCopyWithImpl<$Res, Humidity>;
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? humidity,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$HumidityCopyWithImpl<$Res, $Val extends Humidity>
    implements $HumidityCopyWith<$Res> {
  _$HumidityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeSendLogId = freezed,
    Object? humidity = freezed,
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
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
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
abstract class _$$HumidityImplCopyWith<$Res>
    implements $HumidityCopyWith<$Res> {
  factory _$$HumidityImplCopyWith(
          _$HumidityImpl value, $Res Function(_$HumidityImpl) then) =
      __$$HumidityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? humidity,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$HumidityImplCopyWithImpl<$Res>
    extends _$HumidityCopyWithImpl<$Res, _$HumidityImpl>
    implements _$$HumidityImplCopyWith<$Res> {
  __$$HumidityImplCopyWithImpl(
      _$HumidityImpl _value, $Res Function(_$HumidityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeSendLogId = freezed,
    Object? humidity = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$HumidityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeSendLogId: freezed == nodeSendLogId
          ? _value.nodeSendLogId
          : nodeSendLogId // ignore: cast_nullable_to_non_nullable
              as int?,
      humidity: freezed == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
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
class _$HumidityImpl with DiagnosticableTreeMixin implements _Humidity {
  const _$HumidityImpl(
      {@StringToIntConverter() this.id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      this.nodeSendLogId,
      @StringToIntConverter() this.humidity,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$HumidityImpl.fromJson(Map<String, dynamic> json) =>
      _$$HumidityImplFromJson(json);

  @override
  @StringToIntConverter()
  final int? id;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  final int? nodeSendLogId;
  @override
  @StringToIntConverter()
  final int? humidity;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Humidity(id: $id, nodeSendLogId: $nodeSendLogId, humidity: $humidity, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Humidity'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('nodeSendLogId', nodeSendLogId))
      ..add(DiagnosticsProperty('humidity', humidity))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HumidityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nodeSendLogId, nodeSendLogId) ||
                other.nodeSendLogId == nodeSendLogId) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, nodeSendLogId, humidity, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HumidityImplCopyWith<_$HumidityImpl> get copyWith =>
      __$$HumidityImplCopyWithImpl<_$HumidityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HumidityImplToJson(
      this,
    );
  }
}

abstract class _Humidity implements Humidity {
  const factory _Humidity(
      {@StringToIntConverter() final int? id,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      final int? nodeSendLogId,
      @StringToIntConverter() final int? humidity,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt}) = _$HumidityImpl;

  factory _Humidity.fromJson(Map<String, dynamic> json) =
      _$HumidityImpl.fromJson;

  @override
  @StringToIntConverter()
  int? get id;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId;
  @override
  @StringToIntConverter()
  int? get humidity;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$HumidityImplCopyWith<_$HumidityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
