import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/data/models/plant.dart';
import 'package:smart_farming/utils/json_converters.dart';

part 'soil_moisture.freezed.dart';
part 'soil_moisture.g.dart';

@freezed
class SoilMoisture with _$SoilMoisture {
  const factory SoilMoisture({
    @StringToIntConverter() int? id,
    @JsonKey(name: 'plant_id') @StringToIntConverter() int? plantId,
    @JsonKey(name: 'node_send_log_id')
    @StringToIntConverter()
    int? nodeSendLogId,
    @StringToIntConverter() int? moisture,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    Plant? plant,
  }) = _SoilMoisture;

  factory SoilMoisture.fromJson(Map<String, dynamic> json) =>
      _$SoilMoistureFromJson(json);
}
