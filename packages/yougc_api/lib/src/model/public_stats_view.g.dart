// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_stats_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicStatsView _$PublicStatsViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PublicStatsView', json, ($checkedConvert) {
      final val = PublicStatsView(
        verifiedCreators: $checkedConvert(
          'verifiedCreators',
          (v) => (v as num?)?.toInt(),
        ),
        deliveredProjects: $checkedConvert(
          'deliveredProjects',
          (v) => (v as num?)?.toInt(),
        ),
        securedFunds: $checkedConvert(
          'securedFunds',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PublicStatsMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PublicStatsViewToJson(PublicStatsView instance) =>
    <String, dynamic>{
      'verifiedCreators': ?instance.verifiedCreators,
      'deliveredProjects': ?instance.deliveredProjects,
      'securedFunds': ?instance.securedFunds?.map((e) => e.toJson()).toList(),
    };
