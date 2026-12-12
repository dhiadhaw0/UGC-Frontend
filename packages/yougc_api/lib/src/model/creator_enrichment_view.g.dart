// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_enrichment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorEnrichmentView _$CreatorEnrichmentViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreatorEnrichmentView', json, ($checkedConvert) {
  final val = CreatorEnrichmentView(
    skills: $checkedConvert(
      'skills',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    languages: $checkedConvert(
      'languages',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    sectors: $checkedConvert(
      'sectors',
      (v) => (v as List<dynamic>?)
          ?.map((e) => $enumDecode(_$SectorEnumMap, e, unknownValue: Sector.unknownDefaultOpenApi))
          .toList(),
    ),
    introVideoUrl: $checkedConvert('introVideoUrl', (v) => v as String?),
    turnaroundDays: $checkedConvert(
      'turnaroundDays',
      (v) => (v as num?)?.toInt(),
    ),
    certifications: $checkedConvert(
      'certifications',
      (v) => (v as List<dynamic>?)
          ?.map((e) => CertificationView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    caseStudies: $checkedConvert(
      'caseStudies',
      (v) => (v as List<dynamic>?)
          ?.map((e) => CaseStudyView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    stats: $checkedConvert(
      'stats',
      (v) => v == null
          ? null
          : CreatorStatsView.fromJson(v as Map<String, dynamic>),
    ),
    badges: $checkedConvert(
      'badges',
      (v) => (v as List<dynamic>?)
          ?.map((e) => $enumDecode(_$CreatorBadgeEnumMap, e, unknownValue: CreatorBadge.unknownDefaultOpenApi))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$CreatorEnrichmentViewToJson(
  CreatorEnrichmentView instance,
) => <String, dynamic>{
  'skills': ?instance.skills,
  'languages': ?instance.languages,
  'sectors': ?instance.sectors?.map((e) => _$SectorEnumMap[e]!).toList(),
  'introVideoUrl': ?instance.introVideoUrl,
  'turnaroundDays': ?instance.turnaroundDays,
  'certifications': ?instance.certifications?.map((e) => e.toJson()).toList(),
  'caseStudies': ?instance.caseStudies?.map((e) => e.toJson()).toList(),
  'stats': ?instance.stats?.toJson(),
  'badges': ?instance.badges?.map((e) => _$CreatorBadgeEnumMap[e]!).toList(),
};

const _$SectorEnumMap = {
  Sector.FASHION: 'FASHION',
  Sector.BEAUTY: 'BEAUTY',
  Sector.FOOD: 'FOOD',
  Sector.TECH: 'TECH',
  Sector.TRAVEL: 'TRAVEL',
  Sector.SPORT: 'SPORT',
  Sector.HEALTH: 'HEALTH',
  Sector.HOME: 'HOME',
  Sector.AUTOMOTIVE: 'AUTOMOTIVE',
  Sector.FINANCE: 'FINANCE',
  Sector.EDUCATION: 'EDUCATION',
  Sector.ENTERTAINMENT: 'ENTERTAINMENT',
  Sector.REAL_ESTATE: 'REAL_ESTATE',
  Sector.NONPROFIT: 'NONPROFIT',
  Sector.OTHER: 'OTHER',
  Sector.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$CreatorBadgeEnumMap = {
  CreatorBadge.VERIFIED: 'VERIFIED',
  CreatorBadge.TOP_CREATOR: 'TOP_CREATOR',
  CreatorBadge.FAST_RESPONDER: 'FAST_RESPONDER',
  CreatorBadge.RELIABLE: 'RELIABLE',
  CreatorBadge.unknownDefaultOpenApi: 'unknown_default_open_api',
};
