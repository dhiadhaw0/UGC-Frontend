// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_stats_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorStatsView _$CreatorStatsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorStatsView', json, ($checkedConvert) {
      final val = CreatorStatsView(
        completedBookings: $checkedConvert(
          'completedBookings',
          (v) => (v as num?)?.toInt(),
        ),
        finishedBookings: $checkedConvert(
          'finishedBookings',
          (v) => (v as num?)?.toInt(),
        ),
        successPercent: $checkedConvert(
          'successPercent',
          (v) => (v as num?)?.toInt(),
        ),
        respondedInvitations: $checkedConvert(
          'respondedInvitations',
          (v) => (v as num?)?.toInt(),
        ),
        avgResponseHours: $checkedConvert(
          'avgResponseHours',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CreatorStatsViewToJson(CreatorStatsView instance) =>
    <String, dynamic>{
      'completedBookings': ?instance.completedBookings,
      'finishedBookings': ?instance.finishedBookings,
      'successPercent': ?instance.successPercent,
      'respondedInvitations': ?instance.respondedInvitations,
      'avgResponseHours': ?instance.avgResponseHours,
    };
