import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/home/domain/delivery_countdown.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/meetings/application/meetings_providers.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Les sections de cet écran sont des rappels : silencieuses pendant le
// chargement et en cas d'erreur (comme `OnboardingCard`), jamais bloquantes.
// Dates et statuts viennent du serveur ; l'écran ne fait que les ranger.

/// Lignes affichées au plus par rubrique.
const int _maxRows = 3;

/// « À traiter » : livraisons de campagne à rendre (avec compte à rebours,
/// rouge si en retard) et offres qui expirent bientôt. Les réservations n'ont
/// pas d'échéance de livraison dans le contrat : seules les campagnes y sont.
class CreatorTodoCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final offers = ref.watch(myOffersProvider).value?.items;
    if (offers == null) return const SizedBox.shrink();
    final now = ref.read(homeClockProvider)();

    final deliveries =
        offers
            .where(
              (o) =>
                  o.status == CreatorCampaignStatus.ACCEPTED &&
                  o.deliveryDeadline != null &&
                  o.campaignCreatorId != null,
            )
            .toList()
          ..sort((a, b) => a.deliveryDeadline!.compareTo(b.deliveryDeadline!));
    final expiring =
        offers
            .where(
              (o) =>
                  o.status == CreatorCampaignStatus.PENDING &&
                  o.offerExpiresAt != null &&
                  o.offerExpiresAt!.isAfter(now) &&
                  o.campaignCreatorId != null,
            )
            .toList()
          ..sort((a, b) => a.offerExpiresAt!.compareTo(b.offerExpiresAt!));

    final rows = <Widget>[
      for (final o in deliveries.take(_maxRows))
        _TaskRow(
          icon: Icons.local_shipping_rounded,
          title: o.campaignName ?? '',
          detail: _deliveryText(
            l10n,
            calendarDaysUntil(now: now, date: o.deliveryDeadline!.toLocal()),
          ),
          late:
              calendarDaysUntil(now: now, date: o.deliveryDeadline!.toLocal()) <
              0,
          onTap: () => unawaited(
            context.push(AppRoutes.creatorOffer(o.campaignCreatorId!)),
          ),
        ),
      for (final o in expiring.take(_maxRows))
        _TaskRow(
          icon: Icons.timer_rounded,
          title: o.campaignName ?? '',
          detail: l10n.chRespondBy(_whenText(now, o.offerExpiresAt!, locale)),
          onTap: () => unawaited(
            context.push(AppRoutes.creatorOffer(o.campaignCreatorId!)),
          ),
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
                child: Text(l10n.chTasksTitle, style: context.text.titleMedium),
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
                        l10n.chTasksDone,
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ],
                )
              else
                ...rows,
            ],
          ),
        ),
      ),
    );
  }
}

String _deliveryText(AppLocalizations l10n, int days) {
  if (days < 0) return l10n.chOverdue(-days);
  if (days == 0) return l10n.chDueToday;
  if (days == 1) return l10n.chDueTomorrow;
  return l10n.chDueIn(days);
}

/// « 18:00 » le jour même, sinon « 15 déc., 18:00 ».
String _whenText(DateTime now, DateTime when, String locale) {
  final local = when.toLocal();
  final sameDay = calendarDaysUntil(now: now, date: local) == 0;
  return sameDay
      ? DateFormat.jm(locale).format(local)
      : DateFormat.MMMd(locale).add_jm().format(local);
}

class _TaskRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.detail,
    required this.onTap,
    this.late = false,
  });

  final IconData icon;
  final String title;
  final String detail;
  final bool late;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = late ? context.colors.error : context.colors.onSurface;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Row(
            children: [
              ExcludeSemantics(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: late
                        ? context.colors.errorContainer
                        : context.colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Icon(
                      icon,
                      size: AppSpacing.lg,
                      color: late
                          ? context.colors.onErrorContainer
                          : context.colors.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.text.bodyLarge),
                    Text(
                      detail,
                      style: context.text.bodySmall?.copyWith(
                        color: late ? color : context.colors.onSurfaceVariant,
                        fontWeight: late ? FontWeight.w700 : null,
                      ),
                    ),
                  ],
                ),
              ),
              const ExcludeSemantics(child: Icon(Icons.chevron_right)),
            ],
          ),
        ),
      ),
    );
  }
}

