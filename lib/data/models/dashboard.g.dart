// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardImpl _$$DashboardImplFromJson(Map<String, dynamic> json) =>
    _$DashboardImpl(
      airTemperature: json['air_temperature'] == null
          ? null
          : AirTemperature.fromJson(
              json['air_temperature'] as Map<String, dynamic>),
      humidity: json['humidity'] == null
          ? null
          : Humidity.fromJson(json['humidity'] as Map<String, dynamic>),
      plants: (json['plants'] as List<dynamic>?)
          ?.map((e) => Plant.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DashboardImplToJson(_$DashboardImpl instance) =>
    <String, dynamic>{
      'air_temperature': instance.airTemperature,
      'humidity': instance.humidity,
      'plants': instance.plants,
    };
