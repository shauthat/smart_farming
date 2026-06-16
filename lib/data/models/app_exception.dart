import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'app_exception.freezed.dart';
part 'app_exception.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
class AppException with _$AppException {
  const factory AppException({
    int? statusCode,
    String? type,
    String? message,
    Map<String, List<String>>? errors,
  }) = _AppException;

  factory AppException.fromJson(Map<String, dynamic> json) =>
      _$AppExceptionFromJson(json);

  factory AppException.fromDioException(DioException e) {
    final errors = (e.response?.data['errors'] as Map<String, dynamic>?)
        ?.map((key, value) => MapEntry(key, List<String>.from(value)));

    return AppException(
      statusCode: e.response?.statusCode,
      type: e.type.toString(),
      message: e.response?.data['message'],
      errors: errors,
    );
  }
}
