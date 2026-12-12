// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractView _$ContractViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractView', json, ($checkedConvert) {
  final val = ContractView(
    id: $checkedConvert('id', (v) => v as String?),
    bookingId: $checkedConvert('bookingId', (v) => v as String?),
    creatorId: $checkedConvert('creatorId', (v) => v as String?),
    creatorName: $checkedConvert('creatorName', (v) => v as String?),
    templateId: $checkedConvert('templateId', (v) => v as String?),
    language: $checkedConvert('language', (v) => v as String?),
    title: $checkedConvert('title', (v) => v as String?),
    body: $checkedConvert('body', (v) => v as String?),
    usageScopes: $checkedConvert(
      'usageScopes',
      (v) => (v as List<dynamic>?)
          ?.map((e) => $enumDecode(_$UsageScopeEnumMap, e, unknownValue: UsageScope.unknownDefaultOpenApi))
          .toList(),
    ),
    territoryCodes: $checkedConvert(
      'territoryCodes',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    worldwide: $checkedConvert('worldwide', (v) => v as bool?),
    perpetual: $checkedConvert('perpetual', (v) => v as bool?),
    usageMonths: $checkedConvert('usageMonths', (v) => (v as num?)?.toInt()),
    exclusivityMonths: $checkedConvert(
      'exclusivityMonths',
      (v) => (v as num?)?.toInt(),
    ),
    exclusivityNote: $checkedConvert('exclusivityNote', (v) => v as String?),
    fee: $checkedConvert('fee', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ContractStatusEnumMap,
        v,
        unknownValue: ContractStatus.unknownDefaultOpenApi,
      ),
    ),
    version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
    contentHash: $checkedConvert('contentHash', (v) => v as String?),
    proposedAt: $checkedConvert(
      'proposedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    declineReason: $checkedConvert('declineReason', (v) => v as String?),
    declinedAt: $checkedConvert(
      'declinedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    signatures: $checkedConvert(
      'signatures',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => ContractSignatureView.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$ContractViewToJson(ContractView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'creatorId': ?instance.creatorId,
      'creatorName': ?instance.creatorName,
      'templateId': ?instance.templateId,
      'language': ?instance.language,
      'title': ?instance.title,
      'body': ?instance.body,
      'usageScopes': ?instance.usageScopes
          ?.map((e) => _$UsageScopeEnumMap[e]!)
          .toList(),
      'territoryCodes': ?instance.territoryCodes,
      'worldwide': ?instance.worldwide,
      'perpetual': ?instance.perpetual,
      'usageMonths': ?instance.usageMonths,
      'exclusivityMonths': ?instance.exclusivityMonths,
      'exclusivityNote': ?instance.exclusivityNote,
      'fee': ?instance.fee,
      'currency': ?instance.currency,
      'status': ?_$ContractStatusEnumMap[instance.status],
      'version': ?instance.version,
      'contentHash': ?instance.contentHash,
      'proposedAt': ?instance.proposedAt?.toIso8601String(),
      'declineReason': ?instance.declineReason,
      'declinedAt': ?instance.declinedAt?.toIso8601String(),
      'signatures': ?instance.signatures?.map((e) => e.toJson()).toList(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$UsageScopeEnumMap = {
  UsageScope.SOCIAL: 'SOCIAL',
  UsageScope.WEBSITE: 'WEBSITE',
  UsageScope.PAID_ADS: 'PAID_ADS',
  UsageScope.PRINT: 'PRINT',
  UsageScope.TV: 'TV',
  UsageScope.EMAIL: 'EMAIL',
  UsageScope.IN_STORE: 'IN_STORE',
  UsageScope.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ContractStatusEnumMap = {
  ContractStatus.DRAFT: 'DRAFT',
  ContractStatus.PROPOSED: 'PROPOSED',
  ContractStatus.SIGNED: 'SIGNED',
  ContractStatus.DECLINED: 'DECLINED',
  ContractStatus.WITHDRAWN: 'WITHDRAWN',
  ContractStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
