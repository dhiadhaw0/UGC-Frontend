import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ton d'un statut de validation (couleur + icône + libellé, jamais la couleur seule).
StatusTone verificationTone(VerificationStatus status) => switch (status) {
  VerificationStatus.VERIFIED => StatusTone.positive,
  VerificationStatus.PENDING => StatusTone.attention,
  VerificationStatus.REJECTED => StatusTone.critical,
  VerificationStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

/// Profil du créateur connecté (`/creator/me`) : résumé et accès à l'édition,
/// au portfolio et aux disponibilités.
class CreatorProfilePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ownCreatorProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.creatorProfileTitle)),
      body: AsyncValueView<CreatorView>(
        value: profile,
        onRetry: () => ref.invalidate(ownCreatorProfileProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (creator) => _Summary(creator: creator),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const new({required this.creator});

  final CreatorView creator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status =
        creator.verificationStatus ?? VerificationStatus.unknownDefaultOpenApi;
    final rates = formatMoneyRange(
      creator.rateMin,
      creator.rateMax,
      currency: creator.currency,
      locale: locale,
    );
    final role = creator.primaryRole;
    final subtitle = [
      if (role != null) creativeRoleLabel(l10n, role),
      if (creator.location != null && creator.location!.isNotEmpty)
        creator.location!,
    ].join(' · ');

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.contentMax,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Reveal(
                  child: ProfileHeader(
                    name: creator.displayName ?? '',
                    handle: creator.username == null
                        ? null
                        : '@${creator.username}',
                    subtitle: subtitle,
                    badge: StatusBadge(
                      label: verificationLabel(l10n, status),
                      tone: verificationTone(status),
                    ),
                  ),
                ),
                if (status != VerificationStatus.VERIFIED) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.creatorProfileIncomplete,
                    style: context.text.bodyMedium,
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                FormSection(
                  title: l10n.creatorProfileRates,
                  icon: Icons.sell_outlined,
                  children: [
                    Text(
                      rates ?? l10n.creatorProfileNoRates,
                      style: context.text.bodyLarge,
                    ),
                    AppButton(
                      label: l10n.commonEdit,
                      icon: Icons.edit_outlined,
                      expand: true,
                      onPressed: () =>
                          unawaited(context.push(AppRoutes.creatorProfileEdit)),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                SectionHeader(title: l10n.creatorProfileGroupPublic),
                const SizedBox(height: AppSpacing.md),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 1,
                    child: _LinkTile(
                      icon: Icons.photo_library_outlined,
                      title: l10n.creatorProfileLinksPortfolio,
                      subtitle: l10n.creatorProfileLinksPortfolioHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorPortfolio)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 2,
                    child: _LinkTile(
                      icon: Icons.event_available_outlined,
                      title: l10n.creatorProfileLinksAvailability,
                      subtitle: l10n.creatorProfileLinksAvailabilityHint,
                      onTap: () => unawaited(
                        context.push(AppRoutes.creatorAvailability),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 3,
                    child: _LinkTile(
                      icon: Icons.workspace_premium_outlined,
                      title: l10n.enrichLink,
                      subtitle: l10n.enrichLinkHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorEnrichment)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 4,
                    child: _LinkTile(
                      icon: Icons.movie_creation_outlined,
                      title: l10n.ugcProfileTitle,
                      subtitle: l10n.ugcProfileLinkHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorUgcProfile)),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(title: l10n.creatorProfileGroupMoney),
                const SizedBox(height: AppSpacing.md),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 5,
                    child: _LinkTile(
                      icon: Icons.account_balance_wallet_outlined,
                      title: l10n.walletTitle,
                      subtitle: l10n.walletLinkHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorWallet)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 6,
                    child: _LinkTile(
                      icon: Icons.savings_outlined,
                      title: l10n.earningsTitle,
                      subtitle: l10n.earningsLinkHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorEarnings)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 7,
                    child: _LinkTile(
                      icon: Icons.receipt_long_outlined,
                      title: l10n.invoicesTitle,
                      subtitle: l10n.invoicesLinkHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorInvoices)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Reveal(
                    index: 8,
                    child: _LinkTile(
                      icon: Icons.account_balance_outlined,
                      title: l10n.payoutTitle,
                      subtitle: l10n.payoutHeadline,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.creatorPayout)),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LinkTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) =>
      ActionTile(icon: icon, label: title, subtitle: subtitle, onTap: onTap);
}
