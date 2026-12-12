// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_public_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandPublicView _$BrandPublicViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BrandPublicView', json, ($checkedConvert) {
  final val = BrandPublicView(
    id: $checkedConvert('id', (v) => v as String?),
    companyName: $checkedConvert('companyName', (v) => v as String?),
    industry: $checkedConvert('industry', (v) => v as String?),
    website: $checkedConvert('website', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    logoUrl: $checkedConvert('logoUrl', (v) => v as String?),
    location: $checkedConvert('location', (v) => v as String?),
    ratingAvg: $checkedConvert('ratingAvg', (v) => v as num?),
    ratingCount: $checkedConvert('ratingCount', (v) => (v as num?)?.toInt()),
    stats: $checkedConvert(
      'stats',
      (v) =>
          v == null ? null : BrandStatsView.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$BrandPublicViewToJson(BrandPublicView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'companyName': ?instance.companyName,
      'industry': ?instance.industry,
      'website': ?instance.website,
      'description': ?instance.description,
      'logoUrl': ?instance.logoUrl,
      'location': ?instance.location,
      'ratingAvg': ?instance.ratingAvg,
      'ratingCount': ?instance.ratingCount,
      'stats': ?instance.stats?.toJson(),
    };
