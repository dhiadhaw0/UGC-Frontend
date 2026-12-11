// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackageRequest _$PackageRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PackageRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'tier',
          'name',
          'description',
          'price',
          'deliveryDays',
          'revisions',
        ],
      );
      final val = PackageRequest(
        tier: $checkedConvert(
          'tier',
          (v) => $enumDecode(
            _$GigPackageTierEnumMap,
            v,
            unknownValue: GigPackageTier.unknownDefaultOpenApi,
          ),
        ),
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        price: $checkedConvert('price', (v) => v as num),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num).toInt(),
        ),
        revisions: $checkedConvert('revisions', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PackageRequestToJson(PackageRequest instance) =>
    <String, dynamic>{
      'tier': _$GigPackageTierEnumMap[instance.tier]!,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'deliveryDays': instance.deliveryDays,
      'revisions': instance.revisions,
    };

const _$GigPackageTierEnumMap = {
  GigPackageTier.BASIC: 'BASIC',
  GigPackageTier.STANDARD: 'STANDARD',
  GigPackageTier.PREMIUM: 'PREMIUM',
  GigPackageTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};
