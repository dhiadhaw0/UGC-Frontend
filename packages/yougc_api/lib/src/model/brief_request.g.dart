// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brief_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BriefRequest _$BriefRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BriefRequest', json, ($checkedConvert) {
      final val = BriefRequest(
        productionTypeId: $checkedConvert(
          'productionTypeId',
          (v) => v as String?,
        ),
        objective: $checkedConvert('objective', (v) => v as String?),
        style: $checkedConvert('style', (v) => v as String?),
        location: $checkedConvert('location', (v) => v as String?),
        timelineStart: $checkedConvert(
          'timelineStart',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        timelineEnd: $checkedConvert(
          'timelineEnd',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        budgetTier: $checkedConvert(
          'budgetTier',
          (v) => $enumDecodeNullable(
            _$BudgetTierEnumMap,
            v,
            unknownValue: BudgetTier.unknownDefaultOpenApi,
          ),
        ),
        budgetAmount: $checkedConvert('budgetAmount', (v) => v as num?),
        campaignSize: $checkedConvert(
          'campaignSize',
          (v) => $enumDecodeNullable(
            _$CampaignSizeEnumMap,
            v,
            unknownValue: CampaignSize.unknownDefaultOpenApi,
          ),
        ),
        bookingMode: $checkedConvert(
          'bookingMode',
          (v) => $enumDecodeNullable(
            _$BookingModeEnumMap,
            v,
            unknownValue: BookingMode.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BriefRequestToJson(BriefRequest instance) =>
    <String, dynamic>{
      'productionTypeId': ?instance.productionTypeId,
      'objective': ?instance.objective,
      'style': ?instance.style,
      'location': ?instance.location,
      'timelineStart': ?instance.timelineStart?.toIso8601String(),
      'timelineEnd': ?instance.timelineEnd?.toIso8601String(),
      'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
      'budgetAmount': ?instance.budgetAmount,
      'campaignSize': ?_$CampaignSizeEnumMap[instance.campaignSize],
      'bookingMode': ?_$BookingModeEnumMap[instance.bookingMode],
    };

const _$BudgetTierEnumMap = {
  BudgetTier.BUDGET_FRIENDLY: 'BUDGET_FRIENDLY',
  BudgetTier.STANDARD: 'STANDARD',
  BudgetTier.PREMIUM: 'PREMIUM',
  BudgetTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$CampaignSizeEnumMap = {
  CampaignSize.S: 'S',
  CampaignSize.M: 'M',
  CampaignSize.L: 'L',
  CampaignSize.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BookingModeEnumMap = {
  BookingMode.BUILD: 'BUILD',
  BookingMode.SUGGEST: 'SUGGEST',
  BookingMode.CURATED: 'CURATED',
  BookingMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};
