// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_check.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeCheck _$AdminHomeCheckFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeCheck', json, ($checkedConvert) {
      final val = AdminHomeCheck(
        code: $checkedConvert('code', (v) => v as String?),
        ok: $checkedConvert('ok', (v) => v as bool?),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
        differences: $checkedConvert(
          'differences',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeCheckToJson(AdminHomeCheck instance) =>
    <String, dynamic>{
      'code': ?instance.code,
      'ok': ?instance.ok,
      'count': ?instance.count,
      'differences': ?instance.differences?.map((e) => e.toJson()).toList(),
    };
