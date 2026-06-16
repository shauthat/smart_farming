// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'humidity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HumidityImpl _$$HumidityImplFromJson(Map<String, dynamic> json) =>
    _$HumidityImpl(
      id: const StringToIntConverter().fromJson(json['id']),
      nodeSendLogId:
          const StringToIntConverter().fromJson(json['node_send_log_id']),
      humidity: const StringToIntConverter().fromJson(json['humidity']),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$HumidityImplToJson(_$HumidityImpl instance) =>
    <String, dynamic>{
      'id': const StringToIntConverter().toJson(instance.id),
      'node_send_log_id':
          const StringToIntConverter().toJson(instance.nodeSendLogId),
      'humidity': const StringToIntConverter().toJson(instance.humidity),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
