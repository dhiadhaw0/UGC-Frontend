// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'taxonomy_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaxonomyView _$TaxonomyViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TaxonomyView', json, ($checkedConvert) {
      final val = TaxonomyView(
        categories: $checkedConvert(
          'categories',
          (v) => (v as List<dynamic>?)
              ?.map((e) => NamedRef.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        tags: $checkedConvert(
          'tags',
          (v) => (v as List<dynamic>?)
              ?.map((e) => TagView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TaxonomyViewToJson(TaxonomyView instance) =>
    <String, dynamic>{
      'categories': ?instance.categories?.map((e) => e.toJson()).toList(),
      'tags': ?instance.tags?.map((e) => e.toJson()).toList(),
    };
