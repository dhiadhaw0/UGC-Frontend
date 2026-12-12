// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractCreateRequest _$ContractCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractCreateRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['creatorId', 'templateId', 'terms']);
  final val = ContractCreateRequest(
    creatorId: $checkedConvert('creatorId', (v) => v as String),
    templateId: $checkedConvert('templateId', (v) => v as String),
    terms: $checkedConvert(
      'terms',
      (v) => ContractTerms.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$ContractCreateRequestToJson(
  ContractCreateRequest instance,
) => <String, dynamic>{
  'creatorId': instance.creatorId,
  'templateId': instance.templateId,
  'terms': instance.terms.toJson(),
};
