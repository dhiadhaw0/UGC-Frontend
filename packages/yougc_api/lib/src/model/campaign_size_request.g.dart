// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_size_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignSizeRequest _$CampaignSizeRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignSizeRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['minBudget', 'maxBudget', 'roles']);
      final val = CampaignSizeRequest(
        minBudget: $checkedConvert('minBudget', (v) => v as num),
        maxBudget: $checkedConvert('maxBudget', (v) => v as num),
        minPhotos: $checkedConvert('minPhotos', (v) => (v as num?)?.toInt()),
        maxPhotos: $checkedConvert('maxPhotos', (v) => (v as num?)?.toInt()),
        minVideos: $checkedConvert('minVideos', (v) => (v as num?)?.toInt()),
        maxVideos: $checkedConvert('maxVideos', (v) => (v as num?)?.toInt()),
        description: $checkedConvert('description', (v) => v as String?),
        currency: $checkedConvert('currency', (v) => v as String?),
        roles: $checkedConvert(
          'roles',
          (v) => (v as List<dynamic>)
              .map((e) => SizeRoleRequest.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignSizeRequestToJson(
  CampaignSizeRequest instance,
) => <String, dynamic>{
  'minBudget': instance.minBudget,
  'maxBudget': instance.maxBudget,
  'minPhotos': ?instance.minPhotos,
  'maxPhotos': ?instance.maxPhotos,
  'minVideos': ?instance.minVideos,
  'maxVideos': ?instance.maxVideos,
  'description': ?instance.description,
  'currency': ?instance.currency,
  'roles': instance.roles.map((e) => e.toJson()).toList(),
};
