// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_step_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingStepView _$OnboardingStepViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OnboardingStepView', json, ($checkedConvert) {
      final val = OnboardingStepView(
        step: $checkedConvert(
          'step',
          (v) => $enumDecodeNullable(
            _$OnboardingStepEnumMap,
            v,
            unknownValue: OnboardingStep.unknownDefaultOpenApi,
          ),
        ),
        done: $checkedConvert('done', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$OnboardingStepViewToJson(OnboardingStepView instance) =>
    <String, dynamic>{
      'step': ?_$OnboardingStepEnumMap[instance.step],
      'done': ?instance.done,
    };

const _$OnboardingStepEnumMap = {
  OnboardingStep.PROFILE: 'PROFILE',
  OnboardingStep.PORTFOLIO: 'PORTFOLIO',
  OnboardingStep.RATES: 'RATES',
  OnboardingStep.PAYOUT: 'PAYOUT',
  OnboardingStep.VERIFIED: 'VERIFIED',
  OnboardingStep.FIRST_PROJECT: 'FIRST_PROJECT',
  OnboardingStep.FIRST_PAYMENT: 'FIRST_PAYMENT',
  OnboardingStep.unknownDefaultOpenApi: 'unknown_default_open_api',
};
