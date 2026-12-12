// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_summary_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractSummaryView _$ContractSummaryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ContractSummaryView', json, ($checkedConvert) {
      final val = ContractSummaryView(
        id: $checkedConvert('id', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        creatorName: $checkedConvert('creatorName', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ContractStatusEnumMap,
            v,
            unknownValue: ContractStatus.unknownDefaultOpenApi,
          ),
        ),
        version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
        signedByBrand: $checkedConvert('signedByBrand', (v) => v as bool?),
        signedByCreator: $checkedConvert('signedByCreator', (v) => v as bool?),
        proposedAt: $checkedConvert(
          'proposedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ContractSummaryViewToJson(
  ContractSummaryView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'creatorId': ?instance.creatorId,
  'creatorName': ?instance.creatorName,
  'title': ?instance.title,
  'status': ?_$ContractStatusEnumMap[instance.status],
  'version': ?instance.version,
  'signedByBrand': ?instance.signedByBrand,
  'signedByCreator': ?instance.signedByCreator,
  'proposedAt': ?instance.proposedAt?.toIso8601String(),
  'createdAt': ?instance.createdAt?.toIso8601String(),
};

const _$ContractStatusEnumMap = {
  ContractStatus.DRAFT: 'DRAFT',
  ContractStatus.PROPOSED: 'PROPOSED',
  ContractStatus.SIGNED: 'SIGNED',
  ContractStatus.DECLINED: 'DECLINED',
  ContractStatus.WITHDRAWN: 'WITHDRAWN',
  ContractStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
