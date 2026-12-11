import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/application/invitations_provider.dart';
import 'package:yougc/features/notifications/presentation/notification_bell.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil créateur. Tant que l'admin n'a pas validé le profil, l'écran
/// « profil en cours de validation » remplace l'accueil (spec §8). Les routes
/// de profil et de portfolio (F2) restent accessibles pour compléter le profil.
class CreatorHomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final status = ref.watch(creatorVerificationProvider);

    return AsyncValueView<VerificationStatus>(
      value: status,
      onRetry: () => ref.invalidate(ownCreatorProfileProvider),
      errorMessage: (error) => error is ApiFailure
          ? failureMessage(l10n, error)
          : l10n.errorUnexpected,
      data: (verification) {
        void refresh() => ref.invalidate(ownCreatorProfileProvider);
        switch (verification) {
          case VerificationStatus.VERIFIED:
            return const _VerifiedHome();
          case VerificationStatus.REJECTED:
            return EmptyView(
              title: l10n.creatorRejectedTitle,
              message: l10n.creatorRejectedBody,
              icon: Icons.block_outlined,
              actionLabel: l10n.creatorRefresh,
              onAction: refresh,
            );
          case VerificationStatus.PENDING:
          case VerificationStatus.unknownDefaultOpenApi:
            return EmptyView(
              title: l10n.creatorPendingTitle,
              message: l10n.creatorPendingBody,
              icon: Icons.hourglass_top_outlined,
              actionLabel: l10n.creatorRefresh,
              onAction: refresh,
            );
        }
      },
    );
  }
}

/// Accueil d'un créateur validé : invitations à traiter et accès aux missions.
class _VerifiedHome extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final invitations = ref.watch(pendingInvitationsProvider);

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
                  child: HeroBanner(
                    header: const HeroHeader(trailing: NotificationBell()),
                    title: l10n.homeCreatorTitle,
                    subtitle: l10n.creatorHeroSubtitle,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                const _PayoutBanner(),
                Reveal(
                  index: 1,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              invitations.maybeWhen(
                                data: (list) => _CountBadge(count: list.length),
                                orElse: () => const SizedBox.shrink(),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    start: AppSpacing.md,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.invitationsTitle,
                                        style: context.text.titleMedium,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      invitations.when(
                                        loading: () =>
                                            const LinearProgressIndicator(),
                                        error: (error, _) => Text(
                                          error is ApiFailure
                                              ? failureMessage(l10n, error)
                                              : l10n.errorUnexpected,
                                        ),
                                        data: (list) => Text(
                                          list.isEmpty
                                              ? l10n.invitationsEmpty
                                              : l10n.invitationsPending(
                                                  list.length,
                                                ),
                                          style: context.text.bodyLarge,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppButton(
                            label: l10n.invitationsSeeAll,
                            variant: AppButtonVariant.secondary,
                            onPressed: () =>
                                context.push(AppRoutes.creatorInvitations),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Reveal(
                  index: 2,
                  child: ActionTile(
                    icon: Icons.event_note_rounded,
                    label: l10n.missionsTitle,
                    subtitle: l10n.creatorHomeMissionsHint,
                    onTap: () => context.go(AppRoutes.creatorBookings),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 3,
                  child: ActionTile(
                    icon: Icons.local_offer_rounded,
                    label: l10n.ugcOffersMineTitle,
                    subtitle: l10n.creatorHomeOffersHint,
                    onTap: () => context.push(AppRoutes.creatorOffers),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 4,
                  child: ActionTile(
                    icon: Icons.account_balance_wallet_rounded,
                    label: l10n.earningsTitle,
                    subtitle: l10n.creatorHomeEarningsHint,
                    onTap: () => context.push(AppRoutes.creatorEarnings),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 5,
                  child: ActionTile(
                    icon: Icons.work_outline_rounded,
                    label: l10n.jobBoardTitle,
                    subtitle: l10n.creatorHomeJobsHint,
                    onTap: () => context.push(AppRoutes.creatorJobs),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 6,
                  child: ActionTile(
                    icon: Icons.storefront_rounded,
                    label: l10n.gigsMineTitle,
                    subtitle: l10n.creatorHomeGigsHint,
                    onTap: () => context.push(AppRoutes.creatorGigs),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 7,
                  child: ActionTile(
                    icon: Icons.request_quote_rounded,
                    label: l10n.quotesTitle,
                    subtitle: l10n.creatorHomeQuotesHint,
                    onTap: () => context.push(AppRoutes.creatorQuotes),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Reveal(
                  index: 8,
                  child: ActionTile(
                    icon: Icons.groups_rounded,
                    label: l10n.agencyTitle,
                    subtitle: l10n.creatorHomeAgencyHint,
                    onTap: () => context.push(AppRoutes.creatorAgency),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Disque noir avec le nombre d'invitations qui « monte » jusqu'à sa valeur.
class _CountBadge extends StatelessWidget {
  const new({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: AppSpacing.xxl + AppSpacing.lg,
        height: AppSpacing.xxl + AppSpacing.lg,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppPalette.ink,
          shape: BoxShape.circle,
        ),
        child: CountUpText(
          value: count,
          style: context.text.titleLarge?.copyWith(
            color: AppPalette.sun,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

/// Rappel tant que le compte de paiement n'est pas actif (sinon le créateur ne
/// peut ni être invité ni être payé). Silencieux pendant le chargement ou en
/// cas d'erreur : l'écran de paiement porte le détail.
class _PayoutBanner extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final account = ref.watch(payoutAccountProvider).value;
    if (account == null || (account.payoutsEnabled ?? false)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Card(
        color: context.colors.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.payoutBannerTitle, style: context.text.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.payoutBannerBody, style: context.text.bodyMedium),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.payoutBannerAction,
                onPressed: () => context.push(AppRoutes.creatorPayout),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
