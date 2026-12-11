// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_proposal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignProposalView _$CampaignProposalViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CampaignProposalView', json, ($checkedConvert) {
  final val = CampaignProposalView(
    id: $checkedConvert('id', (v) => v as String?),
    briefId: $checkedConvert('briefId', (v) => v as String?),
    campaignSize: $checkedConvert(
      'campaignSize',
      (v) => $enumDecodeNullable(
        _$CampaignSizeEnumMap,
        v,
        unknownValue: CampaignSize.unknownDefaultOpenApi,
      ),
    ),
    name: $checkedConvert('name', (v) => v as String?),
    budgetTier: $checkedConvert(
      'budgetTier',
      (v) => $enumDecodeNullable(
        _$BudgetTierEnumMap,
        v,
        unknownValue: BudgetTier.unknownDefaultOpenApi,
      ),
    ),
    moodboardUrl: $checkedConvert('moodboardUrl', (v) => v as String?),
    totalCost: $checkedConvert('totalCost', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
    deliverablesDescription: $checkedConvert(
      'deliverablesDescription',
      (v) => v as String?,
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ProposalStatusEnumMap,
        v,
        unknownValue: ProposalStatus.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$CampaignProposalViewToJson(
  CampaignProposalView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'briefId': ?instance.briefId,
  'campaignSize': ?_$CampaignSizeEnumMap[instance.campaignSize],
  'name': ?instance.name,
  'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
  'moodboardUrl': ?instance.moodboardUrl,
  'totalCost': ?instance.totalCost,
  'currency': ?instance.currency,
  'deliverablesDescription': ?instance.deliverablesDescription,
  'status': ?_$ProposalStatusEnumMap[instance.status],
};

const _$CampaignSizeEnumMap = {
  CampaignSize.S: 'S',
  CampaignSize.M: 'M',
  CampaignSize.L: 'L',
  CampaignSize.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BudgetTierEnumMap = {
  BudgetTier.BUDGET_FRIENDLY: 'BUDGET_FRIENDLY',
  BudgetTier.STANDARD: 'STANDARD',
  BudgetTier.PREMIUM: 'PREMIUM',
  BudgetTier.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ProposalStatusEnumMap = {
  ProposalStatus.PENDING: 'PENDING',
  ProposalStatus.ACCEPTED: 'ACCEPTED',
  ProposalStatus.REJECTED: 'REJECTED',
  ProposalStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
