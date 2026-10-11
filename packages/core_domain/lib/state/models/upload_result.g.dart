// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadResult _$UploadResultFromJson(Map<String, dynamic> json) =>
    _UploadResult(
      isSuccess: json['isSuccess'] as bool,
      message: json['message'] as String?,
      detection: $enumDecodeNullable(_$TargetEnumMap, json['detection']),
      detectionParams: json['detectionParams'] == null
          ? null
          : DetectionParams.fromJson(
              json['detectionParams'] as Map<String, dynamic>,
            ),
      deliveryConfig: json['deliveryConfig'] == null
          ? null
          : UploadConfig.fromJson(
              json['deliveryConfig'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$UploadResultToJson(_UploadResult instance) =>
    <String, dynamic>{
      'isSuccess': instance.isSuccess,
      'message': instance.message,
      'detection': _$TargetEnumMap[instance.detection],
      'detectionParams': instance.detectionParams,
      'deliveryConfig': instance.deliveryConfig,
    };

const _$TargetEnumMap = {Target.people: 'people', Target.vehicle: 'vehicle'};
