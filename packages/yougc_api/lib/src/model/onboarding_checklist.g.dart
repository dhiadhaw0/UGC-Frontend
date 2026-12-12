// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_checklist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingChecklist _$OnboardingChecklistFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OnboardingChecklist', json, ($checkedConvert) {
      final val = OnboardingChecklist(
        steps: $checkedConvert(
          'steps',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => OnboardingStepView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        doneCount: $checkedConvert('doneCount', (v) => (v as num?)?.toInt()),
        totalCount: $checkedConvert('totalCount', (v) => (v as num?)?.toInt()),
        complete: $checkedConvert('complete', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$OnboardingChecklistToJson(
  OnboardingChecklist instance,
) => <String, dynamic>{
  'steps': ?instance.steps?.map((e) => e.toJson()).toList(),
  'doneCount': ?instance.doneCount,
  'totalCount': ?instance.totalCount,
  'complete': ?instance.complete,
};
