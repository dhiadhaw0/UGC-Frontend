// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout_account_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayoutAccountView _$PayoutAccountViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PayoutAccountView', json, ($checkedConvert) {
      final val = PayoutAccountView(
        onboardingStatus: $checkedConvert(
          'onboardingStatus',
          (v) => $enumDecodeNullable(
            _$PayoutOnboardingStatusEnumMap,
            v,
            unknownValue: PayoutOnboardingStatus.unknownDefaultOpenApi,
          ),
        ),
        chargesEnabled: $checkedConvert('chargesEnabled', (v) => v as bool?),
        payoutsEnabled: $checkedConvert('payoutsEnabled', (v) => v as bool?),
        detailsSubmitted: $checkedConvert(
          'detailsSubmitted',
          (v) => v as bool?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$PayoutAccountViewToJson(PayoutAccountView instance) =>
    <String, dynamic>{
      'onboardingStatus':
          ?_$PayoutOnboardingStatusEnumMap[instance.onboardingStatus],
      'chargesEnabled': ?instance.chargesEnabled,
      'payoutsEnabled': ?instance.payoutsEnabled,
      'detailsSubmitted': ?instance.detailsSubmitted,
    };

const _$PayoutOnboardingStatusEnumMap = {
  PayoutOnboardingStatus.NOT_STARTED: 'NOT_STARTED',
  PayoutOnboardingStatus.PENDING: 'PENDING',
  PayoutOnboardingStatus.COMPLETE: 'COMPLETE',
  PayoutOnboardingStatus.RESTRICTED: 'RESTRICTED',
  PayoutOnboardingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
