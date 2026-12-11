import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/application/proposals_controller.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Les propositions d'un brief soumis : jusqu'à 3 équipes comparables (une par
/// palier), l'équipe sur mesure préparée par l'admin, ou les propositions de
/// campagne (S/M/L). Tous les prix viennent du serveur.
class ProposalsPage extends ConsumerWidget {
  const new({required this.briefId, super.key});

  final String briefId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final data = ref.watch(proposalsProvider(briefId));

    ref.listen(proposalChoiceControllerProvider, (previous, next) {
      final bookingId = next.bookingId;
      if (bookingId != null && previous?.bookingId == null) {
        context.go(AppRoutes.brandBooking(bookingId));
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.proposalsTitle)),
      body: AsyncValueView<ProposalsData>(
        value: data,
        onRetry: () => ref.invalidate(proposalsProvider(briefId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (proposals) => _Body(briefId: briefId, data: proposals),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const new({required this.briefId, required this.data});

  final String briefId;
  final ProposalsData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final brief = data.brief;
    final choice = ref.watch(proposalChoiceControllerProvider);

    // Selon l'état du brief, ce n'est pas cet écran qu'il faut.
    if (brief.status == BriefStatus.DRAFT) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.go(AppRoutes.brandBriefEdit(briefId)),
      );
    } else if (brief.bookingMode == BookingMode.BUILD &&
        brief.status != BriefStatus.BOOKED) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.go(AppRoutes.brandBriefBuild(briefId)),
      );
    }

    final booked = brief.status == BriefStatus.BOOKED || data.hasChoice;
    final budget = brief.budgetAmount == null
        ? null
        : formatMoney(
            brief.budgetAmount!,
            currency: brief.currency,
            locale: locale,
          );

    final cards = <Widget>[
      if (data.isCampaign)
        for (final p in data.campaignProposals)
          _CampaignCard(
            proposal: p,
            canChoose: !booked && !choice.isSubmitting,
            onChoose: () => unawaited(_confirmCampaign(context, ref, p)),
          )
      else
        for (final t in data.teams)
          _TeamCard(
            team: t,
            canChoose: !booked && !choice.isSubmitting,
            onChoose: () => unawaited(_confirmTeam(context, ref, t)),
          ),
    ];

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        if (budget != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              l10n.proposalsBudget(budget),
              style: context.text.titleMedium,
            ),
          ),
        if (booked)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: SuccessBanner(message: l10n.proposalsAlreadyBooked),
          ),
        if (choice.failure != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: FailureBanner(failure: choice.failure),
          ),
        if (data.isEmpty)
          _EmptyProposals(
            briefId: briefId,
            curated: brief.bookingMode == BookingMode.CURATED,
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              // Même rangées dans le même ordre : en colonnes dès que la
              // largeur le permet pour que les écarts sautent aux yeux.
              if (constraints.maxWidth >= AppBreakpoints.desktop &&
                  cards.length > 1) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final c in cards)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: AppSpacing.md,
                          ),
                          child: c,
                        ),
                      ),
                  ],
                );
              }
              return Column(
                children: [
                  for (final c in cards)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: c,
                    ),
                ],
              );
            },
          ),
      ],
    );
  }

  Future<void> _confirmTeam(
    BuildContext context,
    WidgetRef ref,
    TeamView team,
  ) async {
    final id = team.id;
    if (id == null) return;
    final ok = await _confirm(
      context,
      total: team.totalCost == null
          ? null
          : formatMoney(
              team.totalCost!,
              currency: team.currency,
              locale: Localizations.localeOf(context).languageCode,
            ),
    );
    if (ok) {
      await ref
          .read(proposalChoiceControllerProvider.notifier)
          .chooseTeam(briefId: briefId, teamId: id);
    }
  }

  Future<void> _confirmCampaign(
    BuildContext context,
    WidgetRef ref,
    CampaignProposalView proposal,
  ) async {
    final id = proposal.id;
    if (id == null) return;
    final ok = await _confirm(
      context,
      total: proposal.totalCost == null
          ? null
          : formatMoney(
              proposal.totalCost!,
              currency: proposal.currency,
              locale: Localizations.localeOf(context).languageCode,
            ),
    );
    if (ok) {
      await ref
          .read(proposalChoiceControllerProvider.notifier)
          .chooseCampaign(briefId: briefId, proposalId: id);
    }
  }
}

/// Confirmation explicite avant de créer la réservation (action engageante :
/// les créateurs sont invités). Aucun paiement n'est demandé à ce stade.
Future<bool> _confirm(BuildContext context, {String? total}) async {
  final l10n = AppLocalizations.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.proposalConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (total != null) ...[
            Text(
              l10n.proposalConfirmTotal(total),
              style: context.text.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Text(l10n.proposalConfirmBody),
        ],
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: l10n.proposalConfirm,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _EmptyProposals extends ConsumerWidget {
  const new({required this.briefId, required this.curated});

  final String briefId;
  final bool curated;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
      child: curated
          ? EmptyView(
              title: l10n.proposalsEmptyCurated,
              message: l10n.proposalsEmptyCuratedHint,
              icon: Icons.auto_awesome_outlined,
              actionLabel: l10n.proposalsRefresh,
              onAction: () => ref.invalidate(proposalsProvider(briefId)),
            )
          : EmptyView(
              title: l10n.proposalsEmptyTitle,
              message: l10n.proposalsEmptyHint,
              icon: Icons.groups_outlined,
              actionLabel: l10n.brandHomeNewProduction,
              onAction: () => context.go(AppRoutes.brandBriefNew),
            ),
    );
  }
}

