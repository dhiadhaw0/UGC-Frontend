// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_study_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaseStudyView _$CaseStudyViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CaseStudyView', json, ($checkedConvert) {
      final val = CaseStudyView(
        id: $checkedConvert('id', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        clientName: $checkedConvert('clientName', (v) => v as String?),
        challenge: $checkedConvert('challenge', (v) => v as String?),
        solution: $checkedConvert('solution', (v) => v as String?),
        result: $checkedConvert('result', (v) => v as String?),
        linkUrl: $checkedConvert('linkUrl', (v) => v as String?),
        position: $checkedConvert('position', (v) => (v as num?)?.toInt()),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CaseStudyViewToJson(CaseStudyView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': ?instance.title,
      'clientName': ?instance.clientName,
      'challenge': ?instance.challenge,
      'solution': ?instance.solution,
      'result': ?instance.result,
      'linkUrl': ?instance.linkUrl,
      'position': ?instance.position,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
