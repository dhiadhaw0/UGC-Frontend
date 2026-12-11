// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_connection_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialConnectionView _$SocialConnectionViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SocialConnectionView', json, ($checkedConvert) {
  final val = SocialConnectionView(
    platform: $checkedConvert(
      'platform',
      (v) => $enumDecodeNullable(
        _$SocialPlatformEnumMap,
        v,
        unknownValue: SocialPlatform.unknownDefaultOpenApi,
      ),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ConnectionStatusEnumMap,
        v,
        unknownValue: ConnectionStatus.unknownDefaultOpenApi,
      ),
    ),
    expiresAt: $checkedConvert(
      'expiresAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    lastSyncedAt: $checkedConvert(
      'lastSyncedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$SocialConnectionViewToJson(
  SocialConnectionView instance,
) => <String, dynamic>{
  'platform': ?_$SocialPlatformEnumMap[instance.platform],
  'status': ?_$ConnectionStatusEnumMap[instance.status],
  'expiresAt': ?instance.expiresAt?.toIso8601String(),
  'lastSyncedAt': ?instance.lastSyncedAt?.toIso8601String(),
};

const _$SocialPlatformEnumMap = {
  SocialPlatform.INSTAGRAM: 'INSTAGRAM',
  SocialPlatform.TIKTOK: 'TIKTOK',
  SocialPlatform.YOUTUBE: 'YOUTUBE',
  SocialPlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ConnectionStatusEnumMap = {
  ConnectionStatus.ACTIVE: 'ACTIVE',
  ConnectionStatus.EXPIRED: 'EXPIRED',
  ConnectionStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
