import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_wizard_controller.dart';
import 'package:yougc/features/brief/domain/brief_draft.dart';
import 'package:yougc/features/brief/presentation/brief_messages.dart';
import 'package:yougc/features/brief/presentation/brief_steps.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Smart Brief : une question par écran, une réponse suggérée par défaut,
/// retour possible, brouillon enregistré côté serveur à chaque écran.
///
/// - `briefId == null` : nouveau brief (choix du type de production) ;
///   `initialTypeId` saute ce choix (depuis le catalogue) ;
/// - sinon : reprise du brouillon à la première question sans réponse.
class BriefWizardPage extends ConsumerStatefulWidget {
  const new({this.briefId, this.initialTypeId, super.key});

  final String? briefId;
  final String? initialTypeId;

  @override
  ConsumerState<BriefWizardPage> createState() => _BriefWizardPageState();
}

class _BriefWizardPageState extends ConsumerState<BriefWizardPage> {
  bool _typeApplied = false;

  @override
  void initState() {
    super.initState();
    final typeId = widget.initialTypeId;
    if (widget.briefId == null && typeId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted || _typeApplied) return;
        _typeApplied = true;
        // Attend la fin du chargement initial puis crée le brouillon.
        await ref.read(briefWizardProvider(null).future);
        if (mounted) {
          await ref.read(briefWizardProvider(null).notifier).chooseType(typeId);
        }
      });
    }
  }

  /// Un brief déjà soumis n'est plus modifiable : on va à ses propositions.
  void _redirectIfSubmitted(BriefWizardState state) {
    final status = state.draft.status;
    if (status == null || status == BriefStatus.DRAFT) return;
    final id = state.draft.id;
    if (id == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.go(AppRoutes.brandBriefProposals(id));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wizard = ref.watch(briefWizardProvider(widget.briefId));

    ref.listen(briefWizardProvider(widget.briefId), (previous, next) {
      // Après soumission : vers les propositions ou la composition d'équipe.
      final submitted = next.value?.submitted;
      if (submitted != null && previous?.value?.submitted == null) {
        final id = submitted.id;
        if (id != null) {
          context.go(
            submitted.bookingMode == BookingMode.BUILD
                ? AppRoutes.brandBriefBuild(id)
                : AppRoutes.brandBriefProposals(id),
          );
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.briefId == null ? l10n.briefNewTitle : l10n.briefEditTitle,
        ),
        leading: IconButton(
          tooltip: l10n.briefExit,
          icon: const Icon(Icons.close),
          onPressed: () => _exit(context),
        ),
      ),
      body: AsyncValueView<BriefWizardState>(
        value: wizard,
        onRetry: () => ref.invalidate(briefWizardProvider(widget.briefId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (state) {
          _redirectIfSubmitted(state);
          return _WizardBody(
            state: state,
            briefId: widget.briefId,
            onExit: () => _exit(context),
          );
        },
      ),
    );
  }

  void _exit(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final saved = ref.read(briefWizardProvider(widget.briefId)).value?.draft.id;
    context.go(AppRoutes.brand);
    if (saved != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.briefDraftSaved)));
    }
  }
}

class _WizardBody extends ConsumerWidget {
  const new({required this.state, required this.briefId, required this.onExit});

  final BriefWizardState state;
  final String? briefId;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(briefWizardProvider(briefId).notifier);
    final number = state.step.questionNumber;
    final total = BriefStep.questions.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (number != null) ...[
                Semantics(
                  label: l10n.briefStepProgress(number, total),
                  child: ExcludeSemantics(
                    child: Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: number / total,
                            minHeight: AppSpacing.sm,
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Text(
                          l10n.briefStepProgress(number, total),
                          style: context.text.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
              AnimatedSwitcher(
                duration: AppDurations.normal,
                child: KeyedSubtree(
                  key: ValueKey(state.step),
                  child: _stepFor(state, controller),
                ),
              ),
              if (state.failure != null) ...[
                const SizedBox(height: AppSpacing.lg),
                _FailureArea(state: state, controller: controller),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepFor(BriefWizardState state, BriefWizardController controller) {
    return switch (state.step) {
      BriefStep.type => TypeStep(state: state, controller: controller),
      BriefStep.objective => ObjectiveStep(
        state: state,
        controller: controller,
      ),
      BriefStep.style => StyleStep(state: state, controller: controller),
      BriefStep.location => LocationStep(state: state, controller: controller),
      BriefStep.dates => DatesStep(state: state, controller: controller),
      BriefStep.budget => BudgetStep(state: state, controller: controller),
      BriefStep.recap => RecapStep(state: state, controller: controller),
    };
  }
}

/// Erreurs du dernier envoi : liste des champs en cause (avec accès direct à
/// l'écran à corriger) ou message général.
class _FailureArea extends StatelessWidget {
  const new({required this.state, required this.controller});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = state.failure!;
    if (failure.fieldErrors.isEmpty) return FailureBanner(failure: failure);

    // Les erreurs de l'écran courant s'affichent sous ses champs ; la liste ne
    // reprend que celles des AUTRES écrans (avec « Corriger »).
    final violations = [
      for (final v in failure.fieldErrors)
        if (stepOfField(v.field) != state.step) v,
    ];
    if (violations.isEmpty) return const SizedBox.shrink();

    return Semantics(
      liveRegion: true,
      container: true,
      child: Card(
        color: context.colors.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.briefFixTitle,
                style: context.text.titleSmall?.copyWith(
                  color: context.colors.onErrorContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final v in violations)
                _ViolationRow(
                  message: briefViolationMessage(l10n, v),
                  target: stepOfField(v.field),
                  current: state.step,
                  onFix: () => controller.goTo(stepOfField(v.field)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ViolationRow extends StatelessWidget {
  const new({
    required this.message,
    required this.target,
    required this.current,
    required this.onFix,
  });

  final String message;
  final BriefStep target;
  final BriefStep current;
  final VoidCallback onFix;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = context.colors.onErrorContainer;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          ExcludeSemantics(child: Icon(Icons.error_outline, color: color)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: context.text.bodyMedium?.copyWith(color: color),
            ),
          ),
          // Sur l'écran concerné il n'y a rien à rouvrir.
          if (target != current && target != BriefStep.type)
            TextButton(onPressed: onFix, child: Text(l10n.briefFixAction)),
        ],
      ),
    );
  }
}
