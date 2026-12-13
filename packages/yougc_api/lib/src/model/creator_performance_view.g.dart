// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_performance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorPerformanceView _$CreatorPerformanceViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreatorPerformanceView', json, ($checkedConvert) {
  final val = CreatorPerformanceView(
    bookings: $checkedConvert(
      'bookings',
      (v) =>
          v == null ? null : BookingCounts.fromJson(v as Map<String, dynamic>),
    ),
    ugcCampaignsDone: $checkedConvert(
      'ugcCampaignsDone',
      (v) => (v as num?)?.toInt(),
    ),
    net: $checkedConvert(
      'net',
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
    ugcViews: $checkedConvert('ugcViews', (v) => (v as num?)?.toInt()),
    ugcEngagementRate: $checkedConvert('ugcEngagementRate', (v) => v as num?),
  );
  return val;
});

Map<String, dynamic> _$CreatorPerformanceViewToJson(
  CreatorPerformanceView instance,
) => <String, dynamic>{
  'bookings': ?instance.bookings?.toJson(),
  'ugcCampaignsDone': ?instance.ugcCampaignsDone,
  'net': ?instance.net?.map((e) => e.toJson()).toList(),
  'rating': ?instance.rating?.toJson(),
  'monthly': ?instance.monthly?.map((e) => e.toJson()).toList(),
  'ugcViews': ?instance.ugcViews,
  'ugcEngagementRate': ?instance.ugcEngagementRate,
};
