import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/data/models/air_temperature.dart';
import 'package:smart_farming/data/models/humidity.dart';
import 'package:smart_farming/data/models/node.dart';
import 'package:smart_farming/data/models/soil_moisture.dart';
import 'package:smart_farming/utils/json_converters.dart';

part 'log.freezed.dart';
part 'log.g.dart';

@freezed
class Log with _$Log {
  const factory Log({
    @StringToIntConverter() int? id,
    @JsonKey(name: 'node_id') @StringToIntConverter() int? nodeId,
    @StringToIntConverter() int? delay,
    @StringToIntConverter() int? jitter,
    @StringToIntConverter() int? sensorReadCount,
    @StringToIntConverter() int? dataSendCount,
    @StringToIntConverter() int? payloadSize,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures,
    Node? node,
    @JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
    Humidity? humidity,
  }) = _Log;

  factory Log.fromJson(Map<String, dynamic> json) => _$LogFromJson(json);
}
