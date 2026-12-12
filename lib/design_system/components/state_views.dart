import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Rectangle « squelette » qui pulse doucement (désactivé si l'utilisateur
/// demande moins d'animations).
class SkeletonBox extends StatefulWidget {
  const new({this.width, this.height = AppSpacing.lg, super.key});

  final double? width;
  final double height;

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.of(context).disableAnimations;
    if (reduce) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.colors.onSurface;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: base.withValues(alpha: 0.06 + 0.06 * _controller.value),
          borderRadius: BorderRadius.circular(AppRadii.sm),
        ),
      ),
    );
  }
}

/// État « chargement » : une liste de squelettes.
class LoadingView extends StatelessWidget {
  const new({this.rows = 4, super.key});

  final int rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.commonLoading,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: rows,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
          itemBuilder: (_, _) => const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonBox(height: AppSpacing.xl),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(width: 240),
            ],
          ),
        ),
      ),
    );
  }
}

/// Mise en page commune des états « message » (vide, erreur, hors ligne).
class _MessageView extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    this.message,
    this.action,
    this.image,
  });

  final IconData icon;
  final String? image;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (image != null)
                ExcludeSemantics(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    child: AspectRatio(
                      aspectRatio: 16 / 10,
                      child: Image.asset(
                        image!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => ColoredBox(
                          color: context.colors.surfaceContainerHigh,
                        ),
                      ),
                    ),
                  ),
                )
              else
                ExcludeSemantics(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Icon(
                        icon,
                        size: AppSpacing.xxl + AppSpacing.xs,
                        color: context.colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                title,
                style: context.text.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (message != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  message!,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              if (action != null) ...[
                const SizedBox(height: AppSpacing.xl),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// État « vide » : message et, si possible, une action pour en sortir.
class EmptyView extends StatelessWidget {
  const new({
    this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.icon = Icons.inbox_outlined,
    this.image,
    super.key,
  });

  /// Photo d'illustration (asset) à la place du rond à icône.
  final String? image;
  final String? title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _MessageView(
      icon: icon,
      image: image,
      title: title ?? l10n.emptyTitle,
      message: message,
      action: actionLabel != null && onAction != null
          ? AppButton(label: actionLabel!, onPressed: onAction)
          : null,
    );
  }
}

/// État « erreur » avec bouton « Réessayer ».
class ErrorView extends StatelessWidget {
  const new({this.message, this.onRetry, super.key});

  /// Message déjà traduit (jamais le `detail` brut du serveur).
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _MessageView(
      icon: Icons.error_outline,
      title: l10n.errorTitle,
      message: message ?? l10n.errorGenericMessage,
      action: onRetry == null
          ? null
          : AppButton(
              label: l10n.commonRetry,
              onPressed: onRetry,
              variant: AppButtonVariant.secondary,
              icon: Icons.refresh,
            ),
    );
  }
}

/// État « hors connexion » : lecture seule des dernières données connues.
class OfflineView extends StatelessWidget {
  const new({this.onRetry, super.key});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _MessageView(
      icon: Icons.cloud_off_outlined,
      title: l10n.offlineTitle,
      message: l10n.offlineMessage,
      action: onRetry == null
          ? null
          : AppButton(
              label: l10n.commonRetry,
              onPressed: onRetry,
              variant: AppButtonVariant.secondary,
              icon: Icons.refresh,
            ),
    );
  }
}

/// Applique les 4 états d'un écran à partir d'un [AsyncValue] : chargement,
/// erreur (avec « Réessayer »), vide, données.
///
/// Pendant un rafraîchissement, les données déjà connues restent affichées.
class AsyncValueView<T> extends StatelessWidget {
  const new({
    required this.value,
    required this.data,
    this.onRetry,
    this.isEmpty,
    this.empty,
    this.errorMessage,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  /// Dit si les données sont « vides » (liste sans élément, par exemple).
  final bool Function(T data)? isEmpty;

  /// Vue affichée quand [isEmpty] renvoie vrai ; [EmptyView] par défaut.
  final Widget? empty;

  /// Transforme l'erreur en message traduit ; message générique par défaut.
  final String Function(Object error)? errorMessage;

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnRefresh: true,
      loading: LoadingView.new,
      error: (error, _) =>
          ErrorView(message: errorMessage?.call(error), onRetry: onRetry),
      data: (d) {
        if (isEmpty != null && isEmpty!(d)) {
          return empty ?? const EmptyView();
        }
        return data(d);
      },
    );
  }
}
