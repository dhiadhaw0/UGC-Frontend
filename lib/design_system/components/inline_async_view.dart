import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Les 4 états d'une **section** d'écran (chargement, vide, erreur avec
/// « Réessayer », données), à placer dans une page qui défile déjà.
///
/// `AsyncValueView` occupe tout l'écran (squelettes, centré) : il ne convient
/// pas à une section au milieu d'une colonne.
class InlineAsyncView<T> extends StatelessWidget {
  const new({
    required this.value,
    required this.data,
    required this.errorMessage,
    this.onRetry,
    this.isEmpty,
    this.emptyMessage,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final String Function(Object error) errorMessage;
  final VoidCallback? onRetry;
  final bool Function(T data)? isEmpty;
  final String? emptyMessage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return value.when(
      skipLoadingOnRefresh: true,
      loading: () => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Semantics(
          label: l10n.commonLoading,
          liveRegion: true,
          child: const LinearProgressIndicator(),
        ),
      ),
      error: (error, _) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              errorMessage(error),
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.error,
              ),
            ),
            if (onRetry != null)
              AppButton(
                label: l10n.commonRetry,
                variant: AppButtonVariant.text,
                onPressed: onRetry,
              ),
          ],
        ),
      ),
      data: (d) {
        if (isEmpty != null && isEmpty!(d)) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Text(
              emptyMessage ?? '',
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          );
        }
        return data(d);
      },
    );
  }
}
