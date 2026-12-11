// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'curated_team_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CuratedTeamRequest _$CuratedTeamRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CuratedTeamRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'members']);
      final val = CuratedTeamRequest(
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        moodboardUrl: $checkedConvert('moodboardUrl', (v) => v as String?),
        members: $checkedConvert(
          'members',
          (v) => (v as List<dynamic>)
              .map((e) => MemberSelection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CuratedTeamRequestToJson(CuratedTeamRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': ?instance.description,
      'moodboardUrl': ?instance.moodboardUrl,
      'members': instance.members.map((e) => e.toJson()).toList(),
    };
