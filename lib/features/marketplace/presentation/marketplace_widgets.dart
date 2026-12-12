import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Carte de liste de la place de marché : titre, pastille, lignes de détail,
/// et boutons. Toute la carte ouvre [onTap] quand il est fourni.
class MarketCard extends StatelessWidget {
  const new({
    required this.title,
    this.index = 0,
    this.badge,
    this.subtitle,
    this.subtitleMaxLines = 2,
    this.details = const [],
    this.creator,
    this.actions = const [],
    this.onTap,
    super.key,
  });

  final String title;
  final int index;
  final Widget? badge;
  final String? subtitle;

  /// Nombre de lignes du sous-titre (`null` : texte entier).
  final int? subtitleMaxLines;
  final List<String> details;
  final MarketplaceCreatorView? creator;
  final List<Widget> actions;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              // Flexible : à grande taille de texte, le badge rétrécit au lieu de déborder.
              if (badge != null) Flexible(child: badge!),
            ],
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle!,
              maxLines: subtitleMaxLines,
              overflow: subtitleMaxLines == null
                  ? TextOverflow.clip
                  : TextOverflow.ellipsis,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
          if (creator != null) ...[
            const SizedBox(height: AppSpacing.sm),
            MarketCreatorRow(creator: creator!),
          ],
          if (details.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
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
    );
    final card = Card(
      child: onTap == null
          ? body
          : InkWell(
              borderRadius: BorderRadius.circular(AppRadii.md),
              onTap: onTap,
              child: body,
            ),
    );
    return Reveal(
      index: index,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: onTap == null ? card : PressScale(child: card),
      ),
    );
  }
}

/// Détail court d'une carte, en pastille.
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

/// Créateur en une ligne (avatar, nom, métier, note) ; ouvre son profil public.
class MarketCreatorRow extends StatelessWidget {
  const new({required this.creator, super.key});

  final MarketplaceCreatorView creator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = creator.displayName ?? '';
    final role = creator.primaryRole;
    final count = creator.ratingCount ?? 0;
    final rating = creator.ratingAvg;
    final parts = <String>[
      if (role != null) creativeRoleLabel(l10n, role),
      if (count > 0 && rating != null)
        l10n.creatorsRatingValue(rating.toStringAsFixed(1), count),
    ];
    final id = creator.id;
    final row = Row(
      children: [
        InitialsAvatar(name: name, size: AppSpacing.xl + AppSpacing.sm),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: context.text.titleSmall),
              if (parts.isNotEmpty)
                Text(
                  parts.join(' · '),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        if (id != null) const Icon(Icons.chevron_right_rounded),
      ],
    );
    if (id == null) return row;
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.sm),
      onTap: () => unawaited(context.push(AppRoutes.creatorPublic(id))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: row,
      ),
    );
  }
}

/// Date facultative : un bouton qui ouvre le calendrier, et « effacer ».
/// La date rendue est locale et sans heure (le serveur attend un `LocalDate`).
class OptionalDateField extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 3)),
      initialDate: value != null && !value!.isBefore(today) ? value : today,
    );
    if (picked != null) {
      onChanged(DateTime(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final date = value;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => unawaited(_pick(context)),
            icon: const Icon(Icons.event_rounded),
            label: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                date == null
                    ? label
                    : '$label : ${DateFormat.yMMMd(locale).format(date)}',
              ),
            ),
          ),
        ),
        if (date != null)
          IconButton(
            tooltip: l10n.marketDateClear,
            icon: const Icon(Icons.close_rounded),
            onPressed: () => onChanged(null),
          ),
      ],
    );
  }
}

/// Titre de section d'un écran de détail.
class MarketSectionTitle extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.sm),
    child: Semantics(
      header: true,
      child: Text(text, style: context.text.titleMedium),
    ),
  );
}

/// Ligne « icône + texte » d'un écran de détail.
class MarketFact extends StatelessWidget {
  const new({required this.icon, required this.text, super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: AppSpacing.lg),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: context.text.bodyLarge)),
      ],
    ),
  );
}

/// Efface, à l'ouverture d'un écran à formulaire, l'échec laissé par une autre
/// action (le contrôleur d'actions est partagé).
mixin ResetMarketplaceActions<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(marketplaceActionsProvider.notifier).reset();
      }),
    );
  }
}

/// Le serveur répond 404 pour une ressource absente **ou** qui n'est pas la
/// nôtre (il ne révèle pas son existence).
bool isNotFoundFailure(Object error) =>
    error is ApiFailure && error.status == 404;
