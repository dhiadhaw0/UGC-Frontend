import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Écran de démarrage : restauration de la session, puis le routeur redirige
/// vers l'accueil du rôle ou la connexion. En cas d'échec temporaire
/// (réseau, serveur), propose « Réessayer ».
class SplashPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionProvider);

    if (session is SessionRestoreFailed) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: failureMessage(l10n, session.failure),
            onRetry: () => ref.read(sessionProvider.notifier).restore(),
          ),
        ),
      );
    }

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.sun),
        child: SafeArea(
          child: Center(
            child: Semantics(
              label: l10n.splashRestoring,
              liveRegion: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.6, end: 1),
                    duration: AppDurations.count,
                    curve: Curves.elasticOut,
                    builder: (context, scale, child) =>
                        Transform.scale(scale: scale, child: child),
                    child: const BrandWordmark(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const CircularProgressIndicator(color: AppPalette.ink),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
