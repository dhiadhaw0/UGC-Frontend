// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_template_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractTemplateView _$ContractTemplateViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractTemplateView', json, ($checkedConvert) {
  final val = ContractTemplateView(
    id: $checkedConvert('id', (v) => v as String?),
    code: $checkedConvert('code', (v) => v as String?),
    language: $checkedConvert('language', (v) => v as String?),
    title: $checkedConvert('title', (v) => v as String?),
    body: $checkedConvert('body', (v) => v as String?),
    active: $checkedConvert('active', (v) => v as bool?),
  );
  return val;
});

Map<String, dynamic> _$ContractTemplateViewToJson(
  ContractTemplateView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'code': ?instance.code,
  'language': ?instance.language,
  'title': ?instance.title,
  'body': ?instance.body,
  'active': ?instance.active,
};
