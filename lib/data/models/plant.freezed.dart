// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Plant _$PlantFromJson(Map<String, dynamic> json) {
  return _Plant.fromJson(json);
}

/// @nodoc
mixin _$Plant {
  @StringToIntConverter()
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  int? get nodeId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'soil_moisture_order')
  @StringToIntConverter()
  int? get soilMoistureOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted_at')
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Node? get node => throw _privateConstructorUsedError;
  @JsonKey(name: 'latest_soil_moisture')
  SoilMoisture? get latestSoilMoisture => throw _privateConstructorUsedError;
  @JsonKey(name: 'soil_moistures')
  List<SoilMoisture>? get soilMoistures => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlantCopyWith<Plant> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlantCopyWith<$Res> {
  factory $PlantCopyWith(Plant value, $Res Function(Plant) then) =
      _$PlantCopyWithImpl<$Res, Plant>;
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() int? nodeId,
      String? name,
      String? location,
      @JsonKey(name: 'soil_moisture_order')
      @StringToIntConverter()
      int? soilMoistureOrder,
      @JsonKey(name: 'deleted_at') DateTime? deletedAt,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      Node? node,
      @JsonKey(name: 'latest_soil_moisture') SoilMoisture? latestSoilMoisture,
      @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures});

  $NodeCopyWith<$Res>? get node;
  $SoilMoistureCopyWith<$Res>? get latestSoilMoisture;
}

/// @nodoc
class _$PlantCopyWithImpl<$Res, $Val extends Plant>
    implements $PlantCopyWith<$Res> {
  _$PlantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeId = freezed,
    Object? name = freezed,
    Object? location = freezed,
    Object? soilMoistureOrder = freezed,
    Object? deletedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? node = freezed,
    Object? latestSoilMoisture = freezed,
    Object? soilMoistures = freezed,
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
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      soilMoistureOrder: freezed == soilMoistureOrder
          ? _value.soilMoistureOrder
          : soilMoistureOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      node: freezed == node
          ? _value.node
          : node // ignore: cast_nullable_to_non_nullable
              as Node?,
      latestSoilMoisture: freezed == latestSoilMoisture
          ? _value.latestSoilMoisture
          : latestSoilMoisture // ignore: cast_nullable_to_non_nullable
              as SoilMoisture?,
      soilMoistures: freezed == soilMoistures
          ? _value.soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>?,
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
  $SoilMoistureCopyWith<$Res>? get latestSoilMoisture {
    if (_value.latestSoilMoisture == null) {
      return null;
    }

    return $SoilMoistureCopyWith<$Res>(_value.latestSoilMoisture!, (value) {
      return _then(_value.copyWith(latestSoilMoisture: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlantImplCopyWith<$Res> implements $PlantCopyWith<$Res> {
  factory _$$PlantImplCopyWith(
          _$PlantImpl value, $Res Function(_$PlantImpl) then) =
      __$$PlantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@StringToIntConverter() int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() int? nodeId,
      String? name,
      String? location,
      @JsonKey(name: 'soil_moisture_order')
      @StringToIntConverter()
      int? soilMoistureOrder,
      @JsonKey(name: 'deleted_at') DateTime? deletedAt,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      Node? node,
      @JsonKey(name: 'latest_soil_moisture') SoilMoisture? latestSoilMoisture,
      @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures});

  @override
  $NodeCopyWith<$Res>? get node;
  @override
  $SoilMoistureCopyWith<$Res>? get latestSoilMoisture;
}

/// @nodoc
class __$$PlantImplCopyWithImpl<$Res>
    extends _$PlantCopyWithImpl<$Res, _$PlantImpl>
    implements _$$PlantImplCopyWith<$Res> {
  __$$PlantImplCopyWithImpl(
      _$PlantImpl _value, $Res Function(_$PlantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? nodeId = freezed,
    Object? name = freezed,
    Object? location = freezed,
    Object? soilMoistureOrder = freezed,
    Object? deletedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? node = freezed,
    Object? latestSoilMoisture = freezed,
    Object? soilMoistures = freezed,
  }) {
    return _then(_$PlantImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      nodeId: freezed == nodeId
          ? _value.nodeId
          : nodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      soilMoistureOrder: freezed == soilMoistureOrder
          ? _value.soilMoistureOrder
          : soilMoistureOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      node: freezed == node
          ? _value.node
          : node // ignore: cast_nullable_to_non_nullable
              as Node?,
      latestSoilMoisture: freezed == latestSoilMoisture
          ? _value.latestSoilMoisture
          : latestSoilMoisture // ignore: cast_nullable_to_non_nullable
              as SoilMoisture?,
      soilMoistures: freezed == soilMoistures
          ? _value.soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlantImpl with DiagnosticableTreeMixin implements _Plant {
  const _$PlantImpl(
      {@StringToIntConverter() this.id,
      @JsonKey(name: 'node_id') @StringToIntConverter() this.nodeId,
      this.name,
      this.location,
      @JsonKey(name: 'soil_moisture_order')
      @StringToIntConverter()
      this.soilMoistureOrder,
      @JsonKey(name: 'deleted_at') this.deletedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      this.node,
      @JsonKey(name: 'latest_soil_moisture') this.latestSoilMoisture,
      @JsonKey(name: 'soil_moistures') this.soilMoistures});

  factory _$PlantImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlantImplFromJson(json);

  @override
  @StringToIntConverter()
  final int? id;
  @override
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  final int? nodeId;
  @override
  final String? name;
  @override
  final String? location;
  @override
  @JsonKey(name: 'soil_moisture_order')
  @StringToIntConverter()
  final int? soilMoistureOrder;
  @override
  @JsonKey(name: 'deleted_at')
  final DateTime? deletedAt;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @override
  final Node? node;
  @override
  @JsonKey(name: 'latest_soil_moisture')
  final SoilMoisture? latestSoilMoisture;
  @override
  @JsonKey(name: 'soil_moistures')
  final List<SoilMoisture>? soilMoistures;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Plant(id: $id, nodeId: $nodeId, name: $name, location: $location, soilMoistureOrder: $soilMoistureOrder, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt, node: $node, latestSoilMoisture: $latestSoilMoisture, soilMoistures: $soilMoistures)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Plant'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('nodeId', nodeId))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('location', location))
      ..add(DiagnosticsProperty('soilMoistureOrder', soilMoistureOrder))
      ..add(DiagnosticsProperty('deletedAt', deletedAt))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('node', node))
      ..add(DiagnosticsProperty('latestSoilMoisture', latestSoilMoisture))
      ..add(DiagnosticsProperty('soilMoistures', soilMoistures));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nodeId, nodeId) || other.nodeId == nodeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.soilMoistureOrder, soilMoistureOrder) ||
                other.soilMoistureOrder == soilMoistureOrder) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.node, node) || other.node == node) &&
            (identical(other.latestSoilMoisture, latestSoilMoisture) ||
                other.latestSoilMoisture == latestSoilMoisture) &&
            const DeepCollectionEquality()
                .equals(other.soilMoistures, soilMoistures));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      nodeId,
      name,
      location,
      soilMoistureOrder,
      deletedAt,
      createdAt,
      updatedAt,
      node,
      latestSoilMoisture,
      const DeepCollectionEquality().hash(soilMoistures));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlantImplCopyWith<_$PlantImpl> get copyWith =>
      __$$PlantImplCopyWithImpl<_$PlantImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlantImplToJson(
      this,
    );
  }
}

