import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/creator_card.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/collections/presentation/collection_widgets.dart';
import 'package:yougc/features/content/presentation/role_images.dart';
import 'package:yougc/features/matching/application/creator_search_controller.dart';
import 'package:yougc/features/matching/presentation/creator_filters_sheet.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Recherche de créateurs vérifiés : texte, filtres, tri, pagination infinie.
class CreatorSearchPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.creatorsTitle)),
      body: CreatorSearchPane(
        onOpen: (creator) {
          final id = creator.id;
          if (id != null) unawaited(context.push(AppRoutes.creatorPublic(id)));
        },
        // Le cœur est une action de la marque : la recherche de l'admin n'en a pas.
        actionBuilder: (context, creator) => creator.id == null
            ? const SizedBox.shrink()
            : Align(
                alignment: AlignmentDirectional.centerStart,
                child: FavoriteToggleButton(creatorId: creator.id!),
              ),
      ),
    );
  }
}

/// Recherche réutilisable : la page « Créateurs » l'utilise pour consulter,
/// « Construire mon équipe » y ajoute une action par carte ([actionBuilder]).
class CreatorSearchPane extends ConsumerStatefulWidget {
  const new({
    required this.onOpen,
    this.actionBuilder,
    this.singleColumn = false,
    super.key,
  });

  /// Une carte par rangée : à utiliser quand l'action sous la carte est un
  /// bouton à libellé (la grille à deux colonnes n'a la place que d'une icône).
  final bool singleColumn;

  /// Toucher une carte.
  final void Function(CreatorSummaryView creator) onOpen;

  /// Action affichée sous chaque carte (ex. « Ajouter à l'équipe »).
  final Widget Function(BuildContext context, CreatorSummaryView creator)?
  actionBuilder;

  @override
  ConsumerState<CreatorSearchPane> createState() => _CreatorSearchPaneState();
}

class _CreatorSearchPaneState extends ConsumerState<CreatorSearchPane> {
  final _search = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  /// Attend 400 ms sans frappe avant de relancer la recherche.
  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (mounted) ref.read(creatorFiltersProvider.notifier).setQuery(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filters = ref.watch(creatorFiltersProvider);
    final results = ref.watch(creatorSearchControllerProvider);
    final pill = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadii.pill),
      borderSide: BorderSide(color: context.colors.outlineVariant),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  onChanged: _onQueryChanged,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l10n.creatorsSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: context.colors.surfaceContainerLowest,
                    border: pill,
                    enabledBorder: pill,
                    focusedBorder: pill.copyWith(
                      borderSide: BorderSide(
                        color: context.semantic.accent,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Badge(
                isLabelVisible: filters.activeCount > 0,
                label: Text('${filters.activeCount}'),
                child: IconButton.filled(
                  tooltip: filters.activeCount > 0
                      ? l10n.creatorsFiltersActive(filters.activeCount)
                      : l10n.creatorsFilters,
                  icon: const Icon(Icons.tune),
                  onPressed: () => unawaited(showCreatorFiltersSheet(context)),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: AsyncValueView<Paged<CreatorSummaryView>>(
            value: results,
            onRetry: () => ref.invalidate(creatorSearchControllerProvider),
            errorMessage: (e) => e is ApiFailure
                ? failureMessage(l10n, e)
                : l10n.errorUnexpected,
            isEmpty: (page) => page.items.isEmpty,
            empty: EmptyView(
              title: l10n.creatorsEmptyTitle,
              message: l10n.creatorsEmptyHint,
              icon: Icons.person_search_outlined,
              image: AppImages.portrait,
              actionLabel: filters.activeCount > 0
                  ? l10n.creatorsFiltersReset
                  : null,
              onAction: filters.activeCount > 0
                  ? () => ref.read(creatorFiltersProvider.notifier).reset()
                  : null,
            ),
            data: (page) => _ResultList(
              page: page,
              onOpen: widget.onOpen,
              actionBuilder: widget.actionBuilder,
              singleColumn: widget.singleColumn,
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultList extends ConsumerStatefulWidget {
  const new({
    required this.page,
    required this.onOpen,
    required this.actionBuilder,
    required this.singleColumn,
  });

  final bool singleColumn;
  final Paged<CreatorSummaryView> page;
  final void Function(CreatorSummaryView creator) onOpen;
  final Widget Function(BuildContext context, CreatorSummaryView creator)?
  actionBuilder;

  @override
  ConsumerState<_ResultList> createState() => _ResultListState();
}

class _ResultListState extends ConsumerState<_ResultList> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Charge la suite à l'approche de la fin de liste, y compris quand la
  /// première page ne remplit pas l'écran (liste non défilable : aucun
  /// événement de défilement ne viendrait). Après un échec, on n'insiste pas :
  /// c'est « Réessayer » qui relance.
  void _loadMoreIfNeeded() {
    final page = widget.page;
    if (!page.hasMore || page.isLoadingMore || page.loadMoreFailure != null) {
      return;
    }
    if (!_controller.hasClients) return;
    if (_controller.position.extentAfter < 400) {
      unawaited(ref.read(creatorSearchControllerProvider.notifier).fetchMore());
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.page;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;

    // Après chaque rendu : la liste est-elle assez remplie ?
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadMoreIfNeeded();
    });

    // Deux cartes par rangée ; une seule quand le texte est très grand ou
    // l'écran étroit.
    final bigText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final wide =
        widget.singleColumn ||
        bigText ||
        MediaQuery.sizeOf(context).width < 360;
    final columns = wide ? 1 : 2;
    final rows = (page.items.length / columns).ceil();

    return NotificationListener<ScrollNotification>(
      onNotification: (_) {
        _loadMoreIfNeeded();
        return false;
      },
      child: ListView.builder(
        controller: _controller,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        // + 1 : l'en-tête (nombre de résultats), + 1 : le pied (chargement / erreur).
        itemCount: rows + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                l10n.creatorsCount(page.totalElements),
                style: context.text.titleSmall,
              ),
            );
          }
          if (index == rows + 1) {
            return _ListFooter(page: page);
          }
          final first = (index - 1) * columns;
          Widget card(int i) => CreatorResultCard(
            creator: page.items[i],
            locale: locale,
            onOpen: widget.onOpen,
            actionBuilder: widget.actionBuilder,
            // Une colonne avec une action en bouton : bandeau bas ; texte très
            // grand : carte plus haute pour que le texte tienne sur la photo.
            aspectRatio: !wide ? 0.8 : (bigText ? 1.1 : 2.4),
          );
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: columns == 1
                ? card(first)
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: card(first)),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: first + 1 < page.items.length
                            ? card(first + 1)
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _ListFooter extends ConsumerWidget {
  const new({required this.page});

  final Paged<CreatorSummaryView> page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (page.isLoadingMore) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: Semantics(
            label: l10n.commonLoading,
            child: const CircularProgressIndicator(),
          ),
        ),
      );
    }
    if (page.loadMoreFailure != null) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Text(l10n.creatorsLoadMoreError),
            AppButton(
              label: l10n.commonRetry,
              variant: AppButtonVariant.text,
              onPressed: () => unawaited(
                ref.read(creatorSearchControllerProvider.notifier).fetchMore(),
              ),
            ),
          ],
        ),
      );
    }
    return const SizedBox(height: AppSpacing.lg);
  }
}

