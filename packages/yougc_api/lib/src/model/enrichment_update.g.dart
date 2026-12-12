// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrichment_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EnrichmentUpdate _$EnrichmentUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EnrichmentUpdate', json, ($checkedConvert) {
      final val = EnrichmentUpdate(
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
      );
      return val;
    });

Map<String, dynamic> _$EnrichmentUpdateToJson(EnrichmentUpdate instance) =>
    <String, dynamic>{
      'skills': ?instance.skills,
      'languages': ?instance.languages,
      'sectors': ?instance.sectors?.map((e) => _$SectorEnumMap[e]!).toList(),
      'introVideoUrl': ?instance.introVideoUrl,
      'turnaroundDays': ?instance.turnaroundDays,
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