StatusTone _tierTone(BudgetTier? tier) => switch (tier) {
  BudgetTier.BUDGET_FRIENDLY => StatusTone.info,
  BudgetTier.STANDARD => StatusTone.accent,
  BudgetTier.PREMIUM => StatusTone.attention,
  _ => StatusTone.neutral,
};

/// Rangée « libellé / valeur » identique d'une carte à l'autre.
class _Row extends StatelessWidget {
  const new({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.text.labelMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          child,
        ],
      ),
    );
  }
}

class _TeamCard extends ConsumerWidget {
  const new({
    required this.team,
    required this.canChoose,
    required this.onChoose,
  });

  final TeamView team;
  final bool canChoose;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final tier = team.budgetTier;
    final status = team.status ?? ProposalStatus.PENDING;
    final isCurated = team.generatedBy == ProposalSource.ADMIN;
    final members = team.members ?? const <TeamMemberView>[];
    final price = team.totalCost == null
        ? null
        : formatMoney(team.totalCost!, currency: team.currency, locale: locale);

    return Opacity(
      opacity: status == ProposalStatus.REJECTED ? 0.6 : 1,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      isCurated && team.name != null
                          ? team.name!
                          : (tier == null ? '' : budgetTierLabel(l10n, tier)),
                      style: context.text.titleMedium,
                    ),
                  ),
                  if (status == ProposalStatus.ACCEPTED)
                    StatusBadge(
                      label: l10n.proposalChosen,
                      tone: StatusTone.positive,
                    )
                  else if (status == ProposalStatus.REJECTED)
                    StatusBadge(
                      label: l10n.proposalRejected,
                      tone: StatusTone.neutral,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if (isCurated && (team.moodboardUrl ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      child: ref.watch(networkImageBuilderProvider)(
                        context,
                        team.moodboardUrl!,
                      ),
                    ),
                  ),
                ),
              if (tier != null)
                _Row(
                  label: l10n.proposalTier,
                  child: StatusBadge(
                    label: budgetTierLabel(l10n, tier),
                    tone: _tierTone(tier),
                  ),
                ),
              _Row(
                label: l10n.proposalTotal,
                child: Text(price ?? '—', style: context.text.headlineSmall),
              ),
              if (isCurated && (team.description ?? '').isNotEmpty)
                _Row(
                  label: l10n.proposalDescription,
                  child: Text(team.description!),
                ),
              _Row(
                label: l10n.proposalTeam,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final m in members)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${creativeRoleLabel(l10n, m.role ?? CreativeRole.unknownDefaultOpenApi)} · ${m.displayName ?? ''}',
                              ),
                            ),
                            if (m.rate != null)
                              Text(
                                formatMoney(
                                  m.rate!,
                                  currency: team.currency,
                                  locale: locale,
                                ),
                                style: context.text.bodyMedium?.copyWith(
                                  color: context.colors.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (status == ProposalStatus.PENDING)
                AppButton(
                  label: l10n.proposalChoose,
                  expand: true,
                  onPressed: canChoose ? onChoose : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CampaignCard extends ConsumerWidget {
  const new({
    required this.proposal,
    required this.canChoose,
    required this.onChoose,
  });

  final CampaignProposalView proposal;
  final bool canChoose;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final tier = proposal.budgetTier;
    final status = proposal.status ?? ProposalStatus.PENDING;
    final price = proposal.totalCost == null
        ? null
        : formatMoney(
            proposal.totalCost!,
            currency: proposal.currency,
            locale: locale,
          );

    return Opacity(
      opacity: status == ProposalStatus.REJECTED ? 0.6 : 1,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      proposal.name ?? '',
                      style: context.text.titleMedium,
                    ),
                  ),
                  if (status == ProposalStatus.ACCEPTED)
                    StatusBadge(
                      label: l10n.proposalChosen,
                      tone: StatusTone.positive,
                    )
                  else if (status == ProposalStatus.REJECTED)
                    StatusBadge(
                      label: l10n.proposalRejected,
                      tone: StatusTone.neutral,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if ((proposal.moodboardUrl ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      child: ref.watch(networkImageBuilderProvider)(
                        context,
                        proposal.moodboardUrl!,
                      ),
                    ),
                  ),
                ),
              if (tier != null)
                _Row(
                  label: l10n.proposalTier,
                  child: StatusBadge(
                    label: budgetTierLabel(l10n, tier),
                    tone: _tierTone(tier),
                  ),
                ),
              _Row(
                label: l10n.proposalTotal,
                child: Text(price ?? '—', style: context.text.headlineSmall),
              ),
              if ((proposal.deliverablesDescription ?? '').isNotEmpty)
                _Row(
                  label: l10n.proposalDeliverables,
                  child: Text(proposal.deliverablesDescription!),
                ),
              if (status == ProposalStatus.PENDING)
                AppButton(
                  label: l10n.proposalChooseCampaign,
                  expand: true,
                  onPressed: canChoose ? onChoose : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Date lisible, partagée avec le détail de réservation.
String shortDate(BuildContext context, DateTime date) =>
    DateFormat.yMMMd(Localizations.localeOf(context).languageCode).format(date);
