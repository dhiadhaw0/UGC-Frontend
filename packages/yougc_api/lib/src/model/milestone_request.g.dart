// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneRequest _$MilestoneRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MilestoneRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title']);
      final val = MilestoneRequest(
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MilestoneRequestToJson(MilestoneRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': ?instance.description,
      'dueDate': ?instance.dueDate?.toIso8601String(),
    };
