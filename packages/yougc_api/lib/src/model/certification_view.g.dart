// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'certification_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CertificationView _$CertificationViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CertificationView', json, ($checkedConvert) {
      final val = CertificationView(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        issuer: $checkedConvert('issuer', (v) => v as String?),
        year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
        credentialUrl: $checkedConvert('credentialUrl', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CertificationViewToJson(CertificationView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'issuer': ?instance.issuer,
      'year': ?instance.year,
      'credentialUrl': ?instance.credentialUrl,
    };
