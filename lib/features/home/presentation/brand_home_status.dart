import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/format/percent.dart';
import 'package:yougc/design_system/components/ink_card.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/home/domain/deadline_countdown.dart';
import 'package:yougc/features/performance/application/performance_providers.dart';
import 'package:yougc/features/rewards/application/rewards_providers.dart';
import 'package:yougc/features/subscription/application/subscription_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Les sections de cet écran sont des rappels : silencieuses pendant le
// chargement et en cas d'erreur (comme `OnboardingCard`), jamais bloquantes.
// Chiffres, montants et choix de l'échéance viennent du serveur.

/// « À faire aujourd'hui » : ce qui attend la marque, chaque ligne ouvre
/// l'écran concerné.
class BrandTodoCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final todo = ref.watch(brandHomeProvider).value?.todo;
    if (todo == null) return const SizedBox.shrink();

    void open(String route) => unawaited(context.push(route));
    final rows = <_TodoLine>[
      if ((todo.deliveriesToReview ?? 0) > 0)
        _TodoLine(
          Icons.inventory_2_rounded,
          l10n.bhTodoDeliveries(todo.deliveriesToReview!),
          AppRoutes.brandBookings,
        ),
      if ((todo.contentsToReview ?? 0) > 0)
        _TodoLine(
          Icons.video_library_rounded,
          l10n.bhTodoContents(todo.contentsToReview!),
          AppRoutes.brandUgc,
        ),
      if ((todo.applicationsToReview ?? 0) > 0)
        _TodoLine(
          Icons.how_to_reg_rounded,
          l10n.bhTodoApplications(todo.applicationsToReview!),
          AppRoutes.brandJobs,
        ),
      if ((todo.quotesOffered ?? 0) > 0)
        _TodoLine(
          Icons.request_quote_rounded,
          l10n.bhTodoQuotes(todo.quotesOffered!),
          AppRoutes.brandQuotes,
        ),
      if ((todo.bookingsToPay ?? 0) > 0)
        _TodoLine(
          Icons.payments_rounded,
          l10n.bhTodoToPay(todo.bookingsToPay!),
          AppRoutes.brandBookings,
        ),
      if ((todo.contractsToSign ?? 0) > 0)
        _TodoLine(
          Icons.draw_rounded,
          l10n.bhTodoContracts(todo.contractsToSign!),
          AppRoutes.brandBookings,
        ),
      if ((todo.meetingsNext24h ?? 0) > 0)
        _TodoLine(
          Icons.event_rounded,
          l10n.bhTodoMeetings(todo.meetingsNext24h!),
          AppRoutes.brandAgenda,
        ),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(l10n.bhTodoTitle, style: context.text.titleMedium),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (rows.isEmpty)
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: context.semantic.accent,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.bhTodoDone,
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ],
                )
              else
                for (final row in rows)
                  _TodoRow(line: row, onTap: () => open(row.route)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TodoLine {
  const new(this.icon, this.label, this.route);

  final IconData icon;
  final String label;
  final String route;
}

class _TodoRow extends StatelessWidget {
  const new({required this.line, required this.onTap});

  final _TodoLine line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: Row(
          children: [
            ExcludeSemantics(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Icon(
                    line.icon,
                    size: AppSpacing.lg,
                    color: context.colors.onPrimaryContainer,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(line.label, style: context.text.bodyLarge)),
            const ExcludeSemantics(child: Icon(Icons.chevron_right)),
          ],
        ),
      ),
    );
  }
}

