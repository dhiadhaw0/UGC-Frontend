// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackageView _$PackageViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PackageView', json, ($checkedConvert) {
      final val = PackageView(
        id: $checkedConvert('id', (v) => v as String?),
        tier: $checkedConvert(
          'tier',
          (v) => $enumDecodeNullable(
            _$GigPackageTierEnumMap,
            v,
            unknownValue: GigPackageTier.unknownDefaultOpenApi,
          ),
        ),
        name: $checkedConvert('name', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        price: $checkedConvert('price', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num?)?.toInt(),
        ),
        revisions: $checkedConvert('revisions', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PackageViewToJson(PackageView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'tier': ?_$GigPackageTierEnumMap[instance.tier],
      'name': ?instance.name,
      'description': ?instance.description,
      'price': ?instance.price,
      'currency': ?instance.currency,
      'deliveryDays': ?instance.deliveryDays,
      'revisions': ?instance.revisions,
    };

const _$GigPackageTierEnumMap = {
  GigPackageTier.BASIC: 'BASIC',
  GigPackageTier.STANDARD: 'STANDARD',
  GigPackageTier.PREMIUM: 'PREMIUM',
  GigPackageTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};
