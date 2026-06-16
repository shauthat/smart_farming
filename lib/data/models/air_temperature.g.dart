// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_temperature.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AirTemperatureImpl _$$AirTemperatureImplFromJson(Map<String, dynamic> json) =>
    _$AirTemperatureImpl(
      id: const StringToIntConverter().fromJson(json['id']),
      nodeSendLogId:
          const StringToIntConverter().fromJson(json['node_send_log_id']),
      temperature: const StringToIntConverter().fromJson(json['temperature']),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$AirTemperatureImplToJson(
        _$AirTemperatureImpl instance) =>
    <String, dynamic>{
      'id': const StringToIntConverter().toJson(instance.id),
      'node_send_log_id':
          const StringToIntConverter().toJson(instance.nodeSendLogId),
      'temperature': const StringToIntConverter().toJson(instance.temperature),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
