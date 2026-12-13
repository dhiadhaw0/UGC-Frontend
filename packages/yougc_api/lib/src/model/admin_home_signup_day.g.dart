// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_signup_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeSignupDay _$AdminHomeSignupDayFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeSignupDay', json, ($checkedConvert) {
      final val = AdminHomeSignupDay(
        date: $checkedConvert(
          'date',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        brands: $checkedConvert('brands', (v) => (v as num?)?.toInt()),
        creators: $checkedConvert('creators', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeSignupDayToJson(AdminHomeSignupDay instance) =>
    <String, dynamic>{
      'date': ?instance.date?.toIso8601String(),
      'brands': ?instance.brands,
      'creators': ?instance.creators,
    };
