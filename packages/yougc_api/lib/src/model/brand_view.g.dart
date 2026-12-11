// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandView _$BrandViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BrandView', json, ($checkedConvert) {
  final val = BrandView(
    id: $checkedConvert('id', (v) => v as String?),
    companyName: $checkedConvert('companyName', (v) => v as String?),
    industry: $checkedConvert('industry', (v) => v as String?),
    website: $checkedConvert('website', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    logoUrl: $checkedConvert('logoUrl', (v) => v as String?),
    location: $checkedConvert('location', (v) => v as String?),
    targetGeo: $checkedConvert(
      'targetGeo',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    targetAge: $checkedConvert(
      'targetAge',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    targetGender: $checkedConvert(
      'targetGender',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    defaultBudget: $checkedConvert('defaultBudget', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$BrandViewToJson(BrandView instance) => <String, dynamic>{
  'id': ?instance.id,
  'companyName': ?instance.companyName,
  'industry': ?instance.industry,
  'website': ?instance.website,
  'description': ?instance.description,
  'logoUrl': ?instance.logoUrl,
  'location': ?instance.location,
  'targetGeo': ?instance.targetGeo,
  'targetAge': ?instance.targetAge,
  'targetGender': ?instance.targetGender,
  'defaultBudget': ?instance.defaultBudget,
  'currency': ?instance.currency,
};
