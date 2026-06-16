import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_farming/utils/json_converters.dart';

part 'humidity.freezed.dart';
part 'humidity.g.dart';

@freezed
class Humidity with _$Humidity {
  const factory Humidity({
    @StringToIntConverter() int? id,
    @JsonKey(name: 'node_send_log_id')
    @StringToIntConverter()
    int? nodeSendLogId,
    @StringToIntConverter() int? humidity,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Humidity;

  factory Humidity.fromJson(Map<String, dynamic> json) =>
      _$HumidityFromJson(json);
}
