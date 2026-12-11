import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Rôles proposables à l'utilisateur (sans la valeur « inconnue »).
final List<CreativeRole> selectableCreativeRoles = [
  for (final role in CreativeRole.values)
    if (role != CreativeRole.unknownDefaultOpenApi) role,
];

/// Libellé traduit d'un métier. Un rôle ajouté par un backend plus récent
/// s'affiche « Autre » au lieu de faire planter l'écran.
String creativeRoleLabel(AppLocalizations l10n, CreativeRole role) =>
    switch (role) {
      CreativeRole.PHOTOGRAPHER => l10n.creativeRolePhotographer,
      CreativeRole.VIDEOGRAPHER => l10n.creativeRoleVideographer,
      CreativeRole.MODEL => l10n.creativeRoleModel,
      CreativeRole.MUA => l10n.creativeRoleMua,
      CreativeRole.STYLIST => l10n.creativeRoleStylist,
      CreativeRole.DA => l10n.creativeRoleDa,
      CreativeRole.AUDIO => l10n.creativeRoleAudio,
      CreativeRole.EDITOR => l10n.creativeRoleEditor,
      CreativeRole.PRODUCER => l10n.creativeRoleProducer,
      CreativeRole.UGC_CREATOR => l10n.creativeRoleUgcCreator,
      CreativeRole.STUDIO => l10n.creativeRoleStudio,
      CreativeRole.MARKETING_STRATEGIST => l10n.creativeRoleMarketingStrategist,
      CreativeRole.COMMUNITY_MANAGER => l10n.creativeRoleCommunityManager,
      CreativeRole.COPYWRITER => l10n.creativeRoleCopywriter,
      CreativeRole.GRAPHIC_DESIGNER => l10n.creativeRoleGraphicDesigner,
      CreativeRole.MOTION_DESIGNER => l10n.creativeRoleMotionDesigner,
      CreativeRole.SEO_SPECIALIST => l10n.creativeRoleSeoSpecialist,
      CreativeRole.PAID_ADS => l10n.creativeRolePaidAds,
      CreativeRole.PR_INFLUENCE => l10n.creativeRolePrInfluence,
      CreativeRole.unknownDefaultOpenApi => l10n.creativeRoleUnknown,
    };
