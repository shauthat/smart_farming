// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_exception.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppExceptionImpl _$$AppExceptionImplFromJson(Map<String, dynamic> json) =>
    _$AppExceptionImpl(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      type: json['type'] as String?,
      message: json['message'] as String?,
      errors: (json['errors'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ),
    );

Map<String, dynamic> _$$AppExceptionImplToJson(_$AppExceptionImpl instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'type': instance.type,
      'message': instance.message,
      'errors': instance.errors,
    };
