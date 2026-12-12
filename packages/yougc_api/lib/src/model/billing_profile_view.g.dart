// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_profile_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillingProfileView _$BillingProfileViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BillingProfileView', json, ($checkedConvert) {
      final val = BillingProfileView(
        legalName: $checkedConvert('legalName', (v) => v as String?),
        taxId: $checkedConvert('taxId', (v) => v as String?),
        address: $checkedConvert('address', (v) => v as String?),
        country: $checkedConvert('country', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$BillingProfileViewToJson(BillingProfileView instance) =>
    <String, dynamic>{
      'legalName': ?instance.legalName,
      'taxId': ?instance.taxId,
      'address': ?instance.address,
      'country': ?instance.country,
    };
