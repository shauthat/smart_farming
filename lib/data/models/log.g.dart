// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LogImpl _$$LogImplFromJson(Map<String, dynamic> json) => _$LogImpl(
      id: const StringToIntConverter().fromJson(json['id']),
      nodeId: const StringToIntConverter().fromJson(json['node_id']),
      delay: const StringToIntConverter().fromJson(json['delay']),
      jitter: const StringToIntConverter().fromJson(json['jitter']),
      sensorReadCount:
          const StringToIntConverter().fromJson(json['sensorReadCount']),
      dataSendCount:
          const StringToIntConverter().fromJson(json['dataSendCount']),
      payloadSize: const StringToIntConverter().fromJson(json['payloadSize']),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      soilMoistures: (json['soil_moistures'] as List<dynamic>?)
          ?.map((e) => SoilMoisture.fromJson(e as Map<String, dynamic>))
          .toList(),
      node: json['node'] == null
          ? null
          : Node.fromJson(json['node'] as Map<String, dynamic>),
      airTemperature: json['air_temperature'] == null
          ? null
          : AirTemperature.fromJson(
              json['air_temperature'] as Map<String, dynamic>),
      humidity: json['humidity'] == null
          ? null
          : Humidity.fromJson(json['humidity'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LogImplToJson(_$LogImpl instance) => <String, dynamic>{
      'id': const StringToIntConverter().toJson(instance.id),
      'node_id': const StringToIntConverter().toJson(instance.nodeId),
      'delay': const StringToIntConverter().toJson(instance.delay),
      'jitter': const StringToIntConverter().toJson(instance.jitter),
      'sensorReadCount':
          const StringToIntConverter().toJson(instance.sensorReadCount),
      'dataSendCount':
          const StringToIntConverter().toJson(instance.dataSendCount),
      'payloadSize': const StringToIntConverter().toJson(instance.payloadSize),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'soil_moistures': instance.soilMoistures,
      'node': instance.node,
      'air_temperature': instance.airTemperature,
      'humidity': instance.humidity,
    };
