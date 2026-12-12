import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/hero_sheet.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/presentation/agency_public_section.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/collections/application/collections_providers.dart';
import 'package:yougc/features/collections/presentation/collection_widgets.dart';
import 'package:yougc/features/enrichment/presentation/creator_enrichment_section.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/features/profile/presentation/report_dialog.dart';
import 'package:yougc/features/reviews/presentation/public_reviews_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil public d'un créateur (`/creators/:id`) : bio, tarifs, note,
/// disponibilité et portfolio. Un profil non validé, ou inexistant, est
/// « introuvable » (le serveur ne révèle pas l'existence).
class CreatorPublicPage extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(creatorByIdProvider(creatorId));
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final loaded = profile.value;

    return Scaffold(
      appBar: profile.hasValue
          ? null
          : AppBar(title: Text(l10n.creatorPublicTitle)),
      bottomNavigationBar: isBrand && loaded?.id != null
          ? _BrandActionBar(creatorId: loaded!.id!)
          : null,
      body: AsyncValueView<CreatorView>(
        value: profile,
        onRetry: () => ref.invalidate(creatorByIdProvider(creatorId)),
        errorMessage: (e) {
          if (e is ApiFailure) {
            return e.status == 404
                ? l10n.creatorPublicNotFound
                : failureMessage(l10n, e);
          }
          return l10n.errorUnexpected;
        },
        data: (creator) => _PublicProfile(creator: creator),
      ),
    );
  }
}

class _PublicProfile extends ConsumerWidget {
  const new({required this.creator});

  final CreatorView creator;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final role = creator.primaryRole;
    final subtitle = [
      if (role != null) creativeRoleLabel(l10n, role),
      if (creator.location != null && creator.location!.isNotEmpty)
        creator.location!,
    ].join(' · ');
    final rate = formatMoneyRange(
      creator.rateMin,
      creator.rateMax,
      currency: creator.currency,
      locale: locale,
    );
    final count = creator.ratingCount ?? 0;
    final rating = creator.ratingAvg;
    final available = creator.available ?? false;
    final portfolio = creator.portfolio ?? const <PortfolioItemView>[];
    final secondary = (creator.secondaryRoles ?? const <CreativeRole>[]).where(
      (r) => r != CreativeRole.unknownDefaultOpenApi,
    );
    final years = creator.experienceYears;
    final website = creator.portfolioUrl;
    final tier = creator.tier;
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= AppBreakpoints.desktop
        ? 4
        : width >= AppBreakpoints.tablet
        ? 3
        : 2;