class CreatorResultCard extends StatelessWidget {
  const new({
    required this.creator,
    required this.locale,
    required this.onOpen,
    required this.actionBuilder,
    this.aspectRatio = 1.6,
    super.key,
  });

  final CreatorSummaryView creator;
  final String locale;

  /// Largeur / hauteur de la photo : 0,8 en grille, plus large en liste.
  final double aspectRatio;
  final void Function(CreatorSummaryView creator) onOpen;
  final Widget Function(BuildContext context, CreatorSummaryView creator)?
  actionBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = creator.primaryRole;
    final subtitle = [
      if (role != null) creativeRoleLabel(l10n, role),
      if (creator.location != null && creator.location!.isNotEmpty)
        creator.location!,
    ].join(' · ');
    final count = creator.ratingCount ?? 0;
    final rating = creator.ratingAvg;
    final ratingText = count > 0 && rating != null
        ? l10n.creatorsRatingValue(rating.toStringAsFixed(1), count)
        : l10n.creatorsNoRating;
    final ratingSemantics = count > 0 && rating != null
        ? l10n.creatorsRatingSemantics(rating.toStringAsFixed(1), count)
        : l10n.creatorsNoRating;
    final rate = formatMoneyRange(
      creator.rateMin,
      creator.rateMax,
      currency: creator.currency,
      locale: locale,
    );
    final available = creator.available ?? false;
    final availability = available
        ? l10n.creatorsAvailable
        : l10n.creatorsUnavailable;
    final tier = creator.tier;
    final name = creator.displayName ?? '';

    return CreatorCard(
      name: name,
      subtitle: subtitle,
      tierLabel: tier == null ? null : creatorTierLabel(l10n, tier),
      ratingLabel: ratingText,
      rateLabel: rate,
      availabilityLabel: availability,
      isAvailable: available,
      semanticLabel: [
        name,
        subtitle,
        ratingSemantics,
        ?rate,
        availability,
      ].where((s) => s.isNotEmpty).join(', '),
      imageAsset: roleImage(role?.name ?? ''),
      imageUrl: creator.coverUrl,
      aspectRatio: aspectRatio,
      footer: actionBuilder?.call(context, creator),
      onTap: () => onOpen(creator),
    );
  }
}
