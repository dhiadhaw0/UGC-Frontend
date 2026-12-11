// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ugc_brief_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UgcBriefView _$UgcBriefViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UgcBriefView', json, ($checkedConvert) {
      final val = UgcBriefView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignId: $checkedConvert('campaignId', (v) => v as String?),
        text: $checkedConvert('text', (v) => v as String?),
        tone: $checkedConvert('tone', (v) => v as String?),
        guidelines: $checkedConvert('guidelines', (v) => v as String?),
        deliverables: $checkedConvert(
          'deliverables',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => (e as Map<String, dynamic>).map(
                  (k, e) => MapEntry(k, e as Object),
                ),
              )
              .toList(),
        ),
        generatedBy: $checkedConvert(
          'generatedBy',
          (v) => $enumDecodeNullable(
            _$UgcBriefSourceEnumMap,
            v,
            unknownValue: UgcBriefSource.unknownDefaultOpenApi,
          ),
        ),
        modelVersion: $checkedConvert('modelVersion', (v) => v as String?),
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UgcBriefViewToJson(UgcBriefView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'campaignId': ?instance.campaignId,
      'text': ?instance.text,
      'tone': ?instance.tone,
      'guidelines': ?instance.guidelines,
      'deliverables': ?instance.deliverables,
      'generatedBy': ?_$UgcBriefSourceEnumMap[instance.generatedBy],
      'modelVersion': ?instance.modelVersion,
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
    };

const _$UgcBriefSourceEnumMap = {
  UgcBriefSource.AI: 'AI',
  UgcBriefSource.MANUAL: 'MANUAL',
  UgcBriefSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