/// « Prochaine échéance » : tournage, jalon, tâche ou rendez-vous le plus
/// proche, avec un compte à rebours.
class BrandNextDeadlineCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final next = ref.watch(brandHomeProvider).value?.nextDeadline;
    if (next == null) return const SizedBox.shrink();

    final (icon, kindLabel) = switch (next.kind) {
      CalendarItemKind.MEETING => (Icons.event_rounded, l10n.bhNextMeeting),
      CalendarItemKind.MILESTONE => (Icons.flag_rounded, l10n.bhNextMilestone),
      CalendarItemKind.TASK => (Icons.task_alt_rounded, l10n.bhNextTask),
      CalendarItemKind.SHOOT => (Icons.videocam_rounded, l10n.bhNextShoot),
      _ => (Icons.event_rounded, l10n.bhNextTitle),
    };
    final countdown = deadlineCountdown(
      now: ref.read(homeClockProvider)(),
      startsAt: next.startsAt,
      date: next.date,
    );
    final when = switch (countdown) {
      CountdownNow() => l10n.bhNextNow,
      CountdownHours(:final hours) => l10n.bhNextInHours(hours),
      CountdownToday() => l10n.bhNextToday,
      CountdownTomorrow() => l10n.bhNextTomorrow,
      CountdownDays(:final days) => l10n.bhNextInDays(days),
    };
    final bookingId = next.bookingId;
    final route = bookingId == null
        ? AppRoutes.brandAgenda
        : switch (next.kind) {
            CalendarItemKind.MEETING => AppRoutes.brandMeetings(bookingId),
            CalendarItemKind.MILESTONE ||
            CalendarItemKind.TASK => AppRoutes.brandBookingProject(bookingId),
            _ => AppRoutes.brandBooking(bookingId),
          };
    final title = (next.title ?? '').trim();
    final project = (next.bookingTitle ?? '').trim();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => unawaited(context.push(route)),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppGradients.sun,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Icon(icon, color: context.colors.onPrimary),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.bhNextTitle} · $kindLabel',
                        style: context.text.labelMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        when,
                        style: context.text.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      if (title.isNotEmpty || project.isNotEmpty)
                        Text(
                          [
                            title,
                            project,
                          ].where((s) => s.isNotEmpty).join(' — '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodyMedium,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bandeau de chiffres : productions en cours, argent engagé, note moyenne
/// (extrait du tableau de performance, avec « Tout voir »).
class BrandFiguresBanner extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final perf = ref.watch(brandPerformanceProvider).value;
    if (perf == null) return const SizedBox.shrink();

    final spend = (perf.spend ?? const <PerformanceMoney>[])
        .where((m) => m.amount != null)
        .map(
          (m) => formatMoney(m.amount!, currency: m.currency, locale: locale),
        )
        .join(' · ');
    final average = perf.rating?.average;
    final figures = [
      (
        Icons.movie_filter_rounded,
        l10n.bhFiguresInProgress,
        '${perf.bookings?.active ?? 0}',
      ),
      (
        Icons.account_balance_wallet_rounded,
        l10n.bhFiguresSpent,
        spend.isEmpty ? '—' : spend,
      ),
      (
        Icons.star_rounded,
        l10n.bhFiguresRating,
        average == null
            ? l10n.bhFiguresNoRating
            : formatPercent(average, locale: locale),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: l10n.bhFiguresTitle,
            actionLabel: l10n.commonSeeAll,
            onAction: () => unawaited(context.push(AppRoutes.brandPerformance)),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final (icon, label, value) in figures)
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: AppSpacing.xxl * 4,
                    maxWidth: AppSpacing.xxl * 8,
                  ),
                  child: _FigureTile(icon: icon, label: label, value: value),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FigureTile extends StatelessWidget {
  const new({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: '$label : $value',
      excludeSemantics: true,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: context.semantic.accent),
              const SizedBox(height: AppSpacing.xs),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  value,
                  maxLines: 1,
                  style: context.text.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                label,
                style: context.text.labelMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// « Vos fonds sont en séquestre » : montant protégé par devise (jamais
/// additionné entre devises).
class BrandEscrowBanner extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final home = ref.watch(brandHomeProvider).value;
    final escrow = (home?.escrow ?? const <PerformanceMoney>[])
        .where((m) => m.amount != null)
        .toList();
    if (home == null || escrow.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, money) in escrow.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            InkCard(
              icon: Icons.shield_rounded,
              label: l10n.bhEscrowTitle,
              value: formatMoney(
                money.amount!,
                currency: money.currency,
                locale: locale,
              ),
              caption: i == 0
                  ? l10n.bhEscrowBody(home.escrowPayments ?? 0)
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}

/// « Offre du moment » : formule, code promo ou parrainage, avec la commission
/// appliquée telle que le serveur la calcule.
class BrandOfferCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final rewards = ref.watch(myRewardsProvider).value;
    if (rewards == null) return const SizedBox.shrink();
    final plan = ref.watch(mySubscriptionProvider).value?.current?.planName;
    String percent(num? v) => formatPercent(v ?? 0, locale: locale);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => unawaited(context.push(AppRoutes.brandRewards)),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        Icons.card_giftcard_rounded,
                        color: context.semantic.accent,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          l10n.bhOfferTitle,
                          style: context.text.titleMedium,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  plan == null || plan.isEmpty
                      ? l10n.bhOfferNoPlan
                      : l10n.bhOfferPlan(plan),
                  style: context.text.titleSmall,
                ),
                Text(
                  '${l10n.rewardsAppliedLabel} : '
                  '${l10n.rewardsPercentValue(percent(rewards.appliedPercent))}',
                  style: context.text.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  l10n.rewardsStandardCaption(percent(rewards.standardPercent)),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.bhOfferHint, style: context.text.bodyMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
