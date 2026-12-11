// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingUpdate _$SettingUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SettingUpdate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['value']);
      final val = SettingUpdate(
        value: $checkedConvert('value', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SettingUpdateToJson(SettingUpdate instance) =>
    <String, dynamic>{'value': instance.value};
