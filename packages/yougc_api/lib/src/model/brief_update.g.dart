// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brief_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BriefUpdate _$BriefUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BriefUpdate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['text']);
      final val = BriefUpdate(
        text: $checkedConvert('text', (v) => v as String),
        tone: $checkedConvert('tone', (v) => v as String?),
        guidelines: $checkedConvert('guidelines', (v) => v as String?),
        deliverables: $checkedConvert(
          'deliverables',
          (v) => (v as List<dynamic>?)
              ?.map((e) => BriefDeliverable.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BriefUpdateToJson(BriefUpdate instance) =>
    <String, dynamic>{
      'text': instance.text,
      'tone': ?instance.tone,
      'guidelines': ?instance.guidelines,
      'deliverables': ?instance.deliverables?.map((e) => e.toJson()).toList(),
    };
