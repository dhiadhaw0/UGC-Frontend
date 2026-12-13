// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_growth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeGrowth _$AdminHomeGrowthFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminHomeGrowth', json, ($checkedConvert) {
  final val = AdminHomeGrowth(
    signups: $checkedConvert(
      'signups',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminHomeSignupDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    paymentVolume: $checkedConvert(
      'paymentVolume',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => AdminHomeVolumeSeries.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    topBrands: $checkedConvert(
      'topBrands',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminHomeTopBrand.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    topCreators: $checkedConvert(
      'topCreators',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminHomeTopCreator.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminHomeGrowthToJson(AdminHomeGrowth instance) =>
    <String, dynamic>{
      'signups': ?instance.signups?.map((e) => e.toJson()).toList(),
      'paymentVolume': ?instance.paymentVolume?.map((e) => e.toJson()).toList(),
      'topBrands': ?instance.topBrands?.map((e) => e.toJson()).toList(),
      'topCreators': ?instance.topCreators?.map((e) => e.toJson()).toList(),
    };
