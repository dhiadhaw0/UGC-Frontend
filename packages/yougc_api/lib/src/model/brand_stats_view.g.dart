// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_stats_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandStatsView _$BrandStatsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BrandStatsView', json, ($checkedConvert) {
      final val = BrandStatsView(
        publishedJobs: $checkedConvert(
          'publishedJobs',
          (v) => (v as num?)?.toInt(),
        ),
        filledJobs: $checkedConvert('filledJobs', (v) => (v as num?)?.toInt()),
        completedBookings: $checkedConvert(
          'completedBookings',
          (v) => (v as num?)?.toInt(),
        ),
        paidBookings: $checkedConvert(
          'paidBookings',
          (v) => (v as num?)?.toInt(),
        ),
        avgPaymentHours: $checkedConvert(
          'avgPaymentHours',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BrandStatsViewToJson(BrandStatsView instance) =>
    <String, dynamic>{
      'publishedJobs': ?instance.publishedJobs,
      'filledJobs': ?instance.filledJobs,
      'completedBookings': ?instance.completedBookings,
      'paidBookings': ?instance.paidBookings,
      'avgPaymentHours': ?instance.avgPaymentHours,
    };
