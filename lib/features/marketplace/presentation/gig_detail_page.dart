import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un service au forfait (`/brand/gigs/:id`, `/creator/gigs/:id`).
///
/// La marque choisit une formule et la commande : le serveur crée la
/// réservation, qu'elle règle ensuite en séquestre. Le créateur propriétaire
/// publie, met en pause, archive ou modifie son service.
class GigDetailPage extends ConsumerWidget {
  const new({required this.gigId, super.key});

  final String gigId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isCreator = ref.watch(currentRoleProvider) == AppRole.creator;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gigDetailTitle)),
      body: AsyncValueView<GigView>(
        value: ref.watch(gigByIdProvider(gigId)),
        onRetry: () => ref.invalidate(gigByIdProvider(gigId)),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.gigNotFound : errorMessageOf(l10n, e),
        data: (gig) => isCreator ? _OwnerView(gig: gig) : _BrandView(gig: gig),
      ),
    );
  }
}

class _GigHeader extends StatelessWidget {
  const new({required this.gig, this.showStatus = false});

  final GigView gig;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = gig.status ?? GigStatus.unknownDefaultOpenApi;
    final role = gig.role;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(gig.title ?? '', style: context.text.titleLarge),
                ),
                if (showStatus)
                  StatusBadge(
                    label: gigStatusLabel(l10n, status),
                    tone: gigStatusTone(status),
                  ),
              ],
            ),
            if (role != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                creativeRoleLabel(l10n, role),
                style: context.text.labelLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (gig.creator != null && !showStatus) ...[
              const SizedBox(height: AppSpacing.sm),
              MarketCreatorRow(creator: gig.creator!),
            ],
            const SizedBox(height: AppSpacing.md),
            Text(gig.description ?? '', style: context.text.bodyLarge),
          ],
        ),
      ),
    );
  }
}

/// Une formule (nom, prix, délai, révisions) ; sélectionnable côté marque.
class _PackageCard extends StatelessWidget {
  const new({
    required this.package,
    required this.index,
    this.selected = false,
    this.onTap,
  });

