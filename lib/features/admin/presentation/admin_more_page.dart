import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// « Plus » : les écrans d'administration qui ne tiennent pas dans la barre
/// (5 entrées au plus), puis les réglages du compte.
class AdminMorePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final entries = <(IconData, String, String, String)>[
      (
        Icons.auto_awesome_outlined,
        l10n.adminMoreCurated,
        l10n.adminMoreCuratedHint,
        AppRoutes.adminCurated,
      ),
      (
        Icons.price_change_outlined,
        l10n.adminMoreCatalog,
        l10n.adminMoreCatalogHint,
        AppRoutes.adminCatalog,
      ),
      (
        Icons.south_west_rounded,
        l10n.adminWithdrawalsTitle,
        l10n.adminWithdrawalsHint,
        AppRoutes.adminWithdrawals,
      ),
      (
        Icons.workspace_premium_outlined,
        l10n.adminPlansTitle,
        l10n.adminPlansHint,
        AppRoutes.adminPlans,
      ),
      (
        Icons.local_offer_outlined,
        l10n.adminPromoTitle,
        l10n.adminPromoHint,
        AppRoutes.adminPromos,
      ),
      (
        Icons.card_membership_outlined,
        l10n.adminSubscriptionsTitle,
        l10n.adminSubscriptionsHint,
        AppRoutes.adminSubscriptions,
      ),
      (
        Icons.receipt_long_outlined,
        l10n.adminInvoicesTitle,
        l10n.adminInvoicesHint,
        AppRoutes.adminInvoices,
      ),
      (
        Icons.support_agent_outlined,
        l10n.adminSupportTitle,
        l10n.adminSupportHint,
        AppRoutes.adminSupport,
      ),
      (
        Icons.article_outlined,
        l10n.adminContentTitle,
        l10n.adminContentHint,
        AppRoutes.adminContent,
      ),
      (
        Icons.gavel_outlined,
        l10n.adminTemplatesTitle,
        l10n.adminTemplatesHint,
        AppRoutes.adminContractTemplates,
      ),
      (
        Icons.tune,
        l10n.adminMoreSettings,
        l10n.adminMoreSettingsHint,
        AppRoutes.adminSettings,
      ),
      (
        Icons.flag_outlined,
        l10n.adminMoreReports,
        l10n.adminMoreReportsHint,
        AppRoutes.adminReports,
      ),
      (
        Icons.shield_outlined,
        l10n.adminMoreFiles,
        l10n.adminMoreFilesHint,
        AppRoutes.adminFiles,
      ),
      (
        Icons.history,
        l10n.adminMoreAudit,
        l10n.adminMoreAuditHint,
        AppRoutes.adminAudit,
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminMoreTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Column(
                children: [
                  for (final (i, e) in entries.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Reveal(
                        index: i,
                        child: ActionTile(
                          icon: e.$1,
                          label: e.$2,
                          subtitle: e.$3,
                          onTap: () => context.push(e.$4),
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  Reveal(
                    index: entries.length,
                    child: ActionTile(
                      icon: Icons.settings_outlined,
                      label: l10n.navSettings,
                      onTap: () => context.push(AppRoutes.settings),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
