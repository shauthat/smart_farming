import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/data/models/air_temperature.dart';
import 'package:smart_farming/data/models/humidity.dart';
import 'package:smart_farming/data/models/plant.dart';

part 'dashboard.freezed.dart';
part 'dashboard.g.dart';

@freezed
class Dashboard with _$Dashboard {
  const factory Dashboard({
    @JsonKey(name: 'air_temperature') AirTemperature? airTemperature,
    @JsonKey(name: 'humidity') Humidity? humidity,
    @JsonKey(name: 'plants') List<Plant>? plants,
  }) = _Dashboard;

  factory Dashboard.fromJson(Map<String, dynamic> json) =>
      _$DashboardFromJson(json);
}
