// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanView _$PlanViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PlanView', json, ($checkedConvert) {
      final val = PlanView(
        expectedCreators: $checkedConvert(
          'expectedCreators',
          (v) => (v as num?)?.toInt(),
        ),
        budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
        estimatedReach: $checkedConvert(
          'estimatedReach',
          (v) => (v as num?)?.toInt(),
        ),
        avgPricePerVideo: $checkedConvert('avgPricePerVideo', (v) => v as num?),
        avgViewsPerVideo: $checkedConvert(
          'avgViewsPerVideo',
          (v) => (v as num?)?.toInt(),
        ),
        basedOnCreatorPool: $checkedConvert(
          'basedOnCreatorPool',
          (v) => v as bool?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$PlanViewToJson(PlanView instance) => <String, dynamic>{
  'expectedCreators': ?instance.expectedCreators,
  'budgetTotal': ?instance.budgetTotal,
  'estimatedReach': ?instance.estimatedReach,
  'avgPricePerVideo': ?instance.avgPricePerVideo,
  'avgViewsPerVideo': ?instance.avgViewsPerVideo,
  'basedOnCreatorPool': ?instance.basedOnCreatorPool,
};
