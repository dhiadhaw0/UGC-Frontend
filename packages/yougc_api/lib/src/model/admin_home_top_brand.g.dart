// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_top_brand.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeTopBrand _$AdminHomeTopBrandFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeTopBrand', json, ($checkedConvert) {
      final val = AdminHomeTopBrand(
        brandId: $checkedConvert('brandId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        payments: $checkedConvert('payments', (v) => (v as num?)?.toInt()),
        volume: $checkedConvert(
          'volume',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeTopBrandToJson(AdminHomeTopBrand instance) =>
    <String, dynamic>{
      'brandId': ?instance.brandId,
      'name': ?instance.name,
      'payments': ?instance.payments,
      'volume': ?instance.volume?.map((e) => e.toJson()).toList(),
    };
