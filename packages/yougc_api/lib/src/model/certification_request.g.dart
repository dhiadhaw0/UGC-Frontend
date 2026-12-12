// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'certification_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CertificationRequest _$CertificationRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CertificationRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name']);
  final val = CertificationRequest(
    name: $checkedConvert('name', (v) => v as String),
    issuer: $checkedConvert('issuer', (v) => v as String?),
    year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
    credentialUrl: $checkedConvert('credentialUrl', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CertificationRequestToJson(
  CertificationRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'issuer': ?instance.issuer,
  'year': ?instance.year,
  'credentialUrl': ?instance.credentialUrl,
};
