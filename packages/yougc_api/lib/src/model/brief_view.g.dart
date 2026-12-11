// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brief_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BriefView _$BriefViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BriefView', json, ($checkedConvert) {
      final val = BriefView(
        id: $checkedConvert('id', (v) => v as String?),
        brandId: $checkedConvert('brandId', (v) => v as String?),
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
        currency: $checkedConvert('currency', (v) => v as String?),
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
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$BriefStatusEnumMap,
            v,
            unknownValue: BriefStatus.unknownDefaultOpenApi,
          ),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BriefViewToJson(BriefView instance) => <String, dynamic>{
  'id': ?instance.id,
  'brandId': ?instance.brandId,
  'productionTypeId': ?instance.productionTypeId,
  'objective': ?instance.objective,
  'style': ?instance.style,
  'location': ?instance.location,
  'timelineStart': ?instance.timelineStart?.toIso8601String(),
  'timelineEnd': ?instance.timelineEnd?.toIso8601String(),
  'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
  'budgetAmount': ?instance.budgetAmount,
  'currency': ?instance.currency,
  'campaignSize': ?_$CampaignSizeEnumMap[instance.campaignSize],
  'bookingMode': ?_$BookingModeEnumMap[instance.bookingMode],
  'status': ?_$BriefStatusEnumMap[instance.status],
  'createdAt': ?instance.createdAt?.toIso8601String(),
  'updatedAt': ?instance.updatedAt?.toIso8601String(),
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

const _$BriefStatusEnumMap = {
  BriefStatus.DRAFT: 'DRAFT',
  BriefStatus.SUBMITTED: 'SUBMITTED',
  BriefStatus.MATCHED: 'MATCHED',
  BriefStatus.BOOKED: 'BOOKED',
  BriefStatus.CANCELLED: 'CANCELLED',
  BriefStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