/// « Votre semaine » : prochain rendez-vous et nombre d'événements des sept
/// prochains jours (rendez-vous, jalons, tâches, tournages, tels que le
/// serveur les fusionne).
class CreatorWeekCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final now = ref.read(homeClockProvider)();
    // Dates « pleines » : la clé du provider reste stable d'un rendu à l'autre.
    final window = (
      bookingId: null as String?,
      from: DateTime(now.year, now.month, now.day),
      to: DateTime(now.year, now.month, now.day + 7),
    );
    final items = ref.watch(calendarProvider(window)).value;
    if (items == null) return const SizedBox.shrink();

    DateTime? startOf(CalendarItemView i) => i.startsAt ?? i.date;
    final sorted = [...items]
      ..sort((a, b) {
        final x = startOf(a);
        final y = startOf(b);
        if (x == null) return y == null ? 0 : 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });
    CalendarItemView? next;
    for (final i in sorted) {
      final at = i.startsAt;
      if (i.kind == CalendarItemKind.MEETING && at != null && at.isAfter(now)) {
        next = i;
        break;
      }
    }

    String when(CalendarItemView i) {
      final at = i.startsAt;
      return at == null
          ? ''
          : DateFormat.MMMEd(locale).add_jm().format(at.toLocal());
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => unawaited(context.push(AppRoutes.creatorAgenda)),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.calendar_month_rounded,
                    color: context.semantic.accent,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.chAgendaTitle,
                          style: context.text.titleMedium,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      if (sorted.isEmpty)
                        Text(l10n.chAgendaEmpty, style: context.text.bodyMedium)
                      else ...[
                        Text(
                          l10n.chAgendaCount(sorted.length),
                          style: context.text.bodyMedium,
                        ),
                        if (next != null)
                          Text(
                            '${l10n.chAgendaNext} : ${next.title ?? ''} · ${when(next)}',
                            style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
                const ExcludeSemantics(child: Icon(Icons.chevron_right)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// « Missions pour votre métier » : les missions ouvertes qui demandent le
/// métier principal du créateur. C'est un **filtre de métier** du serveur, pas
/// un calcul de correspondance : l'écran ne classe rien.
class CreatorJobsSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final role = ref.watch(ownCreatorProfileProvider).value?.primaryRole;
    if (role == null) return const SizedBox.shrink();
    final jobs = ref
        .watch(jobSearchProvider(JobSearch(role: role)))
        .value
        ?.items;
    if (jobs == null || jobs.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: l10n.chJobsTitle,
            actionLabel: l10n.commonSeeAll,
            onAction: () => unawaited(context.push(AppRoutes.creatorJobs)),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final job in jobs.take(_maxRows))
            if (job.id != null)
              Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () =>
                      unawaited(context.push(AppRoutes.creatorJob(job.id!))),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job.title ?? '', style: context.text.titleSmall),
                        if ((job.brandName ?? '').isNotEmpty)
                          Text(
                            job.brandName!,
                            style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          spacing: AppSpacing.md,
                          runSpacing: AppSpacing.xs,
                          children: [
                            if (formatMoneyRange(
                                  job.budgetMin,
                                  job.budgetMax,
                                  currency: job.currency,
                                  locale: locale,
                                )
                                case final budget?)
                              Text(budget, style: context.text.labelLarge),
                            Text(
                              job.applyUntil == null
                                  ? l10n.chJobNoDeadline
                                  : l10n.chJobDeadline(
                                      DateFormat.MMMd(locale)
                                          .format(job.applyUntil!.toLocal()),
                                    ),
                              style: context.text.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
