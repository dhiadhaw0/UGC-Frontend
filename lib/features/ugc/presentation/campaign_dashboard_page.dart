import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/features/payment/presentation/pay_card.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

void _reload(WidgetRef ref, String id) {
  ref
    ..invalidate(campaignProvider(id))
    ..invalidate(campaignDashboardProvider(id))
    ..invalidate(campaignPaymentProvider(id))
    ..invalidate(campaignCreatorsProvider(id))
    ..invalidate(campaignHistoryProvider(id));
}

/// Suivi d'une campagne UGC : chiffres du serveur, créateurs et leurs statuts,
/// dépôt (paiement), actions possibles selon le statut et historique.
///
/// L'écran ne décide d'aucun statut : après chaque action il relit tout, et le
/// serveur refuse ce qui n'est pas permis (les codes sont traduits).
class CampaignDashboardPage extends ConsumerWidget {
  const new({required this.campaignId, super.key});

  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final campaign = ref.watch(campaignProvider(campaignId));

    return Scaffold(
      appBar: AppBar(
        title: Text(campaign.value?.name ?? l10n.ugcCampaignTitle),
      ),
      body: AsyncValueView<CampaignView>(
        value: campaign,
        onRetry: () => _reload(ref, campaignId),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => RefreshIndicator(
          onRefresh: () async {
            _reload(ref, campaignId);
            await ref.read(campaignProvider(campaignId).future);
          },
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.contentMax,
                  ),
                  child: _Content(campaign: view),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const new({required this.campaign});

  final CampaignView campaign;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = campaign.id ?? '';
    final status = campaign.status ?? CampaignStatus.unknownDefaultOpenApi;
    final objective = campaign.objective;
    final action = ref.watch(campaignActionsProvider(id));
    final setup = status == CampaignStatus.SETUP;
    final cancellable =
        status == CampaignStatus.SETUP ||
        status == CampaignStatus.MATCHING ||
        status == CampaignStatus.ACTIVE ||
        status == CampaignStatus.REVIEWING;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                objective == null
                    ? ''
                    : campaignObjectiveLabel(l10n, objective),
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
            StatusBadge(
              label: campaignStatusLabel(l10n, status),
              tone: campaignStatusTone(status),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        _Stats(campaignId: id, currency: campaign.currency),
        const SizedBox(height: AppSpacing.lg),
        FailureBanner(failure: action.failure),
        // ---- étapes de préparation
        if (setup) ...[
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.tune),
                  title: Text(l10n.ugcStepEditAnswers),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.brandUgcEdit(id)),
                ),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(l10n.ugcBriefTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.brandUgcBrief(id)),
                ),
                ListTile(
                  leading: const Icon(Icons.groups_outlined),
                  title: Text(l10n.ugcShortlistTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.brandUgcShortlist(id)),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        // ---- envoi des offres
        if (status == CampaignStatus.MATCHING) ...[
          _OffersCard(campaignId: id),
          const SizedBox(height: AppSpacing.lg),
          _PaySection(campaign: campaign),
        ],
        // ---- paiement déjà fait
        _PaymentCard(campaignId: id, currency: campaign.currency),
        // ---- créateurs
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.ugcCreatorsTitle, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        _Creators(campaignId: id, currency: campaign.currency),
        // ---- résultats
        if (status == CampaignStatus.ACTIVE ||
            status == CampaignStatus.REVIEWING ||
            status == CampaignStatus.COMPLETED) ...[
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: l10n.ugcInsightsTitle,
            icon: Icons.insights_outlined,
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: () => context.push(AppRoutes.brandUgcInsights(id)),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        _History(campaignId: id),
        if (cancellable) ...[
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.ugcCancel,
            variant: AppButtonVariant.destructive,
            expand: true,
            isLoading: action.isSubmitting,
            onPressed: () => unawaited(_cancel(context, ref, id)),
          ),
        ],
      ],
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, String id) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const _CancelDialog(),
    );
    if (reason == null) return;
    await ref
        .read(campaignActionsProvider(id).notifier)
        .cancel(reason.isEmpty ? null : reason);
  }
}

class _CancelDialog extends StatefulWidget {
  const new();

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  final TextEditingController _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.ugcCancelTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ugcCancelBody),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l10n.ugcCancelReason,
              controller: _reason,
              maxLines: 3,
              maxLength: 1000,
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonBack,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.ugcCancelConfirm,
          variant: AppButtonVariant.destructive,
          onPressed: () => Navigator.of(context).pop(_reason.text.trim()),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------- chiffres

class _Stats extends ConsumerWidget {
  const new({required this.campaignId, required this.currency});

  final String campaignId;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final dashboard = ref.watch(campaignDashboardProvider(campaignId));
    final number = NumberFormat.decimalPattern(locale);
    String money(num v) => formatMoney(v, currency: currency, locale: locale);

