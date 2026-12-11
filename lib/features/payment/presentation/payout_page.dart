import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/payment/data/payment_repository.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ouvre une page externe (onboarding Stripe). Remplaçable dans les tests.
abstract interface class ExternalLauncher {
  Future<bool> open(Uri url);
}

class DeviceExternalLauncher implements ExternalLauncher {
  const new();

  @override
  Future<bool> open(Uri url) =>
      launchUrl(url, mode: LaunchMode.externalApplication);
}

final externalLauncherProvider = Provider<ExternalLauncher>(
  (ref) => const DeviceExternalLauncher(),
);

/// Démarre l'onboarding Stripe Connect : `POST /creators/me/payout-account`
/// puis ouverture du lien dans le navigateur.
class PayoutOnboardingController extends ActionNotifier {
  Future<bool> start() => run(() async {
    final link = await ref.read(paymentRepositoryProvider).startOnboarding();
    final url = link.url;
    if (url == null || url.isEmpty) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    final opened = await ref
        .read(externalLauncherProvider)
        .open(Uri.parse(url));
    if (!opened) {
      throw const ApiFailure(kind: FailureKind.unknown, code: 'LOCAL_ERROR');
    }
  });
}

final NotifierProvider<PayoutOnboardingController, ActionState>
payoutOnboardingProvider =
    NotifierProvider.autoDispose<PayoutOnboardingController, ActionState>(
      PayoutOnboardingController.new,
    );

/// Compte de paiement du créateur. Sans `payoutsEnabled`, il ne peut pas être
/// invité : l'écran explique ce qui manque. Au retour de Stripe (l'app revient
/// au premier plan) l'état est relu.
class PayoutPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PayoutPage> createState() => _PayoutPageState();
}

class _PayoutPageState extends ConsumerState<PayoutPage>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(payoutAccountProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final account = ref.watch(payoutAccountProvider);
    final action = ref.watch(payoutOnboardingProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.payoutTitle)),
      body: AsyncValueView<PayoutAccountView>(
        value: account,
        onRetry: () => ref.invalidate(payoutAccountProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (view) {
          final status =
              view.onboardingStatus ?? PayoutOnboardingStatus.NOT_STARTED;
          final ready = view.payoutsEnabled ?? false;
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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.payoutHeadline,
                              style: context.text.titleLarge,
                            ),
                          ),
                          StatusBadge(
                            label: payoutStatusLabel(l10n, status),
                            tone: payoutStatusTone(status),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        ready ? l10n.payoutReadyBody : l10n.payoutNotReadyBody,
                        style: context.text.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _Check(
                        label: l10n.payoutCheckDetails,
                        done: view.detailsSubmitted ?? false,
                      ),
                      _Check(
                        label: l10n.payoutCheckCharges,
                        done: view.chargesEnabled ?? false,
                      ),
                      _Check(label: l10n.payoutCheckPayouts, done: ready),
                      const SizedBox(height: AppSpacing.lg),
                      FailureBanner(failure: action.failure),
                      if (action.succeeded)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: Text(l10n.payoutOpened),
                        ),
                      if (!ready)
                        AppButton(
                          label: status == PayoutOnboardingStatus.NOT_STARTED
                              ? l10n.payoutStart
                              : l10n.payoutContinue,
                          icon: Icons.open_in_new,
                          expand: true,
                          isLoading: action.isSubmitting,
                          onPressed: () => unawaited(
                            ref.read(payoutOnboardingProvider.notifier).start(),
                          ),
                        ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: l10n.payoutRefresh,
                        variant: AppButtonVariant.secondary,
                        expand: true,
                        onPressed: () => ref.invalidate(payoutAccountProvider),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Check extends StatelessWidget {
  const new({required this.label, required this.done});

  final String label;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_outline : Icons.radio_button_unchecked,
            color: done ? context.colors.primary : context.colors.outline,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label)),
        ],
      ),
    );
  }
}
