// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soil_moisture.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SoilMoisture _$SoilMoistureFromJson(Map<String, dynamic> json) {
  return _SoilMoisture.fromJson(json);
}

/// @nodoc
mixin _$SoilMoisture {
  @StringToIntConverter()
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'plant_id')
  @StringToIntConverter()
  int? get plantId => throw _privateConstructorUsedError;
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId => throw _privateConstructorUsedError;
  @StringToIntConverter()
  int? get moisture => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Plant? get plant => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SoilMoistureCopyWith<SoilMoisture> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SoilMoistureCopyWith<$Res> {
  factory $SoilMoistureCopyWith(
          SoilMoisture value, $Res Function(SoilMoisture) then) =
      _$SoilMoistureCopyWithImpl<$Res, SoilMoisture>;
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'plant_id') @StringToIntConverter() int? plantId,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? moisture,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      Plant? plant});

  $PlantCopyWith<$Res>? get plant;
}

/// @nodoc
class _$SoilMoistureCopyWithImpl<$Res, $Val extends SoilMoisture>
    implements $SoilMoistureCopyWith<$Res> {
  _$SoilMoistureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? plantId = freezed,
    Object? nodeSendLogId = freezed,
    Object? moisture = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? plant = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      plantId: freezed == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeSendLogId: freezed == nodeSendLogId
          ? _value.nodeSendLogId
          : nodeSendLogId // ignore: cast_nullable_to_non_nullable
              as int?,
      moisture: freezed == moisture
          ? _value.moisture
          : moisture // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as Plant?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlantCopyWith<$Res>? get plant {
    if (_value.plant == null) {
      return null;
    }

    return $PlantCopyWith<$Res>(_value.plant!, (value) {
      return _then(_value.copyWith(plant: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SoilMoistureImplCopyWith<$Res>
    implements $SoilMoistureCopyWith<$Res> {
  factory _$$SoilMoistureImplCopyWith(
          _$SoilMoistureImpl value, $Res Function(_$SoilMoistureImpl) then) =
      __$$SoilMoistureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'plant_id') @StringToIntConverter() int? plantId,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      int? nodeSendLogId,
      @StringToIntConverter() int? moisture,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      Plant? plant});

  @override
  $PlantCopyWith<$Res>? get plant;
}

/// @nodoc
class __$$SoilMoistureImplCopyWithImpl<$Res>
    extends _$SoilMoistureCopyWithImpl<$Res, _$SoilMoistureImpl>
    implements _$$SoilMoistureImplCopyWith<$Res> {
  __$$SoilMoistureImplCopyWithImpl(
      _$SoilMoistureImpl _value, $Res Function(_$SoilMoistureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? plantId = freezed,
    Object? nodeSendLogId = freezed,
    Object? moisture = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? plant = freezed,
  }) {
    return _then(_$SoilMoistureImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      plantId: freezed == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeSendLogId: freezed == nodeSendLogId
          ? _value.nodeSendLogId
          : nodeSendLogId // ignore: cast_nullable_to_non_nullable
              as int?,
      moisture: freezed == moisture
          ? _value.moisture
          : moisture // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as Plant?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SoilMoistureImpl with DiagnosticableTreeMixin implements _SoilMoisture {
  const _$SoilMoistureImpl(
      {@StringToIntConverter() this.id,
      @JsonKey(name: 'plant_id') @StringToIntConverter() this.plantId,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      this.nodeSendLogId,
      @StringToIntConverter() this.moisture,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      this.plant});

  factory _$SoilMoistureImpl.fromJson(Map<String, dynamic> json) =>
      _$$SoilMoistureImplFromJson(json);

  @override
  @StringToIntConverter()
  final int? id;
  @override
  @JsonKey(name: 'plant_id')
  @StringToIntConverter()
  final int? plantId;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  final int? nodeSendLogId;
  @override
  @StringToIntConverter()
  final int? moisture;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @override
  final Plant? plant;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoisture(id: $id, plantId: $plantId, nodeSendLogId: $nodeSendLogId, moisture: $moisture, createdAt: $createdAt, updatedAt: $updatedAt, plant: $plant)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SoilMoisture'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('plantId', plantId))
      ..add(DiagnosticsProperty('nodeSendLogId', nodeSendLogId))
      ..add(DiagnosticsProperty('moisture', moisture))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('plant', plant));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SoilMoistureImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.plantId, plantId) || other.plantId == plantId) &&
            (identical(other.nodeSendLogId, nodeSendLogId) ||
                other.nodeSendLogId == nodeSendLogId) &&
            (identical(other.moisture, moisture) ||
                other.moisture == moisture) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.plant, plant) || other.plant == plant));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, plantId, nodeSendLogId,
      moisture, createdAt, updatedAt, plant);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SoilMoistureImplCopyWith<_$SoilMoistureImpl> get copyWith =>
      __$$SoilMoistureImplCopyWithImpl<_$SoilMoistureImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SoilMoistureImplToJson(
      this,
    );
  }
}

abstract class _SoilMoisture implements SoilMoisture {
  const factory _SoilMoisture(
      {@StringToIntConverter() final int? id,
      @JsonKey(name: 'plant_id') @StringToIntConverter() final int? plantId,
      @JsonKey(name: 'node_send_log_id')
      @StringToIntConverter()
      final int? nodeSendLogId,
      @StringToIntConverter() final int? moisture,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      final Plant? plant}) = _$SoilMoistureImpl;

  factory _SoilMoisture.fromJson(Map<String, dynamic> json) =
      _$SoilMoistureImpl.fromJson;

  @override
  @StringToIntConverter()
  int? get id;
  @override
  @JsonKey(name: 'plant_id')
  @StringToIntConverter()
  int? get plantId;
  @override
  @JsonKey(name: 'node_send_log_id')
  @StringToIntConverter()
  int? get nodeSendLogId;
  @override
  @StringToIntConverter()
  int? get moisture;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  Plant? get plant;
  @override
  @JsonKey(ignore: true)
  _$$SoilMoistureImplCopyWith<_$SoilMoistureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
