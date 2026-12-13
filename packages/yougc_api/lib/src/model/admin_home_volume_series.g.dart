// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_volume_series.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeVolumeSeries _$AdminHomeVolumeSeriesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminHomeVolumeSeries', json, ($checkedConvert) {
  final val = AdminHomeVolumeSeries(
    currency: $checkedConvert('currency', (v) => v as String?),
    days: $checkedConvert(
      'days',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminHomeVolumeDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminHomeVolumeSeriesToJson(
  AdminHomeVolumeSeries instance,
) => <String, dynamic>{
  'currency': ?instance.currency,
  'days': ?instance.days?.map((e) => e.toJson()).toList(),
};
