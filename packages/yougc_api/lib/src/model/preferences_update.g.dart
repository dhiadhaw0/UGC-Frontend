// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preferences_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PreferencesUpdate _$PreferencesUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PreferencesUpdate', json, ($checkedConvert) {
      final val = PreferencesUpdate(
        locale: $checkedConvert('locale', (v) => v as String?),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PreferenceItem.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PreferencesUpdateToJson(PreferencesUpdate instance) =>
    <String, dynamic>{
      'locale': ?instance.locale,
      'items': ?instance.items?.map((e) => e.toJson()).toList(),
    };
