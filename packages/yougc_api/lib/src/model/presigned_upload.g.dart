// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_upload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresignedUpload _$PresignedUploadFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PresignedUpload', json, ($checkedConvert) {
      final val = PresignedUpload(
        uploadUrl: $checkedConvert('uploadUrl', (v) => v as String?),
        method: $checkedConvert('method', (v) => v as String?),
        headers: $checkedConvert(
          'headers',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ),
        ),
        storageKey: $checkedConvert('storageKey', (v) => v as String?),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PresignedUploadToJson(PresignedUpload instance) =>
    <String, dynamic>{
      'uploadUrl': ?instance.uploadUrl,
      'method': ?instance.method,
      'headers': ?instance.headers,
      'storageKey': ?instance.storageKey,
      'expiresAt': ?instance.expiresAt?.toIso8601String(),
    };
