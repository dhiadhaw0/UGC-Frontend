// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial_admin_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestimonialAdminView _$TestimonialAdminViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TestimonialAdminView', json, ($checkedConvert) {
  final val = TestimonialAdminView(
    id: $checkedConvert('id', (v) => v as String?),
    language: $checkedConvert('language', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecodeNullable(
        _$TestimonialKindEnumMap,
        v,
        unknownValue: TestimonialKind.unknownDefaultOpenApi,
      ),
    ),
    authorName: $checkedConvert('authorName', (v) => v as String?),
    authorLabel: $checkedConvert('authorLabel', (v) => v as String?),
    quote: $checkedConvert('quote', (v) => v as String?),
    photoUrl: $checkedConvert('photoUrl', (v) => v as String?),
    consentConfirmed: $checkedConvert('consentConfirmed', (v) => v as bool?),
    published: $checkedConvert('published', (v) => v as bool?),
    sortOrder: $checkedConvert('sortOrder', (v) => (v as num?)?.toInt()),
    publishedAt: $checkedConvert(
      'publishedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    updatedAt: $checkedConvert(
      'updatedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$TestimonialAdminViewToJson(
  TestimonialAdminView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'language': ?instance.language,
  'kind': ?_$TestimonialKindEnumMap[instance.kind],
  'authorName': ?instance.authorName,
  'authorLabel': ?instance.authorLabel,
  'quote': ?instance.quote,
  'photoUrl': ?instance.photoUrl,
  'consentConfirmed': ?instance.consentConfirmed,
  'published': ?instance.published,
  'sortOrder': ?instance.sortOrder,
  'publishedAt': ?instance.publishedAt?.toIso8601String(),
  'updatedAt': ?instance.updatedAt?.toIso8601String(),
};

const _$TestimonialKindEnumMap = {
  TestimonialKind.BRAND: 'BRAND',
  TestimonialKind.CREATOR: 'CREATOR',
  TestimonialKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
