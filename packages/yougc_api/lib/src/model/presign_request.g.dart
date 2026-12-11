// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presign_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresignRequest _$PresignRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PresignRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['contentType', 'sizeBytes']);
      final val = PresignRequest(
        contentType: $checkedConvert('contentType', (v) => v as String),
        sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PresignRequestToJson(PresignRequest instance) =>
    <String, dynamic>{
      'contentType': instance.contentType,
      'sizeBytes': instance.sizeBytes,
    };
