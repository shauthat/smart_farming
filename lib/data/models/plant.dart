import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/data/models/node.dart';
import 'package:smart_farming/data/models/soil_moisture.dart';
import 'package:smart_farming/utils/json_converters.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
class Plant with _$Plant {
  const factory Plant({
    @StringToIntConverter() int? id,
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
    @JsonKey(name: 'soil_moistures') List<SoilMoisture>? soilMoistures,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);
}
