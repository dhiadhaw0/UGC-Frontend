import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Langues proposées à la saisie (code ISO 639-1, en minuscules).
const List<String> spokenLanguageCodes = [
  'fr',
  'ar',
  'en',
  'es',
  'de',
  'it',
  'tr',
  'pt',
  'ru',
  'zh',
];

/// Nom d'une langue ; un code inconnu s'affiche tel quel, en majuscules.
String spokenLanguageLabel(AppLocalizations l10n, String code) =>
    switch (code) {
      'fr' => l10n.spokenLanguageFr,
      'ar' => l10n.spokenLanguageAr,
      'en' => l10n.spokenLanguageEn,
      'es' => l10n.spokenLanguageEs,
      'de' => l10n.spokenLanguageDe,
      'it' => l10n.spokenLanguageIt,
      'tr' => l10n.spokenLanguageTr,
      'pt' => l10n.spokenLanguagePt,
      'ru' => l10n.spokenLanguageRu,
      'zh' => l10n.spokenLanguageZh,
      _ => code.toUpperCase(),
    };

/// Secteurs proposables (le contrat, sans la valeur de repli).
final List<Sector> selectableSectors = [
  for (final s in Sector.values)
    if (s != Sector.unknownDefaultOpenApi) s,
];

String sectorLabel(AppLocalizations l10n, Sector sector) => switch (sector) {
  Sector.FASHION => l10n.sectorFashion,
  Sector.BEAUTY => l10n.sectorBeauty,
  Sector.FOOD => l10n.sectorFood,
  Sector.TECH => l10n.sectorTech,
  Sector.TRAVEL => l10n.sectorTravel,
  Sector.SPORT => l10n.sectorSport,
  Sector.HEALTH => l10n.sectorHealth,
  Sector.HOME => l10n.sectorHome,
  Sector.AUTOMOTIVE => l10n.sectorAutomotive,
  Sector.FINANCE => l10n.sectorFinance,
  Sector.EDUCATION => l10n.sectorEducation,
  Sector.ENTERTAINMENT => l10n.sectorEntertainment,
  Sector.REAL_ESTATE => l10n.sectorRealEstate,
  Sector.NONPROFIT => l10n.sectorNonprofit,
  Sector.OTHER => l10n.sectorOther,
  Sector.unknownDefaultOpenApi => l10n.sectorOther,
};

/// Libellé d'un badge, ou `null` pour une valeur inconnue (non affichée).
String? badgeLabel(AppLocalizations l10n, CreatorBadge badge) =>
    switch (badge) {
      CreatorBadge.VERIFIED => l10n.badgeVerified,
      CreatorBadge.TOP_CREATOR => l10n.badgeTopCreator,
      CreatorBadge.FAST_RESPONDER => l10n.badgeFastResponder,
      CreatorBadge.RELIABLE => l10n.badgeReliable,
      CreatorBadge.unknownDefaultOpenApi => null,
    };

/// Explication d'un badge (info-bulle), `null` pour une valeur inconnue.
String? badgeHint(AppLocalizations l10n, CreatorBadge badge) => switch (badge) {
  CreatorBadge.VERIFIED => l10n.badgeVerifiedHint,
  CreatorBadge.TOP_CREATOR => l10n.badgeTopCreatorHint,
  CreatorBadge.FAST_RESPONDER => l10n.badgeFastResponderHint,
  CreatorBadge.RELIABLE => l10n.badgeReliableHint,
  CreatorBadge.unknownDefaultOpenApi => null,
};
