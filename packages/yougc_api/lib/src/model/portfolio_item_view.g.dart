// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_item_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PortfolioItemView _$PortfolioItemViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PortfolioItemView', json, ($checkedConvert) {
      final val = PortfolioItemView(
        id: $checkedConvert('id', (v) => v as String?),
        mediaUrl: $checkedConvert('mediaUrl', (v) => v as String?),
        mediaType: $checkedConvert(
          'mediaType',
          (v) => $enumDecodeNullable(
            _$MediaTypeEnumMap,
            v,
            unknownValue: MediaType.unknownDefaultOpenApi,
          ),
        ),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        position: $checkedConvert('position', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PortfolioItemViewToJson(PortfolioItemView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'mediaUrl': ?instance.mediaUrl,
      'mediaType': ?_$MediaTypeEnumMap[instance.mediaType],
      'title': ?instance.title,
      'description': ?instance.description,
      'position': ?instance.position,
    };

const _$MediaTypeEnumMap = {
  MediaType.IMAGE: 'IMAGE',
  MediaType.VIDEO: 'VIDEO',
  MediaType.AUDIO: 'AUDIO',
  MediaType.DOCUMENT: 'DOCUMENT',
  MediaType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
