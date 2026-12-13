// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingEntry _$SettingEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SettingEntry', json, ($checkedConvert) {
      final val = SettingEntry(
        key: $checkedConvert('key', (v) => v as String?),
        value: $checkedConvert('value', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SettingEntryToJson(SettingEntry instance) =>
    <String, dynamic>{
      'key': ?instance.key,
      'value': ?instance.value,
      'description': ?instance.description,
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
    };
