// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soil_moisture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SoilMoistureImpl _$$SoilMoistureImplFromJson(Map<String, dynamic> json) =>
    _$SoilMoistureImpl(
      id: const StringToIntConverter().fromJson(json['id']),
      plantId: const StringToIntConverter().fromJson(json['plant_id']),
      nodeSendLogId:
          const StringToIntConverter().fromJson(json['node_send_log_id']),
      moisture: const StringToIntConverter().fromJson(json['moisture']),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      plant: json['plant'] == null
          ? null
          : Plant.fromJson(json['plant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SoilMoistureImplToJson(_$SoilMoistureImpl instance) =>
    <String, dynamic>{
      'id': const StringToIntConverter().toJson(instance.id),
      'plant_id': const StringToIntConverter().toJson(instance.plantId),
      'node_send_log_id':
          const StringToIntConverter().toJson(instance.nodeSendLogId),
      'moisture': const StringToIntConverter().toJson(instance.moisture),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'plant': instance.plant,
    };
