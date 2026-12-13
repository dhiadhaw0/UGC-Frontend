// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_top_creator.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeTopCreator _$AdminHomeTopCreatorFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeTopCreator', json, ($checkedConvert) {
      final val = AdminHomeTopCreator(
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        releasedShares: $checkedConvert(
          'releasedShares',
          (v) => (v as num?)?.toInt(),
        ),
        ratingAvg: $checkedConvert('ratingAvg', (v) => v as num?),
        ratingCount: $checkedConvert(
          'ratingCount',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeTopCreatorToJson(
  AdminHomeTopCreator instance,
) => <String, dynamic>{
  'creatorId': ?instance.creatorId,
  'name': ?instance.name,
  'releasedShares': ?instance.releasedShares,
  'ratingAvg': ?instance.ratingAvg,
  'ratingCount': ?instance.ratingCount,
};
