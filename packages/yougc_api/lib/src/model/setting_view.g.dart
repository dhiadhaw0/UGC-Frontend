// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingView _$SettingViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SettingView', json, ($checkedConvert) {
      final val = SettingView(
        key: $checkedConvert('key', (v) => v as String?),
        value: $checkedConvert('value', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$SettingViewToJson(SettingView instance) =>
    <String, dynamic>{'key': ?instance.key, 'value': ?instance.value};
