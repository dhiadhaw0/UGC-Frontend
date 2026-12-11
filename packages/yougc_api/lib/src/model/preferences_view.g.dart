// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preferences_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PreferencesView _$PreferencesViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PreferencesView', json, ($checkedConvert) {
      final val = PreferencesView(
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

Map<String, dynamic> _$PreferencesViewToJson(PreferencesView instance) =>
    <String, dynamic>{
      'locale': ?instance.locale,
      'items': ?instance.items?.map((e) => e.toJson()).toList(),
    };
