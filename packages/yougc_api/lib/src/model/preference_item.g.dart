// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PreferenceItem _$PreferenceItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PreferenceItem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['channel', 'type', 'enabled']);
      final val = PreferenceItem(
        channel: $checkedConvert(
          'channel',
          (v) => $enumDecode(
            _$NotificationChannelEnumMap,
            v,
            unknownValue: NotificationChannel.unknownDefaultOpenApi,
          ),
        ),
        type: $checkedConvert('type', (v) => v as String),
        enabled: $checkedConvert('enabled', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$PreferenceItemToJson(PreferenceItem instance) =>
    <String, dynamic>{
      'channel': _$NotificationChannelEnumMap[instance.channel]!,
      'type': instance.type,
      'enabled': instance.enabled,
    };

const _$NotificationChannelEnumMap = {
  NotificationChannel.PUSH: 'PUSH',
  NotificationChannel.EMAIL: 'EMAIL',
  NotificationChannel.IN_APP: 'IN_APP',
  NotificationChannel.unknownDefaultOpenApi: 'unknown_default_open_api',
};
