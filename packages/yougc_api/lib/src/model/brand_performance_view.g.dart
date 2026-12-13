// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_performance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandPerformanceView _$BrandPerformanceViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BrandPerformanceView', json, ($checkedConvert) {
  final val = BrandPerformanceView(
    bookings: $checkedConvert(
      'bookings',
      (v) =>
          v == null ? null : BookingCounts.fromJson(v as Map<String, dynamic>),
    ),
    ugcCampaigns: $checkedConvert('ugcCampaigns', (v) => (v as num?)?.toInt()),
    spend: $checkedConvert(
      'spend',
      (v) => (v as List<dynamic>?)
          ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    rating: $checkedConvert(
      'rating',
      (v) => v == null
          ? null
          : PerformanceRating.fromJson(v as Map<String, dynamic>),
    ),
    monthly: $checkedConvert(
      'monthly',
      (v) => (v as List<dynamic>?)
          ?.map((e) => PerformanceMonth.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    campaigns: $checkedConvert(
      'campaigns',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => CampaignPerformanceRow.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    averageRoi: $checkedConvert('averageRoi', (v) => v as num?),
  );
  return val;
});

Map<String, dynamic> _$BrandPerformanceViewToJson(
  BrandPerformanceView instance,
) => <String, dynamic>{
  'bookings': ?instance.bookings?.toJson(),
  'ugcCampaigns': ?instance.ugcCampaigns,
  'spend': ?instance.spend?.map((e) => e.toJson()).toList(),
  'rating': ?instance.rating?.toJson(),
  'monthly': ?instance.monthly?.map((e) => e.toJson()).toList(),
  'campaigns': ?instance.campaigns?.map((e) => e.toJson()).toList(),
  'averageRoi': ?instance.averageRoi,
};
