// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_page_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentPageRequest _$ContentPageRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ContentPageRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['kind', 'slug', 'language', 'title', 'body'],
      );
      final val = ContentPageRequest(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$ContentKindEnumMap,
            v,
            unknownValue: ContentKind.unknownDefaultOpenApi,
          ),
        ),
        slug: $checkedConvert('slug', (v) => v as String),
        language: $checkedConvert('language', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        summary: $checkedConvert('summary', (v) => v as String?),
        body: $checkedConvert('body', (v) => v as String),
        category: $checkedConvert('category', (v) => v as String?),
        sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
        published: $checkedConvert('published', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$ContentPageRequestToJson(ContentPageRequest instance) =>
    <String, dynamic>{
      'kind': _$ContentKindEnumMap[instance.kind]!,
      'slug': instance.slug,
      'language': instance.language,
      'title': instance.title,
      'summary': ?instance.summary,
      'body': instance.body,
      'category': ?instance.category,
      'sortOrder': ?instance.sortOrder,
      'published': ?instance.published,
    };

const _$ContentKindEnumMap = {
  ContentKind.LEGAL: 'LEGAL',
  ContentKind.FAQ: 'FAQ',
  ContentKind.ARTICLE: 'ARTICLE',
  ContentKind.ROLE_PAGE: 'ROLE_PAGE',
  ContentKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