  final PackageView package;
  final int index;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final tier = package.tier ?? GigPackageTier.unknownDefaultOpenApi;
    final price = package.price;
    final days = package.deliveryDays;
    final revisions = package.revisions;
    final border = BorderSide(
      color: selected ? context.colors.primary : context.colors.outlineVariant,
      width: selected ? 2 : 1,
    );
    return Reveal(
      index: index,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Semantics(
          selected: onTap == null ? null : selected,
          button: onTap != null,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
              side: border,
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.md),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${gigTierLabel(l10n, tier)} · ${package.name ?? ''}',
                            style: context.text.titleMedium,
                          ),
                        ),
                        if (price != null)
                          Text(
                            formatMoney(
                              price,
                              currency: package.currency,
                              locale: locale,
                            ),
                            style: context.text.titleMedium?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                      ],
                    ),
                    if (package.description != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(package.description!),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.md,
                      runSpacing: AppSpacing.xs,
                      children: [
                        if (days != null)
                          _Fact(
                            icon: Icons.schedule_rounded,
                            text: l10n.marketDeliveryDays(days),
                          ),
                        if (revisions != null)
                          _Fact(
                            icon: Icons.autorenew_rounded,
                            text: l10n.marketRevisions(revisions),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const new({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: AppSpacing.lg),
      const SizedBox(width: AppSpacing.xs),
      Flexible(child: Text(text, style: context.text.bodyMedium)),
    ],
  );
}

// ------------------------------------------------------------------- marque

class _BrandView extends ConsumerStatefulWidget {
  const new({required this.gig});

  final GigView gig;

  @override
  ConsumerState<_BrandView> createState() => _BrandViewState();
}

class _BrandViewState extends ConsumerState<_BrandView>
    with ResetMarketplaceActions {
  final _requirements = TextEditingController();
  String? _packageId;

  @override
  void dispose() {
    _requirements.dispose();
    super.dispose();
  }

  Future<void> _order(PackageView package) async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final id = package.id;
    final gigId = widget.gig.id;
    if (id == null || gigId == null) return;
    final price = package.price == null
        ? ''
        : formatMoney(
            package.price!,
            currency: package.currency,
            locale: locale,
          );
    final ok = await showConfirmDialog(
      context,
      title: l10n.gigOrderConfirmTitle,
      body: l10n.gigOrderConfirmBody(package.name ?? '', price),
      confirmLabel: l10n.gigOrder,
    );
    if (!ok || !mounted) return;
    final order = await ref
        .read(marketplaceActionsProvider.notifier)
        .orderGig(gigId, packageId: id, requirements: _requirements.text);
    final bookingId = order?.bookingId;
    if (order != null && bookingId != null && mounted) {
      unawaited(context.push(AppRoutes.brandBooking(bookingId)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final gig = widget.gig;
    final packages = gig.packages ?? const <PackageView>[];
    final active = gig.status == GigStatus.ACTIVE;
    final selected = packages.where((p) => p.id == _packageId).firstOrNull;
    final creatorId = gig.creator?.id;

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
                _GigHeader(gig: gig),
                MarketSectionTitle(l10n.gigPackagesTitle),
                for (final (i, p) in packages.indexed)
                  _PackageCard(
                    package: p,
                    index: i,
                    selected: p.id == _packageId,
                    onTap: active
                        ? () => setState(() => _packageId = p.id)
                        : null,
                  ),
                if (!active)
                  Text(l10n.gigNotOrderable, style: context.text.bodyMedium)
                else ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppTextField(
                    label: l10n.fieldOptional(l10n.gigOrderRequirements),
                    helperText: l10n.gigOrderRequirementsHint,
                    controller: _requirements,
                    maxLines: 4,
                    maxLength: 2000,
                    keyboardType: TextInputType.multiline,
                    errorText: serverFieldError(
                      l10n,
                      state.failure,
                      'requirements',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FailureBanner(failure: state.failure),
                  if (state.failure != null)
                    const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: l10n.gigOrder,
                    icon: Icons.shopping_bag_outlined,
                    expand: true,
                    isLoading: state.isSubmitting,
                    onPressed: selected == null
                        ? null
                        : () => unawaited(_order(selected)),
                  ),
                  if (selected == null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: Text(
                        l10n.gigChoosePackage,
                        textAlign: TextAlign.center,
                        style: context.text.bodySmall,
                      ),
                    ),
                  if (creatorId != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    AppButton(
                      label: l10n.quoteRequestAction,
                      icon: Icons.request_quote_outlined,
                      variant: AppButtonVariant.text,
                      onPressed: () => unawaited(
                        context.push(AppRoutes.brandQuoteNewFor(creatorId)),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- créateur

class _OwnerView extends ConsumerStatefulWidget {
  const new({required this.gig});

  final GigView gig;

  @override
  ConsumerState<_OwnerView> createState() => _OwnerViewState();
}

class _OwnerViewState extends ConsumerState<_OwnerView>
    with ResetMarketplaceActions {
  MarketplaceActions get _actions =>
      ref.read(marketplaceActionsProvider.notifier);

  Future<void> _archive() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l10n.gigArchiveConfirmTitle,
      body: l10n.gigArchiveConfirmBody,
      confirmLabel: l10n.gigArchive,
      destructive: true,
    );
    final id = widget.gig.id;
    if (ok && id != null) await _actions.archiveGig(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final gig = widget.gig;
    final id = gig.id ?? '';
    final status = gig.status ?? GigStatus.unknownDefaultOpenApi;
    final busy = state.isSubmitting;
    final archived = status == GigStatus.ARCHIVED;
    final packages = gig.packages ?? const <PackageView>[];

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
                _GigHeader(gig: gig, showStatus: true),
                const SizedBox(height: AppSpacing.md),
                if (!archived)
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      AppButton(
                        label: l10n.gigEdit,
                        icon: Icons.edit_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: busy
                            ? null
                            : () => unawaited(
                                context.push(AppRoutes.creatorGigEdit(id)),
                              ),
                      ),
                      if (status == GigStatus.ACTIVE)
                        AppButton(
                          label: l10n.gigPause,
                          icon: Icons.pause_circle_outline_rounded,
                          variant: AppButtonVariant.secondary,
                          onPressed: busy
                              ? null
                              : () => unawaited(_actions.pauseGig(id)),
                        )
                      else
                        AppButton(
                          label: l10n.gigPublish,
                          icon: Icons.rocket_launch_outlined,
                          onPressed: busy
                              ? null
                              : () => unawaited(_actions.publishGig(id)),
                        ),
                      AppButton(
                        label: l10n.gigArchive,
                        icon: Icons.archive_outlined,
                        variant: AppButtonVariant.text,
                        onPressed: busy ? null : () => unawaited(_archive()),
                      ),
                    ],
                  ),
                if (state.failure != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  FailureBanner(failure: state.failure),
                ],
                MarketSectionTitle(l10n.gigPackagesTitle),
                for (final (i, p) in packages.indexed)
                  _PackageCard(package: p, index: i),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
