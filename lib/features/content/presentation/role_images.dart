import 'package:yougc/design_system/tokens/app_effects.dart';

/// Photo d'illustration d'un métier, d'après l'identifiant de sa page
/// (`PHOTOGRAPHER`, `VIDEOGRAPHER`…, le nom du `CreativeRole`). Les métiers sans
/// photo à eux se rattachent à la plus proche ; un identifiant inconnu a la
/// photo d'équipe. Voir `assets/images/CREDITS.md`.
String roleImage(String slug) => switch (slug.toUpperCase()) {
  'PHOTOGRAPHER' || 'MODEL' || 'STYLIST' || 'MUA' => AppImages.fashion,
  'VIDEOGRAPHER' || 'EDITOR' || 'MOTION_DESIGNER' => AppImages.video,
  'AUDIO' => AppImages.podcast,
  'UGC_CREATOR' || 'GRAPHIC_DESIGNER' || 'DA' => AppImages.product,
  'PRODUCER' || 'STUDIO' => AppImages.crew,
  'COMMUNITY_MANAGER' || 'PR_INFLUENCE' => AppImages.event,
  'MARKETING_STRATEGIST' ||
  'COPYWRITER' ||
  'SEO_SPECIALIST' ||
  'PAID_ADS' => AppImages.conference,
  _ => AppImages.team,
};
