import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/onboarding/application/onboarding_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Carte « Pour bien démarrer » des accueils marque et créateur.
///
/// Elle affiche ce que le serveur calcule (étapes faites ou non) et ouvre
/// l'écran qui permet de l'accomplir. Silencieuse pendant le chargement, en
/// cas d'erreur et une fois toutes les étapes faites : un accueil ne doit
/// jamais être bloqué par un rappel.
class OnboardingCard extends ConsumerWidget {
  const new({required this.brand, super.key});

  /// Le texte de l'étape « profil » dépend du rôle.
  final bool brand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final checklist = ref.watch(onboardingProvider).value;
    if (checklist == null || (checklist.complete ?? false)) {
      return const SizedBox.shrink();
    }
    final steps = checklist.steps ?? const <OnboardingStepView>[];
    final done = checklist.doneCount ?? 0;
    final total = checklist.totalCount ?? steps.length;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.onboardingTitle, style: context.text.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.onboardingProgress(done, total),
                style: context.text.bodySmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              StepProgress(
                total: total,
                current: done - 1,
                semanticLabel: l10n.onboardingProgress(done, total),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final step in steps) _StepRow(step: step, brand: brand),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepRow extends ConsumerWidget {
  const new({required this.step, required this.brand});

  final OnboardingStepView step;
  final bool brand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final copy = _copyOf(l10n, step.step, brand: brand);
    if (copy == null) return const SizedBox.shrink();
    final done = step.done ?? false;
    final route = done ? null : _routeOf(step.step, brand: brand);
    final colors = context.colors;
    return Semantics(
      container: true,
      button: route != null,
      label:
          '${copy.title}. ${done ? l10n.onboardingStepDone : l10n.onboardingStepTodo}',
      child: ExcludeSemantics(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          onTap: route == null
              ? null
              : () => unawaited(_open(context, ref, route)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTapTarget,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    done
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: done ? colors.primary : colors.outline,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          copy.title,
                          style: context.text.titleSmall?.copyWith(
                            decoration: done
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        Text(copy.hint, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  if (route != null) const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ouvre l'écran de l'étape, puis relit la checklist au retour : l'accueil
/// reste monté derrière, il ne se relirait pas seul.
Future<void> _open(BuildContext context, WidgetRef ref, String route) async {
  await context.push<void>(route);
  ref.invalidate(onboardingProvider);
}

class _Copy {
  const new(this.title, this.hint);

  final String title;
  final String hint;
}

/// Texte d'une étape. Le code vient du serveur ; une étape inconnue
/// (`unknownDefaultOpenApi`) n'est pas affichée.
_Copy? _copyOf(
  AppLocalizations l10n,
  OnboardingStep? step, {
  required bool brand,
}) => switch (step) {
  OnboardingStep.PROFILE =>
    brand
        ? _Copy(
            l10n.onboardingBrandProfileTitle,
            l10n.onboardingBrandProfileHint,
          )
        : _Copy(
            l10n.onboardingCreatorProfileTitle,
            l10n.onboardingCreatorProfileHint,
          ),
  OnboardingStep.PORTFOLIO => _Copy(
    l10n.onboardingPortfolioTitle,
    l10n.onboardingPortfolioHint,
  ),
  OnboardingStep.RATES => _Copy(
    l10n.onboardingRatesTitle,
    l10n.onboardingRatesHint,
  ),
  OnboardingStep.PAYOUT => _Copy(
    l10n.onboardingPayoutTitle,
    l10n.onboardingPayoutHint,
  ),
  OnboardingStep.VERIFIED => _Copy(
    l10n.onboardingVerifiedTitle,
    l10n.onboardingVerifiedHint,
  ),
  OnboardingStep.FIRST_PROJECT => _Copy(
    l10n.onboardingFirstProjectTitle,
    l10n.onboardingFirstProjectHint,
  ),
  OnboardingStep.FIRST_PAYMENT => _Copy(
    l10n.onboardingFirstPaymentTitle,
    l10n.onboardingFirstPaymentHint,
  ),
  _ => null,
};

String? _routeOf(OnboardingStep? step, {required bool brand}) => switch (step) {
  OnboardingStep.PROFILE =>
    brand ? AppRoutes.brandProfile : AppRoutes.creatorProfileEdit,
  OnboardingStep.PORTFOLIO => AppRoutes.creatorPortfolio,
  OnboardingStep.RATES => AppRoutes.creatorProfileEdit,
  OnboardingStep.PAYOUT => AppRoutes.creatorPayout,
  OnboardingStep.FIRST_PROJECT => AppRoutes.brandBriefNew,
  OnboardingStep.FIRST_PAYMENT => AppRoutes.brandBookings,
  _ => null,
};
