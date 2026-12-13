import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// « Plus » : les écrans d'administration qui ne tiennent pas dans la barre
/// (5 entrées au plus), puis les réglages du compte.
///
/// Les rubriques que le rôle de l'administrateur ne couvre pas sont masquées
/// (`GET /admin/me`) ; tant que la réponse n'est pas là (ou en cas d'échec),
/// tout est affiché et **le serveur refuse** ce qui n'est pas permis.
class AdminMorePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final self = ref.watch(adminSelfProvider).value;
    final allowed = self?.sections;
    final entries = <(IconData, String, String, String, String)>[
      (
        Icons.manage_accounts_outlined,
        l10n.adminUsersTitle,
        l10n.adminUsersHint,
        AppRoutes.adminUsers,
        'users',
      ),
      (
        Icons.admin_panel_settings_outlined,
        l10n.adminTeamTitle,
        l10n.adminTeamHint,
        AppRoutes.adminTeam,
        'admins',
      ),
      (
        Icons.auto_awesome_outlined,
        l10n.adminMoreCurated,
        l10n.adminMoreCuratedHint,
        AppRoutes.adminCurated,
        'briefs',
      ),
      (
        Icons.price_change_outlined,
        l10n.adminMoreCatalog,
        l10n.adminMoreCatalogHint,
        AppRoutes.adminCatalog,
        'catalog',
      ),
      (
        Icons.south_west_rounded,
        l10n.adminWithdrawalsTitle,
        l10n.adminWithdrawalsHint,
        AppRoutes.adminWithdrawals,
        'withdrawals',
      ),
      (
        Icons.workspace_premium_outlined,
        l10n.adminPlansTitle,
        l10n.adminPlansHint,
        AppRoutes.adminPlans,
        'subscriptions',
      ),
      (
        Icons.local_offer_outlined,
        l10n.adminPromoTitle,
        l10n.adminPromoHint,
        AppRoutes.adminPromos,
        'promos',
      ),
      (
        Icons.card_membership_outlined,
        l10n.adminSubscriptionsTitle,
        l10n.adminSubscriptionsHint,
        AppRoutes.adminSubscriptions,
        'subscriptions',
      ),
      (
        Icons.receipt_long_outlined,
        l10n.adminInvoicesTitle,
        l10n.adminInvoicesHint,
        AppRoutes.adminInvoices,
        'invoices',
      ),
      (
        Icons.support_agent_outlined,
        l10n.adminSupportTitle,
        l10n.adminSupportHint,
        AppRoutes.adminSupport,
        'support',
      ),
      (
        Icons.article_outlined,
        l10n.adminContentTitle,
        l10n.adminContentHint,
        AppRoutes.adminContent,
        'content',
      ),
      (
        Icons.format_quote_rounded,
        l10n.ldAdminTitle,
        l10n.ldAdminHint,
        AppRoutes.adminTestimonials,
        'content',
      ),
      (
        Icons.gavel_outlined,
        l10n.adminTemplatesTitle,
        l10n.adminTemplatesHint,
        AppRoutes.adminContractTemplates,
        'contractTemplates',
      ),
      (
        Icons.tune,
        l10n.adminMoreSettings,
        l10n.adminMoreSettingsHint,
        AppRoutes.adminSettings,
        'settings',
      ),
      (
        Icons.flag_outlined,
        l10n.adminMoreReports,
        l10n.adminMoreReportsHint,
        AppRoutes.adminReports,
        'reports',
      ),
      (
        Icons.shield_outlined,
        l10n.adminMoreFiles,
        l10n.adminMoreFilesHint,
        AppRoutes.adminFiles,
        'files',
      ),
      (
        Icons.history,
        l10n.adminMoreAudit,
        l10n.adminMoreAuditHint,
        AppRoutes.adminAudit,
        'audit',
      ),
    ];
    final visible = [
      for (final e in entries)
        if (allowed == null || allowed.contains(e.$5)) e,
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
                  if (self?.role != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(
                        l10n.adminMoreRole(adminRoleLabel(l10n, self!.role!)),
                        style: context.text.labelLarge,
                      ),
                    ),
                  for (final (i, e) in visible.indexed)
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
                    index: visible.length,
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