    final name = creator.displayName ?? '';
    return HeroSheetView(
      expandedHeight:
          330 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0),
      collapsedHeight: 72,
      expanded: (context, offset, t) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.lg,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const BackButton(),
                Expanded(
                  child: Text(
                    l10n.creatorPublicTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelLarge?.copyWith(
                      color: AppPalette.cream.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
                child: Row(
                  children: [
                    InitialsAvatar(name: name, size: 88),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.headlineSmall?.copyWith(
                              color: AppPalette.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (creator.username != null)
                            Text(
                              '@${creator.username}',
                              style: context.text.titleSmall?.copyWith(
                                color: AppPalette.sun,
                              ),
                            ),
                          if (subtitle.isNotEmpty)
                            Text(
                              subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.bodyMedium?.copyWith(
                                color: AppPalette.cream.withValues(alpha: 0.8),
                              ),
                            ),
                          const SizedBox(height: AppSpacing.sm),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.xs,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _HeroPill(
                                label: available
                                    ? l10n.creatorsAvailable
                                    : l10n.creatorsUnavailable,
                                on: available,
                              ),
                              if (tier != null)
                                Text(
                                  creatorTierLabel(l10n, tier),
                                  style: context.text.labelLarge?.copyWith(
                                    color: AppPalette.sun,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      collapsed: (context, offset, t) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.sm,
          0,
          AppSpacing.lg,
          0,
        ),
        child: Row(
          children: [
            const BackButton(),
            InitialsAvatar(name: name, size: 36),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium?.copyWith(
                  color: AppPalette.cream,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
      children: [
        const SizedBox(height: AppSpacing.md),
        Reveal(
          index: 1,
          child: _StatStrip(
            ratingText: count > 0 && rating != null
                ? l10n.creatorsRatingValue(rating.toStringAsFixed(1), count)
                : l10n.creatorsNoRating,
            ratingSemantics: count > 0 && rating != null
                ? l10n.creatorsRatingSemantics(rating.toStringAsFixed(1), count)
                : l10n.creatorsNoRating,
            hasRating: count > 0 && rating != null,
            rateCaption: l10n.creatorProfileRates,
            rateText: rate,
            experienceText: years == null
                ? null
                : l10n.creatorPublicExperience(years),
          ),
        ),
        if (isBrand && creator.id != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.listAddTo,
            icon: Icons.playlist_add,
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: () =>
                unawaited(showAddToListSheet(context, creator.id!)),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.retainerProposeAction,
            icon: Icons.event_repeat_outlined,
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: () => unawaited(
              context.push(AppRoutes.brandRetainerNewFor(creator.id!)),
            ),
          ),
          _CreatorGigs(creatorId: creator.id!),
        ],
        if (creator.id != null) AgencyPublicSection(creatorId: creator.id!),
        if (creator.id != null)
          CreatorEnrichmentSection(creatorId: creator.id!),
        if (creator.bio != null && creator.bio!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.creatorPublicAbout, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(creator.bio!, style: context.text.bodyLarge),
        ],
        if (secondary.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.creatorPublicSecondaryRoles,
            style: context.text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final r in secondary)
                Chip(label: Text(creativeRoleLabel(l10n, r))),
            ],
          ),
        ],
        if (website != null &&
            (website.startsWith('https://') ||
                website.startsWith('http://'))) ...[
          const SizedBox(height: AppSpacing.lg),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.creatorPublicWebsite,
              icon: Icons.open_in_new,
              variant: AppButtonVariant.text,
              onPressed: () => unawaited(
                launchUrl(
                  Uri.parse(website),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        Semantics(
          header: true,
          child: Text(
            l10n.creatorPublicPortfolio,
            style: context.text.titleMedium,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (portfolio.isEmpty)
          Text(l10n.creatorPublicPortfolioEmpty)
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
            ),
            itemCount: portfolio.length,
            itemBuilder: (context, i) =>
                _PublicPortfolioTile(item: portfolio[i], index: i),
          ),
        if (creator.id != null) ...[
          const SizedBox(height: AppSpacing.xl),
          PublicReviewsSection(ownerId: creator.id!, ofBrand: false),
        ],
      ],
    );
  }
}

/// Barre d'actions fixée en bas pour une marque : favori et « Demander un
/// devis ». La consultation est notée à l'ouverture (« récemment vus », échec
/// sans conséquence).
class _BrandActionBar extends ConsumerWidget {
  const new({required this.creatorId});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    ref.watch(recordViewProvider(creatorId));
    return SafeArea(
      top: false,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerLowest,
          boxShadow: AppShadows.floating(context.theme.brightness),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadii.lg),
          ),
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  FavoriteToggleButton(creatorId: creatorId),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppButton(
                      label: l10n.quoteRequestAction,
                      icon: Icons.request_quote_outlined,
                      expand: true,
                      onPressed: () => unawaited(
                        context.push(AppRoutes.brandQuoteNewFor(creatorId)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Trois chiffres clés côte à côte (note, tarifs, expérience) ; les uns sous
/// les autres quand le texte est agrandi. Rien n'est calculé ici : ce sont les
/// valeurs du serveur, déjà formatées.
class _StatStrip extends StatelessWidget {
  const new({
    required this.ratingText,
    required this.ratingSemantics,
    required this.hasRating,
    required this.rateCaption,
    this.rateText,
    this.experienceText,
  });

  final String ratingText;
  final String ratingSemantics;
  final bool hasRating;
  final String rateCaption;
  final String? rateText;
  final String? experienceText;

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[
      _StatTile(
        icon: hasRating ? Icons.star_rounded : Icons.star_outline_rounded,
        iconColor: AppPalette.honey,
        value: ratingText,
        semanticLabel: ratingSemantics,
      ),
      if (rateText != null)
        _StatTile(
          icon: Icons.payments_outlined,
          caption: rateCaption,
          value: rateText!,
        ),
      if (experienceText != null)
        _StatTile(
          icon: Icons.workspace_premium_outlined,
          value: experienceText!,
        ),
    ];
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, t) in tiles.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            t,
          ],
        ],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, t) in tiles.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpacing.sm),
            Expanded(child: t),
          ],
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.value,
    this.caption,
    this.iconColor,
    this.semanticLabel,
  });

  final IconData icon;
  final String value;
  final String? caption;
  final Color? iconColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.all(AppSpacing.sm + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor ?? context.colors.onSurfaceVariant),
          const SizedBox(height: AppSpacing.xs),
          if (caption != null)
            Text(
              caption!,
              style: context.text.labelMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          Text(
            value,
            style: context.text.labelMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
    return Card(
      margin: EdgeInsets.zero,
      child: semanticLabel == null
          ? content
          : Semantics(
              label: semanticLabel,
              child: ExcludeSemantics(child: content),
            ),
    );
  }
}

class _PublicPortfolioTile extends StatelessWidget {
  const new({required this.item, required this.index});

  final PortfolioItemView item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final url = item.mediaUrl;
    final id = item.id;
    final type = item.mediaType ?? MediaType.unknownDefaultOpenApi;
    final title = (item.title == null || item.title!.isEmpty)
        ? '${l10n.portfolioUntitled} ${index + 1}'
        : item.title!;
    if (url == null) return const SizedBox.shrink();

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: Stack(
        fit: StackFit.expand,
        children: [
          MediaThumbnail(
            url: url,
            type: type,
            semanticLabel: type == MediaType.VIDEO
                ? '${l10n.mediaPlayVideo} : $title'
                : l10n.mediaOpenImage(title),
            onTap: () => unawaited(
              showMediaViewer(context, url: url, type: type, title: title),
            ),
          ),
          if (id != null)
            PositionedDirectional(
              top: 0,
              end: 0,
              child: PopupMenuButton<void>(
                tooltip: l10n.reportAction,
                icon: const Icon(Icons.more_vert),
                itemBuilder: (_) => [
                  PopupMenuItem<void>(
                    onTap: () => unawaited(
                      showReportPortfolioDialog(context, itemId: id),
                    ),
                    child: Text(l10n.reportAction),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Services au forfait publiés par ce créateur (vus par une marque). Rien
/// n'est affiché tant qu'il n'en a aucun ; une erreur n'empêche pas de lire le
/// profil.
class _CreatorGigs extends ConsumerWidget {
  const new({required this.creatorId});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final gigs = ref
        .watch(gigBrowseProvider(GigSearch(creatorId: creatorId)))
        .value
        ?.items;
    if (gigs == null || gigs.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.xl),
        Semantics(
          header: true,
          child: Text(l10n.creatorPublicGigs, style: context.text.titleMedium),
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final gig in gigs)
          Card(
            child: ListTile(
              title: Text(gig.title ?? ''),
              subtitle: gig.fromPrice == null
                  ? null
                  : Text(
                      l10n.marketFromPrice(
                        formatMoney(
                          gig.fromPrice!,
                          currency: gig.currency,
                          locale: locale,
                        ),
                      ),
                    ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: gig.id == null
                  ? null
                  : () => unawaited(context.push(AppRoutes.brandGig(gig.id!))),
            ),
          ),
      ],
    );
  }
}

/// Pastille de statut posée sur le fond noir de l'en-tête : verre clair, point
/// jaune quand c'est « oui », gris sinon (le texte porte le sens).
class _HeroPill extends StatelessWidget {
  const new({required this.label, required this.on});

  final String label;
  final bool on;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.cream.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: AppPalette.cream.withValues(alpha: 0.22)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Icon(
                on ? Icons.check_circle_rounded : Icons.remove_circle_outline,
                size: AppSpacing.lg,
                color: on ? AppPalette.sun : AppPalette.stone,
              ),
            ),
            const SizedBox(width: AppSpacing.xs + 2),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelLarge?.copyWith(
                  color: AppPalette.cream,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
