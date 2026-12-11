// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shortlist_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShortlistView _$ShortlistViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ShortlistView', json, ($checkedConvert) {
      final val = ShortlistView(
        campaignId: $checkedConvert('campaignId', (v) => v as String?),
        expectedCreators: $checkedConvert(
          'expectedCreators',
          (v) => (v as num?)?.toInt(),
        ),
        entries: $checkedConvert(
          'entries',
          (v) => (v as List<dynamic>?)
              ?.map((e) => ShortlistEntry.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        totalPriceOfTop: $checkedConvert('totalPriceOfTop', (v) => v as num?),
        scoredBy: $checkedConvert('scoredBy', (v) => v as String?),
        modelVersion: $checkedConvert('modelVersion', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ShortlistViewToJson(ShortlistView instance) =>
    <String, dynamic>{
      'campaignId': ?instance.campaignId,
      'expectedCreators': ?instance.expectedCreators,
      'entries': ?instance.entries?.map((e) => e.toJson()).toList(),
      'totalPriceOfTop': ?instance.totalPriceOfTop,
      'scoredBy': ?instance.scoredBy,
      'modelVersion': ?instance.modelVersion,
    };
