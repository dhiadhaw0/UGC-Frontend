// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanRequest _$PlanRequestFromJson(Map<String, dynamic> json) => $checkedCreate(
  'PlanRequest',
  json,
  ($checkedConvert) {
    final val = PlanRequest(
      targetReach: $checkedConvert('targetReach', (v) => (v as num?)?.toInt()),
      budgetTotal: $checkedConvert('budgetTotal', (v) => v as num?),
      expectedCreators: $checkedConvert(
        'expectedCreators',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$PlanRequestToJson(PlanRequest instance) =>
    <String, dynamic>{
      'targetReach': ?instance.targetReach,
      'budgetTotal': ?instance.budgetTotal,
      'expectedCreators': ?instance.expectedCreators,
    };
