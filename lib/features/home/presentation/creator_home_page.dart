import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/bento_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/application/invitations_provider.dart';
import 'package:yougc/features/home/presentation/creator_home_extras.dart';
import 'package:yougc/features/home/presentation/creator_home_money.dart';
import 'package:yougc/features/home/presentation/creator_home_reputation.dart';
import 'package:yougc/features/home/presentation/creator_home_work.dart';
import 'package:yougc/features/home/presentation/home_hero.dart';
import 'package:yougc/features/onboarding/presentation/onboarding_card.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/wallet/application/wallet_providers.dart';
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
            return _PendingHome(onRefresh: refresh);
        }
      },
    );
  }
}

/// Accueil d'un créateur en attente de validation : la checklist d'accueil
/// l'aide à compléter son profil (portfolio, tarifs) pendant que l'équipe le
/// vérifie.
class _PendingHome extends ConsumerWidget {
  const new({required this.onRefresh});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final name = ref
        .watch(ownCreatorProfileProvider)
        .value
        ?.displayName
        ?.trim();
    return HomeHeroSheet(
      name: (name == null || name.isEmpty) ? l10n.appName : name,
      headline: l10n.creatorPendingTitle,
      photos: const [AppImages.video, AppImages.portrait],
      children: [
        const SizedBox(height: AppSpacing.md),
        const OnboardingCard(brand: false),
        const CreatorValidationTimeline(),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.creatorPendingBody, style: context.text.bodyMedium),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: l10n.creatorRefresh,
                  onPressed: onRefresh,
                  variant: AppButtonVariant.secondary,
                  icon: Icons.refresh,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const CreatorPortfolioStrip(),
        const CreatorAdviceCard(),
      ],
    );
  }
}

/// Accueil d'un créateur validé : en-tête noir, invitations à traiter, rappel de
/// paiement et raccourcis en grille « bento ».
class _VerifiedHome extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final invitations = ref.watch(pendingInvitationsProvider);
    final name = ref
        .watch(ownCreatorProfileProvider)
        .value
        ?.displayName
        ?.trim();
    void open(String route) => unawaited(context.push(route));

    return HomeHeroSheet(
      name: (name == null || name.isEmpty) ? l10n.appName : name,
      headline: l10n.homeCreatorTitle,
      photos: const [AppImages.video, AppImages.portrait],
      children: [
        const SizedBox(height: AppSpacing.md),
        const OnboardingCard(brand: false),
        const _PayoutBanner(),
        Reveal(
          child: _InvitationsCard(
            invitations: invitations,
            onOpen: () => open(AppRoutes.creatorInvitations),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const CreatorTodoCard(),
        const CreatorEarningsCard(),
        Reveal(
          index: 1,
          child: BentoGrid(
            tiles: [
              BentoTile(
                icon: Icons.event_note_rounded,
                label: l10n.missionsTitle,
                tone: BentoTone.sun,
                onTap: () => context.go(AppRoutes.creatorBookings),
              ),
              BentoTile(
                icon: Icons.account_balance_wallet_rounded,
                label: l10n.earningsTitle,
                tone: BentoTone.ink,
                onTap: () => open(AppRoutes.creatorEarnings),
              ),
              BentoTile(
                icon: Icons.insights_rounded,
                label: l10n.perfTitle,
                onTap: () => open(AppRoutes.creatorPerformance),
              ),
              BentoTile(
                icon: Icons.local_offer_rounded,
                label: l10n.ugcOffersMineTitle,
                onTap: () => open(AppRoutes.creatorOffers),
              ),
              BentoTile(
                icon: Icons.calendar_month_rounded,
                label: l10n.agendaTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.creatorAgenda),
              ),
              BentoTile(
                icon: Icons.work_outline_rounded,
                label: l10n.jobBoardTitle,
                onTap: () => open(AppRoutes.creatorJobs),
              ),
              BentoTile(
                icon: Icons.storefront_rounded,
                label: l10n.gigsMineTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.creatorGigs),
              ),
              BentoTile(
                icon: Icons.request_quote_rounded,
                label: l10n.quotesTitle,
                onTap: () => open(AppRoutes.creatorQuotes),
              ),
              BentoTile(
                icon: Icons.event_repeat_rounded,
                label: l10n.retainersTitle,
                tone: BentoTone.sand,
                onTap: () => open(AppRoutes.creatorRetainers),
              ),
              BentoTile(
                icon: Icons.groups_rounded,
                label: l10n.agencyTitle,
                tone: BentoTone.ink,
                onTap: () => open(AppRoutes.creatorAgency),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const CreatorWeekCard(),
        const CreatorJobsSection(),
        const CreatorReputationCard(),
        const CreatorLastReviewSection(),
        const CreatorPortfolioStrip(),
        const CreatorAdviceCard(),
      ],
    );
  }
}

/// Invitations : un grand chiffre qui « monte » sur une carte noire, et le
/// bouton pour les voir.
class _InvitationsCard extends StatelessWidget {
  const new({required this.invitations, required this.onOpen});

  final AsyncValue<List<InvitationEntry>> invitations;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dark = context.theme.brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: dark ? AppPalette.night4 : AppPalette.ink,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        boxShadow: AppShadows.soft(context.theme.brightness),
      ),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.invitationsTitle,
                          style: context.text.titleMedium?.copyWith(
                            color: AppPalette.cream,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        invitations.when(
                          loading: () => const LinearProgressIndicator(),
                          error: (error, _) => Text(
                            error is ApiFailure
                                ? failureMessage(l10n, error)
                                : l10n.errorUnexpected,
                            style: context.text.bodyMedium?.copyWith(
                              color: AppPalette.cream,
                            ),
                          ),
                          data: (list) => Text(
                            list.isEmpty
                                ? l10n.invitationsEmpty
                                : l10n.invitationsPending(list.length),
                            style: context.text.bodyMedium?.copyWith(
                              color: AppPalette.cream.withValues(alpha: 0.8),
                            ),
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
              variant: AppButtonVariant.dark,
              expand: true,
              onPressed: onOpen,
            ),
          ],
        ),
      ),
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
    // Un créateur payé sur son portefeuille n'a pas besoin de compte Stripe.
    final wallet = ref.watch(walletProvider).value;
    if (wallet?.payoutMode == PayoutMode.WALLET) {
      return const SizedBox.shrink();
    }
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
