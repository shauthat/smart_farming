import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/utils/json_converters.dart';

part 'air_temperature.freezed.dart';
part 'air_temperature.g.dart';

@freezed
class AirTemperature with _$AirTemperature {
  const factory AirTemperature({
    @StringToIntConverter() int? id,
    @JsonKey(name: 'node_send_log_id')
    @StringToIntConverter()
    int? nodeSendLogId,
    @StringToIntConverter() int? temperature,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _AirTemperature;

  factory AirTemperature.fromJson(Map<String, dynamic> json) =>
      _$AirTemperatureFromJson(json);
}
