// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlantImpl _$$PlantImplFromJson(Map<String, dynamic> json) => _$PlantImpl(
      id: const StringToIntConverter().fromJson(json['id']),
      nodeId: const StringToIntConverter().fromJson(json['node_id']),
      name: json['name'] as String?,
      location: json['location'] as String?,
      soilMoistureOrder:
          const StringToIntConverter().fromJson(json['soil_moisture_order']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      node: json['node'] == null
          ? null
          : Node.fromJson(json['node'] as Map<String, dynamic>),
      latestSoilMoisture: json['latest_soil_moisture'] == null
          ? null
          : SoilMoisture.fromJson(
              json['latest_soil_moisture'] as Map<String, dynamic>),
      soilMoistures: (json['soil_moistures'] as List<dynamic>?)
          ?.map((e) => SoilMoisture.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PlantImplToJson(_$PlantImpl instance) =>
    <String, dynamic>{
      'id': const StringToIntConverter().toJson(instance.id),
      'node_id': const StringToIntConverter().toJson(instance.nodeId),
      'name': instance.name,
      'location': instance.location,
      'soil_moisture_order':
          const StringToIntConverter().toJson(instance.soilMoistureOrder),
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'node': instance.node,
      'latest_soil_moisture': instance.latestSoilMoisture,
      'soil_moistures': instance.soilMoistures,
    };
