// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_terms.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractTerms _$ContractTermsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractTerms', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['usageScopes', 'exclusivityMonths']);
  final val = ContractTerms(
    usageScopes: $checkedConvert(
      'usageScopes',
      (v) => (v as List<dynamic>)
          .map((e) => $enumDecode(_$UsageScopeEnumMap, e, unknownValue: UsageScope.unknownDefaultOpenApi))
          .toList(),
    ),
    territoryCodes: $checkedConvert(
      'territoryCodes',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    perpetual: $checkedConvert('perpetual', (v) => v as bool?),
    usageMonths: $checkedConvert('usageMonths', (v) => (v as num?)?.toInt()),
    exclusivityMonths: $checkedConvert(
      'exclusivityMonths',
      (v) => (v as num).toInt(),
    ),
    exclusivityNote: $checkedConvert('exclusivityNote', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$ContractTermsToJson(ContractTerms instance) =>
    <String, dynamic>{
      'usageScopes': instance.usageScopes
          .map((e) => _$UsageScopeEnumMap[e]!)
          .toList(),
      'territoryCodes': ?instance.territoryCodes,
      'perpetual': ?instance.perpetual,
      'usageMonths': ?instance.usageMonths,
      'exclusivityMonths': instance.exclusivityMonths,
      'exclusivityNote': ?instance.exclusivityNote,
    };

const _$UsageScopeEnumMap = {
  UsageScope.SOCIAL: 'SOCIAL',
  UsageScope.WEBSITE: 'WEBSITE',
  UsageScope.PAID_ADS: 'PAID_ADS',
  UsageScope.PRINT: 'PRINT',
  UsageScope.TV: 'TV',
  UsageScope.EMAIL: 'EMAIL',
  UsageScope.IN_STORE: 'IN_STORE',
  UsageScope.unknownDefaultOpenApi: 'unknown_default_open_api',
};
