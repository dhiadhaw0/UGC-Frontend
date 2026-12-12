// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_page_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentPageSummary _$ContentPageSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ContentPageSummary', json, ($checkedConvert) {
      final val = ContentPageSummary(
        id: $checkedConvert('id', (v) => v as String?),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$ContentKindEnumMap,
            v,
            unknownValue: ContentKind.unknownDefaultOpenApi,
          ),
        ),
        slug: $checkedConvert('slug', (v) => v as String?),
        language: $checkedConvert('language', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        summary: $checkedConvert('summary', (v) => v as String?),
        category: $checkedConvert('category', (v) => v as String?),
        sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
        publishedAt: $checkedConvert(
          'publishedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ContentPageSummaryToJson(ContentPageSummary instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': ?_$ContentKindEnumMap[instance.kind],
      'slug': ?instance.slug,
      'language': ?instance.language,
      'title': ?instance.title,
      'summary': ?instance.summary,
      'category': ?instance.category,
      'sortOrder': ?instance.sortOrder,
      'publishedAt': ?instance.publishedAt?.toIso8601String(),
    };

const _$ContentKindEnumMap = {
  ContentKind.LEGAL: 'LEGAL',
  ContentKind.FAQ: 'FAQ',
  ContentKind.ARTICLE: 'ARTICLE',
  ContentKind.ROLE_PAGE: 'ROLE_PAGE',
  ContentKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