    return InlineAsyncView<CampaignDashboardView>(
      value: dashboard,
      errorMessage: (e) => errorMessageOf(l10n, e),
      onRetry: () => ref.invalidate(campaignDashboardProvider(campaignId)),
      data: (d) {
        final rows = <(String, String)>[
          if (d.expectedCreators != null)
            (l10n.ugcPlanCreators, '${d.expectedCreators}'),
          if (d.budgetTotal != null)
            (l10n.ugcPlanBudget, money(d.budgetTotal!)),
          if (d.committedAmount != null)
            (l10n.ugcStatCommitted, money(d.committedAmount!)),
          if (d.escrowedAmount != null)
            (l10n.ugcStatEscrowed, money(d.escrowedAmount!)),
          if (d.releasedAmount != null)
            (l10n.ugcStatReleased, money(d.releasedAmount!)),
          if (d.targetReach != null)
            (l10n.ugcStatTargetReach, number.format(d.targetReach)),
          if (d.estimatedReach != null)
            (l10n.ugcPlanReach, number.format(d.estimatedReach)),
          if (d.offersQueued != null && d.offersQueued! > 0)
            (l10n.ugcStatOffersQueued, '${d.offersQueued}'),
          if (d.offersSent != null) (l10n.ugcStatOffersSent, '${d.offersSent}'),
          if (d.contentsToReview != null && d.contentsToReview! > 0)
            (l10n.ugcStatToReview, '${d.contentsToReview}'),
        ];
        final byStatus = <Widget>[
          for (final s in CreatorCampaignStatus.values)
            if (s != CreatorCampaignStatus.unknownDefaultOpenApi &&
                (d.creatorsByStatus?[s.name] ?? 0) > 0)
              StatusBadge(
                label:
                    '${creatorCampaignStatusLabel(l10n, s)} · '
                    '${d.creatorsByStatus![s.name]}',
                tone: creatorCampaignStatusTone(s),
              ),
        ];
        final progress = d.progressPercent;
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (progress != null) ...[
                  Semantics(
                    label: l10n.ugcStatProgress(progress),
                    child: ExcludeSemantics(
                      child: Row(
                        children: [
                          Expanded(
                            // Barre jaune qui se remplit à l'ouverture.
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(
                                begin: 0,
                                end: (progress.clamp(0, 100)) / 100,
                              ),
                              duration: AppDurations.count,
                              curve: Curves.easeOutCubic,
                              builder: (context, value, _) =>
                                  LinearProgressIndicator(
                                    value: value,
                                    minHeight: AppSpacing.md,
                                    color: AppPalette.sun,
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.pill,
                                    ),
                                  ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Text(l10n.ugcStatProgress(progress)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                for (final r in rows)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(r.$1)),
                        Text(r.$2, style: context.text.titleSmall),
                      ],
                    ),
                  ),
                if (byStatus.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: byStatus,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

// --------------------------------------------------------------------- offres

class _OffersCard extends ConsumerWidget {
  const new({required this.campaignId});

  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(campaignActionsProvider(campaignId));
    final queued =
        ref.watch(campaignDashboardProvider(campaignId)).value?.offersQueued ??
        0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ugcOffersTitle, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.ugcOffersBody),
            if (queued > 0) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.ugcOffersQueued(queued)),
            ],
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: l10n.ugcOffersSend,
              icon: Icons.send_outlined,
              isLoading: action.isSubmitting,
              onPressed: () => unawaited(
                ref
                    .read(campaignActionsProvider(campaignId).notifier)
                    .sendOffers(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------- paiement

/// Dépôt de la campagne. Le bouton passe par `PayController` (clé
/// d'idempotence, feuille Stripe, relecture jusqu'à `ESCROWED`) ; le montant
/// affiché est le « engagé » du serveur, rien n'est additionné ici.
class _PaySection extends ConsumerWidget {
  const new({required this.campaign});

  final CampaignView campaign;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = campaign.id ?? '';
    final payment = ref.watch(campaignPaymentProvider(id)).value;
    // Déjà en séquestre (ou au-delà) : rien à payer.
    if (payment != null &&
        payment.status != null &&
        payment.status != PaymentStatus.PENDING &&
        payment.status != PaymentStatus.FAILED) {
      return const SizedBox.shrink();
    }
    final committed = ref.watch(campaignDashboardProvider(id)).value;
    final accepted =
        committed?.creatorsByStatus?[CreatorCampaignStatus.ACCEPTED.name] ?? 0;
    final l10n = AppLocalizations.of(context);
    if (accepted == 0) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(l10n.ugcPayWaiting),
        ),
      );
    }
    return PayCard(
      target: (kind: PayKind.campaign, id: id),
      total: committed?.committedAmount,
      currency: campaign.currency,
    );
  }
}

class _PaymentCard extends ConsumerWidget {
  const new({required this.campaignId, required this.currency});

  final String campaignId;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final payment = ref.watch(campaignPaymentProvider(campaignId)).value;
    if (payment == null) return const SizedBox.shrink();
    final names = <String?, String>{
      for (final c
          in ref.watch(campaignCreatorsProvider(campaignId)).value?.items ??
              const <CampaignCreatorView>[])
        c.id: c.displayName ?? '',
    };
    final cur = payment.currency ?? currency;
    String money(num v) => formatMoney(v, currency: cur, locale: locale);
    final status = payment.status ?? PaymentStatus.unknownDefaultOpenApi;
    final splits = payment.splits ?? const <CampaignSplitView>[];

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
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
                      l10n.paymentTitle,
                      style: context.text.titleMedium,
                    ),
                  ),
                  StatusBadge(
                    label: paymentStatusLabel(l10n, status),
                    tone: paymentStatusTone(status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              if (payment.amount != null)
                _Line(l10n.paymentAmount, money(payment.amount!)),
              if (payment.platformFee != null)
                _Line(l10n.paymentFee, money(payment.platformFee!)),
              if (payment.escrowBalance != null)
                _Line(l10n.paymentEscrowBalance, money(payment.escrowBalance!)),
              if (payment.paidAt != null)
                _Line(
                  l10n.paymentPaidOn,
                  shortDate(context, payment.paidAt!.toLocal()),
                ),
              if (splits.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Text(l10n.paymentShares, style: context.text.titleSmall),
                for (final s in splits)
                  _Line(
                    names[s.campaignCreatorId] ?? '',
                    '${s.amount == null ? '' : money(s.amount!)}'
                    '${s.status == null ? '' : ' · ${splitStatusLabel(l10n, s.status!)}'}',
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const new(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, style: context.text.titleSmall),
      ],
    ),
  );
}

// ------------------------------------------------------------------ créateurs

class _Creators extends ConsumerWidget {
  const new({required this.campaignId, required this.currency});

  final String campaignId;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(campaignCreatorsProvider(campaignId));
    return InlineAsyncView<Paged<CampaignCreatorView>>(
      value: list,
      onRetry: () => ref.invalidate(campaignCreatorsProvider(campaignId)),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (p) => p.items.isEmpty,
      emptyMessage: l10n.ugcCreatorsEmpty,
      data: (page) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final c in page.items)
            _CreatorRow(campaignId: campaignId, creator: c, currency: currency),
          if (page.isLoadingMore)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (page.loadMoreFailure != null || page.hasMore)
            Center(
              child: AppButton(
                label: page.loadMoreFailure != null
                    ? l10n.commonRetry
                    : l10n.brandHomeLoadMore,
                variant: AppButtonVariant.text,
                onPressed: () => unawaited(
                  ref
                      .read(campaignCreatorsProvider(campaignId).notifier)
                      .fetchMore(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CreatorRow extends StatelessWidget {
  const new({
    required this.campaignId,
    required this.creator,
    required this.currency,
  });

  final String campaignId;
  final CampaignCreatorView creator;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final status =
        creator.status ?? CreatorCampaignStatus.unknownDefaultOpenApi;
    // Les contenus existent une fois l'offre acceptée.
    final hasContents =
        status == CreatorCampaignStatus.ACCEPTED ||
        status == CreatorCampaignStatus.DELIVERED ||
        status == CreatorCampaignStatus.PAID;
    final lines = <String>[
      if (creator.price != null)
        formatMoney(creator.price!, currency: currency, locale: locale),
      if (creator.deliveryDeadline != null)
        l10n.ugcDeadline(
          shortDate(context, creator.deliveryDeadline!.toLocal()),
        ),
    ];
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        minVerticalPadding: AppSpacing.md,
        title: Text(creator.displayName ?? '—', style: context.text.titleSmall),
        subtitle: lines.isEmpty ? null : Text(lines.join(' · ')),
        trailing: StatusBadge(
          label: creatorCampaignStatusLabel(l10n, status),
          tone: creatorCampaignStatusTone(status),
        ),
        onTap: hasContents && creator.id != null
            ? () => context.push(
                AppRoutes.brandUgcContents(campaignId, creator.id!),
              )
            : null,
      ),
    );
  }
}

// ------------------------------------------------------------------ historique

class _History extends ConsumerWidget {
  const new({required this.campaignId});

  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final history = ref.watch(campaignHistoryProvider(campaignId)).value;
    if (history == null || history.isEmpty) return const SizedBox.shrink();
    return Card(
      child: ExpansionTile(
        title: Text(l10n.ugcHistoryTitle),
        children: [
          for (final h in history)
            ListTile(
              dense: true,
              title: Text(
                l10n.ugcHistoryChange(
                  h.from == null ? '—' : campaignStatusLabel(l10n, h.from!),
                  h.to == null ? '—' : campaignStatusLabel(l10n, h.to!),
                ),
              ),
              subtitle: Text(
                [
                  if (h.changedAt != null)
                    shortDate(context, h.changedAt!.toLocal()),
                  if ((h.reason ?? '').isNotEmpty) h.reason!,
                ].join(' · '),
              ),
            ),
        ],
      ),
    );
  }
}
