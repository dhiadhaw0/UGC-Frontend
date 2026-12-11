// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_size_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignSizeView _$CampaignSizeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignSizeView', json, ($checkedConvert) {
      final val = CampaignSizeView(
        id: $checkedConvert('id', (v) => v as String?),
        size: $checkedConvert(
          'size',
          (v) => $enumDecodeNullable(
            _$CampaignSizeEnumMap,
            v,
            unknownValue: CampaignSize.unknownDefaultOpenApi,
          ),
        ),
        minBudget: $checkedConvert('minBudget', (v) => v as num?),
        maxBudget: $checkedConvert('maxBudget', (v) => v as num?),
        minPhotos: $checkedConvert('minPhotos', (v) => (v as num?)?.toInt()),
        maxPhotos: $checkedConvert('maxPhotos', (v) => (v as num?)?.toInt()),
        minVideos: $checkedConvert('minVideos', (v) => (v as num?)?.toInt()),
        maxVideos: $checkedConvert('maxVideos', (v) => (v as num?)?.toInt()),
        description: $checkedConvert('description', (v) => v as String?),
        currency: $checkedConvert('currency', (v) => v as String?),
        roles: $checkedConvert(
          'roles',
          (v) => (v as List<dynamic>?)
              ?.map((e) => SizeRoleView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignSizeViewToJson(CampaignSizeView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'size': ?_$CampaignSizeEnumMap[instance.size],
      'minBudget': ?instance.minBudget,
      'maxBudget': ?instance.maxBudget,
      'minPhotos': ?instance.minPhotos,
      'maxPhotos': ?instance.maxPhotos,
      'minVideos': ?instance.minVideos,
      'maxVideos': ?instance.maxVideos,
      'description': ?instance.description,
      'currency': ?instance.currency,
      'roles': ?instance.roles?.map((e) => e.toJson()).toList(),
    };

const _$CampaignSizeEnumMap = {
  CampaignSize.S: 'S',
  CampaignSize.M: 'M',
  CampaignSize.L: 'L',
  CampaignSize.unknownDefaultOpenApi: 'unknown_default_open_api',
};
