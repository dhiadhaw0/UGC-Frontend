import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc_api/yougc_api.dart';

/// Icône d'une catégorie de production (catalogue, choix du type d'un brief).
IconData productionCategoryIcon(ProductionCategory category) =>
    switch (category) {
      ProductionCategory.PHOTO_PRODUCTION => Icons.photo_camera_rounded,
      ProductionCategory.VIDEO_PRODUCTION => Icons.videocam_rounded,
      ProductionCategory.PODCAST_INTERVIEW => Icons.mic_rounded,
      ProductionCategory.UGC_CONTENT => Icons.smartphone_rounded,
      ProductionCategory.EVENT_COVERAGE => Icons.celebration_rounded,
      ProductionCategory.CAMPAIGN_PRODUCTION => Icons.campaign_rounded,
      ProductionCategory.unknownDefaultOpenApi => Icons.auto_awesome_rounded,
    };

/// Photo d'illustration d'une catégorie de production (voir `AppImages` et
/// `assets/images/CREDITS.md`).
String productionCategoryImage(ProductionCategory category) =>
    switch (category) {
      ProductionCategory.PHOTO_PRODUCTION => AppImages.fashion,
      ProductionCategory.VIDEO_PRODUCTION => AppImages.video,
      ProductionCategory.PODCAST_INTERVIEW => AppImages.podcast,
      ProductionCategory.UGC_CONTENT => AppImages.product,
      ProductionCategory.EVENT_COVERAGE => AppImages.event,
      ProductionCategory.CAMPAIGN_PRODUCTION => AppImages.crew,
      ProductionCategory.unknownDefaultOpenApi => AppImages.team,
    };
