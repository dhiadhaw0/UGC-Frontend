import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/home/application/creator_home_providers.dart';
import 'package:yougc/features/onboarding/application/onboarding_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Index (0 à 3) de l'étape en cours de la frise d'un créateur en attente :
/// 0 inscrit, 1 profil, 2 validation par l'équipe, 3 premières missions.
///
/// Le profil est « fait » quand les étapes de profil, de portfolio et de tarifs
/// de la checklist du serveur le sont ; sans checklist, on suppose qu'il reste
/// à le compléter. Un créateur en attente n'atteint jamais l'étape 3 (c'est la
/// validation qui ouvre l'accueil complet).
int validationStage(OnboardingChecklist? checklist) {
  const profileSteps = {
    OnboardingStep.PROFILE,
    OnboardingStep.PORTFOLIO,
    OnboardingStep.RATES,
  };
  final steps = checklist?.steps;
  if (steps == null) return 1;
  final profileDone = steps
      .where((s) => profileSteps.contains(s.step))
      .every((s) => s.done ?? false);
  return profileDone ? 2 : 1;
}

/// Jour de l'année (à partir de 0) : choisit un article par jour, sans
/// aléatoire (le même conseil toute la journée).
int dayOfYear(DateTime date) => DateTime.utc(
  date.year,
  date.month,
  date.day,
).difference(DateTime.utc(date.year)).inDays;

/// « Conseil du jour » : un article de la rubrique Ressources, le même toute la
/// journée. Silencieuse sans article.
class CreatorAdviceCard extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final key = (
      kind: ContentKind.ARTICLE,
      language: Localizations.localeOf(context).languageCode,
      category: null as String?,
    );
    final articles = [
      for (final a
          in ref.watch(contentListProvider(key)).value ??
              const <ContentPageSummary>[])
        if ((a.slug ?? '').isNotEmpty) a,
    ];
    if (articles.isEmpty) return const SizedBox.shrink();
    final today = dayOfYear(ref.read(homeClockProvider)());
    final article = articles[today % articles.length];
    final summary = (article.summary ?? '').trim();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () =>
              unawaited(context.push(AppRoutes.resource(article.slug!))),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.lightbulb_rounded,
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
                          l10n.chAdviceTitle,
                          style: context.text.labelLarge?.copyWith(
                            color: context.semantic.accent,
                          ),
                        ),
                      ),
                      Text(article.title ?? '', style: context.text.titleSmall),
                      if (summary.isNotEmpty)
                        Text(
                          summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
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
      ),
    );
  }
}

/// Frise « Inscrit → Profil → Validation → Premières missions » d'un créateur
/// en attente, avec le délai habituel de validation quand le serveur en a un
/// (médiane des dernières validations ; absent sans historique suffisant).
class CreatorValidationTimeline extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final checklist = ref.watch(onboardingProvider).value;
    final days = ref.watch(creatorHomeProvider).value?.estimatedValidationDays;
    final current = validationStage(checklist);
    final labels = [
      l10n.chStepRegistered,
      l10n.chStepProfile,
      l10n.chStepReview,
      l10n.chStepMissions,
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
                child: Text(
                  l10n.chTimelineTitle,
                  style: context.text.titleMedium,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (var i = 0; i < labels.length; i++)
                _TimelineStep(
                  label: labels[i],
                  state: i < current
                      ? _StepState.done
                      : (i == current ? _StepState.current : _StepState.todo),
                  statusLabel: i < current
                      ? l10n.chStepDone
                      : (i == current ? l10n.chStepCurrent : l10n.chStepTodo),
                ),
              if (days != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.chEstimate(days),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

enum _StepState { done, current, todo }

class _TimelineStep extends StatelessWidget {
  const new({
    required this.label,
    required this.state,
    required this.statusLabel,
  });

  final String label;
  final _StepState state;
  final String statusLabel;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (state) {
      _StepState.done => (Icons.check_circle_rounded, context.semantic.accent),
      _StepState.current => (
        Icons.radio_button_checked_rounded,
        context.colors.primary,
      ),
      _StepState.todo => (
        Icons.radio_button_unchecked_rounded,
        context.colors.outline,
      ),
    };
    return Semantics(
      container: true,
      label: '$label, $statusLabel',
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: context.text.bodyLarge?.copyWith(
                    fontWeight: state == _StepState.current
                        ? FontWeight.w800
                        : null,
                    color: state == _StepState.todo
                        ? context.colors.onSurfaceVariant
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
