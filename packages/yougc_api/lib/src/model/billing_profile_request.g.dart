// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillingProfileRequest _$BillingProfileRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BillingProfileRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['legalName', 'address', 'country']);
  final val = BillingProfileRequest(
    legalName: $checkedConvert('legalName', (v) => v as String),
    taxId: $checkedConvert('taxId', (v) => v as String?),
    address: $checkedConvert('address', (v) => v as String),
    country: $checkedConvert('country', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$BillingProfileRequestToJson(
  BillingProfileRequest instance,
) => <String, dynamic>{
  'legalName': instance.legalName,
  'taxId': ?instance.taxId,
  'address': instance.address,
  'country': instance.country,
};
