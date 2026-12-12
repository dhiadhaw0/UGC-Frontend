// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_study_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaseStudyRequest _$CaseStudyRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CaseStudyRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title']);
      final val = CaseStudyRequest(
        title: $checkedConvert('title', (v) => v as String),
        clientName: $checkedConvert('clientName', (v) => v as String?),
        challenge: $checkedConvert('challenge', (v) => v as String?),
        solution: $checkedConvert('solution', (v) => v as String?),
        result: $checkedConvert('result', (v) => v as String?),
        linkUrl: $checkedConvert('linkUrl', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CaseStudyRequestToJson(CaseStudyRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'clientName': ?instance.clientName,
      'challenge': ?instance.challenge,
      'solution': ?instance.solution,
      'result': ?instance.result,
      'linkUrl': ?instance.linkUrl,
    };
