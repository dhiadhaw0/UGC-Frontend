// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_item_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PortfolioItemCreate _$PortfolioItemCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PortfolioItemCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['storageKey']);
      final val = PortfolioItemCreate(
        storageKey: $checkedConvert('storageKey', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        position: $checkedConvert('position', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PortfolioItemCreateToJson(
  PortfolioItemCreate instance,
) => <String, dynamic>{
  'storageKey': instance.storageKey,
  'title': ?instance.title,
  'description': ?instance.description,
  'position': ?instance.position,
};