abstract class _Plant implements Plant {
  const factory _Plant(
      {@StringToIntConverter() final int? id,
      @JsonKey(name: 'node_id') @StringToIntConverter() final int? nodeId,
      final String? name,
      final String? location,
      @JsonKey(name: 'soil_moisture_order')
      @StringToIntConverter()
      final int? soilMoistureOrder,
      @JsonKey(name: 'deleted_at') final DateTime? deletedAt,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      final Node? node,
      @JsonKey(name: 'latest_soil_moisture')
      final SoilMoisture? latestSoilMoisture,
      @JsonKey(name: 'soil_moistures')
      final List<SoilMoisture>? soilMoistures}) = _$PlantImpl;

  factory _Plant.fromJson(Map<String, dynamic> json) = _$PlantImpl.fromJson;

  @override
  @StringToIntConverter()
  int? get id;
  @override
  @JsonKey(name: 'node_id')
  @StringToIntConverter()
  int? get nodeId;
  @override
  String? get name;
  @override
  String? get location;
  @override
  @JsonKey(name: 'soil_moisture_order')
  @StringToIntConverter()
  int? get soilMoistureOrder;
  @override
  @JsonKey(name: 'deleted_at')
  DateTime? get deletedAt;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  Node? get node;
  @override
  @JsonKey(name: 'latest_soil_moisture')
  SoilMoisture? get latestSoilMoisture;
  @override
  @JsonKey(name: 'soil_moistures')
  List<SoilMoisture>? get soilMoistures;
  @override
  @JsonKey(ignore: true)
  _$$PlantImplCopyWith<_$PlantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
