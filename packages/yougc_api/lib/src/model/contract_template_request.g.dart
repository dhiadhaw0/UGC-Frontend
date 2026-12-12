// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_template_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractTemplateRequest _$ContractTemplateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractTemplateRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['code', 'language', 'title', 'body']);
  final val = ContractTemplateRequest(
    code: $checkedConvert('code', (v) => v as String),
    language: $checkedConvert('language', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    body: $checkedConvert('body', (v) => v as String),
    active: $checkedConvert('active', (v) => v as bool?),
  );
  return val;
});

Map<String, dynamic> _$ContractTemplateRequestToJson(
  ContractTemplateRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'language': instance.language,
  'title': instance.title,
  'body': instance.body,
  'active': ?instance.active,
};
