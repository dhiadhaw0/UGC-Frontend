import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Rangée de filtres (puces à choix unique, défilante).
class AdminFilterChips<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.sm,
    ),
    child: Row(
      children: [
        for (final (value, label) in options)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
            child: ChoiceChip(
              label: Text(label),
              selected: selected == value,
              onSelected: (_) => onSelected(value),
            ),
          ),
      ],
    ),
  );
}

/// Liste paginée d'un écran admin : les 4 états (chargement, vide, erreur avec
/// « Réessayer », données) et « Voir plus ».
class AdminPagedList<T> extends StatelessWidget {
  const new({
    required this.value,
    required this.itemBuilder,
    required this.onRetry,
    required this.onLoadMore,
    required this.emptyMessage,
    this.emptyIcon = Icons.inbox_outlined,
    super.key,
  });

  final AsyncValue<Paged<T>> value;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;
  final String emptyMessage;
  final IconData emptyIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AsyncValueView<Paged<T>>(
      value: value,
      onRetry: onRetry,
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (page) => page.items.isEmpty,
      empty: EmptyView(icon: emptyIcon, message: emptyMessage),
      data: (page) => ListView(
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
                  for (final item in page.items) itemBuilder(context, item),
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
                        onPressed: onLoadMore,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Carte d'une ligne de liste admin : pastille d'initiales, titre, sous-titre,
/// statut, détails en puces et boutons.
class AdminCard extends StatelessWidget {
  const new({
    required this.title,
    this.subtitle,
    this.badge,
    this.details = const [],
    this.actions = const [],
    this.selected,
    this.onSelected,
    this.selectLabel,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? badge;
  final List<String> details;
  final List<Widget> actions;

  /// Non nul : la carte porte une case à cocher (sélection pour une action par lot).
  final bool? selected;
  final ValueChanged<bool>? onSelected;

  /// Nom accessible de la case à cocher.
  final String? selectLabel;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: AppSpacing.md),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selected != null) ...[
                Semantics(
                  label: selectLabel,
                  child: Checkbox(
                    value: selected,
                    onChanged: onSelected == null
                        ? null
                        : (v) => onSelected!(v ?? false),
                  ),
                ),
              ],
              ExcludeSemantics(child: InitialsAvatar(name: title)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    if (badge != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      badge!,
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [for (final d in details) _DetailPill(text: d)],
            ),
          ],
          if (actions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: actions,
            ),
          ],
        ],
      ),
    ),
  );
}

class _DetailPill extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppRadii.pill),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      child: Text(text, style: context.text.labelMedium),
    ),
  );
}

/// Identifiant court pour l'affichage (début d'un UUID).
String shortId(String? id) {
  final value = id ?? '';
  return value.length <= 8 ? value : value.substring(0, 8);
}
