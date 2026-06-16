import 'package:json_annotation/json_annotation.dart';

class StringToIntConverter implements JsonConverter<int?, dynamic> {
  const StringToIntConverter();

  @override
  int? fromJson(dynamic json) {
    if (json is String) {
      return int.tryParse(json);
    } else if (json is int) {
      return json;
    } else {
      return null;
    }
  }

  @override
  dynamic toJson(int? object) {
    return object;
  }
}

class StringToDoubleConverter implements JsonConverter<double?, dynamic> {
  const StringToDoubleConverter();

  @override
  double? fromJson(dynamic json) {
    if (json is String) {
      return double.tryParse(json);
    } else if (json is double) {
      return json;
    } else {
      return null;
    }
  }

  @override
  dynamic toJson(double? object) {
    return object;
  }
}

class StringToDateTimeConverter implements JsonConverter<DateTime?, dynamic> {
  const StringToDateTimeConverter();

  @override
  DateTime? fromJson(dynamic json) {
    if (json is String) {
      return DateTime.tryParse(json);
    } else if (json is int) {
      return DateTime.fromMillisecondsSinceEpoch(json);
    } else {
      return null;
    }
  }

  @override
  dynamic toJson(DateTime? object) {
    return object?.toIso8601String();
  }
}
