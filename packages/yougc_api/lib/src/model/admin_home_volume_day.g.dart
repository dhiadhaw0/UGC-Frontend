// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_volume_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeVolumeDay _$AdminHomeVolumeDayFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeVolumeDay', json, ($checkedConvert) {
      final val = AdminHomeVolumeDay(
        date: $checkedConvert(
          'date',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        amount: $checkedConvert('amount', (v) => v as num?),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeVolumeDayToJson(AdminHomeVolumeDay instance) =>
    <String, dynamic>{
      'date': ?instance.date?.toIso8601String(),
      'amount': ?instance.amount,
      'count': ?instance.count,
    };
