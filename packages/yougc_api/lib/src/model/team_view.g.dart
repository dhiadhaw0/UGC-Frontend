// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamView _$TeamViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TeamView', json, ($checkedConvert) {
      final val = TeamView(
        id: $checkedConvert('id', (v) => v as String?),
        briefId: $checkedConvert('briefId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        totalCost: $checkedConvert('totalCost', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        budgetTier: $checkedConvert(
          'budgetTier',
          (v) => $enumDecodeNullable(
            _$BudgetTierEnumMap,
            v,
            unknownValue: BudgetTier.unknownDefaultOpenApi,
          ),
        ),
        moodboardUrl: $checkedConvert('moodboardUrl', (v) => v as String?),
        score: $checkedConvert('score', (v) => v as num?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ProposalStatusEnumMap,
            v,
            unknownValue: ProposalStatus.unknownDefaultOpenApi,
          ),
        ),
        generatedBy: $checkedConvert(
          'generatedBy',
          (v) => $enumDecodeNullable(
            _$ProposalSourceEnumMap,
            v,
            unknownValue: ProposalSource.unknownDefaultOpenApi,
          ),
        ),
        members: $checkedConvert(
          'members',
          (v) => (v as List<dynamic>?)
              ?.map((e) => TeamMemberView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TeamViewToJson(TeamView instance) => <String, dynamic>{
  'id': ?instance.id,
  'briefId': ?instance.briefId,
  'name': ?instance.name,
  'description': ?instance.description,
  'totalCost': ?instance.totalCost,
  'currency': ?instance.currency,
  'budgetTier': ?_$BudgetTierEnumMap[instance.budgetTier],
  'moodboardUrl': ?instance.moodboardUrl,
  'score': ?instance.score,
  'status': ?_$ProposalStatusEnumMap[instance.status],
  'generatedBy': ?_$ProposalSourceEnumMap[instance.generatedBy],
  'members': ?instance.members?.map((e) => e.toJson()).toList(),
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

const _$ProposalSourceEnumMap = {
  ProposalSource.RULES: 'RULES',
  ProposalSource.AI: 'AI',
  ProposalSource.ADMIN: 'ADMIN',
  ProposalSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
