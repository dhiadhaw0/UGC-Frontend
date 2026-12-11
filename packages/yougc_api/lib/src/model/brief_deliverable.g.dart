// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brief_deliverable.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BriefDeliverable _$BriefDeliverableFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BriefDeliverable', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['format']);
      final val = BriefDeliverable(
        format: $checkedConvert('format', (v) => v as String),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
        durationSeconds: $checkedConvert(
          'durationSeconds',
          (v) => (v as num?)?.toInt(),
        ),
        platform: $checkedConvert(
          'platform',
          (v) => $enumDecodeNullable(
            _$SocialPlatformEnumMap,
            v,
            unknownValue: SocialPlatform.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BriefDeliverableToJson(BriefDeliverable instance) =>
    <String, dynamic>{
      'format': instance.format,
      'count': ?instance.count,
      'durationSeconds': ?instance.durationSeconds,
      'platform': ?_$SocialPlatformEnumMap[instance.platform],
    };

const _$SocialPlatformEnumMap = {
  SocialPlatform.INSTAGRAM: 'INSTAGRAM',
  SocialPlatform.TIKTOK: 'TIKTOK',
  SocialPlatform.YOUTUBE: 'YOUTUBE',
  SocialPlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};
